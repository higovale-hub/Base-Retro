-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Super Bomberman 2
-- ID no Catalogo: 1428 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: ação
-- Ano: 1994 | Desenvolvedora: Produce!
-- Arquivo: sql/por_jogo/66_super_bomberman_2.sql
-- Conteudos: 1 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1428, 'super-bomberman-2', 'Super Bomberman 2', NULL, 'ação', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1994, '1994-04-28', '1994-09', '1994-11', 'Produce!', 'Hudson Soft', 4, 'Classico explosivo da Hudson Soft no SNES com campanha contra os 5 Dastardly Bombers (Magnet, Golem, Pretty, Brain e Plasma Bomber), Battle Mode para 4 jogadores e passwords de poder maximo.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1428, 1, 'Bomberman', 'Chutar Bombas, Luva de Arremesso e Detonador Remoto', 'habilidade', 'A (Colocar bomba) | B (Detonar bomba com Controle Remoto ou parar bomba chutada!) | A novamente sobre bomba (Arremessar com Luva)', 'Apos coletar os power-ups nas caixas', 'Permite lancar bombas por cima de muros, chutar bombas contra chefes e controlar o momento exato da explosao!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1428, 2, 'Passwords de Mundos com Poder Maximo (Full Power-Ups!)', 'Menu Principal -> Password', 'Controle 1', 'Mundo 1-1 (Full Power): 1111 | Mundo 2-1 (Full Power): 5462 (normal: 4361) | Mundo 3-1 (Full Power): 6763 (normal: 3903) | Mundo 4-1 (Full Power): 8784 (normal: 9564) | Mundo 5-1 (Full Power): 6925 (normal: 7735)', 'Inicia o mundo escolhido com fogo maximo, bombas maximas e detonador!', 'Os codigos de 4 digitos facilitam muito zerar os 5 mundos da campanha.'),
    (1428, 2, 'Modo Sudden Death no Battle Mode e Cores Alternativas', 'Tela de Password / Selecao de Personagem', 'Controle 1', 'Password: 5656 (Ativa Sudden Death no Battle Mode) | Pressionar Select na selecao de personagem (Muda cor)', 'Modificador ativo no Battle Mode', 'Deixa as partidas multiplayer de 4 jogadores ainda mais caoticas!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1428, 3, 'Detonado dos 5 Mundos contra os Five Dastardly Bombers', 1, 'Magnet, Golem, Pretty, Brain e Plasma Bomber -> G. Gung', 'medio', '1. Em cada fase voce precisa destruir todas as maquinas geradoras de luz vermelha para abrir a porta de saida (nao basta apenas matar inimigos!).\n2. Cada chefe possui duas formas: primeiro o Bomber rival (em arena de duelo) e em seguida sua maquina gigante.\n3. Contra Plasma Bomber (Mundo 5), mantenha distancia das explosoes eletricas em cruz e use a Luva ou Chute de Bombas para acertar a maquina sem ficar encurralado.', 'Use o password 1111 se quiser jogar a campanha desde a 1ª fase ja equipado com poder maximo!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1428, 4, 'Tutorial de Armadilhas e Sobrevivencia no Battle Mode (4 Jogadores)', 'iniciante', 'Taticas Bomberman', 'No Battle Mode, nunca corra cegamente atras de caveiras (Skulls) — elas aplicam maldicoes (como soltar bombas sem parar ou inverter controles), mas voce pode passar a maldicao para outro jogador encostando nele! Quando o tempo ficar abaixo de 1 minuto, fique perto do centro para nao ser esmagado pelos blocos que fecham a arena.', 'A (Bomba) | B (Detonar/Parar bomba chutada) | Password 5656 (Sudden Death)');
