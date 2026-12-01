-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Primal Rage
-- ID no Catalogo: 1138 | Sistema: SNES | Regioes: NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1995 | Desenvolvedora: Bitmasters / Atari Games
-- Arquivo: sql/por_jogo/52_primal_rage.sql
-- Conteudos: 8 poderes/comandos | 3 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1138, 'primal-rage', 'Primal Rage', NULL, 'luta', 'SNES', 'NA, PAL', 'Oficial Retail', 1995, NULL, '1995-08-25', '1995-08-25', 'Bitmasters / Atari Games', 'Time Warner Interactive', 2, 'Dinossauros e gorilas gigantes em stop-motion disputando uma Terra pos-apocaliptica, com devoramento de seguidores humanos para recuperar vida e 3 Fatalities por criatura.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1138, 1, 'Blizzard (Gorila do Gelo)', 'Especiais e 3 Fatalities (Brain Basher, To-Da-Moon, Redemption)', 'fatality', 'ESPECIAIS (Segurar Lock +): Mega Punch (←↓→ / ←↑→ / ←→→) | Cold Breath (↓←→) | Ice Geyser (↓↓↑) | Air Throw (Lock no ar) | FATALITIES: Brain Basher (↑→↑) | To-Da-Moon (↓↓↓↑) | Redemption (↓→↑↓)', 'Segurar botoes de trava (Lock) antes do direcional', 'Congela rivais com sopro gelado e envia o inimigo a lua no Fatality To-Da-Moon.'),
    (1138, 1, 'Chaos (Gorila do Caos)', 'Especiais e 3 Fatalities (Golden Shower, Cannonball, Churl)', 'fatality', 'ESPECIAIS (Segurar Lock +): Power Puke (↑←← ou ↑→→) | Battering Ram (→→→) | Ground Shaker (←↑↓) | Grab-N-Throw (→←←) | FATALITIES: Golden Shower (↓↓↑←) | Cannonball (↓→↓↓) | Churl (↑↑↓←)', 'Segurar Lock antes do direcional', 'Famoso pelos ataques nojentos e finalizacoes polemicas dos anos 90.'),
    (1138, 1, 'Diablo (T-Rex do Fogo)', 'Especiais e 3 Fatalities (Incinerator, Big Fireball, Infernal)', 'fatality', 'ESPECIAIS (Segurar Lock +): Fireball (↓←← ou ↓→→) | Torch (↑↓↓) | Hot Foot (←↓→) | Mega Lunge (↓↑→) | Inferno Flash Teleporte (↑↑↑) | FATALITIES: Incinerator (↑←↓↓) | Big Fireball (→→→→) | Infernal (↑↓→↓)', 'Segurar Lock antes do direcional', 'T-Rex infernal com bolas de fogo rapidas, teleporte e incineracao total.'),
    (1138, 1, 'Sauron (T-Rex da Fome)', 'Especiais e 3 Fatalities (Carnage, Grape Crusher, Flesh Eating)', 'fatality', 'ESPECIAIS (Segurar Lock +): Stun Roar (←→→) | Primal Scream (↓↑←) | Earthquake Stomp (↑↓↓) | Cranium Crusher (↓↑↓) | FATALITIES: Carnage (←←↑→) | Grape Crusher (→↑↓←) | Flesh Eating (↓↓↓↑)', 'Segurar Lock antes do direcional', 'Rugido atordoador Stun Roar, pisao sismico e devoracao brutal.'),
    (1138, 1, 'Armadon (Deus da Terra)', 'Especiais e 3 Fatalities (Gut Fling, The Impaler, Meditation)', 'fatality', 'ESPECIAIS (Segurar Lock +): Flying Spikes (←←↑) | Bed-O-Nails (↓↓↑) | Iron Maiden (←↑→) | Gut Gouger (→→←) | Hornication Uppercut (↓→↑) | FATALITIES: Gut Fling (↓↓↓↑) | The Impaler (↓←↑↓) | Meditation (→↓→→)', 'Segurar Lock antes do direcional', 'Couraca coberta de espinhos e ataques terrestres de altissimo impacto.'),
    (1138, 1, 'Talon (Velociraptor)', 'Especiais e 3 Fatalities (Heart Ripper, Shredder, Face Ripper)', 'fatality', 'ESPECIAIS (Segurar Lock +): Frantic Fury (↓→→) | Brain Basher (←↑→) | The Slasher (↓↑→) | Pounce and Flip (→↓↓) | FATALITIES: Heart Ripper (↑↑↑↑) | Shredder (→↓←↑ ou ↓↓↓→) | Face Ripper (↑↓)', 'Segurar Lock antes do direcional', 'Criatura mais veloz do elenco com combos freneticos de garras.'),
    (1138, 1, 'Vertigo (Cobra Venenosa)', 'Especiais e 3 Fatalities (La Vache, Shrink & Eat, Petrify)', 'fatality', 'ESPECIAIS (Segurar Lock +): Venom Spit (↓→→ ou ↓←←) | Voodoo Spell Hipnose (→←←) | Ground Teleport (↓↓↓) | Air Teleport (↓↑↑) | Scorpion Sting (→→↓) | FATALITIES: La Vache / Vaca (←←↓→) | Shrink & Eat (←←↓↑) | Petrify (↑↑→→)', 'Segurar Lock antes do direcional', 'Hipnose, teleporte aereo e o hilario Fatality que transforma o rival em vaca!'),
    (1138, 1, 'Todos os Deuses', 'Comer Humanos (Recuperar Vida)', 'habilidade', 'Executar comando de devorar proximo aos adoradores humanos caminhando na arena', 'Quando seguidores estiverem no solo', 'Devora os humanos no solo para recuperar energia no meio da luta!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1138, 2, 'Menu Oculto de Opcoes', 'Menu Principal', 'Controle 1', '← (3x), → (2x), ← (2x), → (3x), ←, →', 'Menu secreto aparece', 'Abre configuracoes extras ocultas do port de SNES.'),
    (1138, 2, 'Passwords Secretos (Fatalities Faceis, Opcoes e Sem Agarroes)', 'Tela de Password', 'Controle 1', 'THAGROCK (Fatalities faceis) | FERGUS (Opcoes extras / chefes) | KAK (Desativa agarroes)', 'Confirmacao de codigo aceito', 'Permite simplificar drasticamente os Fatalities ou alterar regras do combate.'),
    (1138, 2, 'Paletas de Cores Alternativas', 'Tela de Selecao de Personagem', 'Controle 1 e 2', 'Segurar A + X (ou ↑), A + B (ou ←), ou A + Y (ou →) ao escolher o dinossauro/gorila', 'Cor alternativa aplicada ao personagem', 'Permite escolher entre 4 paletas diferentes para cada criatura.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1138, 3, 'Detonado da Conquista de Urth (Modo Arcade)', 1, '7 Criaturas -> Batalha Final Endurance', 'medio', '1. Diferente da maioria dos jogos de luta, em Primal Rage voce segura os botoes de ataque PRIMEIRO e faz o movimento no D-Pad em seguida para soltar especiais!\n2. Sauron e Diablo sao excelentes para iniciantes: possuem ataques pesados de longo alcance e boas magias.\n3. Na batalha final de resistencia, aproveite os intervalos para devorar adoradores na arena e manter sua barra de vida cheia.', 'Use o password THAGROCK se quiser experimentar facilmente todos os Fatalities sem decorar combinacoes longas de multiplos botoes.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1138, 4, 'Tutorial do Sistema Invertido de Comandos (Botoes -> Direcional)', 'intermediario', 'Controles Primal Rage', 'O maior segredo para jogar bem Primal Rage e lembrar que os comandos sao INVERTIDOS em relacao a Street Fighter: primeiro segure a combinacao de botoes de ataque exigida (Lock), faca a sequencia no D-Pad e solte! Tambem existe a opcao de configuracao simplificada no menu.', 'Segurar Botoes -> Fazer Direcional -> Soltar | Comer humanos para curar');
