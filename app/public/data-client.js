// ============================================================================
// BASE-RETRO — CAMADA HÍBRIDA DE DADOS (ESTÁTICO PWA / AMPLIFY + SERVIDOR LOCAL)
// Em hospedagem estática (AWS Amplify Hosting / dist/), carrega os catálogos
// JSON diretamente de /data/{console}_db.json com busca, filtros e paginação
// instantâneos no navegador. Em localhost com app/server.mjs, também suporta /api/.
// ============================================================================

(function () {
  const VALID_CONSOLES = { snes: 'snes', ps1: 'ps1' };
  const storePromises = {};

  function normalizeKey(consoleId) {
    const k = String(consoleId || 'snes').toLowerCase();
    return VALID_CONSOLES[k] || 'snes';
  }

  function normSearch(str) {
    return String(str || '')
      .normalize('NFD')
      .replace(/[\u0300-\u036f]/g, '')
      .toLowerCase();
  }

  function isLocalApiHost() {
    const h = window.location.hostname;
    const p = window.location.port;
    // app/server.mjs padrão roda em 127.0.0.1/localhost porta 3000 (ou custom != 4173)
    return (h === '127.0.0.1' || h === 'localhost') && p !== '4173';
  }

  let apiModeChecked = false;
  let useLocalApi = false;

  async function detectMode() {
    if (apiModeChecked) return useLocalApi;
    apiModeChecked = true;
    if (!isLocalApiHost()) {
      useLocalApi = false;
      return false;
    }
    try {
      const res = await fetch('/api/consoles', { cache: 'no-store' });
      const ct = res.headers.get('content-type') || '';
      useLocalApi = res.ok && ct.includes('application/json');
    } catch {
      useLocalApi = false;
    }
    return useLocalApi;
  }

  async function loadStaticStore(consoleId) {
    const key = normalizeKey(consoleId);
    if (!storePromises[key]) {
      storePromises[key] = fetch(`/data/${key}_db.json`)
        .then((res) => {
          if (!res.ok) throw new Error(`Falha ao carregar /data/${key}_db.json (${res.status})`);
          return res.json();
        })
        .then((db) => {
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
                  ...(j.conteudos.poderes_comandos || []).map(
                    (p) => `${p.personagem_ou_item} ${p.nome_poder} ${p.comando_botoes} ${p.efeito_descricao}`
                  ),
                  ...(j.conteudos.macetes_tela || []).map(
                    (m) => `${m.nome_macete} ${m.tela_aplicacao} ${m.codigo_ou_sequencia} ${m.efeito_descricao}`
                  ),
                  ...(j.conteudos.detonados || []).map(
                    (d) => `${d.titulo} ${d.parte_ou_mundo} ${d.conteudo_passo_a_passo}`
                  ),
                  ...(j.conteudos.tutoriais || []).map(
                    (t) => `${t.titulo} ${t.topico} ${t.conteudo_tutorial}`
                  ),
                ].join(' ')
              );
              return [j.slug, { baseText, contentText }];
            })
          );
          return { id: key, db, jogos, jogoBySlug, sistemas, searchIndex };
        })
        .catch((err) => {
          delete storePromises[key];
          throw err;
        });
    }
    return storePromises[key];
  }

  async function getMeta(consoleId) {
    const key = normalizeKey(consoleId);
    if (await detectMode()) {
      const res = await fetch(`/api/meta?console=${encodeURIComponent(key)}`, { cache: 'no-store' });
      if (res.ok) return res.json();
    }
    const store = await loadStaticStore(key);
    return {
      console: store.id,
      resumo: store.db.resumo,
      tipos_jogo: store.db.tipos_jogo,
      categorias_conteudo: store.db.categorias_conteudo,
      iniciais: store.db.iniciais,
      sistemas: store.sistemas,
    };
  }

  async function getGames(consoleId, { q = '', inicial = '', tipo = '', conteudo = '', sistema = '', page = 1, limit = 60 } = {}) {
    const key = normalizeKey(consoleId);
    if (await detectMode()) {
      const params = new URLSearchParams();
      params.set('console', key);
      if (q.trim()) params.set('q', q.trim());
      if (inicial) params.set('inicial', inicial);
      if (tipo) params.set('tipo', tipo);
      if (conteudo) params.set('conteudo', conteudo);
      if (sistema) params.set('sistema', sistema);
      params.set('page', String(page));
      params.set('limit', String(limit));
      const res = await fetch(`/api/jogos?${params.toString()}`);
      if (res.ok) return res.json();
    }

    const store = await loadStaticStore(key);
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

    const filtered = nInicial ? beforeInitial.filter((j) => j.inicial === nInicial) : beforeInitial;
    const total = filtered.length;
    const safeLimit = Math.min(2000, Math.max(1, Number(limit || 60)));
    const totalPages = Math.max(1, Math.ceil(total / safeLimit));
    const safePage = Math.min(Math.max(1, Number(page || 1)), totalPages);
    const start = (safePage - 1) * safeLimit;

    const slice = filtered.slice(start, start + safeLimit).map((j) => {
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
      if (nConteudo && j.conteudos[nConteudo]) {
        base.itens_conteudo = j.conteudos[nConteudo];
      }
      return base;
    });

    return {
      console: store.id,
      total,
      total_sem_filtro_inicial: beforeInitial.length,
      page: safePage,
      limit: safeLimit,
      total_pages: totalPages,
      contagem_iniciais,
      jogos: slice,
    };
  }

  async function getGame(consoleId, slug) {
    const key = normalizeKey(consoleId);
    if (await detectMode()) {
      const res = await fetch(`/api/jogos/${encodeURIComponent(slug)}?console=${encodeURIComponent(key)}`, {
        cache: 'no-store',
      });
      if (res.ok) return res.json();
      if (res.status === 404) return null;
    }
    const store = await loadStaticStore(key);
    return store.jogoBySlug.get(slug) || null;
  }

  window.RetroDataClient = { getMeta, getGames, getGame };

  // Registro do Service Worker (PWA)
  if ('serviceWorker' in navigator) {
    window.addEventListener('load', () => {
      navigator.serviceWorker.register('/sw.js').catch(() => {});
    });
  }
})();
