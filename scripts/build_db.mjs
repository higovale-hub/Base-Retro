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
const SQL_DIR = path.join(WORKSPACE, 'sql');
const CAT_DIR = path.join(SQL_DIR, 'por_categoria');
const GAME_DIR = path.join(SQL_DIR, 'por_jogo');
const ALPHA_DIR = path.join(SQL_DIR, 'catalogo_por_letra');

fs.mkdirSync(CAT_DIR, { recursive: true });
fs.mkdirSync(GAME_DIR, { recursive: true });
fs.mkdirSync(ALPHA_DIR, { recursive: true });

for (const dir of [GAME_DIR, ALPHA_DIR]) {
  for (const f of fs.readdirSync(dir)) {
    if (f.endsWith('.sql')) fs.unlinkSync(path.join(dir, f));
  }
}

function sqlStr(val) {
  if (val === null || val === undefined) return 'NULL';
  const escaped = String(val)
    .replace(/\\/g, '\\\\')
    .replace(/'/g, "''")
    .replace(/\r?\n/g, '\\n');
  return `'${escaped}'`;
}

function sqlNum(val) {
  if (val === null || val === undefined) return 'NULL';
  return String(Number(val));
}

// Load full 1,956-game SNES + Super Famicom catalog
const fullCatalog = JSON.parse(
  fs.readFileSync(path.join(WORKSPACE, 'data', 'catalogo_completo_snes_sfc.json'), 'utf8')
);

// Index curated guide contents by slug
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

const tipoSet = new Set(tiposJogo.map((t) => t[0]));
const validSubtipos = new Set([
  'golpe_especial',
  'fatality',
  'habilidade',
  'tecnica_secreta',
  'combo_tecnica',
  'magia_item',
]);
const validDificuldades = new Set(['facil', 'medio', 'dificil', 'especial']);
const validNiveis = new Set(['iniciante', 'intermediario', 'avancado']);

const seenSlugs = new Set();
const poderesComandos = [];
const macetesTela = [];
const detonados = [];
const tutoriais = [];

for (const j of fullCatalog) {
  if (seenSlugs.has(j.slug)) throw new Error(`Duplicate slug: ${j.slug}`);
  seenSlugs.add(j.slug);
  if (j.tipo_jogo !== null && !tipoSet.has(j.tipo_jogo)) {
    throw new Error(`Invalid tipo_jogo "${j.tipo_jogo}" for "${j.titulo}"`);
  }

  const curated = j.curated_slug ? curatedBySlug.get(j.curated_slug) : null;
  if (curated) {
    for (const [pers, nome, subtipo, cmd, cond, efeito] of curated.poderes || []) {
      if (!validSubtipos.has(subtipo)) throw new Error(`Invalid subtipo "${subtipo}" in "${j.titulo}"`);
      poderesComandos.push([j.id, pers, nome, subtipo, cmd, cond, efeito]);
    }
    for (const [nome, tela, ctrl, cod, conf, efeito] of curated.macetes || []) {
      macetesTela.push([j.id, nome, tela, ctrl, cod, conf, efeito]);
    }
    for (const [titulo, ordem, parte, dif, passo, dicas] of curated.detonados || []) {
      if (!validDificuldades.has(dif)) throw new Error(`Invalid dificuldade "${dif}" in "${j.titulo}"`);
      detonados.push([j.id, titulo, ordem, parte, dif, passo, dicas]);
    }
    for (const [titulo, nivel, topico, conteudo, cmds] of curated.tutoriais || []) {
      if (!validNiveis.has(nivel)) throw new Error(`Invalid nivel "${nivel}" in "${j.titulo}"`);
      tutoriais.push([j.id, titulo, nivel, topico, conteudo, cmds]);
    }
  }
}

function formatJogoTuple(j) {
  return `    (${j.id}, ${sqlStr(j.slug)}, ${sqlStr(j.titulo)}, ${sqlStr(j.titulo_alternativo)}, ${sqlStr(j.tipo_jogo)}, ${sqlStr(j.sistema)}, ${sqlStr(j.regioes)}, ${sqlStr(j.tipo_lancamento)}, ${sqlNum(j.ano)}, ${sqlStr(j.lancamento_jp)}, ${sqlStr(j.lancamento_na)}, ${sqlStr(j.lancamento_pal)}, ${sqlStr(j.dev)}, ${sqlStr(j.pub)}, ${j.jogadores || 1}, ${sqlStr(j.descricao)})`;
}

function formatJogosBatchedInserts(rows, ignore = false, batchSize = 200) {
  const kw = ignore ? 'INSERT IGNORE INTO' : 'INSERT INTO';
  const cols =
    '(id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao)';
  const chunks = [];
  for (let i = 0; i < rows.length; i += batchSize) {
    const slice = rows.slice(i, i + batchSize);
    chunks.push(`${kw} jogos ${cols} VALUES\n${slice.map(formatJogoTuple).join(',\n')};\n`);
  }
  return chunks.join('\n');
}

function formatPoderesInsert(rows) {
  if (!rows.length) return '';
  const values = rows.map(
    ([jogoId, pers, nome, subtipo, cmd, cond, efeito]) =>
      `    (${jogoId}, 1, ${sqlStr(pers)}, ${sqlStr(nome)}, ${sqlStr(subtipo)}, ${sqlStr(cmd)}, ${sqlStr(cond)}, ${sqlStr(efeito)})`
  );
  return `INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES\n${values.join(',\n')};\n`;
}

function formatMacetesInsert(rows) {
  if (!rows.length) return '';
  const values = rows.map(
    ([jogoId, nome, tela, ctrl, cod, conf, efeito]) =>
      `    (${jogoId}, 2, ${sqlStr(nome)}, ${sqlStr(tela)}, ${sqlStr(ctrl)}, ${sqlStr(cod)}, ${sqlStr(conf)}, ${sqlStr(efeito)})`
  );
  return `INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES\n${values.join(',\n')};\n`;
}

function formatDetonadosInsert(rows) {
  if (!rows.length) return '';
  const values = rows.map(
    ([jogoId, titulo, ordem, parte, dif, passo, dicas]) =>
      `    (${jogoId}, 3, ${sqlStr(titulo)}, ${ordem}, ${sqlStr(parte)}, ${sqlStr(dif)}, ${sqlStr(passo)}, ${sqlStr(dicas)})`
  );
  return `INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES\n${values.join(',\n')};\n`;
}

function formatTutoriaisInsert(rows) {
  if (!rows.length) return '';
  const values = rows.map(
    ([jogoId, titulo, nivel, topico, conteudo, cmds]) =>
      `    (${jogoId}, 4, ${sqlStr(titulo)}, ${sqlStr(nivel)}, ${sqlStr(topico)}, ${sqlStr(conteudo)}, ${sqlStr(cmds)})`
  );
  return `INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES\n${values.join(',\n')};\n`;
}

// ============================================================================
// 1. WRITE FILES BY DATA CATEGORY (sql/por_categoria/*.sql)
// ============================================================================
const tiposJogosSql = `-- ============================================================================
-- CATEGORIA BASE: TIPOS DE JOGO, CATEGORIAS DE DADO E BIBLIOTECA COMPLETA SNES/SFC
-- Arquivo: sql/por_categoria/00_tipos_e_jogos.sql
-- Total de jogos: ${fullCatalog.length}
-- Nota: Jogos sem categoria/genero definido recebem NULL em tipo_jogo.
-- ============================================================================

USE snes_retrogames;

INSERT INTO tipos_jogo (nome, descricao) VALUES
${tiposJogo.map(([n, d]) => `    (${sqlStr(n)}, ${sqlStr(d)})`).join(',\n')};

INSERT INTO categorias_dado (id, slug, nome, descricao) VALUES
${categoriasDado.map(([id, slug, n, d]) => `    (${id}, ${sqlStr(slug)}, ${sqlStr(n)}, ${sqlStr(d)})`).join(',\n')};

${formatJogosBatchedInserts(fullCatalog, false, 200)}`;

const poderesSql = `-- ============================================================================
-- CATEGORIA DE DADO 1: PODERES E COMANDOS DE JOGOS (SNES / SUPER FAMICOM)
-- Arquivo: sql/por_categoria/01_poderes_comandos.sql
-- Total de registros: ${poderesComandos.length}
-- ============================================================================

USE snes_retrogames;

${formatPoderesInsert(poderesComandos)}`;

const macetesSql = `-- ============================================================================
-- CATEGORIA DE DADO 2: MACETES DE TELA, CODIGOS E PASSWORDS (SNES / SUPER FAMICOM)
-- Arquivo: sql/por_categoria/02_macetes_tela.sql
-- Total de registros: ${macetesTela.length}
-- ============================================================================

USE snes_retrogames;

${formatMacetesInsert(macetesTela)}`;

const detonadosSql = `-- ============================================================================
-- CATEGORIA DE DADO 3: DETONADOS / WALKTHROUGHS (SNES / SUPER FAMICOM)
-- Arquivo: sql/por_categoria/03_detonados.sql
-- Total de registros: ${detonados.length}
-- ============================================================================

USE snes_retrogames;

${formatDetonadosInsert(detonados)}`;

const tutoriaisSql = `-- ============================================================================
-- CATEGORIA DE DADO 4: TUTORIAIS E MECANICAS DE JOGOS (SNES / SUPER FAMICOM)
-- Arquivo: sql/por_categoria/04_tutoriais.sql
-- Total de registros: ${tutoriais.length}
-- ============================================================================

USE snes_retrogames;

${formatTutoriaisInsert(tutoriais)}`;

fs.writeFileSync(path.join(CAT_DIR, '00_tipos_e_jogos.sql'), tiposJogosSql, 'utf8');
fs.writeFileSync(path.join(CAT_DIR, '01_poderes_comandos.sql'), poderesSql, 'utf8');
fs.writeFileSync(path.join(CAT_DIR, '02_macetes_tela.sql'), macetesSql, 'utf8');
fs.writeFileSync(path.join(CAT_DIR, '03_detonados.sql'), detonadosSql, 'utf8');
fs.writeFileSync(path.join(CAT_DIR, '04_tutoriais.sql'), tutoriaisSql, 'utf8');

// ============================================================================
// 2. WRITE INDIVIDUAL PER-GAME FILES FOR CURATED GAMES WITH FULL GUIDES (sql/por_jogo/)
// ============================================================================
let gameFileIdx = 0;
for (const j of fullCatalog) {
  if (!j.curated_slug) continue;
  gameFileIdx++;
  const num = String(gameFileIdx).padStart(2, '0');
  const fileName = `${num}_${j.slug.replace(/-/g, '_')}.sql`;
  const pRows = poderesComandos.filter((r) => r[0] === j.id);
  const mRows = macetesTela.filter((r) => r[0] === j.id);
  const dRows = detonados.filter((r) => r[0] === j.id);
  const tRows = tutoriais.filter((r) => r[0] === j.id);

  const gameSql = `-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: ${j.titulo}
-- ID no Catalogo: ${j.id} | Sistema: ${j.sistema} | Regioes: ${j.regioes || 'N/A'}
-- Tipo do Jogo: ${j.tipo_jogo === null ? 'NULL (sem categoria definida)' : j.tipo_jogo}
-- Ano: ${j.ano || 'N/A'} | Desenvolvedora: ${j.dev}
-- Arquivo: sql/por_jogo/${fileName}
-- Conteudos: ${pRows.length} poderes/comandos | ${mRows.length} macetes de tela | ${dRows.length} detonados | ${tRows.length} tutoriais
-- ============================================================================

USE snes_retrogames;

${formatJogosBatchedInserts([j], true, 1)}
-- 1) Poderes e Comandos
${formatPoderesInsert(pRows)}
-- 2) Macetes de Tela e Codigos
${formatMacetesInsert(mRows)}
-- 3) Detonados (Walkthroughs)
${formatDetonadosInsert(dRows)}
-- 4) Tutoriais e Mecanicas
${formatTutoriaisInsert(tRows)}`;

  fs.writeFileSync(path.join(GAME_DIR, fileName), gameSql, 'utf8');
}

// ============================================================================
// 3. WRITE COMPLETE CATALOG BY INITIAL LETTER (sql/catalogo_por_letra/0_9.sql..Z.sql)
// ============================================================================
const byLetter = new Map();
for (const j of fullCatalog) {
  const firstChar = j.titulo
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .trim()
    .charAt(0)
    .toUpperCase();
  const bucket = /^[A-Z]$/.test(firstChar) ? firstChar : '0_9';
  if (!byLetter.has(bucket)) byLetter.set(bucket, []);
  byLetter.get(bucket).push(j);
}

for (const [bucket, list] of [...byLetter.entries()].sort()) {
  const alphaSql = `-- ============================================================================
-- CATALOGO ALFABETICO SNES & SUPER FAMICOM - LETRA: ${bucket}
-- Arquivo: sql/catalogo_por_letra/${bucket}.sql
-- Total de jogos nesta letra: ${list.length}
-- ============================================================================

USE snes_retrogames;

${formatJogosBatchedInserts(list, true, 150)}`;
  fs.writeFileSync(path.join(ALPHA_DIR, `${bucket}.sql`), alphaSql, 'utf8');
}

// ============================================================================
// 4. WRITE MASTER ALL-IN-ONE FILE (database_snes_completo.sql)
// ============================================================================
const schemaSql = fs.readFileSync(path.join(SQL_DIR, '01_schema.sql'), 'utf8');
const viewsSql = fs.readFileSync(path.join(SQL_DIR, '02_views_e_procedures.sql'), 'utf8');
const stripUse = (s) => s.replace(/^USE snes_retrogames;\r?\n?/gm, '');

const masterSql = `-- ============================================================================
-- BASE DE DADOS MYSQL COMPLETA - SUPER NINTENDO (SNES) & SUPER FAMICOM
-- Arquivo: database_snes_completo.sql
--
-- Cria o banco snes_retrogames, tabelas, indices, views, procedures e popula:
--   - ${fullCatalog.length} jogos (biblioteca completa SNES + Super Famicom + SuFami Turbo + Satellaview)
--   - ${fullCatalog.filter((j) => j.tipo_jogo === null).length} jogos com tipo_jogo = NULL (sem categoria fixa)
--   - ${poderesComandos.length} poderes/comandos
--   - ${macetesTela.length} macetes de tela e passwords
--   - ${detonados.length} detonados
--   - ${tutoriais.length} tutoriais
--
-- Importacao via CLI:
--   mysql -u root -p < database_snes_completo.sql
-- ============================================================================

${schemaSql}

-- ============================================================================
-- CARGA DE DADOS POR CATEGORIA
-- ============================================================================

${stripUse(tiposJogosSql)}

${stripUse(poderesSql)}

${stripUse(macetesSql)}

${stripUse(detonadosSql)}

${stripUse(tutoriaisSql)}

-- ============================================================================
-- VIEWS E STORED PROCEDURES
-- ============================================================================

${stripUse(viewsSql)}
`;

fs.writeFileSync(path.join(WORKSPACE, 'database_snes_completo.sql'), masterSql, 'utf8');

console.log(
  JSON.stringify(
    {
      total_jogos: fullCatalog.length,
      jogos_com_guias_individuais: gameFileIdx,
      arquivos_alfabeticos: byLetter.size,
      poderes_comandos: poderesComandos.length,
      macetes_tela: macetesTela.length,
      detonados: detonados.length,
      tutoriais: tutoriais.length,
      total_conteudos: poderesComandos.length + macetesTela.length + detonados.length + tutoriais.length,
    },
    null,
    2
  )
);
