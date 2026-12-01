-- ============================================================================
-- JOGO PLAYSTATION 1: Bushido Blade 2
-- ID no Catalogo PS1: 436 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA
-- Tipo do Jogo: luta
-- Ano: 1998 | Desenvolvedora: Lightweight
-- Arquivo: sql_ps1/por_jogo/16_bushido_blade_2_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (436, 'bushido-blade-2-ps1', 'Bushido Blade 2', 'Bushido Blade 2 (Squaresoft / Lightweight PS1)', 'luta', 'PlayStation 1 (Multirregião)', 'JP, NA', 'Oficial Retail', 1998, '1998-03-19', '1998-10-01', NULL, 'Lightweight', 'Square', 2, 'Continuacao mais rapida e cinematografica de Bushido Blade no PS1, opondo os clas Narukagami e Shainto com 20+ personagens (incluindo os pistoleiros secretos Katze e Tsubame!), 2 botoes de corte livre, combos de postura e Modo Slash.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (436, 1, 'Combate Agilizado (Corte Horizontal △ + Vertical □) e Armas Fixas por Cla', 'Cla Narukagami vs Cla Shainto + 20 Personagens', 'golpe_especial', 'Em Bushido Blade 2 as posturas mudam dinamicamente conforme seus golpes! △ executa cortes horizontais/laterais rapidos; □ executa cortes verticais/estocadas letais; L1/R1 mudam postura instantaneamente e permitem combos fluidos de espada!', 'Muito mais fluido e responsivo que o 1º jogo', 'Cada personagem tambem possui uma Arma Secundaria (○: shuriken, kunai, adaga ou poeira) e um golpe especial letal!'),
    (436, 1, 'Os 2 Pistoleiros Secretos (Katze & Tsubame) e Ninjas Ocultos', 'Elenco Expandido de 20+ Guerreiros', 'tecnica_secreta', 'Alem dos 6 iniciais (3 de cada cla), voce pode desbloquear os sub-chefes de ambos os clas, os ninjas especiais e os dois personagens de arma de fogo: KATZE (pistola) e TSUBAME (metralhadora/submetralhadora rapida)!', 'Desbloqueados no Story Mode e Slash Mode', 'Tsubame (do cla Narukagami) usa uma submetralhadora de rajada — simplesmente insano no modo Versus!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (436, 2, 'Desbloquear Slash Mode, KATZE, TSUBAME e Danca Secreta da Espada (Kata)!', 'Boss Mode / Slash Mode / Story Mode', 'Controle 1', '• DESBLOQUEAR SLASH MODE: Vença o Boss Mode (ou Story Mode) SEM usar nenhum Continue!\n• DESBLOQUEAR KATZE (Pistola): Conclua o SLASH MODE em MENOS DE 15 MINUTOS!\n• DESBLOQUEAR TSUBAME (Submetralhadora): Conclua o SLASH MODE em MENOS DE 15 MINUTOS usando um guerreiro do cla NARUKAGAMI!\n• DANCA SECRETA DA ESPADA (Victory Kata): Termine o Story Mode sem morrer e sem usar Continues para ver a apresentacao secreta de kata da sua arma!', 'Personagens secretos e modos liberados no Memory Card!', 'Em Bushido Blade 2 voce NAO e mais punido pelo Codigo de Honra ao atacar de surpresa ou usar sub-armas, o que acelera muito o ritmo!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (436, 3, 'Detonado dos Dois Clas (Narukagami & Shainto) + Slash Mode em <15 Minutos', 1, 'Story Mode (2 Rotas) -> Boss Mode -> Slash Mode Speedrun (<15m)', 'dificil', '1. Complete o Story Mode com personagens dos dois clas (Narukagami e Shainto) para desbloquear todos os guerreiros principais e chefes intermediarios.\n2. Para liberar o Slash Mode, jogue com calma no Boss/Story Mode usando um personagem de alcance longo (ex: Utsusemi ou Kaun com Naginata/Nodachi) sem morrer.\n3. No Slash Mode (<15 minutos para Katze e Tsubame), corra direto para os inimigos e elimine cada um em 1 estocada/corte rapido (△/□) sem ficar defendendo parado — manter o ritmo ofensivo garante finalizar abaixo de 12 minutos!', 'Contra os chefes de pistola/arma de fogo, corra lateralmente (R1) e use objetos do cenario como cobertura ate chegar no alcance da lamina!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (436, 4, 'Tutorial de Fluidez de Combos e Diferencas do 1º Bushido Blade', 'iniciante', 'Duelos em Bushido Blade 2', 'Ao contrario do primeiro jogo, em Bushido Blade 2 os controles sao muito mais arcade e diretos: combine △ (horizontal) e □ (vertical) com direcionais para trocar de altura e enganar a defesa inimiga.\nFique atento ao som do metal: aparar no timing certo abre a guarda do rival por meio segundo — tempo suficiente para o corte fatal!', '△ (Corte Horizontal) | □ (Corte Vertical/Estocada) | ✕ (Pular/Esquivar) | ○ (Sub-arma) | R1 (Correr)');
