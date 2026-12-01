-- ============================================================================
-- JOGO PLAYSTATION 1: X-Men vs. Street Fighter
-- ID no Catalogo PS1: 4180 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1998 | Desenvolvedora: Capcom
-- Arquivo: sql_ps1/por_jogo/141_x_men_vs_street_fighter_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (4180, 'x-men-vs-street-fighter-ps1', 'X-Men vs. Street Fighter', 'X-Men vs. Street Fighter: EX Edition (Capcom PS1)', 'luta', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1998, '1998-02-26', '1998-06-11', '1998', 'Capcom', 'Capcom', 2, 'O crossover historico da Capcom entre X-Men e Street Fighter no PS1 — famoso pelos Hyper Combos de tela inteira (Optic Blast, Proton Cannon, Shinku Hadoken), Super Jumps, Air Combos e o menu secreto EX Option para ativar Tag Team real!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (4180, 1, 'Elenco X-Men (Wolverine, Cyclops, Storm, Rogue, Gambit, Magneto, Sabretooth, Juggernaut)', 'Berserker Barrage X, Mega Optic Blast, Magnetic Tempest e Juggernaut Headcrush', 'golpe_especial', '• Wolverine: Berserker Barrage X (↓↘→ + 2 Socos) | Weapon X (→↓↘ + 2 Socos)\n• Cyclops: Mega Optic Blast (↓↘→ + 2 Socos) | Super Optic Blast (↓↙← + 2 Socos)\n• Gambit: Royal Flush (↓↘→ + 2 Socos — chuva de cartas!)\n• Magneto: Magnetic Tempest (↓↘→ + 2 Socos) | Magnetic Shockwave (↓↘→ + 2 Chutes)\n• Juggernaut: Juggernaut Headcrush (↓↘→ + 2 Socos) | Power Up (→↓↘ + 2 Socos)', 'Todos possuem Air Rave (combos aereos com Super Jump ↓↑!)', 'Mova o direcional rapidamente durante Mega Optic Blast ou Berserker Barrage X para multiplicar o numero de hits!'),
    (4180, 1, 'Elenco Street Fighter (Ryu, Ken, Chun-Li, Cammy, Charlie, Dhalsim, M. Bison, Zangief & Akuma)', 'Shinku Hadoken, Kikosho, Final Atomic Buster e Shun Goku Satsu', 'combo_tecnica', '• Ryu: Shinku Hadoken (↓↘→ + 2 Socos) | Shinku Tatsumaki (↓↙← + 2 Chutes)\n• Ken: Shoryureppa (↓↘→ + 2 Socos) | Shinryuken (↓↘→ + 2 Chutes — aperte botoes!)\n• Chun-Li: Kikoshou (↓↘→ + 2 Socos) | Senretsukyaku (↓↘→ + 2 Chutes)\n• Akuma (Secreto): Shun Goku Satsu / Raging Demon (Soco Fraco, Soco Fraco, →, Chute Fraco, Soco Forte — 3 Barras!)', 'Crossover Hyper Combo: ↓↘→ + Soco Forte + Chute Forte (com 2+ barras no Original Mode!)', 'Lembre-se do Advancing Guard (Pushblock): aperte 2 Socos enquanto defende para empurrar o inimigo para longe!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (4180, 2, 'Menu Secreto EX OPTION (Ativar Modo TAG TEAM Real no Versus!) + AKUMA & Chun-Li SF2!', 'Menu Principal / Tela de Selecao de Personagens', 'Controle 1', '• MENU EX OPTION (Ativa "Original Mode" com Tag Team de troca de personagens em VS quando os 2 jogadores escolhem o mesmo par ou times compativeis!): No Menu Principal, aperte rapidamente △, △, →, ○, L1 (ou △, △, ←, ○, L1 dependendo da regiao)!\n• JOGAR COM AKUMA (Gouki): Na tela de selecao, destaque Magneto, Juggernaut, Dhalsim ou M. Bison e aperte ↑ (Cima)!\n• CHUN-LI CLASSICA (Visual Street Fighter II!): Destaque Chun-Li, SEGURE SELECT por 5 segundos e aperte qualquer botao!', 'Nova opcao EX Option no menu / Akuma aparece no topo da selecao!', 'Por limitacao de RAM do PS1, o jogo roda 1x1 por padrao — mas o codigo EX OPTION libera o Original Mode (troca de duplas igual ao arcade!) no Versus!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (4180, 3, 'Detonado do Arcade Mode: Como Derrotar o Chefe Gigante APOCALYPSE', 1, '7 Lutas -> Chefe Final Apocalypse (Mao + Cabeca)', 'medio', '1. Domine o Super Jump (↓, ↑) e o Launcher (geralmente agachado + Soco/Chute Forte) para jogar inimigos no ar e encaixar Air Raves de 8 a 15 hits!\n2. Contra APOCALYPSE (chefe gigante), o unico ponto vulneravel dele e a CABECA e a MAO! Use Super Jump + combos aereos (ou projeteis angulados como Mega Optic Blast, Shinku Hadoken e Royal Flush) mirando sempre no rosto dele!\n3. Quando Apocalypse soltar os drones ou transformar o braco em furadeira/maca, use Super Jump para o outro lado da tela e defenda no ar (Air Block)!', 'Na versao PS1 voce pode ativar o modo 1-Botao Especial nas opcoes (Easy Mode) se quiser disparar Hyper Combos apertando apenas L1/L2!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (4180, 4, 'Tutorial de Super Jump, Air Rave (Combos Aereos) e Pushblock', 'iniciante', 'Sistema Capcom VS', 'Todo jogo da serie Marvel/Capcom VS gira em torno de 3 fundamentos: 1) Super Jump (↓, ↑ ou 3 Chutes) para pular altissimo; 2) Launcher -> Super Jump -> combo aereo (Fraco -> Medio -> Forte -> Especial!); 3) Advancing Guard / Pushblock (apertar 2 Socos defendendo) para aliviar pressao no canto!', '↓, ↑ (Super Jump) | 2 Socos defendendo (Pushblock) | ↓↘→ + 2 Socos (Hyper Combo)');
