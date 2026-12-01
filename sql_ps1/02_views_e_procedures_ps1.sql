-- ============================================================================
-- BASE DE DADOS MYSQL: VIEWS E STORED PROCEDURES — PLAYSTATION 1 (PS1)
-- Arquivo: sql_ps1/02_views_e_procedures_ps1.sql
-- ============================================================================

USE snes_retrogames;

CREATE OR REPLACE VIEW vw_catalogo_jogos_ps1 AS
SELECT
    j.id AS jogo_id,
    j.slug,
    j.titulo,
    j.titulo_alternativo,
    j.tipo_jogo,
    j.sistema,
    j.regioes,
    j.tipo_lancamento,
    j.ano_lancamento,
    j.lancamento_jp,
    j.lancamento_na,
    j.lancamento_pal,
    j.desenvolvedora,
    j.publicadora,
    j.jogadores_max,
    (SELECT COUNT(*) FROM poderes_comandos_ps1 pc WHERE pc.jogo_id = j.id) AS total_poderes_comandos,
    (SELECT COUNT(*) FROM macetes_tela_ps1 mt WHERE mt.jogo_id = j.id) AS total_macetes_tela,
    (SELECT COUNT(*) FROM detonados_ps1 d WHERE d.jogo_id = j.id) AS total_detonados,
    (SELECT COUNT(*) FROM tutoriais_ps1 t WHERE t.jogo_id = j.id) AS total_tutoriais
FROM jogos_ps1 j
ORDER BY j.titulo;

CREATE OR REPLACE VIEW vw_resumo_biblioteca_ps1 AS
SELECT
    sistema,
    tipo_lancamento,
    COALESCE(tipo_jogo, 'NULL (sem categoria)') AS tipo_jogo_label,
    COUNT(*) AS total_jogos
FROM jogos_ps1
GROUP BY sistema, tipo_lancamento, tipo_jogo
ORDER BY sistema, tipo_lancamento, total_jogos DESC;

CREATE OR REPLACE VIEW vw_categoria_poderes_comandos_ps1 AS
SELECT
    cd.slug AS categoria_slug,
    cd.nome AS categoria_nome,
    j.slug AS jogo_slug,
    j.titulo AS jogo_titulo,
    j.tipo_jogo,
    j.sistema,
    pc.id AS registro_id,
    pc.personagem_ou_item,
    pc.nome_poder,
    pc.subtipo,
    pc.comando_botoes,
    pc.condicao_uso,
    pc.efeito_descricao
FROM poderes_comandos_ps1 pc
INNER JOIN jogos_ps1 j ON j.id = pc.jogo_id
INNER JOIN categorias_dado cd ON cd.id = pc.categoria_dado_id
ORDER BY j.titulo, pc.personagem_ou_item, pc.nome_poder;

CREATE OR REPLACE VIEW vw_categoria_macetes_tela_ps1 AS
SELECT
    cd.slug AS categoria_slug,
    cd.nome AS categoria_nome,
    j.slug AS jogo_slug,
    j.titulo AS jogo_titulo,
    j.tipo_jogo,
    j.sistema,
    mt.id AS registro_id,
    mt.nome_macete,
    mt.tela_aplicacao,
    mt.controle_usado,
    mt.codigo_ou_sequencia,
    mt.confirmacao_esperada,
    mt.efeito_descricao
FROM macetes_tela_ps1 mt
INNER JOIN jogos_ps1 j ON j.id = mt.jogo_id
INNER JOIN categorias_dado cd ON cd.id = mt.categoria_dado_id
ORDER BY j.titulo, mt.nome_macete;

CREATE OR REPLACE VIEW vw_categoria_detonados_ps1 AS
SELECT
    cd.slug AS categoria_slug,
    cd.nome AS categoria_nome,
    j.slug AS jogo_slug,
    j.titulo AS jogo_titulo,
    j.tipo_jogo,
    j.sistema,
    d.id AS registro_id,
    d.ordem_secao,
    d.parte_ou_mundo,
    d.titulo AS titulo_detonado,
    d.dificuldade,
    d.conteudo_passo_a_passo,
    d.dicas_chefes_ou_segredos
FROM detonados_ps1 d
INNER JOIN jogos_ps1 j ON j.id = d.jogo_id
INNER JOIN categorias_dado cd ON cd.id = d.categoria_dado_id
ORDER BY j.titulo, d.ordem_secao;

CREATE OR REPLACE VIEW vw_categoria_tutoriais_ps1 AS
SELECT
    cd.slug AS categoria_slug,
    cd.nome AS categoria_nome,
    j.slug AS jogo_slug,
    j.titulo AS jogo_titulo,
    j.tipo_jogo,
    j.sistema,
    t.id AS registro_id,
    t.nivel,
    t.topico,
    t.titulo AS titulo_tutorial,
    t.comandos_relacionados,
    t.conteudo_tutorial
FROM tutoriais_ps1 t
INNER JOIN jogos_ps1 j ON j.id = t.jogo_id
INNER JOIN categorias_dado cd ON cd.id = t.categoria_dado_id
ORDER BY j.titulo, t.nivel, t.titulo;

