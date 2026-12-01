-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Mega Man X2
-- ID no Catalogo: 892 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: ação/plataforma
-- Ano: 1994 | Desenvolvedora: Capcom
-- Arquivo: sql/por_jogo/43_mega_man_x2.sql
-- Conteudos: 3 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (892, 'mega-man-x2', 'Mega Man X2', 'Rockman X2 (JP)', 'ação/plataforma', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1994, '1994-12-16', '1995-01', '1995-11-18', 'Capcom', 'Capcom', 1, 'Sequencia com chip Cx4 no SNES trazendo Air Dash, X-Hunters, coleta das partes de Zero, Giga Crush e o lendario golpe secreto Shoryuken!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (892, 1, 'X (Armadura Completa)', 'Shoryuken Secreto (Dragon Punch)', 'tecnica_secreta', '→, ↓, ↘ + Y (Tiro)', 'Vida 100% cheia, no chao, apos coletar a capsula secreta em X-Hunter Stage 2', 'Golpe flamejante ascendente de Street Fighter que elimina praticamente qualquer chefe ou inimigo em 1 unico acerto!'),
    (892, 1, 'X (Botas e Bracos X2)', 'Air Dash e Tiro Duplo Carregado', 'habilidade', 'A no ar (Air Dash) | Segurar Y para carregar dois disparos consecutivos de plasma', 'Apos pegar as capsulas de pernas (Overdrive Ostrich) e bracos (Wheel Gator)', 'Permite cruzar abismos no ar e dobrar o poder de fogo do X-Buster.'),
    (892, 1, 'X (Peitoral X2)', 'Giga Crush (Ataque de Tela Inteira)', 'magia_item', 'Equipar Giga Crush no menu e apertar Y quando a barra especial encher', 'Enche recebendo dano com o peitoral da armadura', 'Explosao energetica massiva que destrói todos os inimigos na tela instantaneamente.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (892, 2, 'Password Completo (Todos os Upgrades + Partes de Zero)', 'Menu Principal -> Tela de Password', 'Controle 1', '1172 3367 6182 3246 (X-Hunter Stage 1 com todos upgrades) | 8377 8143 6822 7651 (Com partes de Zero)', 'Carrega na fortaleza X-Hunter com tudo completo', 'Evita repetir a coleta de todos os Heart Tanks, Sub-Tanks e partes da armadura.'),
    (892, 2, 'Truque de Password com Shoryuken ja Ativado', 'Tela de Password (apos digitar o password completo acima)', 'Controle 1', 'Posicionar o cursor em "Start", segurar ↓ + ← no D-Pad e, mantendo segurado, apertar e segurar R, B e Y', 'Jogo inicia ja com o Shoryuken desbloqueado', 'Contorna a limitacao do sistema de passwords para iniciar direto com o Shoryuken pronto!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (892, 3, 'Detonado: Ordem Exata dos 8 Mavericks, Partes de Zero e Capsula do Shoryuken', 1, '8 Mavericks -> X-Hunters (Violen, Serges, Agile) -> Sigma', 'medio', '1. Ordem ideal de fraquezas dos 8 Mavericks:\n   - Overdrive Ostrich (X-Buster) -> ganha Sonic Slicer\n   - Wire Sponge (fraco a Sonic Slicer) -> ganha Strike Chain\n   - Wheel Gator (fraco a Strike Chain) -> ganha Spin Wheel\n   - Bubble Crab (fraco a Spin Wheel) -> ganha Bubble Splash\n   - Flame Stag (fraco a Bubble Splash) -> ganha Speed Burner\n   - Morph Moth (fraco a Speed Burner) -> ganha Silk Shot\n   - Magna Centipede (fraco a Silk Shot) -> ganha Magnet Mine\n   - Crystal Snail (fraco a Magnet Mine) -> ganha Crystal Hunter.\n2. X-Hunters: Derrote Violen, Serges e Agile nas salas secretas das fases (onde o icone deles aparece no mapa) para recuperar todas as 3 partes de Zero e evitar enfrenta-lo como chefe!\n3. Shoryuken: Com todas as armaduras, coracoes e sub-tanks, entre em X-Hunter Stage 2 com vida cheia, suba a escada acima da sala com blocos de espinhos usando Air Dash + Crystal Hunter/Speed Burner e entre na capsula do Dr. Light.', 'Usar o Speed Burner carregado no ar da um impulso extra horizontal que facilita muito chegar a capsula do Shoryuken!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (892, 4, 'Tutorial de Speed Burner Aereo e Localizacao das 4 Capsulas de Armadura', 'intermediario', 'Upgrades e Movimentacao', 'As 4 capsulas de Mega Man X2 ficam em:\n- Pernas (Air Dash): Overdrive Ostrich (na pista de dunas, quebrando parede com Spin Wheel).\n- Bracos (Tiro Duplo): Wheel Gator (no comeco da fase, usando Air Dash + Strike Chain).\n- Capacete (Item Tracer): Crystal Snail (no buraco perto do final, quebrando parede oculta).\n- Peitoral (Giga Crush): Morph Moth (no solo abaixo do teto de sucata, quebrando com Spin Wheel).', 'A no ar (Air Dash) | Speed Burner carregado (Dash flamejante)');
