-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Mortal Kombat
-- ID no Catalogo: 933 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1993 | Desenvolvedora: Sculptured Software / Midway
-- Arquivo: sql/por_jogo/46_mortal_kombat.sql
-- Conteudos: 8 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (933, 'mortal-kombat', 'Mortal Kombat', 'Mortal Kombat: Kami Ken Kōrin Densetsu (JP)', 'luta', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1993, '1993-12-17', '1993-09-13', '1993-09-13', 'Sculptured Software / Midway', 'Acclaim Entertainment', 2, 'Port de SNES do primeiro Mortal Kombat com todos os 7 guerreiros originais completos (especiais e Fatalities), Goro, Shang Tsung, The Pit e o combate secreto contra Reptile.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (933, 1, 'Johnny Cage', 'Especiais e Fatality (SNES)', 'fatality', 'Green Bolt: ←, → + LP | Shadow Kick: ←, → + LK | Nut Punch: LP + BL | Fatality (colado): →, →, → + HP', 'Combate / "Finish Him"', 'Todos os golpes especiais e finalizacao de Johnny Cage na versao SNES.'),
    (933, 1, 'Kano', 'Especiais e Fatality (SNES)', 'fatality', 'Kano Ball: segurar BL e girar 360° (ou segurar LK 3s) | Knife Throw: ←, → + BL (segurar BL) | Fatality (colado): ←, ↓, → + LP', 'Combate / "Finish Him"', 'Rolamento veloz, arremesso de faca e finalizacao classica de Kano.'),
    (933, 1, 'Sub-Zero', 'Especiais e Fatality (Ice Shatter SNES)', 'fatality', 'Freeze: ↓, → + LP | Slide: ← + LP + LK + BL | Fatality (colado): ↓, →, ↓ + HP', 'Combate / "Finish Him"', 'Congela o rival, desliza por baixo de ataques altos e estilhaca no Fatality exclusivo de SNES.'),
    (933, 1, 'Sonya Blade', 'Especiais e Fatality (SNES)', 'fatality', 'Ring Toss: ←, ← + LP | Square Wave Punch: →, ← + HP | Leg Grab: ↓ + LP + LK + BL | Fatality (longe): →, →, ←, ← + BL', 'Combate / "Finish Him"', 'Aneis de energia, voadora teleguiada, tesoura de pernas e Beijo de Fogo.'),
    (933, 1, 'Raiden', 'Especiais e Fatality (SNES)', 'fatality', 'Lightning Bolt: ↓, → + LP | Teleport: ↓, ↑ | Torpedo: ←, ←, → | Fatality (colado): →, ←, ←, ← + HP', 'Combate / "Finish Him"', 'Relampago, teleporte instantaneo, investida voadora e descarga eletrica fatal.'),
    (933, 1, 'Liu Kang', 'Especiais e Fatality (SNES)', 'fatality', 'Fireball: →, → + HP | Flying Kick: →, → + HK | Fatality (qualquer dist.): segurar BL e girar →, ↓, ←, ↑, →, ↓', 'Combate / "Finish Him"', 'Bola de fogo, chute voador rapido e giro acrobatico com gancho finalizador.'),
    (933, 1, 'Scorpion', 'Especiais e Fatality (Toasty!)', 'fatality', 'Spear: ←, ← + LP | Teleport Punch: ↓, ← + HP | Fatality (sweep): segurar BL + ↑, ↑', 'Combate / "Finish Him"', 'Arpao ("Get over here!"), soco com teleporte e cranio flamejante.'),
    (933, 1, 'Todos os Lutadores', 'Stage Fatality (The Pit)', 'fatality', '↓ + Soco Alto (HP) ou Soco Baixo (LP) (Gancho/Uppercut)', 'Na fase The Pit, colado ao rival no "Finish Him"', 'Arremessa o adversario da ponte diretamente para o fundo do abismo de espinhos.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (933, 2, 'Condicao Secreta para Enfrentar Reptile', 'Fase The Pit (Modo 1 Jogador)', 'Controle 1', 'Quando uma silhueta cruzar a lua em The Pit: vencer os 2 rounds com Double Flawless Victory, SEM apertar Bloqueio nenhuma vez, e finalizar com Fatality', 'Mensagem de Reptile surge e voce desce ao fundo de The Pit', 'Inicia o combate oculto contra o ninja verde Reptile (que combina golpes de Scorpion e Sub-Zero).');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (933, 3, 'Detonado da Ilha de Shang Tsung: Endurance, Goro e Shang Tsung', 1, 'Torneio -> Endurance -> Goro -> Shang Tsung', 'dificil', '1. Lutas de Endurance (2 contra 1): Use chutes voadores recuados e ganchos (↓ + HP) para economizar energia para o segundo oponente.\n2. Sub-Chefe Goro: Nunca fique parado de perto; mantenha distancia media, pule por cima da bola de fogo verde com voadora de chute e recue imediatamente antes que ele agarre.\n3. Chefe Final Shang Tsung: Ele se transforma nos outros lutadores e dispara cranios flamejantes. Salte os cranios com voadora profunda e puna imediatamente quando ele tentar se transformar.', 'Para ativar a luta contra Reptile sem quebrar a regra de "nao usar Bloqueio", prefira Johnny Cage, Sub-Zero ou Raiden, cujos Fatalities nao usam o botao de Bloqueio.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (933, 4, 'Tutorial de Sobrevivencia e Padroes de Combate em MK1 (SNES)', 'iniciante', 'Controles e Combate', 'No primeiro Mortal Kombat, o gancho agachado (↓ + Soco Alto) e a rasteira (← + Chute Baixo) sao as armas mais fortes do jogo.\nSempre espere a CPU saltar em sua direcao para intercepta-la com um gancho limpo, ou bloqueie um ataque especial mal calculado (como o Torpedo de Raiden) para punicao garantida.', '↓ + HP (Uppercut/Gancho) | ← + LK (Rasteira) | L ou R (Bloqueio)');
