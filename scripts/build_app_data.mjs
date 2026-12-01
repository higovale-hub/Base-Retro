import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

import { tiposJogo, categoriasDado, jogosOutrosGeneros } from '../data/base_catalog.mjs';
import { lutaLote01 } from '../data/luta/lote_01_capcom_midway_rare.mjs';
import { lutaLote02 } from '../data/luta/lote_02_snk_adk_arcades.mjs';
import { lutaLote03 } from '../data/luta/lote_03_anime_super_famicom.mjs';
import { lutaLote04 } from '../data/luta/lote_04_ocidentais_classicos.mjs';
import { classicosLote01 } from '../data/classicos/lote_01_plataformas_e_acao.mjs';
import { classicosLote02 } from '../data/classicos/lote_02_rpg_aventura_corrida_esporte.mjs';
import { detonadosSnesCompletos } from '../data/detonados/detonados_snes_completos.mjs';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const WORKSPACE = path.resolve(__dirname, '..');
const APP_DATA_DIR = path.join(WORKSPACE, 'app', 'data');

fs.mkdirSync(APP_DATA_DIR, { recursive: true });

const fullCatalog = JSON.parse(
  fs.readFileSync(path.join(WORKSPACE, 'data', 'catalogo_completo_snes_sfc.json'), 'utf8')
);

const curatedList = [
  ...lutaLote01,
  ...lutaLote02,
  ...lutaLote03,
  ...lutaLote04,
  ...classicosLote01,
  ...classicosLote02,
  ...jogosOutrosGeneros,
];
const curatedBySlug = new Map(
  curatedList.map((c) => [
    c.slug,
    detonadosSnesCompletos[c.slug] ? { ...c, detonados: detonadosSnesCompletos[c.slug] } : c,
  ])
);

function getInitial(titulo) {
  const ch = String(titulo || '')
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .trim()
    .charAt(0)
    .toUpperCase();
  return /^[A-Z]$/.test(ch) ? ch : '0-9';
}

// Sort strictly alphabetically (case-insensitive, accent-insensitive)
const sortedCatalog = [...fullCatalog].sort((a, b) =>
  a.titulo.localeCompare(b.titulo, 'pt-BR', { sensitivity: 'base' })
);

const jogos = sortedCatalog.map((g) => {
  const c = g.curated_slug ? curatedBySlug.get(g.curated_slug) : null;
  const poderes = (c?.poderes || []).map(([personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao]) => ({
    personagem_ou_item,
    nome_poder,
    subtipo,
    comando_botoes,
    condicao_uso,
    efeito_descricao,
  }));
  const macetes = (c?.macetes || []).map(([nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao]) => ({
    nome_macete,
    tela_aplicacao,
    controle_usado,
    codigo_ou_sequencia,
    confirmacao_esperada,
    efeito_descricao,
  }));
  const detonados = (c?.detonados || []).map(([titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos]) => ({
    titulo,
    ordem_secao,
    parte_ou_mundo,
    dificuldade,
    conteudo_passo_a_passo,
    dicas_chefes_ou_segredos,
  }));
  const tutoriais = (c?.tutoriais || []).map(([titulo, nivel, topico, conteudo_tutorial, comandos_relacionados]) => ({
    titulo,
    nivel,
    topico,
    conteudo_tutorial,
    comandos_relacionados,
  }));

  return {
    id: g.id,
    slug: g.slug,
    titulo: g.titulo,
    titulo_alternativo: g.titulo_alternativo,
    inicial: getInitial(g.titulo),
    tipo_jogo: g.tipo_jogo,
    sistema: g.sistema,
    regioes: g.regioes,
    tipo_lancamento: g.tipo_lancamento,
    ano_lancamento: g.ano,
    lancamento_jp: g.lancamento_jp,
    lancamento_na: g.lancamento_na,
    lancamento_pal: g.lancamento_pal,
    desenvolvedora: g.dev,
    publicadora: g.pub,
    jogadores_max: g.jogadores || 1,
    descricao: g.descricao,
    totais: {
      poderes_comandos: poderes.length,
      macetes_tela: macetes.length,
      detonados: detonados.length,
      tutoriais: tutoriais.length,
      total: poderes.length + macetes.length + detonados.length + tutoriais.length,
    },
    conteudos: {
      poderes_comandos: poderes,
      macetes_tela: macetes,
      detonados,
      tutoriais,
    },
  };
});

// Category summaries (ordered alphabetically, with NULL at the end)
const genreCounts = new Map();
for (const j of jogos) {
  const key = j.tipo_jogo === null ? 'NULL' : j.tipo_jogo;
  genreCounts.set(key, (genreCounts.get(key) || 0) + 1);
}

const tiposResumo = tiposJogo
  .map(([nome, descricao]) => ({
    nome,
    descricao,
    total: genreCounts.get(nome) || 0,
  }))
  .filter((t) => t.total > 0)
  .sort((a, b) => a.nome.localeCompare(b.nome, 'pt-BR', { sensitivity: 'base' }));

tiposResumo.push({
  nome: 'NULL',
  label: 'Sem Categoria (NULL)',
  descricao: 'Jogos sem categoria/gênero único definido (coletâneas, softwares criativos ou não classificados).',
  total: genreCounts.get('NULL') || 0,
});

const categoriasConteudo = categoriasDado.map(([id, slug, nome, descricao]) => {
  const jogosCount = jogos.filter((j) => j.totais[slug] > 0).length;
  const registrosCount = jogos.reduce((acc, j) => acc + j.totais[slug], 0);
  return { id, slug, nome, descricao, total_jogos: jogosCount, total_registros: registrosCount };
});

const iniciais = ['0-9', ...'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.split('')].map((letra) => ({
  letra,
  total: jogos.filter((j) => j.inicial === letra).length,
}));

const payload = {
  gerado_em: new Date().toISOString(),
  resumo: {
    total_jogos: jogos.length,
    total_com_guias: jogos.filter((j) => j.totais.total > 0).length,
    total_conteudos: jogos.reduce((acc, j) => acc + j.totais.total, 0),
    total_sem_categoria: genreCounts.get('NULL') || 0,
  },
  tipos_jogo: tiposResumo,
  categorias_conteudo: categoriasConteudo,
  iniciais,
  jogos,
};

const outPath = path.join(APP_DATA_DIR, 'snes_db.json');
fs.writeFileSync(outPath, JSON.stringify(payload), 'utf8');

console.log(
  JSON.stringify(
    {
      output: outPath,
      bytes: fs.statSync(outPath).size,
      resumo: payload.resumo,
      tipos_count: tiposResumo.length,
      categorias_conteudo: categoriasConteudo.map((c) => ({ slug: c.slug, jogos: c.total_jogos, registros: c.total_registros })),
    },
    null,
    2
  )
);
