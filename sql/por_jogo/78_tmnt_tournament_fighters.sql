-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Teenage Mutant Ninja Turtles: Tournament Fighters
-- ID no Catalogo: 1654 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1993 | Desenvolvedora: Konami
-- Arquivo: sql/por_jogo/78_tmnt_tournament_fighters.sql
-- Conteudos: 12 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1654, 'tmnt-tournament-fighters', 'Teenage Mutant Ninja Turtles: Tournament Fighters', 'Teenage Mutant Hero Turtles: Tournament Fighters (PAL) / Teenage Mutant Ninja Turtles: Mutant Warriors (JP)', 'luta', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1993, '1993-12-03', '1993-12', '1993-12', 'Konami', 'Konami', 2, 'Um dos melhores jogos de luta originais do SNES, desenvolvido pela Konami com barra de Ultimate Attack (Super), elenco das Tartarugas + viloes e chefes destravaveis (Rat King e Karai).');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1654, 1, 'Leonardo', 'Roto Cutter, Endless Screw, Shining Cutter e Ultimate', 'combo_tecnica', 'Roto Cutter: ↓↘→ + P | Endless Screw: →↓↘ + P | Shining Cutter: ↓↙← + K | ULTIMATE (Millennium Wave): ↓↘→ + K (ou X+A com barra cheia)', 'Barra Ultimate cheia para Super', 'Estilo equilibrado estilo Ryu/Ken com projetil cortante e antiaereo.'),
    (1654, 1, 'Raphael', 'Chest Buster, Power Drill, Jamboree e Ultimate', 'combo_tecnica', 'Chest Buster: ←(2s), → + K | Power Drill: ←(2s), → + P | Jamboree: ↓(2s), ↑ + P/K | ULTIMATE (Energy Spray): ↓↘→ + K (ou X+A com barra cheia)', 'Carregamento de 2s / Barra cheia', 'Estilo ofensivo rapido com furadeira horizontal e investidas de carga.'),
    (1654, 1, 'Donatello', 'Bo Thrust, Headspin Attack, Ground Claw e Ultimate', 'combo_tecnica', 'Bo Thrust: ↓↘→ + P | Headspin Attack: →↓↘ + K | Ground Claw: ↓↙← + P | ULTIMATE (Fire Dragon): ↓↘→ + K (ou X+A com barra cheia)', 'Longo alcance com o bastao Bo', 'Maior alcance de golpes normais entre as 4 Tartarugas + Dragao de Fogo.'),
    (1654, 1, 'Michelangelo', 'Dynamite Bomber, Rising Thunder e Ultimate', 'combo_tecnica', 'Dynamite Bomber (ar/chao): ↓↙← + P | Rising Thunder: →↓↘ + K | ULTIMATE (Mega Turtle): ↓↘→ + K (ou X+A com barra cheia)', 'No chao ou no ar', 'Acrobatico com chute antiaereo Rising Thunder e combo veloz.'),
    (1654, 1, 'Cyber Shredder', 'Aura Shocker, Knee Crush, Aura Reflect e Ultimate', 'combo_tecnica', 'Aura Shocker: ←(2s), → + P | Knee Crush: ←(2s), → + K | Aura Reflect (Escudo): Y + B juntos | ULTIMATE (Lightning Crusher): ↓↘→ + K (ou X+A)', 'Barra cheia para Lightning Crusher', 'Reflete projeteis com escudo psiquico e domina o espaco com raios.'),
    (1654, 1, 'Aska', 'Fire Fan, Spinning Slash, Teleport Dive e Ultimate', 'combo_tecnica', 'Fire Fan: ↓↘→ + P | Spinning Slash: ←(2s), → + K | Teleport Dive: →↓↘ + K | ULTIMATE (Super Aska Bomb): ↓↘→ + K (ou X+A)', 'Lutadora exclusiva da versao SNES', 'Kunoichi extremamente veloz com projeteis flamejantes e mergulho com teleporte.'),
    (1654, 1, 'Chrome Dome', 'Chrome Spark, Electric Power Dash, Chrome Stomp e Ultimate', 'combo_tecnica', 'Chrome Spark: ↓↘→ + P | Electric Power Dash: ←(2s), → + P | Chrome Stomp (ar): ↓↘→ + K | ULTIMATE (Self-Destruct): ↓↘→ + K (ou X+A)', 'Barra cheia para Self-Destruct', 'Robo pesado que explode em pecas magneticas no Ultimate!'),
    (1654, 1, 'Wingnut', 'Sonic Boom, Moonbuster, Hover e Ultimate', 'combo_tecnica', 'Sonic Boom: ↓↘→ + P | Moonbuster: ↓↙← + K | Hover (flutuar no ar): ← + P+K no ar | ULTIMATE (The Spectre): ↓↘→ + K (ou X+A)', 'Mobilidade aerea unica', 'Pode flutuar no ar mudando o ritmo dos ataques e surpreender com Moonbuster.'),
    (1654, 1, 'Armaggon', 'Aqua Shock, Swimming Headbutt, Fin Slicer e Ultimate', 'combo_tecnica', 'Aqua Shock: ←(2s), → + P | Swimming Headbutt: ←(2s), → + K | Fin Slicer: ↓(2s), ↑ + K | ULTIMATE (Tsunami): ↓↘→ + K (ou X+A)', 'Carregamento de 2 segundos', 'Tubarao mutante futurista com projeteis de agua e onda Tsunami.'),
    (1654, 1, 'War', 'Claw Upper, Ground Pound, Rolling Attack e Ultimate', 'combo_tecnica', 'Claw Upper: ↓↘→ + P | Ground Pound: ↓(2s), ↑ + K | Rolling Attack: ←(2s), → + K | ULTIMATE (Mega Bounce): ↓↘→ + K (ou X+A)', 'Carregamento de 2 segundos', 'Criatura pesada com saltos esmagadores e garras de altissimo dano.'),
    (1654, 1, 'Rat King (Chefe Secreto)', 'Rat Kick, Super Dropkick, Knee Crush e Ultimate', 'combo_tecnica', 'Rat Kick: ↓↘→ + K | Aerial Dive (ar): ↓ + K | Knee Crush: curta distancia | ULTIMATE: X + A com barra cheia', 'Apos liberar chefes com Controle 2 na tela titulo', 'Sub-chefe destravavel no modo VS com ataques imprevisiveis.'),
    (1654, 1, 'Karai (Chefe Final Secreta)', 'Swift Blade, Shadow Dash, Air Dive Slash e Ultimate', 'combo_tecnica', 'Swift Blade: cortes rapidos multi-hit | Shadow Dash: teleporte pelas costas | Air Dive Slash (ar) | ULTIMATE: X + A com barra cheia', 'Apos liberar chefes com Controle 2 na tela titulo', 'Chefe final ninja rapidissima jogavel no modo VS via codigo.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1654, 2, 'Jogar com os Chefes Rat King e Karai (Modo VS)', 'Tela de Titulo Principal', 'Controle 2', 'No Controle 2 pressionar: X, ↑, Y, ←, B, ↓, A, →, X, ↑ -> ir ao Modo VS e mover cursor para a esquerda alem da borda', 'Aska grita "Yatame!" confirmando o codigo', 'Libera Rat King e Karai para jogar no modo 2P Versus.'),
    (1654, 2, 'Ativar Barra de Ultimate no Modo Historia', 'Menu Options', 'Controle 1', 'Habilitar "Super" / Ultimate Gauge nas opcoes (disponivel no modo VS e selecionavel conforme dificuldade)', 'Barra especial aparece na parte inferior', 'Permite praticar e usar os Ultimate Attacks durante confrontos.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1654, 3, 'Detonado do Torneio ate Rat King e Karai', 1, '10 Lutadores -> Rat King -> Karai', 'dificil', '1. A IA de Tournament Fighters e agressiva em niveis altos: use chutes baixos cancelados em especiais e encha a barra de Ultimate bloqueando e atacando.\n2. Rat King (Sub-Chefe): Evite ficar pulando sem calcular, pois o joelho dele derruba ataques aereos; puna no pouso dos chutes voadores dele.\n3. Karai (Chefe Final): Extremamente rapida com cortes multiplos e teleporte. Bloqueie a sequencia de laminas agachado e responda imediatamente com arremesso ou Ultimate Attack (X + A).', 'Aska, Armaggon e Wingnut possuem opcoes de movimentacao e combos muito fortes contra a CPU.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1654, 4, 'Tutorial de Sistema de 4 Botoes e Barra de Ultimate Attack', 'intermediario', 'Mecanicas Konami', 'A versao SNES de TMNT: Tournament Fighters usa 4 botoes (Soco/Chute Fraco e Forte) e foi uma das pioneiras nos consoles a popularizar a barra de Super (Ultimate Attack), que enche conforme voce causa ou bloqueia golpes.\nAo encher totalmente a barra, aperte Soco Forte + Chute Forte juntos para disparar o Ultimate — mas cuidado, se errar voce fica exposto!', 'X + A com barra cheia (Ultimate Attack) | ←/→ + X de perto (Arremesso)');
