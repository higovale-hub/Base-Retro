-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Mega Man X
-- ID no Catalogo: 890 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: ação/plataforma
-- Ano: 1993 | Desenvolvedora: Capcom
-- Arquivo: sql/por_jogo/42_mega_man_x.sql
-- Conteudos: 3 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (890, 'mega-man-x', 'Mega Man X', 'Rockman X (JP)', 'ação/plataforma', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1993, '1993-12-17', '1994-01', '1994-05-01', 'Capcom', 'Capcom', 1, 'Evolucao 16-bit de Mega Man com Dash, Wall Kick, capsulas de armadura do Dr. Light, ordem de fraquezas dos Mavericks e o Hadouken secreto.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (890, 1, 'X (Armadura Completa)', 'Hadouken Secreto', 'tecnica_secreta', '↓, ↘, → + Y (Tiro)', 'Vida 100% cheia, no chao, apos pegar a capsula do Dr. Light em Armored Armadillo', 'Dispara a lendaria bola de fogo de Street Fighter, eliminando quase qualquer inimigo ou chefe (inclusive Sigma) com um unico acerto.'),
    (890, 1, 'X (Botas de Chill Penguin)', 'Dash e Dash Jump', 'habilidade', 'A (ou dois toques para frente) + B (Pulo)', 'Apos coletar a capsula de pernas na fase de Chill Penguin', 'Aumenta drasticamente a velocidade horizontal e a distancia dos saltos, essencial para alcancar itens e esquivar de chefes.'),
    (890, 1, 'X (Bracos / X-Buster Upgrade)', 'Armas Especiais Carregadas', 'magia_item', 'Segurar Y com arma de Maverick equipada e soltar', 'Apos coletar o upgrade de bracos (ou derrota de Zero)', 'Libera versoes avancadas das armas, como invencibilidade temporaria com Chameleon Sting carregado ou escudo giratorio com Rolling Shield.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (890, 2, 'Password 100% (Todos os Upgrades e Chefes)', 'Menu Principal -> Tela de Password', 'Controle 1', '2653 3858 7584 (alternativa: 5583 4618 5824)', 'Grade aceita e inicia na fase de Sigma / mapa completo', 'Carrega o jogo com todos os 8 Mavericks derrotados, 8 Heart Tanks, 4 Sub-Tanks e todas as 4 partes da Armadura (pronto para pegar o Hadouken).');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (890, 3, 'Detonado: Ordem Ideal dos 8 Mavericks e Passo a Passo do Hadouken', 1, '8 Mavericks + Capsula Secreta do Hadouken (Armored Armadillo)', 'medio', '1. Ordem recomendada de chefes e fraquezas:\n   - Chill Penguin (X-Buster + pegue as Botas de Dash) -> ganha Shotgun Ice\n   - Spark Mandrill (fraco a Shotgun Ice) -> ganha Electric Spark\n   - Armored Armadillo (fraco a Electric Spark) -> ganha Rolling Shield\n   - Launch Octopus (fraco a Rolling Shield) -> ganha Homing Torpedo\n   - Boomer Kuwanger (fraco a Homing Torpedo) -> ganha Boomerang Cutter\n   - Sting Chameleon (fraco a Boomerang Cutter) -> ganha Chameleon Sting\n   - Storm Eagle (fraco a Chameleon Sting) -> ganha Storm Tornado (congela a lava de Flame Mammoth!)\n   - Flame Mammoth (fraco a Storm Tornado) -> ganha Fire Wave.\n2. Passo a passo do Hadouken: Apos coletar todos os 8 Heart Tanks, 4 Sub-Tanks (cheios!), 4 partes da Armadura e vencer os 8 Mavericks, entre na fase de Armored Armadillo, chegue ao penhasco elevado logo antes da porta do chefe (com vida cheia), pule no abismo e morra 4 vezes. Na 5ª vez que subir naquela plataforma, a capsula do Dr. Light aparecera concedendo o Hadouken.', 'O sistema de passwords NAO salva o Hadouken. Voce precisa obte-lo e concluir a Fortaleza de Sigma na mesma sessao de jogo.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (890, 4, 'Tutorial de Wall Kick, Dash Jump e Localizacao das 4 Capsulas de Armadura', 'iniciante', 'Movimentacao e Upgrades', '1. Wall Kick + Dash: Pressionar Dash (A) junto com Pulo (B) enquanto desliza numa parede lanca X muito mais longe horizontalmente.\n2. As 4 Capsulas do Dr. Light:\n   - Pernas (Dash): Fase de Chill Penguin (no caminho principal, impossivel perder).\n   - Capacete (Quebra blocos acima): Fase de Storm Eagle (no alto de uma torre destruivel).\n   - Peitoral (Reduz dano pela metade): Fase de Sting Chameleon (a esquerda da caverna de pedras que caem).\n   - Bracos (Carrega armas especiais): Fase de Flame Mammoth (quebre blocos no teto usando o Capacete — ou receba de Zero na Fortaleza de Sigma).', 'A (Dash) | B (Pulo/Wall Kick) | Y (Tiro/Carregar) | L/R (Trocar Arma)');
