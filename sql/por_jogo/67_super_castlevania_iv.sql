-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Super Castlevania IV
-- ID no Catalogo: 1442 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: ação
-- Ano: 1991 | Desenvolvedora: Konami
-- Arquivo: sql/por_jogo/67_super_castlevania_iv.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1442, 'super-castlevania-iv', 'Super Castlevania IV', 'Akumajō Dracula (JP)', 'ação', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1991, '1991-10-31', '1991-12', '1992-08-27', 'Konami', 'Konami', 1, 'Reimaginacao 16-bit de Castlevania no SNES com chicote controlavel em 8 direcoes, efeitos Mode 7 giratorios, trilha atmosferica lendaria e 11 fases ate o Conde Dracula.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1442, 1, 'Simon Belmont', 'Chicote em 8 Direcoes e Giro Defensivo (Limp Whip)', 'habilidade', 'Y + qualquer direcao no D-Pad | Segurar Y e girar o D-Pad para balancar o chicote frouxo', 'A qualquer momento', 'Ataca em diagonais, para cima e para baixo, alem de bloquear projeteis pequenos girando o chicote!'),
    (1442, 1, 'Simon Belmont', 'Sub-Armas (Boomerang/Cruz, Machado, Agua Benta, Adaga, Relogio)', 'magia_item', 'Pressionar R para usar a sub-arma equipada (consome Coracoes)', 'Possuir sub-arma e Coracoes', 'A Cruz (Boomerang) com multiplicador II ou III e a arma mais forte do jogo contra chefes.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1442, 2, 'Sistema de Passwords em Grade e Second Quest (Hard Mode)', 'Menu Principal -> Password (deixar o nome em branco!)', 'Controle 1', 'Deixe o nome em branco na tela inicial para usar grades padrao de fase; apos zerar uma vez, o jogo inicia automaticamente a Second Quest mais dificil com inimigos extras', 'Permite saltar para fases avancadas ou jogar o modo Hard', 'No SNES, o password utiliza icones (Vazio, Coracao, Machado, Pocao) em uma grade 4x4 vinculada ao nome digitado.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1442, 3, 'Detonado das 11 Fases: Da Entrada do Castelo ate a Sala do Trono de Dracula', 1, 'Estagios 1 a 11 (Slogra, Gaibon, Morte e Dracula)', 'dificil', '1. Nos Estagios 4 e 6 (salas giratorias em Mode 7 e candelabros), aproveite os ganchos com o chicote (segurar Y na argola) para balancar com seguranca.\n2. Fase Final (Stage B / Tesouro): Antes de subir as escadas para os 3 sub-chefes finais (Slogra, Gaibon e Morte), quebre a parede/plataformas invisiveis na sala do tesouro para recuperar vida completa, Cruz e multiplicador III!\n3. Conde Dracula: Na 1ª forma, chicoteie as bolas de fogo para ganhar coracoes e acerte a cabeca dele com a Cruz; na 2ª forma (raios), observe os sinais no chao para se posicionar entre os relampagos e chicoteie para cima.', 'Em Super Castlevania IV, voce pode controlar o salto de Simon no ar e andar agachado (↓ + ←/→), tornando-o muito mais responsivo que os jogos de NES!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1442, 4, 'Tutorial de Chicote Livre (Defensive Spin) e Ganchos', 'iniciante', 'Dominando o Chicote', 'Segurar o botao Y apos estalar o chicote deixa a corrente solta: girar o D-Pad cria um escudo giratorio que destroi projeteis frageis e atinge morcegos e medusas sem precisar acertar o tempo exato!\nUse o botao R dedicado para sub-armas (sem risco de apertar ↑ + ataque por acidente).', 'Y (Chicote 8 direcoes) | Segurar Y + girar D-Pad (Escudo) | R (Sub-arma)');
