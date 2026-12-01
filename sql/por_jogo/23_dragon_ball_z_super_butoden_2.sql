-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Dragon Ball Z: Super Butoden 2
-- ID no Catalogo: 346 | Sistema: SNES / Super Famicom | Regioes: JP, PAL
-- Tipo do Jogo: luta
-- Ano: 1993 | Desenvolvedora: TOSE
-- Arquivo: sql/por_jogo/23_dragon_ball_z_super_butoden_2.sql
-- Conteudos: 11 poderes/comandos | 4 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (346, 'dragon-ball-z-super-butoden-2', 'Dragon Ball Z: Super Butoden 2', 'Dragon Ball Z 2: la Légende Saien (FR)', 'luta', 'SNES / Super Famicom', 'JP, PAL', 'Oficial Retail', 1993, '1993-12-17', NULL, '1994-06', 'TOSE', 'Bandai', 2, 'Considerado um dos melhores jogos de DBZ da era 16-bit, com Meteor Smashes, disputas de energia apertando botoes, Modo Historia ramificado e Broly/Goku secretos.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (346, 1, 'Son Gohan (SSJ2)', 'Especiais, Masenko, Kamehameha e Bakuretsu Rush', 'combo_tecnica', 'Especiais: Flying Kick, Super Straight Punch, Bakuretsu Punch, Kiai Cannon, Explosive Wave | SUPERS: Masenko e Kamehameha (↓↙←→ + A) | METEOR (perto): Bakuretsu Rush (←↙↓↘→ + B)', 'Pausar + Start+Select mostra golpes na tela', 'Equilibrado e veloz, com dois Super Ataques e Meteor Smash furioso.'),
    (346, 1, 'Piccolo', 'Especiais e Makankosappo (Special Beam Cannon)', 'combo_tecnica', 'Especiais: Flying Kick, Sonic Kick, Mystic Attack (braco extensivel), Homing Blast, Energy Shock | SUPERS: Special Beam Cannon e Light Grenade (↓↙←→ + A)', 'Tela dividida para Super Ataques', 'Excelente alcance fisico com bracos esticaveis e Makankosappo veloz.'),
    (346, 1, 'Vegeta (Super Saiyajin)', 'Especiais, Big Bang, Final Flash e Planet Burst', 'combo_tecnica', 'Especiais: Slash Arrow Kick, Driving Elbow, Super Dash, Destructo-Disc, Ground Explosion | SUPERS: Big Bang Attack e Final Flash (↓↙←→ + A) | METEOR (perto): Planet Burst', 'Tela dividida / curta distancia', 'Poder ofensivo altissimo com Final Flash e combo Planet Burst.'),
    (346, 1, 'Trunks (Super Saiyajin)', 'Especiais, Buster Cannon, Finish Buster e Super Slash Rush', 'combo_tecnica', 'Especiais: Flash Dash, Rolling Smash, Sliding Kick, Consecutive Blast | SUPERS: Buster Cannon e Finish Buster (↓↙←→ + A) | METEOR (perto): Super Slash Rush', 'Tela dividida / curta distancia', 'Rasteira rapida e Super Ataques de execucao limpa.'),
    (346, 1, 'Perfect Cell', 'Especiais, Super Kamehameha e Spike Buster', 'combo_tecnica', 'Especiais: Ground Slider, Astral Shock, Rising Attack, Solar Flare | SUPERS: Kamehameha e Super Kamehameha (↓↙←→ + A) | METEOR (perto): Spike Buster', 'Tela dividida / curta distancia', 'Combina Solar Flare atordoador com Super Kamehameha devastador.'),
    (346, 1, 'Cell Junior', 'Especiais, Special Beam Cannon e Kamehameha', 'combo_tecnica', 'Especiais: Step Up Attack, Spin Liner, Double Kick, Rising Rush, Destructo-Disc, Solar Flare | SUPERS: Special Beam Cannon e Kamehameha (↓↙←→ + A)', 'Corpo pequeno dificulta ser atingido!', 'Hitbox minuscula combinada com tecnicas roubadas de Piccolo e Goku.'),
    (346, 1, 'Zangya', 'Especiais, Psycho Trap, Energy Bomber e Lift Strike', 'combo_tecnica', 'Especiais: Rolling Attack, Teleport Kick, Energy Ring | SUPERS: Psycho Trap e Energy Bomber (↓↙←→ + A) | METEOR (perto): Lift Strike', 'Personagem do filme de Bojack', 'Agilidade aerea com teleporte e armadilhas de energia.'),
    (346, 1, 'Bojack', 'Especiais, Ground Smasher, Galactic Buster e Cosmic Bomber', 'combo_tecnica', 'Especiais: Bicycle Smash, Slash Hammer, Dash Knee Lift, Homing Blast, Energy Slash | SUPERS: Ground Smasher e Galactic Buster (↓↙←→ + A) | METEOR (perto): Cosmic Bomber', 'Chefe principal do filme', 'Forca bruta colossal e rajadas de energia pesadas.'),
    (346, 1, 'Son Goku (SSJ — Secreto)', 'Especiais, Super Kamehameha e Super Meteor Smash', 'combo_tecnica', 'Especiais: Rolling Koppou Kick, Hurricane Sobat, Flurry Kick, Kiai Cannon, Solar Flare | SUPERS: Kamehameha e Super Kamehameha (↓↙←→ + A) | METEOR (perto): Super Meteor Smash', 'Apos codigo ↑, X, ↓, B, L, Y, R, A na abertura', 'Versao secreta de Goku Super Saiyajin com o maior arsenal tecnico do jogo.'),
    (346, 1, 'Broly (Lendario SSJ — Secreto)', 'Especiais, Gigantic Meteor e Omega Blaster Rush', 'combo_tecnica', 'Especiais: Gigantic Charge, Shoulder Tackle, Eraser Shot, Trap Shooter | SUPERS: Gigantic Meteor e Blaster Meteor (↓↙←→ + A) | METEOR (perto): Omega Blaster Rush', 'Apos codigo ↑, X, ↓, B, L, Y, R, A na abertura', 'Dano absurdo, esferas verdes massivas e investidas imparaveis.'),
    (346, 1, 'Todos os Guerreiros', 'Disputa de Poderes (Beam Struggle) e Controles Base', 'tecnica_secreta', 'Y+B (Carregar Ki) | X (Voar/Descer) | L/R (Dash) | Beam Struggle: soltar Super Ataque contra o Super inimigo e apertar A rapidamente!', 'Tela dividida com ambos usando Super Ataque', 'Choca os dois raios no meio da tela em uma disputa frenetica de botoes!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (346, 2, 'Desbloquear Goku e Broly (Codigo Classico)', 'Tela de Introducao (quando surge a mao/personagem voando)', 'Controle 1', '↑, X, ↓, B, L, Y, R, A', 'Som de confirmacao caracteristico', 'Libera imediatamente Goku Super Saiyajin e o Lendario Super Saiyajin Broly no modo Versus e Torneio!'),
    (346, 2, 'Modo Turbo (Velocidade Acelerada)', 'Ao ligar o console (antes de Goku falar)', 'Controle 2', 'Segurar L ou R no Controle 2 ate Goku falar na abertura', 'Musica muda e logotipo pisca em rosa', 'Aumenta drasticamente a velocidade de toda a jogabilidade.'),
    (346, 2, 'Lutadores Minusculos (Tiny Fighters)', 'Tela de dialogo antes da luta', 'Controle 1', 'Pressionar ↑ ou ↓ 10 vezes durante o dialogo pre-luta', 'Personagens entram minusculos na arena', 'Modo divertido que encolhe os guerreiros durante a batalha.'),
    (346, 2, 'Rendicao Instantanea', 'Durante qualquer combate', 'Controle 1', 'Segurar Y + X + B + A e apertar Select', 'Personagem se rende imediatamente', 'Encerra o round rapidamente em caso de reinicio ou teste.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (346, 3, 'Detonado do Modo Historia: Desbloqueando a Rota Secreta de Broly', 1, 'Torneio de Cell -> Bojack -> Rota Secreta Broly', 'medio', '1. No Modo Historia, suas escolhas de dialogo e vitorias/derrotas mudam o rumo da trama (como enfrentar Cell Jr., Zangya e Bojack).\n2. Para alcancar a batalha final secreta contra Broly, venca as lutas-chave rapidamente e siga as opcoes que investigam o Ki misterioso.\n3. Contra Bojack e Broly, nunca fique parado recarregando Ki na mesma tela: recue com dash, suba ao ceu ou use Meteor Smash de perto para interromper os especiais deles.', 'Memorize o codigo ↑, X, ↓, B, L, Y, R, A para sempre ter Goku e Broly disponiveis nos torneios com amigos.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (346, 4, 'Tutorial de Disputa de Raios (Beam Struggle) e Meteor Smash', 'intermediario', 'Mecanicas de Super Butoden 2', 'Super Butoden 2 refinou o combate permitindo chocar dois Super Ataques simultaneamente (Beam Struggle): assim que o rival disparar um Kamehameha na tela dividida, execute imediatamente o seu Super Ataque e aperte A o mais rapido possivel para vencer o choque!\nDe curta distancia, use o Meteor Smash para aplicar combos longos sem precisar memorizar elos complexos.', 'Super Ataque vs Super Ataque -> apertar A rapido | ←, ↙, ↓, ↘, → + B (Meteor Smash)');
