-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Pit-Fighter
-- ID no Catalogo: 1113 | Sistema: SNES | Regioes: NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1992 | Desenvolvedora: Tengen / Atari Games
-- Arquivo: sql/por_jogo/49_pit_fighter.sql
-- Conteudos: 4 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1113, 'pit-fighter', 'Pit-Fighter', NULL, 'luta', 'SNES', 'NA, PAL', 'Oficial Retail', 1992, NULL, '1992-03', '1992', 'Tengen / Atari Games', 'THQ', 2, 'Port de SNES do classico arcade digitalizado de lutas clandestinas em arenas cercadas por publico hostil, com 3 lutadores jogaveis (Buzz, Ty e Kato), armas no chao e pilulas de poder.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1113, 1, 'Buzz (O Lutador de Luta Livre)', 'Piledriver, Body Slam e Super Grab', 'golpe_especial', 'Super Grab / Arremesso: perto →, ↑ + A -> A novamente | Especial (Piledriver / Esmagamento): Soco + Chute juntos | Soco pesado de altissimo dano', 'Maior forca fisica e resistencia', 'Ex-lutador profissional focado em agarroes devastadores e resistencia elevada.'),
    (1113, 1, 'Ty (O Campeao de Kickboxing)', 'Spinning Roundhouse Kick e Super Grab', 'golpe_especial', 'Especial (Chute Giratorio Duplo): Soco + Chute juntos | Super Grab: perto →, ↑ + A -> A | Voadora longa', 'Mais equilibrado do trio', 'Excelente alcance de chutes mantendo inimigos e armas a distancia segura.'),
    (1113, 1, 'Kato (O Mestre de Artes Marciais)', 'Rapid Punch Flurry, Backflip Kick e Super Grab', 'golpe_especial', 'Especial (Rajada Rapida / Chute Acrobatico): Soco + Chute juntos | Super Grab: perto →, ↑ + A -> A | Maior velocidade de ataque', 'Mais rapido do trio', 'Aplica sequencias rapidissimas de socos e chutes para interromper inimigos lentos.'),
    (1113, 1, 'Oponentes e Chefes da Arena (Executioner, Southside Jim, Chainman Eddie, Masked Warrior)', 'Uso de Armas e Power Pills contra Chefes', 'habilidade', 'Pegar facas, caixas, barris e banquinhos no chao + coletar a Power Pill brilhante para ficar temporariamente invencivel e super forte', 'Lutas 1v1, 1v2 e Grudge Matches', 'Evite as bordas da arena (a plateia empurra e ataca!) e use Power Pills nas lutas contra o Masked Warrior.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1113, 2, 'Codigos Game Genie (Energia Infinita e Super Poderes)', 'SNES / Emulador', 'Controle 1', '7E11-24A0 (Energia infinita) | 0194-EE03 ou D7B3-D769 (Comecar com 3 Super Poderes)', 'Efeitos ativos desde a 1ª luta', 'Ajuda a encarar a dificuldade punitiva do port de SNES.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1113, 3, 'Detonado das Lutas Clandestinas ate o Masked Warrior', 1, 'Eliminatorias -> Grudge Match -> Masked Warrior', 'dificil', '1. Escolha Ty (mais equilibrado com bom chute) ou Buzz (mais forte em agarroes). Pegue imediatamente armas jogadas na arena (facas, caixas, banquinhos) e a pilula Power Pill sempre que aparecer!\n2. Nunca deixe ser empurrado contra a plateia nas bordas, pois os espectadores empurram voce de volta ou atacam.\n3. Contra o Masked Warrior, mantenha movimento constante no eixo vertical para evitar seus ataques frontais e abuse do arremesso (→, ↑ + A).', 'Em 2 jogadores cooperativo, cuidado: nas lutas "Grudge Match" os dois jogadores precisam se enfrentar entre si por bonus!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1113, 4, 'Tutorial de Itens da Arena, Power Pills e Sobrevivencia', 'iniciante', 'Combate Clandestino', 'Pit-Fighter acontece em arena com profundidade livre (eixo X e Y). Usar objetos do chao e pegar a Power Pill (que deixa seu lutador invencivel e super forte por alguns segundos) e fundamental para sobreviver as lutas 1 contra 2.', '→, ↑ + A (Super Grab) | Soco + Chute (Especial) | Pegar armas e Power Pills no chao');
