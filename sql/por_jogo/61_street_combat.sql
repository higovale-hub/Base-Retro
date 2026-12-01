-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Street Combat
-- ID no Catalogo: 1391 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1992 | Desenvolvedora: Atelier Double
-- Arquivo: sql/por_jogo/61_street_combat.sql
-- Conteudos: 8 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1391, 'street-combat', 'Street Combat', 'Ranma ½: Chōnai Gekitōhen (JP)', 'luta', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1992, '1992-03-27', '1993-04', '1993-07', 'Atelier Double', 'Irem', 2, 'Adaptacao ocidental americanizada do primeiro jogo de luta de Ranma 1/2 no Super Famicom (Chounai Gekitou Hen), trocando os personagens por lutadores de rua.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1391, 1, 'Steven (Civil e Armadura Azul)', 'Flailing Circle, Rapid Punches e Energy Blast', 'golpe_especial', 'Civil: Rolling Elbow (← + B), Combo (↓ + B) | Armadura Azul: Rolling Kick (← + B), Special Spin (A), Rapid Punches (tocar Y 2x), Energy Blast (Y + B)', 'Unico jogavel no modo 1P (alterna formas)', 'Localizacao de Ranma (Masculino/Feminino) com combos rapidos e rajada de energia.'),
    (1391, 1, 'Tyrone', 'Fireball, Rushing Tackle e Knife Chop', 'golpe_especial', 'Fireball: A | Rushing Tackle: B + Y | Knife Chop: ↑ + Y', 'Disponivel no modo VS / via codigo', 'Localizacao de Genma Panda, usando investidas pesadas e bola de fogo.'),
    (1391, 1, 'Dozo', 'Leaping Baton, Flurry of Petals, Ribbon Strike e Ball Throw', 'golpe_especial', 'Leaping Baton: A | Flurry of Petals: B + Y | Ribbon Strike: tocar Y 2x | Thousand Baton: ↑ + Y, Y | Ball Throw: X, Y', 'Disponivel no modo VS / via codigo', 'Localizacao de Kodachi Kuno, com ataques acrobaticos e golpes multiplos.'),
    (1391, 1, 'G.I. Jim', 'Lightning Sword Slash, Racing Dust Cloud e Multi-Strike', 'golpe_especial', 'Lightning Sword: A | Racing Dust Cloud: B + Y | Sword Slashes: ←/↑/↓ + B | Multi-Strike: tocar Y 2x', 'Disponivel no modo VS / via codigo', 'Localizacao de Tatewaki Kuno, especializado em cortes rapidos de longo alcance.'),
    (1391, 1, 'Helmut', 'Pineapple Toss, Extended Scissors e Flame Breath', 'golpe_especial', 'Pineapple Toss: A | Extended Scissors: B + Y | Flame Breath: ↑ + B | Flailing Circle: pular para tras + tocar Y 2x', 'Disponivel no modo VS / via codigo', 'Localizacao do Diretor Kuno com abacaxis explosivos e baforada flamejante.'),
    (1391, 1, 'Lita', 'Sword Slash e Rushing Bonbori Strike', 'golpe_especial', 'Sword Slash: A | Rushing Bonbori Strike: B + Y (versao fortalecida no modo VS)', 'Disponivel no modo VS / via codigo', 'Localizacao de Shampoo, extremamente veloz em ataques diretos.'),
    (1391, 1, 'C.J. (Chefe Final)', 'Bandana Throw, Ground Blast, Belt Lash e Aura Blast', 'golpe_especial', 'Bandana Throw: A | Ground Blast (Bakusai Tenketsu): B + Y | Upwards Belt Lash: ← + Y | Aura Blast: tocar Y 2x rapido', 'Chefe Final / Jogavel no VS via codigo', 'Localizacao de Ryoga Hibiki, sendo o chefe mais forte da campanha.'),
    (1391, 1, 'Happy (Chefe Oculto)', 'Happo-Energy Blast, Aura Enlargement e Jumping Uppercut', 'golpe_especial', 'Energy Blast: A | Aura Enlargement: B + Y | Jumping Uppercut: ↑ + Y', 'Oculto / VS via codigo L + R + A', 'Localizacao de Happosai/Cologne com golpes de energia de alta prioridade.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1391, 2, 'Desbloquear Personagens Ocultos no Modo VS', 'Tela de Titulo -> Destacar "Vs Mode"', 'Controle 1', 'Segurar L + R e pressionar A', 'Personagens chefes (C.J. e Happy) liberados', 'Permite selecionar os chefes ocultos no modo Versus de 2 jogadores.'),
    (1391, 2, 'Trocar Lutador no Modo 1 Jogador', 'Tela VS antes da luta (1P)', 'Controle 1', 'Segurar L + R e pressionar ← ou →', 'Personagem controlado alterna na tela VS', 'Permite trocar o lutador selecionado no meio da campanha de 1 jogador.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1391, 3, 'Detonado da Campanha de Street Combat', 1, 'Torneio de Rua (Steven ate C.J.)', 'facil', '1. Aproveite o truque de L + R + ←/→ na tela VS caso encontre um confronto desfavoravel.\n2. A maioria dos inimigos da CPU cai facilmente em ataques aereos seguidos de golpe especial (B + Y).\n3. Mantenha a guarda alta contra ataques de longo alcance e use projeteis (A) para forcar o adversario a pular.', 'Street Combat e uma curiosidade historica: na versao japonesa original (Ranma 1/2: Chounai Gekitou Hen), os sprites sao dos personagens do anime.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1391, 4, 'Tutorial de Controles Basicos e Uso dos Botoes Especiais', 'iniciante', 'Controles', 'Por derivar da primeira engine de Ranma 1/2 no SNES, Street Combat usa ataques especiais diretos em botoes dedicados (A, B + Y e toque duplo em Y) e troca de personagem via L + R na tela VS.', 'Y (Soco) | B (Chute) | X (Pulo) | A (Especial) | B + Y (Super Tecnica) | L/R (Bloqueio)');
