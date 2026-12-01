-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Bishoujo Senshi Sailor Moon S: Jougai Rantou!? Shuyaku Soudatsusen
-- ID no Catalogo: 142 | Sistema: Super Famicom | Regioes: JP
-- Tipo do Jogo: luta
-- Ano: 1994 | Desenvolvedora: Arc System Works
-- Arquivo: sql/por_jogo/06_sailor_moon_s_shuyaku_soudatsusen.sql
-- Conteudos: 9 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (142, 'sailor-moon-s-shuyaku-soudatsusen', 'Bishoujo Senshi Sailor Moon S: Jougai Rantou!? Shuyaku Soudatsusen', NULL, 'luta', 'Super Famicom', 'JP', 'Oficial Retail', 1994, '1994-12-16', NULL, NULL, 'Arc System Works', 'Angel', 2, 'Surpreendente jogo de luta competitivo desenvolvido pela Arc System Works no Super Famicom, estrelado pelas Sailor Senshi com comandos precisos, Desperation Moves e modo Auto.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (142, 1, 'Sailor Moon', 'Moon Tiara, Spiral Heart, Sonic Cry e Silver Crystal (Desperation)', 'combo_tecnica', 'Moon Tiara Action: ↓↘→ + P | Moon Spiral Heart Attack: ↓↘→ + K | Sonic Cry: ↓↙← + P | Dash Jump: →→, ↑ | DESPERATION Ginsuishou Hatsudou: ↓↘→↓↘→ + P forte (X)', 'Desperation com vida critica ou <10s finais', 'Estilo equilibrado com tiara projetil e o devastador Cristal de Prata.'),
    (142, 1, 'Sailor Mercury', 'Shabon Spray, Aqua Mirage, Break Step e Water Bullet', 'combo_tecnica', 'Shabon Spray: ↓↘→ + P | Mercury Aqua Mirage: ↓↘→ + K | Reverse Break Step: ↓↙← + K | Triangle Jump na parede | DESPERATION Water Bullet: ↓↘→↓↘→ + K', 'Desperation com vida critica ou <10s finais', 'Agil e defensiva, com bolhas de controle e chute acrobatico.'),
    (142, 1, 'Sailor Mars', 'Fire Soul Bird, Snake Fire, Fire Heel Drop e Mars Snake Flare', 'combo_tecnica', 'Fire Soul Bird: ↓↘→ + P | Mars Snake Fire: ↓↘→ + K | Fire Heel Drop: →↓↘ + K | DESPERATION Mars Snake Flare: ↓↘→↓↘→ + K', 'Desperation com vida critica ou <10s finais', 'Ofensiva com passaros de fogo e chute descendente antiaereo.'),
    (142, 1, 'Sailor Jupiter', 'Supreme Thunder, Coconut Cyclone, Double Axel e Lightning Strike', 'combo_tecnica', 'Supreme Thunder: ↓↘→ + P | Jupiter Coconut Cyclone: ↓↘→ + K | Jupiter Double Axel: →↓↘ + K | DESPERATION Lightning Strike: ↓↘→↓↘→ + P', 'Desperation com vida critica ou <10s finais', 'Maior forca fisica e excelentes arremessos (Power Bomb / Giant Swing).'),
    (142, 1, 'Sailor Venus', 'Crescent Beam, Love-Me Chain, Wink Chain Sword e Love & Beauty Shock', 'combo_tecnica', 'Crescent Beam: ↓↘→ + P | Venus Love-Me Chain: ↓↘→ + K | Venus Wink Chain Sword: ↓↙← + P | DESPERATION Venus Love & Beauty Shock: ↓↘→↓↘→ + P', 'Desperation com vida critica ou <10s finais', 'Longo alcance com correntes energeticas e feixe rapido Crescent Beam.'),
    (142, 1, 'Sailor Chibi Moon', 'Pink Sugar Heart, Swinging Marshmallow e Luna-P Attack', 'combo_tecnica', 'Pink Sugar Heart Attack: ↓↘→ + P | Swinging Marshmallow: ↓↘→ + K | Slide: ↓ + K forte | Pulo Duplo | DESPERATION Luna-P Attack: ↓↘→↓↘→ + P', 'Hitbox minuscula + Pulo Duplo', 'Pequena, veloz e dificil de acertar, com bola gigante Luna-P.'),
    (142, 1, 'Sailor Uranus', 'World Shaking, Space Sword Blaster, Gaia Crash e Destructive Carnival', 'combo_tecnica', 'World Shaking: ↓↘→ + P | Space Sword Blaster: ↓↘→ + K | Diving Gaia Crash (perto): →↓↘ + P | Slide: ↓ + K forte | DESPERATION Destructive Carnival: ↓↘→↓↘→ + P', 'Top-tier competitiva', 'Tremendo controle de espaco com terremoto World Shaking e espada espacial.'),
    (142, 1, 'Sailor Neptune', 'Deep Submerge, Submarine Reflection, Splash Upper e Tidal Wave', 'combo_tecnica', 'Deep Submerge: ↓↘→ + P | Submarine Reflection: ↓↘→ + K | Splash Upper: →↓↘ + P | Air Dash | DESPERATION Submarine Tidal Wave: ↓↘→↓↘→ + K', 'Possui Air Dash', 'Projeteis aquaticos amplos e grande mobilidade aerea.'),
    (142, 1, 'Sailor Pluto', 'Dead End Scream, Chronos Typhoon, Sphere Boundary e Garnet Ball', 'combo_tecnica', 'Dead End Scream: ↓↘→ + P | Chronos Typhoon: ↓↘→ + K | Sphere Boundary: ↓↙← + P | DESPERATION Time Stop / Garnet Ball: ↓↘→↓↘→ + P', 'Top-tier competitiva', 'Enorme alcance com o cetro Garnet Rod e golpes de controle temporal.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (142, 2, 'Modo AUTO (Especiais e Supers em 1 Botao)', 'Tela de Configuracao de Controle (antes da luta)', 'Controle 1 e 2', 'Alterar a configuracao de "NRML" para "AUTO" (L/R + botao dispara especiais; L + R dispara Desperation Move)', 'Indicador muda para AUTO', 'Permite disparar golpes especiais e Desperation Moves instantaneamente sem fazer meias-luas (banido em torneios competitivos).');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (142, 3, 'Detonado do Modo 1P e Dicas Competitivas', 1, '9 Sailor Senshi (Inner & Outer Senshi)', 'medio', '1. O elenco conta com Moon, Mercury, Mars, Jupiter, Venus, Chibi Moon, Uranus, Neptune e Pluto — cada uma com velocidade, alcance e hitboxes muito distintas.\n2. Sailor Uranus e Sailor Pluto possuem excelente controle de espaco e prioridade de golpes, sendo muito fortes para zerar o modo 1P sem perder rounds.\n3. Fique atento ao dano elevadissimo dos Desperation Moves quando a CPU ficar com pouca vida: defenda e puna no tempo de recuperacao.', 'Por ter sido desenvolvido pela Arc System Works (criadora de Guilty Gear), o jogo possui comunidade competitiva ativa ate hoje!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (142, 4, 'Tutorial de Controles e Cancelamentos (Arc System Works)', 'intermediario', 'Fundamentos Competitivos', 'Layout padrao de 4 botoes no SNES: Y (Soco Fraco), X (Soco Forte), B (Chute Fraco), A (Chute Forte).\nOs arremessos sao executados de perto com ← ou → + Soco Forte ou Chute Forte. Evite depender do modo AUTO se quiser dominar o timing real de combos e punicoes.', 'Y (LP) | X (HP) | B (LK) | A (HK) | ←/→ + X ou A (Arremesso)');
