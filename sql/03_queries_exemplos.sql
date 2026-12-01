-- ============================================================================
-- CONSULTAS DE EXEMPLO - BASE DE DADOS SNES (MYSQL)
-- Arquivo: sql/03_queries_exemplos.sql
-- ============================================================================

USE snes_retrogames;

-- 1. Listar todos os jogos com seu tipo (mostrando NULL quando nao houver categoria)
SELECT
    titulo,
    tipo_jogo,
    ano_lancamento,
    desenvolvedora,
    total_poderes_comandos,
    total_macetes_tela,
    total_detonados,
    total_tutoriais
FROM vw_catalogo_jogos
ORDER BY tipo_jogo IS NULL, tipo_jogo, titulo;

-- 2. Listar apenas jogos de um tipo especifico (ex: "luta" ou "corrida")
SELECT titulo, tipo_jogo, ano_lancamento
FROM jogos
WHERE tipo_jogo = 'luta'
ORDER BY titulo;

SELECT titulo, tipo_jogo, ano_lancamento
FROM jogos
WHERE tipo_jogo = 'corrida'
ORDER BY titulo;

-- 3. Listar jogos SEM categoria/tipo definido (tipo_jogo IS NULL)
SELECT id, titulo, tipo_jogo, descricao
FROM jogos
WHERE tipo_jogo IS NULL;

-- 4. Consultar separadamente por CATEGORIA DE DADO
SELECT * FROM vw_categoria_poderes_comandos WHERE jogo_slug = 'street-fighter-ii-turbo';
SELECT * FROM vw_categoria_macetes_tela WHERE jogo_slug = 'mortal-kombat-ii';
SELECT * FROM vw_categoria_detonados WHERE jogo_slug = 'mega-man-x';
SELECT * FROM vw_categoria_tutoriais WHERE jogo_slug = 'super-metroid';

-- 5. Consultar todos os dados de um jogo especifico usando Stored Procedure
CALL sp_listar_por_jogo('mega-man-x');
CALL sp_listar_por_jogo('top-gear');
CALL sp_listar_por_jogo('mario-paint');

-- 6. Consultar por categoria usando Stored Procedure
CALL sp_listar_por_categoria('macetes_tela');
CALL sp_listar_por_categoria('poderes_comandos');

-- 7. Consultar por tipo de jogo usando Stored Procedure (aceita NULL!)
CALL sp_listar_por_tipo_jogo('corrida');
CALL sp_listar_por_tipo_jogo(NULL);

-- 8. Quantidade de conteudos por tipo de jogo (agrupando NULL como 'Sem categoria')
SELECT
    COALESCE(j.tipo_jogo, 'NULL (sem categoria)') AS tipo_jogo,
    COUNT(DISTINCT j.id) AS total_jogos,
    COUNT(u.titulo_conteudo) AS total_conteudos
FROM jogos j
LEFT JOIN vw_conteudos_unificados u ON u.jogo_slug = j.slug
GROUP BY j.tipo_jogo
ORDER BY total_conteudos DESC;

-- 9. Busca por palavra-chave (FULLTEXT) em poderes ou macetes de tela
SELECT j.titulo, pc.personagem_ou_item, pc.nome_poder, pc.comando_botoes
FROM poderes_comandos pc
INNER JOIN jogos j ON j.id = pc.jogo_id
WHERE MATCH(pc.personagem_ou_item, pc.nome_poder, pc.comando_botoes, pc.efeito_descricao)
      AGAINST('Hadouken Fatality' IN NATURAL LANGUAGE MODE);

SELECT j.titulo, mt.nome_macete, mt.tela_aplicacao, mt.codigo_ou_sequencia
FROM macetes_tela mt
INNER JOIN jogos j ON j.id = mt.jogo_id
WHERE MATCH(mt.nome_macete, mt.tela_aplicacao, mt.codigo_ou_sequencia, mt.efeito_descricao)
      AGAINST('Konami BARRAL Eyedol' IN NATURAL LANGUAGE MODE);
