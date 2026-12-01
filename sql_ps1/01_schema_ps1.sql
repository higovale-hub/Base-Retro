-- ============================================================================
-- BASE DE DADOS MYSQL: PLAYSTATION 1 (PS1 / PSX)
-- Arquivo: sql_ps1/01_schema_ps1.sql
-- Descricao: Criacao das tabelas do PlayStation 1 nos mesmos moldes do SNES,
--            separadas por categoria de dado e por jogo, com tipo_jogo
--            permitindo NULL. Pode ser importado junto ao banco do SNES sem
--            sobrescrever as tabelas existentes.
-- Compatibilidade: MySQL 8.0+ (InnoDB / utf8mb4)
-- ============================================================================

CREATE DATABASE IF NOT EXISTS snes_retrogames
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE snes_retrogames;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS tutoriais_ps1;
DROP TABLE IF EXISTS detonados_ps1;
DROP TABLE IF EXISTS macetes_tela_ps1;
DROP TABLE IF EXISTS poderes_comandos_ps1;
DROP TABLE IF EXISTS jogos_ps1;

SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================================
-- 1. TABELAS DE DOMINIO COMPARTILHADAS (TIPOS DE JOGO E CATEGORIAS DE DADO)
--    Usa IF NOT EXISTS para coexistir perfeitamente com a base do SNES.
-- ============================================================================
CREATE TABLE IF NOT EXISTS tipos_jogo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(60) NOT NULL UNIQUE,
    descricao VARCHAR(255) NOT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS categorias_dado (
    id INT AUTO_INCREMENT PRIMARY KEY,
    slug VARCHAR(50) NOT NULL UNIQUE,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255) NOT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- 2. TABELA DE JOGOS — PLAYSTATION 1 (PS1 / PSX / PSone)
--    Mesma estrutura de colunas da tabela jogos do SNES.
--    tipo_jogo: VARCHAR(60) NULL -> recebe NULL quando o jogo nao possui
--               categoria/genero definido.
-- ============================================================================
CREATE TABLE jogos_ps1 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    slug VARCHAR(80) NOT NULL UNIQUE,
    titulo VARCHAR(150) NOT NULL,
    titulo_alternativo VARCHAR(255) NULL DEFAULT NULL,
    tipo_jogo VARCHAR(60) NULL DEFAULT NULL,
    sistema VARCHAR(60) NOT NULL DEFAULT 'PlayStation 1',
    regioes VARCHAR(40) NULL DEFAULT NULL,
    tipo_lancamento VARCHAR(60) NOT NULL DEFAULT 'Oficial Retail',
    ano_lancamento SMALLINT UNSIGNED NULL DEFAULT NULL,
    lancamento_jp VARCHAR(30) NULL DEFAULT NULL,
    lancamento_na VARCHAR(30) NULL DEFAULT NULL,
    lancamento_pal VARCHAR(30) NULL DEFAULT NULL,
    desenvolvedora VARCHAR(100) NOT NULL,
    publicadora VARCHAR(100) NOT NULL,
    jogadores_max TINYINT UNSIGNED NOT NULL DEFAULT 1,
    descricao TEXT NOT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_jogos_ps1_tipo_jogo
        FOREIGN KEY (tipo_jogo) REFERENCES tipos_jogo(nome)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    INDEX idx_jogos_ps1_tipo_jogo (tipo_jogo),
    INDEX idx_jogos_ps1_sistema (sistema),
    INDEX idx_jogos_ps1_tipo_lancamento (tipo_lancamento),
    INDEX idx_jogos_ps1_ano (ano_lancamento),
    FULLTEXT INDEX ft_jogos_ps1_busca (titulo, titulo_alternativo, desenvolvedora, publicadora)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- 3. CATEGORIA: PODERES E COMANDOS DE JOGOS (PLAYSTATION 1)
