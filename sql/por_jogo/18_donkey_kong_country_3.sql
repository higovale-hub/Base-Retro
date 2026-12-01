-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Donkey Kong Country 3: Dixie Kong's Double Trouble!
-- ID no Catalogo: 324 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: plataforma
-- Ano: 1996 | Desenvolvedora: Rare
-- Arquivo: sql/por_jogo/18_donkey_kong_country_3.sql
-- Conteudos: 2 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (324, 'donkey-kong-country-3', 'Donkey Kong Country 3: Dixie Kong''s Double Trouble!', 'Super Donkey Kong 3: Nazo no Krems Shima (JP, KR)', 'plataforma', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1996, '1996-11-23', '1996-11-18', '1996-12-13', 'Rare', 'Nintendo', 2, 'Terceiro capitulo da trilogia da Rare no SNES com Dixie e Kiddy Kong, exploracao livre de mapa com barcos/hovercraft, Irmaos Urso, Krematoa e sistema de codigos por palavras.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (324, 1, 'Kiddy Kong', 'Water Skip (Quicar na Agua) e Quebrar Pisos', 'habilidade', 'Rolar com Y em direcao a agua e pressionar B no exato toque na superficie | Ser arremessado por Dixie com A -> ↓ + Y', 'Jogando com Kiddy Kong', 'Permite quicar sobre a superficie da agua para alcancar segredos e quebrar pisos rachados quando arremessado por Dixie.'),
    (324, 1, 'Ellie / Enguarde / Squitter / Parry', 'Habilidades dos Novos Animais', 'habilidade', 'Ellie (Elefante): Y (Sugar barris/agua e disparar) | Squawks: Y (Cuspir ovos)', 'Transformado no animal', 'Ellie puxa barris distantes com a tromba e dispara jatos de agua para derrotar inimigos e revelar segredos.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (324, 2, 'Abrir Tela Secreta de Codigos (Palavras)', 'Tela de Selecao de Arquivo (destacar um save)', 'Controle 1', 'L, R, R, L, R, R, L, R, L, R', 'Dixie ri e abre a tela "Enter Code"', 'Libera a tela oficial de insercao de codigos de 5 letras de Donkey Kong Country 3!'),
    (324, 2, 'Codigos de Palavras (LIVES, WATER, MERRY, ASAVE, COLOR, MUSIC, HARDR, TUFST)', 'Tela "Enter Code" (apos L, R, R, L, R, R, L, R, L, R)', 'Controle 1', 'LIVES (50 vidas) | WATER (85 Moedas Bonus na cachoeira!) | MERRY (Bonus de Natal!) | ASAVE (Salva automatico) | COLOR (Cores alternativas) | MUSIC (Teste de Som) | HARDR / TUFST (Modos dificeis de 105%)', 'Som confirmando cada palavra aceita', 'Colecao completa dos codigos secretos oficiais do cartucho (TUFST permite atingir 105%!).');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (324, 3, 'Detonado 103% / 105%: Desbloqueando Krematoa e Baron K. Roolenstein', 1, 'Northern Kremisphere -> Krematoa (Mundo Secreto)', 'dificil', '1. Para fazer a ilha vulcanica secreta Krematoa emergir do mar: navegue de barco ate o circulo de 4 pedras no centro do mapa e de voltas completas em torno delas (no sentido horario/anti-horario) ate ouvir um som e o vulcao surgir!\n2. Em Krematoa, entregue as 5 Engrenagens (Cogs) ganhas ao concluir cada fase secreta para Boomer abrir o chefe final verdadeiro.\n3. Moedas DK (Koin): Todo estagio tem um Koin com escudo — jogue o barril de aco atras dele (batendo na parede) para acertar suas costas!\n4. Dica de 105%: Crie um arquivo novo com o codigo TUFST para liberar a porcentagem maxima secreta de 105%.', 'Troque moedas de Urso com os Brothers Bear pelo mapa para conseguir os Passaros Banana (Banana Birds) e ver o final especial da Rainha Banana Bird.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (324, 4, 'Tutorial de Como Derrotar os Koins (Moedas DK) e Explorar o Mapa', 'iniciante', 'Segredos DKC3', 'Cada fase possui um Koin segurando a Moeda DK com um escudo frontal indestrutivel. Procure o Barril de Aco proximo, fique em cima do Koin ou de costas para uma parede e arremesse o barril na parede para que ele volte e atinja o Koin pelas costas! No mapa, leve pecas encontradas ao Funky''s Rentals para construir o Hovercraft e o Turbo Ski.', 'Menu Save: L, R, R, L, R, R, L, R, L, R -> digitar ASAVE e LIVES');