CREATE OR REPLACE VIEW vw_conteudos_unificados_ps1 AS
SELECT
    cd.slug AS categoria_slug,
    cd.nome AS categoria_nome,
    j.slug AS jogo_slug,
    j.titulo AS jogo_titulo,
    j.tipo_jogo,
    CONCAT(pc.personagem_ou_item, ' - ', pc.nome_poder) AS titulo_conteudo,
    pc.comando_botoes AS comando_ou_codigo,
    pc.efeito_descricao AS descricao_completa
FROM poderes_comandos_ps1 pc
INNER JOIN jogos_ps1 j ON j.id = pc.jogo_id
INNER JOIN categorias_dado cd ON cd.id = pc.categoria_dado_id

UNION ALL

SELECT
    cd.slug AS categoria_slug,
    cd.nome AS categoria_nome,
    j.slug AS jogo_slug,
    j.titulo AS jogo_titulo,
    j.tipo_jogo,
    mt.nome_macete AS titulo_conteudo,
    mt.codigo_ou_sequencia AS comando_ou_codigo,
    CONCAT('[', mt.tela_aplicacao, ' | ', mt.controle_usado, '] ', mt.efeito_descricao) AS descricao_completa
FROM macetes_tela_ps1 mt
INNER JOIN jogos_ps1 j ON j.id = mt.jogo_id
INNER JOIN categorias_dado cd ON cd.id = mt.categoria_dado_id

UNION ALL

SELECT
    cd.slug AS categoria_slug,
    cd.nome AS categoria_nome,
    j.slug AS jogo_slug,
    j.titulo AS jogo_titulo,
    j.tipo_jogo,
    d.titulo AS titulo_conteudo,
    d.parte_ou_mundo AS comando_ou_codigo,
    d.conteudo_passo_a_passo AS descricao_completa
FROM detonados_ps1 d
INNER JOIN jogos_ps1 j ON j.id = d.jogo_id
INNER JOIN categorias_dado cd ON cd.id = d.categoria_dado_id

UNION ALL

SELECT
    cd.slug AS categoria_slug,
    cd.nome AS categoria_nome,
    j.slug AS jogo_slug,
    j.titulo AS jogo_titulo,
    j.tipo_jogo,
    t.titulo AS titulo_conteudo,
    COALESCE(t.comandos_relacionados, t.topico) AS comando_ou_codigo,
    t.conteudo_tutorial AS descricao_completa
FROM tutoriais_ps1 t
INNER JOIN jogos_ps1 j ON j.id = t.jogo_id
INNER JOIN categorias_dado cd ON cd.id = t.categoria_dado_id;

DELIMITER $$

DROP PROCEDURE IF EXISTS sp_listar_por_jogo_ps1 $$
CREATE PROCEDURE sp_listar_por_jogo_ps1(IN p_jogo_slug VARCHAR(80))
BEGIN
    SELECT id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, desenvolvedora, publicadora, jogadores_max, descricao
    FROM jogos_ps1
    WHERE slug = p_jogo_slug;

    SELECT personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao
    FROM vw_categoria_poderes_comandos_ps1
    WHERE jogo_slug = p_jogo_slug;

    SELECT nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao
    FROM vw_categoria_macetes_tela_ps1
    WHERE jogo_slug = p_jogo_slug;

    SELECT ordem_secao, parte_ou_mundo, titulo_detonado, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos
    FROM vw_categoria_detonados_ps1
    WHERE jogo_slug = p_jogo_slug;

    SELECT nivel, topico, titulo_tutorial, comandos_relacionados, conteudo_tutorial
    FROM vw_categoria_tutoriais_ps1
    WHERE jogo_slug = p_jogo_slug;
END $$

DROP PROCEDURE IF EXISTS sp_listar_por_categoria_ps1 $$
CREATE PROCEDURE sp_listar_por_categoria_ps1(IN p_categoria_slug VARCHAR(50))
BEGIN
    IF p_categoria_slug = 'poderes_comandos' THEN
        SELECT * FROM vw_categoria_poderes_comandos_ps1;
    ELSEIF p_categoria_slug = 'macetes_tela' THEN
        SELECT * FROM vw_categoria_macetes_tela_ps1;
    ELSEIF p_categoria_slug = 'detonados' THEN
        SELECT * FROM vw_categoria_detonados_ps1;
    ELSEIF p_categoria_slug = 'tutoriais' THEN
        SELECT * FROM vw_categoria_tutoriais_ps1;
    ELSE
        SELECT * FROM vw_conteudos_unificados_ps1 ORDER BY categoria_slug, jogo_titulo;
    END IF;
END $$

DROP PROCEDURE IF EXISTS sp_listar_por_tipo_jogo_ps1 $$
CREATE PROCEDURE sp_listar_por_tipo_jogo_ps1(IN p_tipo_jogo VARCHAR(60))
BEGIN
    IF p_tipo_jogo IS NULL THEN
        SELECT * FROM vw_catalogo_jogos_ps1 WHERE tipo_jogo IS NULL;
    ELSE
        SELECT * FROM vw_catalogo_jogos_ps1 WHERE tipo_jogo = p_tipo_jogo;
    END IF;
END $$

DELIMITER ;