-- ============================================================================
CREATE TABLE poderes_comandos_ps1 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    jogo_id INT NOT NULL,
    categoria_dado_id INT NOT NULL DEFAULT 1,
    personagem_ou_item VARCHAR(120) NOT NULL,
    nome_poder VARCHAR(150) NOT NULL,
    subtipo ENUM(
        'golpe_especial',
        'fatality',
        'habilidade',
        'tecnica_secreta',
        'combo_tecnica',
        'magia_item'
    ) NOT NULL,
    comando_botoes TEXT NOT NULL,
    condicao_uso VARCHAR(255) NULL DEFAULT NULL,
    efeito_descricao TEXT NOT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_poderes_ps1_jogo
        FOREIGN KEY (jogo_id) REFERENCES jogos_ps1(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_poderes_ps1_categoria
        FOREIGN KEY (categoria_dado_id) REFERENCES categorias_dado(id),
    INDEX idx_poderes_ps1_jogo (jogo_id),
    INDEX idx_poderes_ps1_subtipo (subtipo),
    FULLTEXT INDEX ft_poderes_ps1_busca (personagem_ou_item, nome_poder, comando_botoes, efeito_descricao)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- 4. CATEGORIA: MACETES DE TELA, CODIGOS E SENHAS (PLAYSTATION 1)
-- ============================================================================
CREATE TABLE macetes_tela_ps1 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    jogo_id INT NOT NULL,
    categoria_dado_id INT NOT NULL DEFAULT 2,
    nome_macete VARCHAR(150) NOT NULL,
    tela_aplicacao VARCHAR(150) NOT NULL,
    controle_usado VARCHAR(60) NOT NULL DEFAULT 'Controle 1',
    codigo_ou_sequencia TEXT NOT NULL,
    confirmacao_esperada VARCHAR(255) NULL DEFAULT NULL,
    efeito_descricao TEXT NOT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_macetes_ps1_jogo
        FOREIGN KEY (jogo_id) REFERENCES jogos_ps1(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_macetes_ps1_categoria
        FOREIGN KEY (categoria_dado_id) REFERENCES categorias_dado(id),
    INDEX idx_macetes_ps1_jogo (jogo_id),
    INDEX idx_macetes_ps1_tela (tela_aplicacao),
    FULLTEXT INDEX ft_macetes_ps1_busca (nome_macete, tela_aplicacao, codigo_ou_sequencia, efeito_descricao)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- 5. CATEGORIA: DETONADOS / WALKTHROUGHS (PLAYSTATION 1)
-- ============================================================================
CREATE TABLE detonados_ps1 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    jogo_id INT NOT NULL,
    categoria_dado_id INT NOT NULL DEFAULT 3,
    titulo VARCHAR(180) NOT NULL,
    ordem_secao SMALLINT UNSIGNED NOT NULL DEFAULT 1,
    parte_ou_mundo VARCHAR(120) NOT NULL,
    dificuldade ENUM('facil', 'medio', 'dificil', 'especial') NOT NULL DEFAULT 'medio',
    conteudo_passo_a_passo TEXT NOT NULL,
    dicas_chefes_ou_segredos TEXT NULL DEFAULT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_detonados_ps1_jogo
        FOREIGN KEY (jogo_id) REFERENCES jogos_ps1(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_detonados_ps1_categoria
        FOREIGN KEY (categoria_dado_id) REFERENCES categorias_dado(id),
    INDEX idx_detonados_ps1_jogo_ordem (jogo_id, ordem_secao),
    FULLTEXT INDEX ft_detonados_ps1_busca (titulo, parte_ou_mundo, conteudo_passo_a_passo, dicas_chefes_ou_segredos)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- 6. CATEGORIA: TUTORIAIS E MECANICAS DE JOGO (PLAYSTATION 1)
-- ============================================================================
CREATE TABLE tutoriais_ps1 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    jogo_id INT NOT NULL,
    categoria_dado_id INT NOT NULL DEFAULT 4,
    titulo VARCHAR(180) NOT NULL,
    nivel ENUM('iniciante', 'intermediario', 'avancado') NOT NULL DEFAULT 'iniciante',
    topico VARCHAR(120) NOT NULL,
    conteudo_tutorial TEXT NOT NULL,
    comandos_relacionados VARCHAR(255) NULL DEFAULT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_tutoriais_ps1_jogo
        FOREIGN KEY (jogo_id) REFERENCES jogos_ps1(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_tutoriais_ps1_categoria
        FOREIGN KEY (categoria_dado_id) REFERENCES categorias_dado(id),
    INDEX idx_tutoriais_ps1_jogo_nivel (jogo_id, nivel),
    FULLTEXT INDEX ft_tutoriais_ps1_busca (titulo, topico, conteudo_tutorial, comandos_relacionados)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
