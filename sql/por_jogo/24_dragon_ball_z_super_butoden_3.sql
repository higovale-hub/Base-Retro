-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Dragon Ball Z: Super Butoden 3
-- ID no Catalogo: 347 | Sistema: SNES / Super Famicom | Regioes: JP, PAL
-- Tipo do Jogo: luta
-- Ano: 1994 | Desenvolvedora: TOSE
-- Arquivo: sql/por_jogo/24_dragon_ball_z_super_butoden_3.sql
-- Conteudos: 11 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (347, 'dragon-ball-z-super-butoden-3', 'Dragon Ball Z: Super Butoden 3', 'Dragon Ball Z: Chomutujeon (KR) / Dragon Ball Z: Ultime Menace (FR)', 'luta', 'SNES / Super Famicom', 'JP, PAL', 'Oficial Retail', 1994, '1994-09-29', NULL, '1995-03', 'TOSE', 'Bandai', 2, 'Terceiro titulo da serie Super Butoden focado na Saga Majin Buu (Goku, Majin Vegeta, Goten, Trunks, Majin Buu, Dabura, Kaioshin) e Future Trunks secreto.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (347, 1, 'Son Goku (Super Saiyajin)', 'Slashdown Kick, Flurry Kick, Super Kamehameha e Neo Meteor Smash', 'combo_tecnica', 'Slashdown Kick: ↓→ + K | Jump Knee: →↓→ + P | Flurry Kick: ←↓→ + K | Scissor Kick: ←↓→ + P | Giant Swing (perto): →←→ + P | SUPER Kamehameha: ←(seg), → + A | SUPER Super Kamehameha: ↓←→ + A | METEOR Neo Meteor Smash (perto): ←↓→ + X', 'Tela dividida / curta distancia', 'Arsenal completo de Goku na Saga Buu com Giant Swing e Neo Meteor Smash.'),
    (347, 1, 'Majin Vegeta', 'Needle Block, Super Dash, Big Bang, Final Flash e Galick Gunfire', 'combo_tecnica', 'Needle Block: ↓→ + P | Super Dash: →↓→ + K | Driving Elbow: ↓← + P | Buster Launcher: →←→ + P | Ground Explosion: ↓←→ + A | SUPER Big Bang: ↓→ + A | SUPER Final Flash: ←(seg), → + A | METEOR Galick Gunfire (perto): ←↓→ + X', 'Tela dividida / curta distancia', 'Ataques explosivos de altissimo dano caracteristicos da fase Majin de Vegeta.'),
    (347, 1, 'Son Gohan (Super Saiyajin)', 'Bakuretsu Punch, Jet Upper, Super Kamehameha e Super Dragon Flight', 'combo_tecnica', 'Bakuretsu Punch: ↓→ + P | Jet Upper: →↓→ + P | Flail Sobat: ←↓→ + K | Consecutive Blast: ←↓→ + A | SUPER Masenko / Super Kamehameha: ←(seg), → + A | METEOR Super Dragon Flight (perto): ←↓→ + X', 'Tela dividida / curta distancia', 'Gohan adulto com ganchos rapidos e Meteor Smash de altissimo impacto.'),
    (347, 1, 'Goten (Super Saiyajin)', 'Dash Straight, Kamehameha Rush e Super Rush Attack', 'combo_tecnica', 'Dash Straight: ↓→ + P | Kamehameha Rush: →↓→ + P | Consecutive Blast: ←↓→ + A | SUPER Super Kamehameha: ←(seg), → + A | METEOR Super Rush Attack (perto): ←↓→ + X', 'Hitbox pequena e agil', 'Pequeno e veloz, dificil de acertar com golpes altos e forte em pressao curta.'),
    (347, 1, 'Kid Trunks (Super Saiyajin)', 'Slash Upper, Rolling Smash, Burning Attack e Swift Rush', 'combo_tecnica', 'Slash Upper: ↓→ + P | Rolling Smash: →↓→ + K | Consecutive Blast: ←↓→ + A | SUPER Burning Attack / Buster Cannon: ←(seg), → + A | METEOR Swift Rush (perto): ←↓→ + X', 'Hitbox pequena e agil', 'Chutes giratorios ageis e projeteis rapidos na saga Majin Buu.'),
    (347, 1, 'Android 18 (#18)', 'Palm Smash, Spike Liner, Triangle Kick e Deadly Dance', 'combo_tecnica', 'Palm Smash: ↓→ + P | Spike Liner: →↓→ + K | Triangle Kick: na parede → + K | Double Kick: →←→ + K | Energy Blast: ↓←→ + A | SUPER Power Beam: ←(seg), → + A | METEOR Deadly Dance (perto): ←↓→ + X', 'Mobilidade nas bordas', 'Combate tecnico agil com pulo na parede e combo Deadly Dance.'),
    (347, 1, 'Kaioshin (Supreme Kai)', 'Teleport Slash, Energy Shock Wave e Mystic Bind Attack', 'combo_tecnica', 'Teleport Slash: ↓→ + P | Energy Shock Wave: ↓←→ + A | Consecutive Blast: ←↓→ + A | SUPER Energy Sphere Barrage: ←(seg), → + A | METEOR Mystic Bind (perto): ←↓→ + X', 'Especialista em teleporte e Ki', 'Controla a arena com teleporte repentino e rajadas de esferas de energia.'),
    (347, 1, 'Dabura', 'Lift Upper, Beat Fire, Stone Spit e Hell''s Flame Blast', 'combo_tecnica', 'Lift Upper: ↓→ + P | Beat Fire: →↓→ + P | Stone Spit (Cuspe Petrificante): ↓←→ + A | Consecutive Blast: ←↓→ + A | SUPER Hell''s Flame Blast: ←(seg), → + A | METEOR Sword & Flame (perto): ←↓→ + X', 'Rei dos Demonios', 'Alcance longo com fogo, espada e cuspe que imobiliza o adversario.'),
    (347, 1, 'Majin Buu', 'Roll Attack, Stomach Bounce, Chocolate Beam e Angry Explosion', 'combo_tecnica', 'Roll Attack: ↓→ + K | Stomach Bounce: →↓→ + P | Chocolate Beam: ↓←→ + A | SUPER Angry Explosion / Planet Burst: ←(seg), → + A | METEOR Buu Buu Ball Rush (perto): ←↓→ + X', 'Dano alto e hitbox larga', 'Ataques comicos de largo alcance, raio de chocolate e explosao massiva.'),
    (347, 1, 'Future Trunks (Secreto)', 'Flash Dash, Sliding Kick, Burning Attack, Finish Buster e Sword Rush', 'combo_tecnica', 'Flash Dash: ↓→ + P | Rolling Smash: →↓→ + K | Burning Attack: ↓←→ + A | SUPER Finish Buster: ←(seg), → + A | METEOR Sword Rush (perto): ←↓→ + X', 'Apos codigo ↑, X, ↓, B, L, Y, R, A na abertura', 'Combina velocidade elevada com projeteis poderosos e combos rapidos.'),
    (347, 1, 'Todos os Guerreiros', 'Carregamento de Ki, Voo e Dash Rapido', 'habilidade', 'Carregar Ki: Y + B | Subir/Descer (Voar): X | Dash Frente/Tras: L ou R | Beam Struggle: apertar A rapido', 'Durante toda a partida', 'Ritmo acelerado permitindo cancelar golpes normais em rajadas de Ki.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (347, 2, 'Desbloquear Future Trunks', 'Tela de Abertura (rostos de Goku e Vegeta alternando)', 'Controle 1', '↑, X, ↓, B, L, Y, R, A', 'Som de corte de espada confirma o codigo', 'Libera Future Trunks (de cabelos compridos/armadura) na tela de selecao de personagens.'),
    (347, 2, 'Power-Up Pre-Luta (Aura Carregada)', 'Tela de dialogo antes do inicio do round', 'Controle 1', '↓, X, ↑, R', 'Personagem brilha com aura fortalecida', 'Inicia o combate ja em estado energizado com vantagem de Ki/poder.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (347, 3, 'Detonado do Torneio Tenkaichi Budokai (Saga Buu)', 1, 'Modo 1P / Tenkaichi Tournament', 'medio', '1. Diferente de Super Butoden 2, o 3º jogo foca em combates diretos (Modo 1P, VS e Torneio de 8 lutadores), sem modo historia textual.\n2. Dabura e Majin Buu tem ataques de medio alcance que surpreendem: use o Dash veloz (L/R) para passar por baixo ou por cima dos projeteis e castigar com Meteor Smash.\n3. Libere Future Trunks com o codigo na abertura para ter um dos personagens mais ageis e equilibrados do elenco.', 'Use o codigo ↓, X, ↑, R antes de lutas dificeis no Torneio para comecar com aura energizada.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (347, 4, 'Tutorial de Ritmo Rapido e Troca de Planos Aereos em Super Butoden 3', 'iniciante', 'Combate Aereo e Dash', 'Super Butoden 3 e o mais rapido da trilogia: voce pode cancelar golpes normais diretamente em rajadas de Ki e alternar rapidamente entre chao e ceu com X.\nUse o carregamento de Ki (Y + B) em pausas curtas para manter sempre energia disponivel para rebater Super Ataques.', 'Y + B (Carregar Ki) | X (Subir/Descer) | L/R (Dash)');
