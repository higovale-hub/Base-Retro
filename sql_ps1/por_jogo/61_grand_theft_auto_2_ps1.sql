-- ============================================================================
-- JOGO PLAYSTATION 1: Grand Theft Auto 2
-- ID no Catalogo PS1: 1263 | Sistema: PlayStation 1 (Ocidente NA/PAL) | Regioes: NA, PAL
-- Tipo do Jogo: ação
-- Ano: 1999 | Desenvolvedora: DMA Design
-- Arquivo: sql_ps1/por_jogo/61_grand_theft_auto_2_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1263, 'grand-theft-auto-2-ps1', 'Grand Theft Auto 2', 'GTA 2 (PS1)', 'ação', 'PlayStation 1 (Ocidente NA/PAL)', 'NA, PAL', 'Oficial Retail', 1999, NULL, '1999-11-10', '1999-10-22', 'DMA Design', 'Rockstar Games', 1, 'Evolucao futurista-retro do GTA 2D no PS1 com 3 distritos (Downtown, Residential e Industrial), sistema de Respeito entre 7 gangues rivais (Yakuza, Zaibatsu, Loonies, Rednecks, Scientists, SRS e Russian Mafia) e salvamento nas Igrejas.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1263, 1, 'Sistema de Respeito de Gangues e Telefones Verde/Amarelo/Vermelho', 'Missoes Faceis, Medias e Dificeis por Gangue', 'tecnica_secreta', 'Cada distrito possui 3 gangues rivais: matar membros de uma gangue SOBE o respeito na rival! Telefones Verdes (respeito minimo), Amarelos (respeito medio) e Vermelhos (respeito maximo — pagam muito mais e liberam as melhores missoes)!', 'Medidores de respeito no topo da tela', 'Visite a Igreja ("Jesus Saves!") com $50.000 para salvar seu progresso no meio de um distrito!'),
    (1263, 1, 'Armas Especiais e Upgrades de Carro (Minas, Oleo e Metralhadora)', 'ElectroGun, Molotovs, Rocket Launcher, Car Bomb e Vehicle Machine Gun', 'magia_item', 'Em garagens especiais voce pode instalar Metralhadoras no capo, Minas Terrestres, Mancha de Oleo e Bombas no proprio carro! A pe, a ElectroGun (arma de choque) atravessa multidões e o Rocket Launcher limpa bloqueios da SWAT!', 'Compraveis em garagens ou via cheat NAVARONE', 'Segure ○ a pe para arrotar/soltar gases (Easter Egg classico do GTA 2!).');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1263, 2, 'Todos os Codigos de Nome do GTA 2 (Ative GOURANGA primeiro se necessario!)', 'Menu Novo Jogo -> Digitar como NOME do Jogador', 'Controle 1', '• NAVARONE: Todas as Armas com Municao Infinita!\n• LIVELONG: Invencibilidade (Imortalidade)!\n• LOSEFEDS: Sem Policia!\n• IAMPLAYA ou BIGSCORE: Dinheiro Maximo ($10.000.000 — libera todos os distritos!)\n• HIGHFIVE: Multiplicador 5x!\n• ITSALLUP: Selecao de Todos os Distritos/Fases!\n• WUGGLES: Exibe coordenadas no mapa!\n• IGNITION: Explodir carros / Modo caos!', 'Ativado ao confirmar o nome (na versao PS1 voce pode empilhar varios nomes antes de comecar!)', 'NAVARONE + LIVELONG + LOSEFEDS transforma Anywhere City no playground definitivo do PS1!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1263, 3, 'Detonado de Anywhere City: Downtown ($1M) -> Residential ($3M) -> Industrial ($5M)', 1, '3 Distritos -> 21 Telefones por Distrito -> Tokens GTA2', 'dificil', '1. Comece sempre fazendo missoes dos telefones VERDES das 3 gangues para subir o Multiplicador rapidamente sem irritar nenhuma gangue cedo demais.\n2. Acumule $50.000 e visite a Igreja ("Jesus Saves!") no ponto inicial para salvar antes de encarar missoes Vermelhas dificeis.\n3. Explore o mapa atras dos 50 simbolos dourados "GTA2" escondidos em cada distrito para abrir fases bonus!\n4. Quando atingir a meta ($1.000.000 no Distrito 1, $3.000.000 no 2 e $5.000.000 no 3), entre no predio central da igreja/saida para avancar!', 'Sempre tenha um carro rapido estacionado de frente para a rua antes de atender um telefone de missao cronometrada!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1263, 4, 'Tutorial de Sistema de Gangues, Igreja (Save) e Carros de Fuga', 'iniciante', 'Sobrevivendo em Anywhere City', 'A diferenca chave do GTA 2 para o GTA 1 e que agora voce PODE SALVAR no meio do distrito pagando $50.000 na Igreja!\nSe a policia atingir 4, 5 ou 6 cabecas (SWAT, Agentes Especiais e Exercito com Tanques), corra direto para uma Max Paynt (pintura) ou pegue o icone de estrela azul de suborno.', '✕ (Acelerar) | □ (Freio/Atirar) | △ (Roubar Carro) | R1 (Freio de Mao) | ○ (Buzina/Arroto)');
