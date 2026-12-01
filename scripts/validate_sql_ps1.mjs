import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { DatabaseSync } from 'node:sqlite';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const WORKSPACE = path.resolve(__dirname, '..');
const CAT_DIR = path.join(WORKSPACE, 'sql_ps1', 'por_categoria');
const GAME_DIR = path.join(WORKSPACE, 'sql_ps1', 'por_jogo');
const ALPHA_DIR = path.join(WORKSPACE, 'sql_ps1', 'catalogo_por_letra');

const sqliteSchema = `
PRAGMA foreign_keys = ON;
CREATE TABLE tipos_jogo (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL UNIQUE,
    descricao TEXT NOT NULL
);
CREATE TABLE categorias_dado (
    id INTEGER PRIMARY KEY,
    slug TEXT NOT NULL UNIQUE,
    nome TEXT NOT NULL,
    descricao TEXT NOT NULL
);
CREATE TABLE jogos_ps1 (
    id INTEGER PRIMARY KEY,
    slug TEXT NOT NULL UNIQUE,
    titulo TEXT NOT NULL,
    titulo_alternativo TEXT NULL,
    tipo_jogo TEXT NULL REFERENCES tipos_jogo(nome) ON UPDATE CASCADE ON DELETE SET NULL,
    sistema TEXT NOT NULL,
    regioes TEXT NULL,
    tipo_lancamento TEXT NOT NULL,
    ano_lancamento INTEGER NULL,
    lancamento_jp TEXT NULL,
    lancamento_na TEXT NULL,
    lancamento_pal TEXT NULL,
    desenvolvedora TEXT NOT NULL,
    publicadora TEXT NOT NULL,
    jogadores_max INTEGER NOT NULL DEFAULT 1,
    descricao TEXT NOT NULL
);
CREATE TABLE poderes_comandos_ps1 (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    jogo_id INTEGER NOT NULL REFERENCES jogos_ps1(id) ON DELETE CASCADE,
    categoria_dado_id INTEGER NOT NULL REFERENCES categorias_dado(id),
    personagem_ou_item TEXT NOT NULL,
    nome_poder TEXT NOT NULL,
    subtipo TEXT NOT NULL CHECK(subtipo IN ('golpe_especial','fatality','habilidade','tecnica_secreta','combo_tecnica','magia_item')),
    comando_botoes TEXT NOT NULL,
    condicao_uso TEXT NULL,
    efeito_descricao TEXT NOT NULL
);
CREATE TABLE macetes_tela_ps1 (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    jogo_id INTEGER NOT NULL REFERENCES jogos_ps1(id) ON DELETE CASCADE,
    categoria_dado_id INTEGER NOT NULL REFERENCES categorias_dado(id),
    nome_macete TEXT NOT NULL,
    tela_aplicacao TEXT NOT NULL,
    controle_usado TEXT NOT NULL,
    codigo_ou_sequencia TEXT NOT NULL,
    confirmacao_esperada TEXT NULL,
    efeito_descricao TEXT NOT NULL
);
CREATE TABLE detonados_ps1 (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    jogo_id INTEGER NOT NULL REFERENCES jogos_ps1(id) ON DELETE CASCADE,
    categoria_dado_id INTEGER NOT NULL REFERENCES categorias_dado(id),
    titulo TEXT NOT NULL,
    ordem_secao INTEGER NOT NULL,
    parte_ou_mundo TEXT NOT NULL,
    dificuldade TEXT NOT NULL CHECK(dificuldade IN ('facil','medio','dificil','especial')),
    conteudo_passo_a_passo TEXT NOT NULL,
    dicas_chefes_ou_segredos TEXT NULL
);
CREATE TABLE tutoriais_ps1 (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    jogo_id INTEGER NOT NULL REFERENCES jogos_ps1(id) ON DELETE CASCADE,
    categoria_dado_id INTEGER NOT NULL REFERENCES categorias_dado(id),
    titulo TEXT NOT NULL,
    nivel TEXT NOT NULL CHECK(nivel IN ('iniciante','intermediario','avancado')),
    topico TEXT NOT NULL,
    conteudo_tutorial TEXT NOT NULL,
    comandos_relacionados TEXT NULL
);
`;

function toSqliteCompat(sql) {
  return sql
    .replace(/^USE\s+snes_retrogames;\s*$/gim, '')
    .replace(/INSERT\s+IGNORE\s+INTO/gi, 'INSERT OR IGNORE INTO')
    .replace(/\\n/g, '\n');
}

// 1. Validate sql_ps1/por_categoria/*.sql
const dbCat = new DatabaseSync(':memory:');
dbCat.exec(sqliteSchema);
for (const file of fs.readdirSync(CAT_DIR).sort()) {
  const content = fs.readFileSync(path.join(CAT_DIR, file), 'utf8');
  dbCat.exec(toSqliteCompat(content));
}

