-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Battle Blaze
-- ID no Catalogo: 95 | Sistema: SNES / Super Famicom | Regioes: JP, NA
-- Tipo do Jogo: luta
-- Ano: 1992 | Desenvolvedora: Aicom
-- Arquivo: sql/por_jogo/03_battle_blaze.sql
-- Conteudos: 6 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (95, 'battle-blaze', 'Battle Blaze', NULL, 'luta', 'SNES / Super Famicom', 'JP, NA', 'Oficial Retail', 1992, '1992-05-01', '1994-01', NULL, 'Aicom', 'American Sammy', 2, 'Jogo de luta medieval fantastico de espada e machado no SNES, focado no heroi Kerrel (empunhando a espada de seu pai Durill) contra os 5 campeoes do reino de Virg e o demonio Autarch.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (95, 1, 'Kerrel (Faud no Japao)', 'Espada Larga de Durill, Investida e Onda de Lamina', 'golpe_especial', 'Ataque Fraco/Forte com a espada + comandos direcionais para estocada longa e projetil cortante', 'Protagonista (Hero Mode e Battle Mode)', 'Heroi equilibrado com excelente alcance horizontal na espada larga.'),
    (95, 1, 'Shnouzer (Shazzer no Japao)', 'Salto Feroz e Garras da Montanha', 'golpe_especial', 'Ataques em mergulho veloz e garras de curto/medio alcance via direcional + Ataque', 'Disponivel no Battle Mode / Cheat Menu', 'Lider reptiliano das feras da montanha com saltos agressivos.'),
    (95, 1, 'Adrick (Werleck no Japao)', 'Lamina Sombria de Longo Alcance', 'golpe_especial', 'Cortes longos com espada sombria + estocadas pesadas de alta prioridade', 'Disponivel no Battle Mode / Cheat Menu', 'Cavaleiro de Naxus com um dos maiores alcances de arma do jogo.'),
    (95, 1, 'Gustoff', 'Mangual Pesado (Flail) e Golpe Esmagador', 'golpe_especial', 'Golpes lentos porem devastadores com mangual pesado via direcional + Ataque Forte', 'Disponivel no Battle Mode / Cheat Menu', 'Meio-orc tanque capaz de arrancar enorme quantidade de vida em um acerto.'),
    (95, 1, 'Tesya (Filea no Japao)', 'Adagas Velozes e Esquiva Acrobatica', 'golpe_especial', 'Cortes rapidissimos com adagas e saltos ageis para pressionar inimigos lentos', 'Disponivel no Battle Mode / Cheat Menu', 'Guerreira mais rapida do reino, compensando o curto alcance com velocidade.'),
    (95, 1, 'Lang (2P) e Autarch (Chefe Final)', 'Espelho de Kerrel e Magias Demoniacas do Chefe Final', 'golpe_especial', 'Lang: mesma tecnica de Kerrel em paleta alternativa no modo 2P | Autarch (Chefe Final): ataques demoniacos de alcance extremo e alta resistencia', 'Lang no 2P VS / Autarch chefe final', 'Encerra o elenco medieval de Battle Blaze com duelo contra o demonio Autarch.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (95, 2, 'Menu Cheat (Escolher Qualquer Lutador, Fase e Musica)', 'Tela de Titulo -> Options (segurando Select + Start)', 'Controle 1', '1) Na tela titulo segurar Select + apertar Start | 2) Nas opcoes segurar R e pressionar: ↑ + X, → + A, ↓ + B, ← + Y', 'Opcoes extras de selecao aparecem', 'Permite selecionar qualquer lutador, cenario e musica livremente.'),
    (95, 2, 'Menu de Continues Infinitos', 'Tela de Titulo -> Options (segurando Select + Start)', 'Controle 1', '1) Segurar Select + Start na tela titulo | 2) Segurar L e pressionar: ↑ + X, ← + Y, ↓ + B, → + A', 'Continues infinitos habilitados', 'Ativa continues ilimitados para concluir a campanha sem Game Over.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (95, 3, 'Detonado do Torneio de Virg ate o Chefe Autarch', 1, 'Modo Hero (Kerrel) -> 5 Campeoes -> Autarch', 'medio', '1. Em Battle Blaze, a distancia da arma e decisiva: mantenha-se na ponta maxima da espada de Kerrel para acertar inimigos pesados como Gustoff e Shnouzer antes que eles ataquem.\n2. Ative o codigo de Continues Infinitos nas opcoes se estiver tendo dificuldade contra os chefes finais.\n3. No modo Battle (VS), todos os 5 campeoes (alem de Lang) ficam disponiveis para jogar com amigos.', 'A mecanica lembra um precursor simples de jogos de duelo com armas pesadas onde bloqueio e alcance valem mais que velocidade.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (95, 4, 'Tutorial de Alcance de Armas e Menu Secreto de Opcoes', 'iniciante', 'Controles Battle Blaze', 'Segurar Select + Start na tela de titulo abre o menu de opcoes oculto onde os dois principais codigos do jogo (Selecao Livre e Continues Infinitos) sao inseridos. Em combate, respeite o tempo de recuperacao lento das armas pesadas.', 'Titulo: Segurar Select + Start -> Menu de Opcoes');
