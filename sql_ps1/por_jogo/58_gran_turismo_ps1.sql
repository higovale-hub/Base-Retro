-- ============================================================================
-- JOGO PLAYSTATION 1: Gran Turismo
-- ID no Catalogo PS1: 1259 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: corrida
-- Ano: 1997 | Desenvolvedora: Polys Entertainment (Polyphony Digital)
-- Arquivo: sql_ps1/por_jogo/58_gran_turismo_ps1.sql
-- Conteudos: 2 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1259, 'gran-turismo-ps1', 'Gran Turismo', 'Gran Turismo: The Real Driving Simulator (1997 PS1)', 'corrida', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1997, '1997-12-23', '1998-05-12', '1998-05-08', 'Polys Entertainment (Polyphony Digital)', 'Sony Computer Entertainment', 2, 'O jogo mais vendido de toda a historia do PlayStation 1 (10,85 milhoes de copias!), inaugurando a simulacao automotiva realista com 140+ carros licenciados, testes de licenca B/A/IA, modificacoes mecanicas e o modo secreto GT Hi-Fi a 60 FPS.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1259, 1, 'Os 3 Carros Conceito Secretos das Licencas de Ouro (All Gold)', 'Chrysler Copperhead Concept, Toyota TRD3000GT e Nissan Nismo 400R', 'magia_item', '• Todas as provas da Licenca B em OURO -> ganha o CHRYSLER COPPERHEAD CONCEPT!\n• Todas as provas da Licenca A em OURO -> ganha o TOYOTA TRD3000GT!\n• Todas as provas da Licenca IA (Internacional A) em OURO -> ganha o lendario NISSAN NISMO 400R!', 'Depositados automaticamente na sua Garagem do Simulation Mode', 'O Nismo 400R e o Toyota TRD3000GT sao exclusivos de quem gabarita as licencas em Ouro!'),
    (1259, 1, 'Tuning Completo e Racing Modification (Peso + Downforce)', 'Reducao de Peso, Turbo Stage 4, Suspensao e Pneus Slick', 'tecnica_secreta', 'Antes de gastar tudo em potencia pura, invista sempre em WEIGHT REDUCTION (Reducao de Peso Stages 1-3) + PNEUS RACING SOFT + RACING MODIFICATION! Um carro mais leve com downforce e pneus macios vira muito mais rapido e freia metade da distancia!', 'Compraveis na concessionaria da marca do carro', 'O Mitsubishi GTO Twin Turbo (3000GT) totalmente tunado passa de 930 cavalos e domina praticamente todos os campeonatos do jogo!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1259, 2, 'Modo Secreto GT HI-FI (Alta Resolucao e 60 FPS Reais no PS1!)', 'Simulation Mode / Arcade Mode', 'Controle 1', 'Conclua o Arcade Mode vencendo todas as pistas em 1º lugar (ou conquiste a Licenca IA e vença as 4 Copas da GT League no Simulation Mode) -> desbloqueia o modo secreto GT HI-FI, que roda pistas noturnas (Special Stage Route 5, Clubman Stage Route 5 e Trial Mountain) a 60 FPS LISOS em alta resolucao!', 'Nova opcao "GT Hi-Fi" no menu principal!', 'Um feito tecnico absurdo da Polyphony Digital no hardware de 1994 do PS1!'),
    (1259, 2, 'Farm Rapido de Dinheiro e Melhor Primeiro Carro (Simulation Mode)', 'Simulation Mode (10.000 Creditos Iniciais)', 'Controle 1', '1) Compre um carro usado potente barato como o NISSAN SKYLINE GTS-t Type M ou MITSUBISHI GTO usado (~8.000-9.000 Cr).\n2) Vença a Sunday Cup e Clubman Cup para financiar Turbo/Peso.\n3) Assim que tiver um carro 4WD forte (GTO/Skyline GT-R), vença repetidamente a Mega Speed Cup ou US vs Japan Championship e venda os carros premios repetidos (como o TVR Cerbera LM ou Demio A-Spec) por 100.000+ creditos cada!', 'Enriquece rapidamente sem precisar de codigos externos', 'Vencer o Arcade Mode em 1º lugar em todas as pistas (Normal+) tambem libera todas as pistas e carros bonus + filme dos creditos!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1259, 3, 'Detonado da Carreira GT: Licencas B/A/IA -> GT World Cup -> Corridas de Endurance', 1, 'Sunday Cup -> Clubman -> GT Cup -> World Cup -> Grand Valley 300km', 'medio', '1. Tire primeiro as licencas B e A (mesmo em Bronze ja liberam as copas principais!).\n2. Compre um esportivo japones usado (Skyline, Supra, RX-7 ou GTO), reduza o peso e coloque pneus melhores antes de comprar turbo maximo.\n3. Participe das Copas de Marcas/Tracao (FF, FR, 4WD) para ganhar carros premio gratuitos e vende-los se precisar de caixa.\n4. Com a Licenca IA e um carro Racing Modified (ex: Dodge Viper GTS-R, FTO LM Edition ou GTO LM Edition), vença a GT World Cup e as 3 corridas de Endurance (Grand Valley 300km, Special Stage R11 All-Night I e II)!', 'Na pista Special Stage Route 11 (R11), reduza bastante a velocidade antes das chicanes cegas de 90° para nao bater na quina interna!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1259, 4, 'Tutorial de Frenagem em Linha Reta, Cambio Manual e Relacao de Marchas', 'intermediario', 'Direcao Realista no PS1', 'Em Gran Turismo, frear enquanto vira o volante faz o carro sair de frente (understeer)! Freie SEMPRE em linha reta ANTES da curva, solte o freio, faça o contorno tocando o apex interno e acelere suavemente na saida.\nNo menu Settings antes da corrida, alongue as marchas (Gear Ratio -> Wider) em pistas rapidas como Test Course e encurte em pistas travadas como Autumn Ring!', '✕ (Acelerar) | □ (Freio) | L2/R2 (Marchas no Manual) | R1 (Trocar Camera)');
