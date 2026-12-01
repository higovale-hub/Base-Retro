-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Donkey Kong Country 2: Diddy's Kong Quest
-- ID no Catalogo: 323 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: plataforma
-- Ano: 1995 | Desenvolvedora: Rare
-- Arquivo: sql/por_jogo/17_donkey_kong_country_2.sql
-- Conteudos: 3 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (323, 'donkey-kong-country-2', 'Donkey Kong Country 2: Diddy''s Kong Quest', 'Super Donkey Kong 2: Dixie & Diddy (JP, KR)', 'plataforma', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1995, '1995-11-21', '1995-12-04', '1995-12-14', 'Rare', 'Nintendo', 2, 'Aclamada sequencia estrelada por Diddy e Dixie Kong na Ilha dos Kremlings, com 102% de conclusao, Lost World, Moedas DK, Kremkoins e Kaptain K. Rool.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (323, 1, 'Dixie Kong', 'Helicopter Spin (Planar com o Cabelo)', 'habilidade', 'Segurar B no ar apos o pulo', 'Jogando com Dixie Kong', 'Faz Dixie planar lentamente na horizontal, facilitando saltos precisos sobre espinhos e abismos.'),
    (323, 1, 'Diddy + Dixie', 'Team Throw (Arremesso de Parceiro)', 'habilidade', 'Pressionar A para colocar o parceiro nos ombros -> Y para arremessar (↑ + Y joga para cima)', 'Com ambos os Kongs ativos', 'Alcanca barris de bonus no alto da tela, destroi inimigos resistentes e revela passagens secretas.'),
    (323, 1, 'Rambi / Squitter / Rattly / Squawks', 'Habilidades Especiais dos Animais Amigos', 'habilidade', 'Squitter: Y (Teia de ataque) / R (Teia plataforma) | Rattly: segurar A (Super Salto) | Rambi: segurar A (Super Investida)', 'Montado ou transformado no animal', 'Squitter cria plataformas de teia no ar para alcancar moedas DK impossíveis de outro modo.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (323, 2, 'Codigo de 50 Vidas (Cheat Mode)', 'Menu Principal -> Two Player Contest', 'Controle 1', '1) Em Two Player Contest apertar ↓ 5 vezes (abre Music Test) | 2) Apertar ↓ mais 5 vezes (abre Cheat Mode) | 3) Digitar: Y, A, Select, A, ↓, ←, A, ↓', 'Som de confirmacao (Kremkoin/efeito)', 'Inicia o arquivo de jogo com 50 vidas extras!'),
    (323, 2, 'Modo Dificil (Sem Barris DK e Sem Checkpoints)', 'Menu Cheat Mode (mesmo acesso acima)', 'Controle 1', 'No Cheat Mode digitar: B, A, →, →, A, ←, A, X (Sem Barris DK) ou Y, A, Select, A, ↓, ←, A, ↓', 'Confirmacao sonora', 'Remove todos os barris de parceiro DK das fases para um desafio extremo.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (323, 3, 'Detonado 102%: Kremkoins, Lost World e Verdadeiro Final contra Kaptain K. Rool', 1, '7 Mundos + Lost World (Krokodile Kore)', 'dificil', '1. Para desbloquear o Lost World, visite Klubba''s Kiosk em cada mundo pagando 15 Kremkoins por passagem (total de 75 Kremkoins obtidas em salas de bonus e chefes).\n2. Coletar todas as 40 Moedas DK (Hero Coins) faz voce superar Mario, Yoshi e Link no ranking de herois de Cranky Kong.\n3. Kaptain K. Rool (Flying Krock): Jogue balas de canhao no bacamarte dele quando ele tentar sugar voce; na fase das nuvens coloridas, lembre que a vermelha desacelera, a azul congela e a roxa inverte seus controles!\n4. Complete as 5 fases do Lost World (incluindo Animal Antics) e derrote K. Rool novamente em Krokodile Kore para o verdadeiro final de 102%.', 'Se precisar de moedas Banana para salvar no Wrinkly''s Save Cave, entre e saia de fases iniciais como Pirate Panic (1-1) para coletar facil.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (323, 4, 'Tutorial de Diddy vs Dixie e Coleta de 102%', 'iniciante', 'Estrategia DKC2', 'Dixie Kong e ideal para plataformas dificeis e fases de vento gracas ao Helicopter Spin; ja Diddy e mais veloz no Roll Jump (rolar alem da borda + pulo).\nVerifique o nome da fase no mapa: um "!" indica todas as Kremkoins coletadas e o simbolo "DK" indica que a Hero Coin ja foi encontrada.', 'A (Carregar parceiro) | Segurar B com Dixie (Planar) | Y + B na beirada (Roll Jump)');
