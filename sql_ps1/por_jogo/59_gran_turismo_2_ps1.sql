-- ============================================================================
-- JOGO PLAYSTATION 1: Gran Turismo 2
-- ID no Catalogo PS1: 1260 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: corrida
-- Ano: 1999 | Desenvolvedora: Polyphony Digital
-- Arquivo: sql_ps1/por_jogo/59_gran_turismo_2_ps1.sql
-- Conteudos: 1 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1260, 'gran-turismo-2-ps1', 'Gran Turismo 2', 'GT2 (PS1)', 'corrida', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1999, '1999-12-11', '1999-12-16', '2000-01-28', 'Polyphony Digital', 'Sony Computer Entertainment', 2, 'O simulador definitivo de automobilismo do PS1 (GT2) em 2 discos (Arcade + Simulation), reunindo cerca de 650 carros reais, 27 pistas, modo Rally e o lendario Suzuki Escudo Pikes Peak.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1260, 1, 'Suzuki Escudo Pikes Peak Version (981 HP / 4WD)', 'Configuracao de Alta Velocidade e Dominio Total', 'habilidade', 'Comprar na concessionaria Suzuki -> Special (2.000.000 Cr) | Ajustar Downforce no maximo + cambio longo permite quebrar a barreira dos 400+ km/h e vencer quase qualquer corrida de resistencia!', '981 cv com tracao nas 4 rodas', 'O carro mais famoso e avassalador da historia da franquia Gran Turismo!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1260, 2, 'Metodo Rapido de Dinheiro Infinito (250.000 Cr a cada 3 minutos)', 'Simulation Disc -> Special Events -> Grand Touring Car Trophy', 'Controle 1', '1) Vença a corrida em Midfield Raceway (Grand Touring Car Trophy) para ganhar o Unisia Jecs Skyline | 2) Venda o carro na garagem por 250.000 Creditos | 3) Repita ate juntar 2.000.000 Cr e compre o Suzuki Escudo Pikes Peak!', '250.000 creditos rapidos por vitoria', 'Atalho classico e legitimo para comprar o Suzuki Escudo rapidamente!'),
    (1260, 2, 'Glitch de Recorde de Velocidade nos Testes de Velocidade', 'Machine Test -> Max Speed Test', 'Controle 1', 'No teste de velocidade maxima, dar a volta dirigindo de re para ganhar embalo extra na reta (ou configurar a aerodinamica do Escudo) permite quebrar limites extremos de velocimetro!', 'Recordes absurdos de velocidade registrados', 'Curiosidade lendaria da fisica de Gran Turismo 2 no PS1.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1260, 3, 'Detonado de Progressao no Modo Simulation (Licencas ate 98.2% / 100%)', 1, 'Licencas B, A, IC, IA e Super -> Ligas -> Endurance & Rally', 'medio', '1. Comece comprando um usado forte de tracao integral ou traseira (ex: Mazda RX-7, Nissan Skyline ou Mitsubishi Lancer Evo) e invista primeiro em Pneus Racing e Reducao de Peso.\n2. Conquiste as Licencas B, A, IC, IA e Super (ouro em cada licenca rende carros premio raros!).\n3. Assim que puder competir na Grand Touring Car Trophy (Midfield), farme creditos vendendo o Skyline premio ate comprar o Suzuki Escudo Pikes Peak para dominar as provas de Endurance e Rally.', 'Nota historica: a 1ª tiragem americana (v1.0) tinha o famoso bug onde a porcentagem maxima parava em 98.2% devido a ausencia do Drag Mode.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1260, 4, 'Tutorial de Frenagem Antes da Curva, Racing Modification e Pneus', 'iniciante', 'Pilotagem Realista GT2', 'Em Gran Turismo 2, frear ANTES de entrar na curva e acelerar suavemente na saida (Apex) ganha segundos por volta.\nPriorize sempre comprar pneus Racing Slicks (Medium/Soft) e Racing Modification antes de investir apenas em potencia pura de motor.', '✕ (Acelerar) | □ (Frear) | L2/R2 (Marchas no cambio manual)');