const catCounts = {
  tipos_jogo: dbCat.prepare('SELECT COUNT(*) AS c FROM tipos_jogo').get().c,
  categorias_dado: dbCat.prepare('SELECT COUNT(*) AS c FROM categorias_dado').get().c,
  jogos_ps1: dbCat.prepare('SELECT COUNT(*) AS c FROM jogos_ps1').get().c,
  jogos_luta_ps1: dbCat.prepare("SELECT COUNT(*) AS c FROM jogos_ps1 WHERE tipo_jogo = 'luta'").get().c,
  jogos_tipo_null_ps1: dbCat.prepare('SELECT COUNT(*) AS c FROM jogos_ps1 WHERE tipo_jogo IS NULL').get().c,
  poderes_comandos_ps1: dbCat.prepare('SELECT COUNT(*) AS c FROM poderes_comandos_ps1').get().c,
  macetes_tela_ps1: dbCat.prepare('SELECT COUNT(*) AS c FROM macetes_tela_ps1').get().c,
  detonados_ps1: dbCat.prepare('SELECT COUNT(*) AS c FROM detonados_ps1').get().c,
  tutoriais_ps1: dbCat.prepare('SELECT COUNT(*) AS c FROM tutoriais_ps1').get().c,
};

// 2. Validate sql_ps1/catalogo_por_letra/*.sql + sql_ps1/por_jogo/*.sql
const dbAlpha = new DatabaseSync(':memory:');
dbAlpha.exec(sqliteSchema);
const baseSql = fs.readFileSync(path.join(CAT_DIR, '00_tipos_e_jogos_ps1.sql'), 'utf8');
const onlyLookup = baseSql.split('INSERT INTO jogos_ps1')[0];
dbAlpha.exec(toSqliteCompat(onlyLookup));

const alphaFiles = fs.readdirSync(ALPHA_DIR).filter((f) => f.endsWith('.sql')).sort();
for (const file of alphaFiles) {
  dbAlpha.exec(toSqliteCompat(fs.readFileSync(path.join(ALPHA_DIR, file), 'utf8')));
}
const gameFiles = fs.readdirSync(GAME_DIR).filter((f) => f.endsWith('.sql')).sort();
for (const file of gameFiles) {
  dbAlpha.exec(toSqliteCompat(fs.readFileSync(path.join(GAME_DIR, file), 'utf8')));
}

const modularCounts = {
  alpha_files: alphaFiles.length,
  game_guide_files: gameFiles.length,
  jogos_ps1: dbAlpha.prepare('SELECT COUNT(*) AS c FROM jogos_ps1').get().c,
  poderes_comandos_ps1: dbAlpha.prepare('SELECT COUNT(*) AS c FROM poderes_comandos_ps1').get().c,
  macetes_tela_ps1: dbAlpha.prepare('SELECT COUNT(*) AS c FROM macetes_tela_ps1').get().c,
  detonados_ps1: dbAlpha.prepare('SELECT COUNT(*) AS c FROM detonados_ps1').get().c,
  tutoriais_ps1: dbAlpha.prepare('SELECT COUNT(*) AS c FROM tutoriais_ps1').get().c,
};

for (const k of ['jogos_ps1', 'poderes_comandos_ps1', 'macetes_tela_ps1', 'detonados_ps1', 'tutoriais_ps1']) {
  if (catCounts[k] !== modularCounts[k]) {
    throw new Error(`PS1 Mismatch in ${k}: por_categoria=${catCounts[k]} vs modular=${modularCounts[k]}`);
  }
}

// 3. Validate database_ps1_completo.sql
const master = fs.readFileSync(path.join(WORKSPACE, 'database_ps1_completo.sql'), 'utf8');
for (const marker of [
  'CREATE TABLE jogos_ps1',
  'CREATE TABLE poderes_comandos_ps1',
  'CREATE TABLE macetes_tela_ps1',
  'CREATE TABLE detonados_ps1',
  'CREATE TABLE tutoriais_ps1',
  'CREATE OR REPLACE VIEW vw_catalogo_jogos_ps1',
  'CREATE OR REPLACE VIEW vw_resumo_biblioteca_ps1',
  'CREATE PROCEDURE sp_listar_por_jogo_ps1',
]) {
  if (!master.includes(marker)) {
    throw new Error(`Missing marker in database_ps1_completo.sql: ${marker}`);
  }
}

console.log('PS1 VALIDATION PASSED:', JSON.stringify({ catCounts, modularCounts, masterBytes: Buffer.byteLength(master, 'utf8') }, null, 2));
