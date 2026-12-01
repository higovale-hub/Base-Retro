-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Double Dragon V: The Shadow Falls
-- ID no Catalogo: 339 | Sistema: SNES | Regioes: NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1994 | Desenvolvedora: Leland Interactive Media
-- Arquivo: sql/por_jogo/20_double_dragon_v.sql
-- Conteudos: 13 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (339, 'double-dragon-v', 'Double Dragon V: The Shadow Falls', NULL, 'luta', 'SNES', 'NA, PAL', 'Oficial Retail', 1994, NULL, '1994-08-05', '1994-07-10', 'Leland Interactive Media', 'Tradewest', 2, 'Derivado do desenho animado de Double Dragon no formato de luta 1v1 para SNES, trazendo Billy e Jimmy Lee, 10 lutadores + 2 chefes, pontos de atributo e finalizacoes "Overkill".');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (339, 1, 'Billy Lee', 'Dragon Uppercut, Dragon Spin e Dragon Fire', 'golpe_especial', 'Dragon Uppercut: →↘↓ + P | Dragon Spin: ↓↙← + P | Dragon Fire: ←→ + P | Tornado Kick: ↓↙← + K', 'No chao', 'Protagonista equilibrado com projetil rapido e gancho antiaereo.'),
    (339, 1, 'Jimmy Lee', 'Dragon Uppercut, Dragon Spin e Dragon Fire', 'golpe_especial', 'Dragon Uppercut: →↘↓ + P | Dragon Spin: ↓↙← + P | Dragon Fire: ←→ + P | Hurricane Kick: ↓↙← + K', 'No chao', 'Irmao gemeo de Billy com variacoes de velocidade e dano no estilo Sou-Setsu-Ken.'),
    (339, 1, 'Jawbreaker', 'Yell Projectile, Biscuit Spit, Flying Headbutt, Ground Fireball e Bulldog Shake', 'golpe_especial', 'Yell Projectile: ↓↙← + P | Biscuit Spit: ←(2s), → + P | Flying Headbutt: →→ + P | Ground Fireball: ↓↙← + K | Bulldog Shake (perto): →→ + HK', 'No chao', 'Mutante canino brutal com projeteis duplos e mordida devastadora.'),
    (339, 1, 'Trigger Happy', 'Drill Shot, Cannon Blast, Explo Punch e Force Field', 'golpe_especial', 'Drill Shot: ↓↙← + K | Cannon Blast: ←(2s), → + P | Explo Punch: ↓↙← + MP | Force Field: tocar LP rapido', 'No chao', 'Ciborgue armado com canhoes, campo de forca e disparos perfurantes.'),
    (339, 1, 'Countdown', 'Flame Thrower, Rocket Dive, Braker Spin, Eye-Laser e Missile Shot', 'golpe_especial', 'Flame Thrower: ↓↙← + P | Rocket Dive: →→ + K | Braker Spin: ←(2s), → + K | Eye-Laser: ←(2s), → + P | Missile Shot: →(2s), ↓ + K', 'No chao', 'Robo explosivo com 5 especiais cobrindo todas as distancias.'),
    (339, 1, 'Icepick', 'Pole Vault, Hammerhead, Ice Dagger, Ice Ball e HackenSlash', 'golpe_especial', 'Pole Vault: ↓↙← + LK | Hammerhead: →→ + MP | Ice Dagger: ↓↘→ + P | Ice Ball: ←(2s), → + P | HackenSlash: tocar LP rapido', 'No chao', 'Guerreiro gelado com adagas de gelo e cortes rapidos.'),
    (339, 1, 'Sickle', 'Air Buzzsaw, Ground Buzzsaw, Helicopter Spin e Energy Blade', 'golpe_especial', 'Air Buzzsaw: →(2s), ↓ + K | Ground Buzzsaw: ↓↙← + P | Helicopter Spin: ←(2s), → + P | Energy Blade: ↓↘→ + P', 'No chao', 'Serras giratorias no chao e no ar que pressionam a defesa.'),
    (339, 1, 'Blade', 'Blade Spin Kick, Torpedo, Shish Kebab, Slide & Throw e Blade Ripper', 'golpe_especial', 'Blade Spin Kick: ←(2s), → + K | Torpedo: ←(2s), → + P | Shish Kebab: tocar LP rapido | Slide & Throw: →→ + P | Blade Ripper: ↓↙← + MP', 'No chao', 'Assassino veloz especialista em investidas perfurantes.'),
    (339, 1, 'Sekka', 'Claw Roll Attack e Foot to Head Attack', 'golpe_especial', 'Claw Roll Attack: ↓↙← + P | Foot to Head Attack: →→ + K', 'No chao', 'Kunoichi agil com ataques giratorios de garra e salto sobre a cabeca.'),
    (339, 1, 'Bones', 'Eyebeam, Skull Toss, Gun Shot, Long Arm Lash e Super Headbutt', 'golpe_especial', 'Eyebeam: ↓↙← + P | Skull Toss: ←(2s), → + P | Gun Shot: ↓↘→ + K | Long Arm Lash: →→ + MP | Super Headbutt: →→ + MK', 'No chao', 'Esqueleto com alcance enorme nos bracos e arremesso do proprio cranio.'),
    (339, 1, 'Dominator (Sub-Chefe)', 'Especiais Pesados de Sub-Chefe', 'golpe_especial', 'Golpes de investida blindada e projeteis pesados seguindo padrao de carga (←→ + P) e meia-lua (↓↙← + P/K)', 'Sub-chefe do modo Torneio', 'Forca fisica brutal servindo de guarda-costas antes do Shadow Master.'),
    (339, 1, 'Shadow Master (Chefe Final)', 'Projeteis Sombrios e Teleporte de Chefe', 'golpe_especial', 'Projeteis sombrios de alto dano e teleportes instantaneos pela arena', 'Chefe final da campanha', 'Lider dos Shadow Warriors com dano elevado e velocidade de chefe.'),
    (339, 1, 'Todos os Lutadores', 'Overkill (Finalizacao / Fatality)', 'fatality', 'No round decisivo, com ambos no chao e rival em vida critica, executar o comando Overkill correspondente ao OPONENTE derrotado', 'Round final / Ambos no chao', 'Finalizacao unica onde o comando depende de qual inimigo esta sendo finalizado!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (339, 2, 'Pontos de Atributo Extras (11 em vez de 9)', 'Menu Principal -> Destacar "Tournament"', 'Controle 1', 'L, L, L, R, L, R, L, R', 'Som de confirmacao no menu', 'Concede 11 pontos de atributos (Forca, Velocidade, Especial, Defesa) em vez dos 9 padrao na tela de customizacao.'),
    (339, 2, 'Modo Secreto / Desativar Atordoamento (Stun)', 'Tela de Selecao de Modo', 'Controle 1', 'L, R, ↑, L, L, ↓, R, R, Start', 'Confirmacao sonora', 'Altera regras de atordoamento e libera configuracao secreta para as partidas.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (339, 3, 'Detonado do Torneio ate o Shadow Master', 1, '10 Lutadores -> Dominator -> Shadow Master', 'medio', '1. Use o codigo L, L, L, R, L, R, L, R no menu principal para distribuir 11 pontos e maximizar Dano e Velocidade do seu personagem.\n2. Muitos especiais (como Dragon Fire) usam apenas ←, → + Soco, permitindo zoneamento eficiente.\n3. Contra Shadow Master, bloqueie os projeteis sombrios e encaixe Dragon Uppercut quando ele tentar cruzar por cima.', 'No modo Tournament voce pode ajustar o equilibrio de atributos antes das partidas para compensar pontos fracos do lutador.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (339, 4, 'Tutorial de Distribuicao de Atributos e Mecanica de Overkills', 'iniciante', 'Customizacao e Finalizacao', 'Antes das lutas, voce distribui pontos entre atributos do lutador (como Power, Defense e Special). Investir em Power e Speed rende o melhor retorno contra a CPU.\nNos Overkills, lembre-se da regra peculiar do jogo: o comando muda de acordo com o inimigo que voce esta finalizando, e ambos precisam estar com os pes no chao.', 'Tournament: L, L, L, R, L, R, L, R (+2 pontos extras)');
