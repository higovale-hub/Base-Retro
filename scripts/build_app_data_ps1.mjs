import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

import { tiposJogo, categoriasDado } from '../data/base_catalog.mjs';
import { ps1Lote01Luta } from '../data/ps1/lote_01_luta_ps1.mjs';
import { ps1Lote02Acao } from '../data/ps1/lote_02_acao_terror_plataforma.mjs';
import { ps1Lote03Classicos } from '../data/ps1/lote_03_rpg_corrida_esporte_outros.mjs';
import { ps1Lote04LutaExtra } from '../data/ps1/lote_04_luta_ps1_extra.mjs';
import { ps1Lote05PlataformaAcao } from '../data/ps1/lote_05_plataforma_acao_aventura.mjs';
import { ps1Lote06RpgEstrategia } from '../data/ps1/lote_06_rpg_estrategia_ps1.mjs';
import { ps1Lote07CorridaEsporteTiro } from '../data/ps1/lote_07_corrida_esporte_tiro_cult.mjs';
import { ps1Lote08UniaoGamers } from '../data/ps1/lote_08_uniaogamers_ps1.mjs';
import { ps1Lote09RevolutionArena } from '../data/ps1/lote_09_revolution_arena_ps1.mjs';
import { ps1Lote10FinalFaqs } from '../data/ps1/lote_10_finalfaqs_ps1.mjs';
import { detonadosPs1Rpgs } from '../data/detonados/detonados_ps1_rpgs.mjs';
import { detonadosPs1AventuraHorror } from '../data/detonados/detonados_ps1_aventura_horror.mjs';
import { detonadosPs1UniaoGamers } from '../data/detonados/detonados_ps1_uniaogamers.mjs';
import { detonadosPs1RevolutionArena } from '../data/detonados/detonados_ps1_revolution_arena.mjs';
import { detonadosPs1FinalFaqsNovos } from '../data/detonados/detonados_ps1_finalfaqs_novos.mjs';
import { detonadosPs1FinalFaqsExpandidos } from '../data/detonados/detonados_ps1_finalfaqs_expandidos.mjs';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const WORKSPACE = path.resolve(__dirname, '..');
const APP_DATA_DIR = path.join(WORKSPACE, 'app', 'data');

fs.mkdirSync(APP_DATA_DIR, { recursive: true });

const fullCatalog = JSON.parse(
  fs.readFileSync(path.join(WORKSPACE, 'data', 'catalogo_completo_ps1.json'), 'utf8')
);

const curatedList = [
  ...ps1Lote01Luta,
  ...ps1Lote02Acao,
  ...ps1Lote03Classicos,
  ...ps1Lote04LutaExtra,
  ...ps1Lote05PlataformaAcao,
  ...ps1Lote06RpgEstrategia,
  ...ps1Lote07CorridaEsporteTiro,
  ...ps1Lote08UniaoGamers,
  ...ps1Lote09RevolutionArena,
  ...ps1Lote10FinalFaqs,
];
const detonadosPs1Completos = {
  ...detonadosPs1Rpgs,
  ...detonadosPs1AventuraHorror,
  ...detonadosPs1UniaoGamers,
  ...detonadosPs1RevolutionArena,
  ...detonadosPs1FinalFaqsNovos,
  ...detonadosPs1FinalFaqsExpandidos,
};
const curatedBySlug = new Map(
  curatedList.map((c) => [
    c.slug,
    detonadosPs1Completos[c.slug] ? { ...c, detonados: detonadosPs1Completos[c.slug] } : c,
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
  console: 'ps1',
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

const outPath = path.join(APP_DATA_DIR, 'ps1_db.json');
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
