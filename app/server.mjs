import http from 'node:http';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const PUBLIC_DIR = path.join(__dirname, 'public');
const DATA_DIR = path.join(__dirname, 'data');

const PORT = Number(process.env.PORT || 3000);
const HOST = process.env.HOST || '127.0.0.1';

function normSearch(str) {
  return String(str || '')
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .toLowerCase();
}

function loadConsoleStore(id, fileName) {
  const filePath = path.join(DATA_DIR, fileName);
  const stat = fs.statSync(filePath);
  const db = JSON.parse(fs.readFileSync(filePath, 'utf8'));
  const jogos = [...db.jogos].sort((a, b) =>
    a.titulo.localeCompare(b.titulo, 'pt-BR', { sensitivity: 'base' })
  );
  const jogoBySlug = new Map(jogos.map((j) => [j.slug, j]));
  const sistemas = [...new Set(jogos.map((j) => j.sistema))].sort((a, b) =>
    a.localeCompare(b, 'pt-BR', { sensitivity: 'base' })
  );

  const searchIndex = new Map(
    jogos.map((j) => {
      const baseText = normSearch(
        `${j.titulo} ${j.titulo_alternativo || ''} ${j.desenvolvedora} ${j.publicadora} ${j.tipo_jogo || 'null sem categoria'} ${j.sistema} ${j.descricao || ''}`
      );
      const contentText = normSearch(
        [
          ...j.conteudos.poderes_comandos.map(
            (p) => `${p.personagem_ou_item} ${p.nome_poder} ${p.comando_botoes} ${p.efeito_descricao}`
          ),
          ...j.conteudos.macetes_tela.map(
            (m) => `${m.nome_macete} ${m.tela_aplicacao} ${m.codigo_ou_sequencia} ${m.efeito_descricao}`
          ),
          ...j.conteudos.detonados.map(
            (d) => `${d.titulo} ${d.parte_ou_mundo} ${d.conteudo_passo_a_passo}`
          ),
          ...j.conteudos.tutoriais.map(
            (t) => `${t.titulo} ${t.topico} ${t.conteudo_tutorial}`
          ),
        ].join(' ')
      );
      return [j.slug, { baseText, contentText }];
    })
  );

  return { id, fileName, filePath, mtimeMs: stat.mtimeMs, db, jogos, jogoBySlug, sistemas, searchIndex };
}

const CONSOLE_FILES = {
  snes: 'snes_db.json',
  ps1: 'ps1_db.json',
};

const STORES = {
  snes: loadConsoleStore('snes', CONSOLE_FILES.snes),
  ps1: loadConsoleStore('ps1', CONSOLE_FILES.ps1),
};

function getStore(consoleParam) {
  const key = String(consoleParam || 'snes').toLowerCase();
  const validKey = CONSOLE_FILES[key] ? key : 'snes';
  const current = STORES[validKey];
  try {
    const stat = fs.statSync(current.filePath);
    if (stat.mtimeMs !== current.mtimeMs) {
      STORES[validKey] = loadConsoleStore(validKey, current.fileName);
    }
  } catch {
    // keep current store in memory if file is momentarily busy
  }
  return STORES[validKey];
}

function filterGames(store, { q = '', inicial = '', tipo = '', conteudo = '', sistema = '' }) {
  const nq = normSearch(q).trim();
  const nInicial = String(inicial || '').trim().toUpperCase();
  const nTipo = String(tipo || '').trim();
  const nConteudo = String(conteudo || '').trim();
  const nSistema = String(sistema || '').trim();

  const beforeInitial = store.jogos.filter((j) => {
    if (nTipo) {
      if (nTipo === 'NULL') {
        if (j.tipo_jogo !== null) return false;
      } else if (j.tipo_jogo !== nTipo) {
        return false;
      }
    }
    if (nSistema && j.sistema !== nSistema) return false;
    if (nConteudo) {
      if (nConteudo === 'com_guias') {
        if (j.totais.total === 0) return false;
      } else if (!j.totais[nConteudo] || j.totais[nConteudo] === 0) {
        return false;
      }
    }
    if (nq) {
      const idx = store.searchIndex.get(j.slug);
      if (!idx.baseText.includes(nq) && !idx.contentText.includes(nq)) return false;
    }
    return true;
  });

  const contagem_iniciais = { '0-9': 0 };
  for (const ch of 'ABCDEFGHIJKLMNOPQRSTUVWXYZ') contagem_iniciais[ch] = 0;
  for (const j of beforeInitial) {
    contagem_iniciais[j.inicial] = (contagem_iniciais[j.inicial] || 0) + 1;
  }

  const filtered = nInicial
    ? beforeInitial.filter((j) => j.inicial === nInicial)
    : beforeInitial;

  filtered.sort((a, b) => a.titulo.localeCompare(b.titulo, 'pt-BR', { sensitivity: 'base' }));

  return { filtered, contagem_iniciais, total_sem_filtro_inicial: beforeInitial.length };
}

function sendJson(res, status, obj) {
  const body = JSON.stringify(obj);
  res.writeHead(status, {
    'Content-Type': 'application/json; charset=utf-8',
    'Cache-Control': 'no-cache',
  });
  res.end(body);
}

