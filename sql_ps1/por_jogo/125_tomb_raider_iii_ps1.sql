-- ============================================================================
-- JOGO PLAYSTATION 1: Tomb Raider III: Adventures of Lara Croft
-- ID no Catalogo PS1: 3842 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: ação/aventura
-- Ano: 1998 | Desenvolvedora: Core Design
-- Arquivo: sql_ps1/por_jogo/125_tomb_raider_iii_ps1.sql
-- Conteudos: 2 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (3842, 'tomb-raider-iii-ps1', 'Tomb Raider III: Adventures of Lara Croft', 'Tomb Raider 3 (PS1)', 'ação/aventura', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1998, '1999-03-04', '1998-11-20', '1998-11-24', 'Core Design', 'Eidos Interactive', 1, 'Aventura global nao-linear de Lara Croft (India, Nevada, Ilhas do Pacifico Sul, Londres e Antartida) atras dos 4 artefatos de meteorito, introduzindo corrida (Sprint), agachar/rastejar e fase bonus All Hallows.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (3842, 1, 'Lara Croft (Novas Manobras TR3)', 'Sprint (Corrida), Rastejar (Crawl) e Escalar Tetos (Monkey Swing)', 'habilidade', 'Sprint (correr rapido com barra verde): R2 correndo | Agachar/Rastejar: L2 (permite passar por dutos e esquivar de tiros/duras armadilhas) | Monkey Swing (pendurar-se no teto): ✕ pulando em tetos gradeados | Dash Roll: R2 + □', 'Movimentos ineditos no TR3', 'Dominar o agachar (L2) e o Monkey Swing e obrigatorio para sobreviver a Area 51 e Londres!'),
    (3842, 1, 'Ordem Recomendada dos 3 Continentes', 'Por que fazer NEVADA logo apos a India!', 'tecnica_secreta', 'Apos terminar a India, escolha NEVADA primeiro! Na fase High Security Compound Lara perde TODAS as armas e municoes — fazer Nevada cedo evita perder o estoque gigante acumulado em Londres e no Pacifico Sul!', 'Escolha no Globo Mundial apos a India', 'Dica de ouro: deixe Londres (Aldwych/Lud''s Gate) por ultimo antes da Antartida!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (3842, 2, 'Codigos Rapidos de L2/R2: Todas as Armas/Cristais e Pular de Fase', 'Durante a jogabilidade (pistolas guardadas)', 'Controle 1', 'TODAS AS ARMAS, MUNICAO INFINITA, MEDIPACKS E CRISTAIS DE SAVE:\nL2, R2, R2, L2, L2, L2, L2, R2, L2, R2, R2, L2, R2, R2, L2, L2, R2, L2, L2, R2\nPULAR DE FASE:\nL2, R2, L2, L2, R2, L2, R2, L2, R2, L2, L2, L2, L2, R2, L2, R2, R2, R2, R2, L2', 'Lara emite um gemido/grito confirmando a ativacao!', 'Diferente do TR2, o Tomb Raider III usa sequencias rapidas de L2 e R2 diretamente durante a fase!'),
    (3842, 2, 'Fase Secreta "All Hallows" (Todos os 59 Segredos)', 'Campanha Principal + Quadriciclo na Mansao', 'Controle 1', 'Colete todos os 59 Segredos (60 contando o ultimo) espalhados pelo jogo para desbloquear a fase bonus "All Hallows" em Londres apos os creditos! | Na Mansao Croft, aperte o botao na sala de aquario/trofeus para pegar a chave da pista de Quadriciclo!', 'Abre fase secreta inedita apos o chefe final', 'All Hallows se passa na Catedral de St. Paul em Londres e e um dos maiores segredos do PS1!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (3842, 3, 'Detonado Completo: India -> Nevada -> Pacifico Sul -> Londres -> Antartida', 1, 'Ordem ideal dos artefatos + Sobrevivencia no Frio', 'dificil', '1. India: recolha cristais de save (no TR3 de PS1 os Save Crystals voltaram como itens consumiveis no inventario!) e vença Tony usando saltos laterais.\n2. Nevada (faça 1º!): na Area 51, use furtividade e pegue o Desert Eagle (arma mais precisa e letal do jogo).\n3. Pacifico Sul & Londres: em Madubu Gorge pratique o controle do caiaque (R2/L2 remam lados opostos); em Londres use sempre Flares nos tuneis escuros de Aldwych.\n4. Antartida: fique atento a barra de hipotermia na agua gelada! Na caverna final contra Willard (aranha mutante), atire com Rocket Launcher / Desert Eagle ate atordoa-lo e colete os 4 artefatos nos pedestais para matar o chefe de vez!', 'Economize Save Crystals usando-os apenas apos puzzles dificeis ou antes de chefes!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (3842, 4, 'Tutorial de Economia de Save Crystals e Controle do Caiaque', 'intermediario', 'Sobrevivencia TR3 (PS1)', 'Na versao PS1 de Tomb Raider III, cada save consome 1 Save Crystal coletado na fase (diferente do PC). Tente guardar pelo menos 2 cristais antes de entrar em Aldwych, Lud''s Gate ou RX-Tech Mines.\nNo caiaque, use L1/R1 para girar o barco parado e □ para remar forte contra a correnteza.', 'R2 (Sprint) | L2 (Agachar) | ✕ (Agarrar/Teto) | Select (Inventario/Save Crystal)');
