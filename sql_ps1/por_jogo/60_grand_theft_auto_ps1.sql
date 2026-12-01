-- ============================================================================
-- JOGO PLAYSTATION 1: Grand Theft Auto
-- ID no Catalogo PS1: 1262 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: ação
-- Ano: 1997 | Desenvolvedora: DMA Design
-- Arquivo: sql_ps1/por_jogo/60_grand_theft_auto_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1262, 'grand-theft-auto-ps1', 'Grand Theft Auto', 'GTA 1 (PS1)', 'ação', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1997, '1999-04-27', '1998-06-30', '1997-12-12', 'DMA Design', 'BMG Interactive / Take-Two', 1, 'O nascimento da franquia Grand Theft Auto no PlayStation 1, com camera aerea top-down, 3 cidades abertas (Liberty City, San Andreas e Vice City), missoes por orelhoes e codigos de nome lendarios.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1262, 1, 'Arsenal e Veiculos Especiais (Tanque, Esportivos e Ambulancia)', 'Pistola, Metralhadora, Lanca-Chamas, Bazuca e Tanque', 'magia_item', 'Atire com □ (a pe ou dentro do tanque!), entre/roube carros com △, acelere com ✕, freio de mao com R1 e buzine/ative sirenes com L1 | A Bazuca (Rocket Launcher) e o Lanca-Chamas destroem bloqueios policiais em segundos!', 'Encontrados em caixas pela cidade ou via cheat BUCKFAST', 'Usar o Tanque (encontrado em locais secretos de cada cidade) torna voce imune a tiros e explode carros policiais no impacto!'),
    (1262, 1, 'Multiplicador de Pontos e Telefones Publicos', 'Como Bater a Meta de Pontos da Cidade Rapido', 'tecnica_secreta', 'Cada missao concluida nos telefones publicos (setas amarelas) aumenta seu MULTIPLICADOR (+1x)! Nao desperdice tempo roubando carros comuns com multiplicador 1x — faça 3 ou 4 missoes em sequencia (ou complete Kill Frenzies) para multiplicar tudo por 5x+ e atingir a meta de milhoes de pontos!', 'Ao atingir a meta de pontos, a seta indica o ponto de saida da cidade', 'Passar por oficinas Paint Shop (spray) zera imediatamente seu nivel de procurado (rostos de policia)!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1262, 2, 'Todos os Codigos de Nome da Tela de Selecao de Personagem!', 'Menu Novo Jogo -> Inserir como NOME do Jogador (respeitar maiusculas!)', 'Controle 1', '• BUCKFAST: Todas as Armas + Municao Maxima + Colete!\n• SATANLIVES: Vidas Infinitas (99 Vidas)!\n• IAMTHELAW: Sem Policia (Imune a estrelas de procurado)!\n• WEYHEY: Pontuacao 99.999.990 (basta 1 ponto para passar de cidade!)\n• EXCREMENT: Multiplicador 5x desde o inicio!\n• TURF ou CAPRICE: Libera TODAS as 3 Cidades (Liberty City, San Andreas e Vice City) na selecao de fases!', 'Som de confirmacao ao digitar o nome -> pode sobrescrever com outro cheat para acumular!', 'Voce pode digitar um codigo, confirmar, apagar e digitar o proximo para ativar varios cheats ao mesmo tempo (ex: BUCKFAST + SATANLIVES + IAMTHELAW)!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1262, 3, 'Detonado das 3 Cidades: Liberty City -> San Andreas -> Vice City', 1, '6 Capitulos (2 por cidade) -> Metas de Pontos -> Kill Frenzies', 'dificil', '1. Atenda sempre os telefones publicos tocando (seta amarela) para subir seu Multiplicador rapidamente e liberar as missoes principais de cada gangue.\n2. Decore a localizacao das oficinas Paint Shop (pintura) e dos icones "Cop Bribe" (suborno) para escapar da SWAT e do Exercito.\n3. Se morrer, voce perde o multiplicador e todas as armas — sempre pegue Coletes a Prova de Balas (Body Armor) escondidos em becos.\n4. Ao atingir a pontuacao exigida (ex: 1.000.000 em Liberty City 1), siga a seta rosa ate a linha de chegada para avancar para a proxima cidade!', 'Estacionar um carro perpendicularmente na frente de gangues inimigas serve de cobertura perfeita durante tiroteios a pe!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1262, 4, 'Tutorial de Direcao Top-Down e Fuga da Policia', 'iniciante', 'Sobrevivendo no GTA Original', 'No GTA 1 os controles a pe sao relativos a direcao do personagem (estilo tanque: ↑ anda para onde ele olha, ←/→ giram).\nDentro do carro, use o freio de mao (R1) para fazer curvas fechadas em 90° nas esquinas e despistar viaturas!', '✕ (Acelerar) | □ (Freio/Re ou Atirar a pe) | △ (Entrar/Sair do carro) | R1 (Freio de Mao)');
