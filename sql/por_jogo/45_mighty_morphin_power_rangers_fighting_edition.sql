-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Mighty Morphin Power Rangers: The Fighting Edition
-- ID no Catalogo: 915 | Sistema: SNES | Regioes: NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1995 | Desenvolvedora: Natsume
-- Arquivo: sql/por_jogo/45_mighty_morphin_power_rangers_fighting_edition.sql
-- Conteudos: 9 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (915, 'mighty-morphin-power-rangers-fighting-edition', 'Mighty Morphin Power Rangers: The Fighting Edition', NULL, 'luta', 'SNES', 'NA, PAL', 'Oficial Retail', 1995, NULL, '1995-09', '1995-11', 'Natsume', 'Bandai', 2, 'Excelente jogo de luta de robos gigantes (Megazords vs Monstros) feito pela Natsume no SNES (mesma engine de Gundam Wing: Endless Duel), com o chefe secreto Ivan Ooze.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (915, 1, 'Thunder Megazord', 'Fireball, Uppercut Barrage, Thunder Saber e Super Thunder Crush', 'combo_tecnica', 'Lunge: → + HP | 2-Hit Upper: ↓ + HP | Fireball: ↓↘→ + P | Rising Upper / Barrage: →↓↘ + LP/HP | Thunder Saber: ↓↙← + Arma | Dive Kick: ↓ + 2 botoes | SUPER Thunder Crush: ↓↘→↓↘→ + P', 'Barra Super piscando para Thunder Crush', 'Protagonista equilibrado com espada flamejante e poderoso Super de impacto.'),
    (915, 1, 'Mega Tigerzord', 'Wind-Up Punch, White Tiger Thunder Bolt e Super Phoenix Strike', 'combo_tecnica', 'Wind-Up Punch: →↓↘ + P | White Tiger Thunder Bolt: ↓↘→ + Arma | Double Kick Dive: ↓ + 2 botoes | SUPER Phoenix Strike: ↓↘→↓↘→ + P', 'Barra Super cheia para Phoenix Strike', 'Mais veloz que o Thunder Megazord, excelente para controle com raios de tigre.'),
    (915, 1, 'Ninja Megazord', 'Flying Kick, Spinning Rise, Slashing Combo e Super Ninja Clones', 'combo_tecnica', 'Flying Kick (ar): ↓↘→ + P | Spinning Rise (Chao/Ar): ↓↙← + P | Slashing Combo: ↓↘→ + Arma | Fire Bomb: ↓ + 2 botoes | SUPER Ninja Clones: ↓↘→↓↘→ + P', 'Barra Super cheia para Ninja Clones', 'Agilidade ninja extrema com ataques aereos e invocacao de clones explosivos.'),
    (915, 1, 'Shogun Megazord', 'Fire Wave, Sword Cyclone e Super Spire of Fire', 'combo_tecnica', 'Backhand: → + HP | Fire Wave: ↓↘→ + HP | Upper Fire Wave: ↓↘→ + Arma | Sword Cyclone (Alto/Baixo): ↓↙← + HP/Arma | Weapon Stomp: ↓ + 2 botoes | SUPER Spire of Fire: ↓↘→↓↘→ + HP', 'Barra Super cheia para Spire of Fire', 'Forca bruta de samurai com ondas flamejantes em dois niveis de altura.'),
    (915, 1, 'Lipsyncher', 'Air Dash, Double Jump, Music Strike e Super Energy Sphere', 'combo_tecnica', 'Air Dash: →→ / ←← | Double Jump: ↑↑ | Spinning/Heel Kick (ar): ↓ + P/Arma | Music Strike (Baixo/Alto): ↓↘→ + P/Arma | Heel Dive: ↓ + 2 botoes | SUPER Energy Sphere: ↓↘→↓↘→ + P', 'Unica com Air Dash e Pulo Duplo', 'Monstro veloz com mobilidade aerea unica e notas musicais teleguiadas.'),
    (915, 1, 'Silver Horns', 'Flight, Eye Beams (Chao/Ar), Sword Uppercut e Super Energy Cannon', 'combo_tecnica', 'Voo Livre: segurar/tocar ↑ | Straight Kick: → + Arma | Eye Beams: ↓↘→ + P | Air Eye Beams: ↑↗→ + P no ar | Sword Uppercut: →↓↘ + Arma | Dive Kick: ↓ + 2 botoes | SUPER Energy Cannon: ↓↘→↓↘→ + Arma', 'Pode voar pela arena', 'Controle aereo com raios oculares de cima para baixo e canhao energetico.'),
    (915, 1, 'Goldar', 'Flight, Fireballs, Ground Wave, Rising Sword, Teleport e Super Eye Blast', 'combo_tecnica', 'Voo: tocar ↑ | Sword Slash: → + Arma | Fireball: ↓↘→ + P | Ground Wave: ↓↘→ + Arma | Rising Sword: →↓↘ + P | Teleport: ↓↙← + Botao | Body Slam Dive: ↓ + 2 botoes | SUPER Eye Blast: ↓↘→↓↘→ + P', 'Voo + Teleporte + Projeteis', 'Um dos viloes mais versateis do jogo, combinando voo, teleporte e ondas no solo.'),
    (915, 1, 'Lord Zedd', 'Lightning Strike (Perto/Longe), Teleport Dash e Super Fingertip Spears', 'combo_tecnica', 'Staff Strike: → + Arma | Far/Close Lightning Strike: ↓↘→ + P/Arma | Teleport Dash: ↓↙← + P/Arma | Zedd''s Stomp: ↓ + 2 botoes | SUPER Fingertip Spears: ↓↘→↓↘→ + P', 'Chefe principal da campanha', 'Raios que caem do ceu em duas distancias e rajada mortal de lancas eletricas.'),
    (915, 1, 'Ivan Ooze (Chefe Secreto)', 'Ooze Spit, Teleport Warp, Ooze Dash Punch e Levitacao', 'golpe_especial', 'Ooze Spit: ↓↘→ + P | Teleport Warp: ↓↙← + Direcao | Ooze Dash Punch: →↓↘ + P | Air Dive: ↓ + 2 botoes no ar | Levitacao permanente | Nota: Ivan Ooze NAO possui Super Move', 'Apos segurar X + Y + Start na tela de selecao', 'Flutua constantemente (imune a rasteiras baixas) e pressiona com teleportes e gosma acida.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (915, 2, 'Jogar com o Chefe Secreto Ivan Ooze', 'Tela de Selecao de Personagem', 'Controle 1', 'Segurar X + Y + Start simultaneamente na tela de selecao', 'Ivan Ooze aparece e fica jogavel', 'Libera o vilao Ivan Ooze (do filme de 1995) para controle direto no SNES.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (915, 3, 'Detonado do Modo Historia ate Ivan Ooze', 1, 'Batalhas de Zords -> Lord Zedd / Ivan Ooze', 'medio', '1. No modo Historia voce controla Thunder Megazord ou Mega Tigerzord enfrentando os monstros gigantes (Goldar, Silver Horns, Lipsyncher, Lord Zedd e Ivan Ooze).\n2. Encha a barra de energia atacando e bloqueando; guarde o Super Ataque para encerrar o round rapidamente.\n3. Contra Ivan Ooze, como ele flutua o tempo todo, rasteiras comuns passam por baixo — use golpes antiaereos, saltos com ataque e seu Super para derruba-lo.', 'Use a versao Mega Tigerzord se preferir maior velocidade de movimento e controle de espaco com projeteis.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (915, 4, 'Tutorial de Sistema de Barra de Super e Controles da Natsume', 'iniciante', 'Combate de Megazords', 'Feito pela Natsume com a mesma base fluida de Gundam Wing: Endless Duel, o jogo usa 4 botoes (Fraco, Forte, Arma/Especial e Agarrao/Dash) e uma barra de energia que libera o Super Ataque quando cheia (↓↘→↓↘→ + botao).\nDominar o dash rapido (→, →) seguido de ataques medios garante vitorias faceis contra monstros lentos.', '→, → (Dash) | ←, ← (Recuo) | Barra cheia -> ↓↘→↓↘→ + Botao (Super Ataque)');
