-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Dragon Ball Z: Super Butoden
-- ID no Catalogo: 345 | Sistema: SNES / Super Famicom | Regioes: JP, PAL
-- Tipo do Jogo: luta
-- Ano: 1993 | Desenvolvedora: TOSE
-- Arquivo: sql/por_jogo/22_dragon_ball_z_super_butoden.sql
-- Conteudos: 14 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (345, 'dragon-ball-z-super-butoden', 'Dragon Ball Z: Super Butoden', 'Dragon Ball Z (FR)', 'luta', 'SNES / Super Famicom', 'JP, PAL', 'Oficial Retail', 1993, '1993-03-20', NULL, '1993-11-30', 'TOSE', 'Bandai', 2, 'Primeiro grande jogo de luta de Dragon Ball Z no SNES/Super Famicom, inaugurando a famosa tela dividida (split-screen), voo livre e disputas de Kamehameha.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (345, 1, 'Son Goku (Normal)', 'Jump Knee Lift, Dash Elbow, Kamehameha e Genki Dama', 'combo_tecnica', 'Jump Knee Lift: → + P | Dash Elbow: ←→ + P | Slashdown Kick: ↘ + K | SUPER Kamehameha: ↓↘→ + A | SUPER Genki Dama (Spirit Bomb): ↓←→ + A | METEOR Smash (perto): →↓→ + P', 'Ki suficiente para Super Ataques', 'Forma base de Goku com Genki Dama e combos fisicos equilibrados.'),
    (345, 1, 'Super Goku (Super Saiyajin)', 'Flurry Kick, Super Kamehameha e Meteor Smash', 'combo_tecnica', 'Flurry Kick: ↓↘→ + K | Jump Knee Lift: → + P | Dash Elbow: ←→ + P | SUPER Super Kamehameha: ↓↙←→ + A | METEOR Smash (perto): →↓→ + P', 'Desbloqueado no Modo Historia ou via codigo', 'Versao Super Saiyajin muito mais veloz e com Super Kamehameha massivo.'),
    (345, 1, 'Vegeta (Normal)', 'Arrow Kick, Sliding Kick, Big Bang e Galick Gun', 'combo_tecnica', 'Arrow Kick: ↓↘→ + K | Sliding Kick: ↓ + K | Dash Attack: →→ + P | Rajada de Ki: tocar A rapido | SUPER Galick Gun / Big Bang: ↓↙←→ + A', 'No chao / Tela dividida', 'Combate agressivo com rajadas continuas de energia e rasteira veloz.'),
    (345, 1, 'Super Vegeta (Super Saiyajin)', 'Super Dash, Big Bang Attack e Final Flash', 'combo_tecnica', 'Needle Block: ↓↘→ + K | Super Dash: →→ + P | Consecutive Blast: tocar A rapido | SUPER Big Bang Attack: ↓↘→ + A | SUPER Final Flash: ←↙↓↘→ + A', 'Desbloqueado no Modo Historia ou via codigo', 'Final Flash devastador na tela dividida e pressao constante.'),
    (345, 1, 'Piccolo', 'Bracos Esticaveis, Light Grenade e Makankosappo', 'combo_tecnica', 'Braco Extensivel: → + P (alcance longo) | Rapid Ki Blasts: tocar A | SUPER Light Grenade: ↓↘→ + A | SUPER Makankosappo (Special Beam Cannon): ←↙↓↘→ + A', 'No chao / Tela dividida', 'Excelente controle de espaco com bracos esticaveis e Makankosappo perfurante.'),
    (345, 1, 'Son Gohan', 'Masenko, Super Kamehameha e Rush Meteor', 'combo_tecnica', 'Aerial Kick: → + K | Swift Slash: ↓↘→ + P | SUPER Masenko: ↓↘→ + A | SUPER Super Kamehameha: ←↙↓↘→ + A | Rush Meteor (perto): →↓→ + P', 'No chao / Tela dividida', 'Hitbox agil com Masenko rapido e Kamehameha de alto dano.'),
    (345, 1, 'Future Trunks (Super Saiyajin)', 'Sword Slash, Burning Attack e Change the Future', 'combo_tecnica', 'Sword Slash / Swift Upper: → + P / ↓↘→ + P | Energy Slash: ←→ + A | SUPER Burning Attack: ↓↘→ + A | SUPER Change the Future: ←↙↓↘→ + A', 'No chao / Tela dividida', 'Combina golpes de espada velozes com Burning Attack preciso.'),
    (345, 1, 'Frieza (Freeza)', 'Tail Whip, Telekinesis, Death Ball e Super Nova', 'combo_tecnica', 'Tail Whip / Telekinesis: → + P/K | Disc Toss (Kienzan): ↓↘→ + A | SUPER Death Ball: ↓↙←→ + A | SUPER Nova Strike: ←↙↓↘→ + A', 'No chao / Tela dividida', 'Esferas perseguidoras Death Ball e golpes de cauda de grande alcance.'),
    (345, 1, 'Android 16 (#16)', 'Rocket Punch, Dynamite Crusher e Hell''s Flash', 'combo_tecnica', 'Rocket Punch: → + P | Cross Guard Bomber: → + K | Eye Beam: ↓↘→ + A | SUPER Hell''s Flash: ←↙↓↘→ + A', 'No chao / Tela dividida', 'Tanque blindado com punhos foguete e canhoes de ombro Hell''s Flash.'),
    (345, 1, 'Android 18 (#18)', 'Hip Attack, Bloody Dance, Homing Blast e Energy Slash', 'combo_tecnica', 'Hip Attack / Dash Elbow: → + P/K | Bloody Dance: ↓↘→ + P | Homing Energy Blast: ↓↘→ + A | Energy Slash: ←→ + A', 'No chao / Tela dividida', 'Velocidade elevada e projeteis teleguiados dificeis de esquivar.'),
    (345, 1, 'Android 20 (Dr. Gero)', 'Absorcao de Energia, Eye Beam e Energy Cannon', 'combo_tecnica', 'Energy Absorption (Absorve Ki e cura HP!): perto →↓← + P | Eye Beam: ↓↘→ + A | Death Lancer: → + P | SUPER Energy Cannon: ↓→ + A', 'Pode drenar Ki inimigo!', 'Unico lutador capaz de absorver energia adversaria para recuperar vida.'),
    (345, 1, 'Cell (Imperfect & Perfect Cell)', 'Tail Strike, Energy Shield, Kamehameha e Death Beam', 'combo_tecnica', 'Absorcao / Tail Strike: agarrao de perto | Energy Shield: ↓↓ + P/A | SUPER Kamehameha: ↓↘→ + A | SUPER Death Beam / Super Kamehameha: ←↙↓↘→ + A', 'Ambas as formas liberaveis via codigo', 'Escudo protetor e arsenal completo combinando tecnicas de Goku, Piccolo e Freeza.'),
    (345, 1, 'Mr. Satan (Hercule — Secreto)', 'Dynamite Kick, Presente Bomba e Rolamento Comico', 'golpe_especial', 'Dynamite Kick: → + K | Ataque Comico de Baixo Alcance: ↓↘→ + P | Sem voo sustentado e sem raios de Ki tradicionais', 'Luta bonus na dificuldade maxima', 'Personagem secreto comico com golpes fisicos exagerados e nenhuma magia real.'),
    (345, 1, 'Todos os Guerreiros', 'Carregar Ki, Dash Aereo e Rebate de Super Ataque', 'tecnica_secreta', 'Carregar Ki: segurar Y + B | Dash: L ou R | Voar/Descer: X | Rebater Super Ataque: ←↙↓↘→ + A no alerta de impacto | Bloquear Super: ← + A', 'Durante a luta / Na tela dividida', 'Permite recarregar energia, subir aos ceus e rebater o Kamehameha inimigo de volta!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (345, 2, 'Desbloquear Todos os Personagens e Mesmo Lutador no VS', 'Tela de Abertura (quando Goku falar)', 'Controle 1', 'Segurar L + R e pressionar: ↑, X, ↓, B, ←, L, →, R', 'Som de confirmacao + voz de Goku novamente', 'Libera todos os lutadores secretos (incluindo formas Super Saiyajin e Cell Perfeito) e permite lutas espelhadas no modo VS.'),
    (345, 2, 'Desbloquear Mr. Satan (Hercule)', 'Modo Historia (dificuldade mais alta)', 'Controle 1', 'Vencer o jogo inteiro na dificuldade maxima e derrotar Mr. Satan na luta bonus apos Cell', 'Mr. Satan aparece selecionavel', 'Libera o personagem comico Mr. Satan na tela de selecao.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (345, 3, 'Detonado do Modo Historia (Piccolo ate Cell Perfeito)', 1, '23º Torneio -> Freeza -> Androides -> Cell', 'medio', '1. A campanha cobre desde o duelo contra Piccolo Jr. ate a Saga de Cell. Sempre mantenha o Ki acima de 50% para poder reagir a Super Ataques.\n2. Nos combates contra Freeza e Cell, use o dash rapido (L/R) para encurtar distancia logo apos eles gastarem energia.\n3. Quando um Super Ataque for disparado contra voce, pratique o comando de rebate (meia-lua para frente + A) no timing exato do alerta para anular completamente o dano.', 'Subir para o ar (X) quando estiver com pouca vida ajuda a evitar combos terrestres da CPU.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (345, 4, 'Tutorial da Tela Dividida (Split-Screen) e Disputas de Ki', 'iniciante', 'Sistema Super Butoden', 'Quando os lutadores se afastam muito, a tela do SNES se divide ao meio automaticamente, permitindo disparar Super Ataques cinematicos (como Kamehameha e Final Flash) a longa distancia.\nUse L e R para dash rapido (cruzando a tela) e segure Y + B para recarregar sua barra de Ki com aura brilhante.', 'Y + B (Carregar Ki) | L/R (Dash) | X (Voar/Descer)');
