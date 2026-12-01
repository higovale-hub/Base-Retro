-- ============================================================================
-- JOGO PLAYSTATION 1: Need for Speed: High Stakes
-- ID no Catalogo PS1: 2321 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: corrida
-- Ano: 1999 | Desenvolvedora: EA Canada
-- Arquivo: sql_ps1/por_jogo/84_need_for_speed_high_stakes_ps1.sql
-- Conteudos: 2 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (2321, 'need-for-speed-high-stakes-ps1', 'Need for Speed: High Stakes', 'Need for Speed: Road Challenge (PAL)', 'corrida', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1999, '1999-06-17', '1999-03-26', '1999-03-30', 'EA Canada', 'Electronic Arts', 2, 'Obra-prima de corrida arcade/policial da EA no PS1, introduzindo modo Carreira com compras e reparos de danos, apostas valendo o documento do carro (High Stakes), Hot Pursuit como policial ou fugitivo e McLaren F1 GTR.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (2321, 1, 'Modo Carreira (Upgrades + Apostas High Stakes) e Hot Pursuit', 'Mercedes CLK-GTR, McLaren F1 GTR, Ferrari 550 Maranello e Viaturas Policiais', 'magia_item', 'No Modo Carreira, ganhe dinheiro em torneios para comprar Upgrades (Nivel 1, 2 e 3: motor, freios, suspensao e aerodinamica!) e participe de duelos HIGH STAKES apostando o proprio carro contra rivais!\nNo Hot Pursuit, voce pode fugir de bloqueios/tapetes de pregos ou pilotar a viatura policial chamando reforcos e helicopteros!', 'Mais de 20 supercarros licenciados', 'Cuidado com os danos na Carreira: bater demais reduz o desempenho do carro e gera contas caras de conserto no fim da prova!'),
    (2321, 1, 'Atalhos Secretos nas Pistas e Modos Especiais', 'Atalhos de Celtic Ruins, Dolphin Cove e Snowy Ridge', 'tecnica_secreta', 'Quase todas as pistas possuem atalhos ocultos (estradas de terra laterais, tuneis de pedra ou desvios por vilas) que cortam 2 a 4 segundos por volta quando usados em alta velocidade!', 'Reduz drasticamente o tempo de volta contra a IA', 'No Hot Pursuit, entrar em atalhos estreitos e a melhor maneira de despistar viaturas e evitar bloqueios de pregos (Spike Strips)!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (2321, 2, 'Codigos de Nome (User/Player Name): Carros Policiais, Phantom, Hot Rod e Helicoptero!', 'Menu Principal -> Options / Player Name (digite o codigo como Nome do Jogador!)', 'Controle 1', '• NFS_PD: Desbloqueia TODAS as Viaturas Policiais!\n• FLASH: Desbloqueia o supercarro conceito PHANTOM!\n• HOT ROD: Desbloqueia o carro secreto TITAN / HOT ROD!\n• WHIRLY: Desbloqueia o HELICOPTERO POLICIAL (jogavel em corridas!)\n• BIG OVEN: Policiais falando ingles em todas as pistas!', 'Libera veiculos secretos imediatamente na garagem!', 'Pilotar o Helicoptero Policial (WHIRLY) ou o carro conceito Phantom (FLASH) nas pistas noturnas e um dos maiores clássicos do PS1!'),
    (2321, 2, 'Atalhos de Botoes no Menu (Modo Bebado, Camera Painel e Modo Arcade)', 'Telas de Selecao de Corrida / Carregamento', 'Controle 1', '• Modo Arcade: destaque "Lap Choice" e segure L1 + R1!\n• Modo Bebado (Tela ondulando): segure L2 + R2 ao iniciar a corrida!\n• Visao de Painel (Dashboard View): segure ↑ + △ + ✕!\n• Modo Embaçado (Blurry): apos escolher a corrida, segure ↑ + R1 + L2 ate largar!', 'Altera fisica ou camera da corrida', 'Dica de economia na Carreira: se bater muito e arriscar perder seu carro numa corrida High Stakes, reinicie antes de cruzar a linha de chegada!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (2321, 3, 'Detonado do Modo Carreira: Classe B -> Classe A -> Classe AA -> McLaren F1 GTR', 1, 'Torneios Regionais -> High Stakes -> World Pro Tour', 'medio', '1. Comece comprando um BMW Z3 ou Mercedes SLK (ou Porsche 911 assim que possivel) e faça os upgrades de Nivel 1/2/3.\n2. Evite colisoes frontais para nao gastar toda sua premiacao em reparos mecanicos.\n3. Quando destravar a Classe AAA, compre o Mercedes CLK-GTR ou o lendario McLaren F1 GTR — os carros mais velozes e estaveis do jogo — para dominar o campeonato final!\n4. No modo Hot Pursuit, jogue tambem como Policial para prender corredores e desbloquear novas viaturas (incluindo o Camaro e o Corvette da policia)!', 'Configure o equilibrio de freios e downforce no menu de setup antes de pistas chuvosas ou com neve (Snowy Ridge)!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (2321, 4, 'Tutorial de Fuga de Bloqueios Policiais e Dicas de High Stakes', 'iniciante', 'Sobrevivendo a Perseguicao', 'Quando o radio policial anunciar um "Roadblock" ou "Spike Strip" a frente, desacelere levemente e passe bem rente ao acostamento extremo (onde os pregos nao cobrem a pista!).\nAntes de aceitar uma aposta High Stakes contra um amigo (Memory Card 1 vs Memory Card 2!), faça backup ou escolha seu carro mais confiavel.', '✕ (Acelerar) | □ (Freio) | ○ (Freio de Mao) | R1 (Buzina / Sirene Policial) | △ (Camera)');
