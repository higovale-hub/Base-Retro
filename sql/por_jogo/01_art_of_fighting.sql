-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Art of Fighting
-- ID no Catalogo: 70 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1993 | Desenvolvedora: Monolith / SNK
-- Arquivo: sql/por_jogo/01_art_of_fighting.sql
-- Conteudos: 11 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (70, 'art-of-fighting', 'Art of Fighting', 'Ryūko no Ken (JP)', 'luta', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1993, '1993-10-29', '1993-12', '1993', 'Monolith / SNK', 'Takara', 2, 'Classico da SNK no SNES com zoom dinamico de camera, barra de Spirit (energia para especiais), danos visiveis no rosto e Super Death Blows.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (70, 1, 'Ryo Sakazaki', 'Especiais, Haoh Sho Koh Ken e RyuKo Ranbu', 'combo_tecnica', 'Ko Ou Ken: ↓↘→ + P | Ko Hou: →↓↘ + P | Hien Shippu Kyaku: ↙→ + K | Zanretsuken: →←→ + P | SUPER Haoh Sho Koh Ken: →←↙↓↘→ + P | DESPERATION RyuKo Ranbu: ↓↘→←→ + P+K (vida piscando)', 'Barra de Spirit cheia para Supers', 'Protagonista de Kyokugenryu Karate com projetil gigante e combo furioso.'),
    (70, 1, 'Robert Garcia', 'Especiais, Haoh Sho Koh Ken e RyuKo Ranbu', 'combo_tecnica', 'Ryu Geki Ken: ↓↘→ + P | Ryu Ga: →↓↘ + P | Hien Shippu Kyaku: ↙→ + K | Genei Kyaku: →←→ + K | SUPER Haoh Sho Koh Ken: →←↙↓↘→ + P | DESPERATION RyuKo Ranbu: ↓↘→←→ + P+K', 'Barra de Spirit cheia para Supers', 'Rival e amigo de Ryo com foco em chutes rapidos de longo alcance.'),
    (70, 1, 'Ryuhaku Todoh', 'Kasanete Ate e Desperation', 'golpe_especial', 'Kasanete Ate (Onda de Vento): ↓↘→ + P | DESPERATION Super Kasanete Ate: ←↙↓↘→ + P/K (vida critica)', 'Disponivel no modo VS', 'Mestre do estilo Todoh com golpes retos poderosos e ondas cortantes.'),
    (70, 1, 'Jack Turner', 'Knuckle Pad, Slide Kick, Super Drop Kick e Giant Press', 'golpe_especial', 'Knuckle Pad: ↓↘→ + P | Slide Kick: ↓↘→ + K | Super Drop Kick: ↙→ + K | DESPERATION Giant Press: ←↙↓↘→ + P/K', 'Disponivel no modo VS', 'Lider de gangue peso-pesado com voadora poderosa e esmagamento corporal.'),
    (70, 1, 'Lee Pai Long', 'Iron Claw, Hyakuretsu Senpuukyaku e Hishou Senpuu Geki', 'golpe_especial', 'Iron Claw Low/High: ↓↘→ + P/K | Hyakuretsu Senpuukyaku: ↙→ + K | Hyakuretsu Ken: →←→ + P | DESPERATION Hishou Senpuu Geki: →←↙↓↘→ + P', 'Disponivel no modo VS', 'Mestre de Kung Fu agilissimo com garras rapidas e chutes giratorios.'),
    (70, 1, 'King', 'Venom Strike, Trap Shot, Tornado Kick e Bloody Dance', 'golpe_especial', 'Venom Strike: ↓↘→ + K | Trap Shot: ↓↙← + K | Tornado Kick: ↙→ + K | DESPERATION Bloody Dance: ↓↙←→ + P/K', 'Disponivel no modo VS', 'Lutadora de Muay Thai com projeteis de chute velozes e grande controle aereo.'),
    (70, 1, 'Mickey Rogers', 'Burning Upper, Rolling Upper e Burning Rush', 'golpe_especial', 'Burning Upper: ↓↘→ + P | Rolling Upper: ↓↘→ + K | DESPERATION Burning Rush: →↓↘→ + P/K', 'Disponivel no modo VS', 'Ex-boxeador profissional capaz de disparar rajadas de energia com seus ganchos.'),
    (70, 1, 'John Crawley', 'Mega Smash, Flying Attack, Overdrive Kick e Spinning Crush', 'golpe_especial', 'Mega Smash: ↓↘→ + P | Flying Attack: → + P | Overdrive Kick: ↓↙← + K | DESPERATION Spinning Crush: ←↙↓↘→ + P/K', 'Disponivel no modo VS', 'Piloto militar perigoso com projetil de energia e ataques aereos rapidos.'),
    (70, 1, 'Mr. Big (Sub-Chefe)', 'Grand Blaster e Cross Diving', 'golpe_especial', 'Grand Blaster (Onda com bastoes): ↓↘→ + P | Cross Diving (Investida): ↓↘→ + K | Nota: Mr. Big nao pula!', 'Disponivel no modo VS SNES', 'Chefe do sindicato armado com dois bastoes de longo alcance e investida veloz.'),
    (70, 1, 'Mr. Karate (Chefe Final)', 'Ko Ou Ken, Zanretsuken, Haoh Sho Koh Ken e RyuKo Ranbu', 'combo_tecnica', 'Ko Ou Ken: ↓↘→ + P | Hien Shippu Kyaku: ↙→ + K | Zanretsuken: →←→ + P | Haoh Sho Koh Ken: →←↙↓↘→ + P | DESPERATION RyuKo Ranbu: ↓↘→←→ + P+K', 'Disponivel no modo VS SNES', 'Takuma Sakazaki mascarado com dano brutal e todos os segredos do estilo Kyokugen.'),
    (70, 1, 'Todos os Lutadores', 'Recarga de Spirit e Provocacao (Taunt)', 'habilidade', 'Segurar botao de Ataque para carregar Spirit | Botao de Taunt reduz o Spirit do adversario', 'A qualquer momento da luta', 'Controlar a barra de Spirit e essencial: sem ela seus projeteis saem fracos; provocar o rival esvazia a barra dele!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (70, 2, 'Jogar com Mr. Big e Mr. Karate no Modo VS', 'Modo Versus (SNES)', 'Controle 1 e 2', 'Na versao SNES, os chefes Mr. Big e Mr. Karate podem ser selecionados no modo 2P apos liberacao ou selecao estendida', 'Mr. Big e Mr. Karate ficam jogaveis', 'Diferente do arcade original, o port de SNES permite usar os chefes em duelos locais.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (70, 3, 'Detonado do Modo Historia: Resgatando Yuri Sakazaki', 1, 'Southtown (Todo, Jack, Lee, King, Mickey, John, Mr. Big e Mr. Karate)', 'dificil', '1. No modo Historia voce joga apenas com Ryo ou Robert. Complete as fases bonus entre lutas: "Bottle Cut" aumenta o Spirit maximo, "Ice Smash" aumenta a barra de vida e "Desperation Training" libera o Haoh Sho Koh Ken!\n2. Mr. Big: Como ele nao pula, controle a distancia com Ko Ou Ken / Ryugeki Ken e puna suas investidas giratorias.\n3. Mr. Karate (Takuma): Mantenha a barra de Spirit cheia e use provocacoes quando ele recarregar; ao vence-lo, Yuri surge revelando a identidade dele.', 'Se derrotar King (ou oponentes especificos) com golpe especial no round final, ha animacoes classicas de derrota da serie.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (70, 4, 'Tutorial da Barra de Spirit e Provocacao Estrategica', 'iniciante', 'Gerenciamento de Energia', 'Em Art of Fighting, cada golpe especial consome sua barra verde/amarela de Spirit. Se a barra estiver vazia, seus especiais perdem alcance e dano.\nSempre carregue Spirit quando derrubar o oponente (segurando o botao de ataque) e use o botao de Provocacao (Taunt) para drenar a barra de Spirit da CPU, impedindo-a de soltar especiais.', 'Segurar Ataque (Carregar Spirit) | Taunt (Drenar Spirit do rival)');