const MIME = {
  '.html': 'text/html; charset=utf-8',
  '.css': 'text/css; charset=utf-8',
  '.js': 'application/javascript; charset=utf-8',
  '.json': 'application/json; charset=utf-8',
  '.webmanifest': 'application/manifest+json; charset=utf-8',
  '.svg': 'image/svg+xml',
  '.png': 'image/png',
  '.jpg': 'image/jpeg',
  '.jpeg': 'image/jpeg',
  '.webp': 'image/webp',
  '.ico': 'image/x-icon',
};

const server = http.createServer((req, res) => {
  const url = new URL(req.url, `http://${req.headers.host || `${HOST}:${PORT}`}`);
  const pathname = decodeURIComponent(url.pathname);
  const consoleKey = url.searchParams.get('console') || 'snes';
  const store = getStore(consoleKey);

  // API: list available consoles
  if (pathname === '/api/consoles') {
    const snesStore = getStore('snes');
    const ps1Store = getStore('ps1');
    return sendJson(res, 200, {
      consoles: [
        { id: 'snes', nome: 'Super Nintendo & Super Famicom', resumo: snesStore.db.resumo },
        { id: 'ps1', nome: 'PlayStation 1 (PS1 / PSX)', resumo: ps1Store.db.resumo },
      ],
    });
  }

  // API: metadata for selected console
  if (pathname === '/api/meta') {
    return sendJson(res, 200, {
      console: store.id,
      resumo: store.db.resumo,
      tipos_jogo: store.db.tipos_jogo,
      categorias_conteudo: store.db.categorias_conteudo,
      iniciais: store.db.iniciais,
      sistemas: store.sistemas,
    });
  }

  // API: list/search/filter games (always alphabetical)
  if (pathname === '/api/jogos') {
    const q = url.searchParams.get('q') || '';
    const inicial = url.searchParams.get('inicial') || '';
    const tipo = url.searchParams.get('tipo') || '';
    const conteudo = url.searchParams.get('conteudo') || '';
    const sistema = url.searchParams.get('sistema') || '';
    const page = Math.max(1, Number(url.searchParams.get('page') || 1));
    const limit = Math.min(2000, Math.max(1, Number(url.searchParams.get('limit') || 60)));

    const { filtered, contagem_iniciais, total_sem_filtro_inicial } = filterGames(store, {
      q,
      inicial,
      tipo,
      conteudo,
      sistema,
    });

    const total = filtered.length;
    const totalPages = Math.max(1, Math.ceil(total / limit));
    const safePage = Math.min(page, totalPages);
    const start = (safePage - 1) * limit;
    const slice = filtered.slice(start, start + limit).map((j) => {
      const base = {
        id: j.id,
        slug: j.slug,
        titulo: j.titulo,
        titulo_alternativo: j.titulo_alternativo,
        inicial: j.inicial,
        tipo_jogo: j.tipo_jogo,
        sistema: j.sistema,
        regioes: j.regioes,
        tipo_lancamento: j.tipo_lancamento,
        ano_lancamento: j.ano_lancamento,
        desenvolvedora: j.desenvolvedora,
        publicadora: j.publicadora,
        totais: j.totais,
      };
      if (conteudo && j.conteudos[conteudo]) {
        base.itens_conteudo = j.conteudos[conteudo];
      }
      return base;
    });

    return sendJson(res, 200, {
      console: store.id,
      total,
      total_sem_filtro_inicial,
      page: safePage,
      limit,
      total_pages: totalPages,
      contagem_iniciais,
      jogos: slice,
    });
  }

  // API: single game full details
  if (pathname.startsWith('/api/jogos/')) {
    const slug = pathname.slice('/api/jogos/'.length);
    let jogo = store.jogoBySlug.get(slug);
    if (!jogo) {
      // Fallback search across other console store
      for (const s of Object.values(STORES)) {
        if (s.jogoBySlug.has(slug)) {
          jogo = s.jogoBySlug.get(slug);
          break;
        }
      }
    }
    if (!jogo) return sendJson(res, 404, { error: 'Jogo nao encontrado' });
    return sendJson(res, 200, jogo);
  }

  // Static files
  let filePath = path.join(PUBLIC_DIR, pathname === '/' ? 'index.html' : pathname);
  const resolved = path.resolve(filePath);
  if (!resolved.startsWith(path.resolve(PUBLIC_DIR))) {
    res.writeHead(403);
    return res.end('Forbidden');
  }

  if (fs.existsSync(resolved) && fs.statSync(resolved).isFile()) {
    const ext = path.extname(resolved).toLowerCase();
    res.writeHead(200, { 'Content-Type': MIME[ext] || 'application/octet-stream' });
    return fs.createReadStream(resolved).pipe(res);
  }

  res.writeHead(404, { 'Content-Type': 'text/plain; charset=utf-8' });
  res.end('404 - Recurso nao encontrado');
});

server.on('error', (err) => {
  if (err && err.code === 'EADDRINUSE') {
    console.error(`Erro: a porta ${PORT} ja esta ocupada por uma instancia antiga do servidor. Feche o processo anterior ou execute iniciar_app.bat novamente.`);
    process.exit(1);
  }
  throw err;
});

server.listen(PORT, HOST, () => {
  console.log(`Retro Games Archive (SNES & PlayStation 1) rodando em http://${HOST}:${PORT}`);
});
