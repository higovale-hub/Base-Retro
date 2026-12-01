-- ============================================================================
-- JOGO PLAYSTATION 1: Marvel Super Heroes vs. Street Fighter
-- ID no Catalogo PS1: 1993 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1999 | Desenvolvedora: Capcom
-- Arquivo: sql_ps1/por_jogo/66_marvel_super_heroes_vs_street_fighter_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1993, 'marvel-super-heroes-vs-street-fighter-ps1', 'Marvel Super Heroes vs. Street Fighter', 'MSH vs. SF: EX Edition (Capcom PS1)', 'luta', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1999, '1999-02-25', '1999-02-25', '1999-05', 'Capcom', 'Capcom', 2, 'O segundo crossover explosivo da Capcom no PS1 reunindo Homem-Aranha, Capitao America, Hulk, Wolverine, Cyclops, Blackheart e Shuma-Gorath contra Ryu, Ken, Chun-Li, Sakura, Dan e o chefe final cibernetico Cyber-Akuma (Mech-Gouki)!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1993, 1, 'Herois Marvel (Spider-Man, Captain America, Hulk, Wolverine, Cyclops, Omega Red, Blackheart, Shuma-Gorath)', 'Maximum Spider, Final Justice, Gamma Crush e Chaos Dimension', 'golpe_especial', '• Spider-Man: Maximum Spider (↓↘→ + 2 Socos) | Ultimate Web Throw (↓↙← + 2 Socos)\n• Captain America: Final Justice (↓↘→ + 2 Socos) | Hyper Charging Star (↓↘→ + 2 Chutes)\n• Hulk: Gamma Tsunami (↓↘→ + 2 Socos) | Gamma Crush (↓↙← + 2 Socos — meteoro gigante!)\n• Blackheart: Armageddon (↓↘→ + 2 Socos) | Heart of Darkness (↓↘→ + 2 Chutes)\n• Shuma-Gorath: Chaos Dimension (↓↘→ + 2 Socos)', 'Tambem conta com o botao de Assistencia do Parceiro (Variable Assist!)', 'O Gamma Crush do Hulk (meteoro do ceu) tem invencibilidade inicial e esmaga chefes gigantes como Apocalypse e Cyber-Akuma!'),
    (1993, 1, 'Street Fighters & 6 Personagens Secretos (Armored Spider-Man, Mech Zangief, U.S. Agent, Shadow, Dark Sakura e Cyber-Akuma!)', 'Super Combos, Variable Assist e Versoes Ocultas', 'combo_tecnica', '• Ryu, Ken, Chun-Li, Sakura, Dan, Zangief, Dhalsim, M. Bison & Akuma + 6 versoes secretas com propriedades unicas!\n• Mech Zangief: NAO sofre hitstun (Super Armor permanente!), mas nao consegue defender!\n• Dark Sakura (Sunburned Sakura): ganha o Shun Goku Satsu (Raging Demon) e Teleporte de Akuma!\n• Armored Spider-Man: defesa metalica reforcada!', 'Liberados segurando START + direcao por 5 segundos na selecao!', 'Alem dos 6 secretos, na versao japonesa ainda ha o lendario comediante Norimaro como personagem jogavel!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1993, 2, 'Menu Extra Options + TODOS os 5 Personagens Secretos na Selecao!', 'Menu Principal / Tela de Selecao de Personagens', 'Controle 1', '• MENU EXTRA OPTIONS (Tag/Cross-Over Mode!): No Menu Principal, destaque "Option" e aperte rapidamente R1, ○, ←, △, △ (Versao Americana) ou R1, ✕, ←, □, □ (Versao Japonesa)!\n• PERSONAGENS SECRETOS (Na tela de selecao, SEGURE START, posicione o cursor, segure a direcao por 5 segundos e aperte Soco/Chute!):\n  - MECH ZANGIEF: destaque Blackheart + segure ←\n  - U.S. AGENT: destaque M. Bison + segure ↑\n  - SHADOW (Charlie Sombrio): destaque Dhalsim + segure ↑\n  - ARMORED SPIDER-MAN: destaque Ryu + segure ↓\n  - DARK SAKURA (Evil Sakura): destaque Hulk + segure →', 'O retrato secreto aparece na hora!', 'Tambem e possivel destravar Cyber-Akuma (Mech-Gouki) zerando o modo Battle/Cross-Over sob requisitos avancados (ou via GameShark 80071B18 0005)!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1993, 3, 'Detonado do Arcade Mode: Apocalypse -> Chefe Final CYBER-AKUMA (Mech-Gouki)!', 1, '7 Lutas -> Apocalypse -> Cyber-Akuma (Chefe mais dificil dos VS no PS1!)', 'dificil', '1. Use sempre o Variable Assist (chamando seu parceiro para cobrir seus ataques) e Pushblock (2 Socos na defesa) para escapar da pressao.\n2. Contra Apocalypse (Penultimo Chefe), acerte a cabeca/mao com Air Raves e Hyper Combos verticais (Final Justice, Shoryureppa, Maximum Spider).\n3. Contra CYBER-AKUMA (Chefe Final): ele possui asas metalicas, dispara dois projeteis no ar, solta misseis teleguiados e tem o Shining Gou Shock (Raging Demon instantaneo!). NUNCA fique parado no chao perto dele — abuse de Super Jumps, projéteis rapidos (Cyclops/Ryu/Blackheart) e puna o pouso dele com Hyper Combos!', 'Zerar com Mech Zangief contra Cyber-Akuma e hilariamente eficaz se voce usar o Spinning Lariat (3 Socos) atravessando projeteis!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1993, 4, 'Tutorial de Variable Assist, Crossover Counter e Air Block', 'iniciante', 'Sistema MSH vs SF', 'Diferente do X-Men vs. SF, este jogo introduziu o VARIABLE ASSIST (chamar o parceiro rapidamente para dar 1 golpe de apoio sem trocar de lutador — a base de todo Marvel vs. Capcom!).\nAtive o Extra Options (R1, ○, ←, △, △) para habilitar Tag Team livre no modo Versus.', '↓, ↑ (Super Jump) | 2 Socos defendendo (Pushblock) | Soco Medio + Chute Medio (Variable Assist)');
