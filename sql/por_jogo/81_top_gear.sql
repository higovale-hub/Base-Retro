-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Top Gear
-- ID no Catalogo: 1765 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: corrida
-- Ano: 1992 | Desenvolvedora: Gremlin Graphics
-- Arquivo: sql/por_jogo/81_top_gear.sql
-- Conteudos: 3 poderes/comandos | 4 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1765, 'top-gear', 'Top Gear', 'Top Racer (JP)', 'corrida', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1992, '1992-03-27', '1992-04', '1992-11-19', 'Gremlin Graphics', 'Kemco', 2, 'Classico de corrida arcade no SNES com 4 carros distintos, gerenciamento de combustivel e nitro, trilha marcante e passwords por pais.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1765, 1, 'Todos os Carros', 'Acionamento de Nitro', 'habilidade', 'Y (ou botao configurado para Nitro)', 'Possuir cargas de Nitro disponiveis na corrida', 'Aumenta drasticamente a velocidade acima do limite normal do carro; ideal em retas longas ou na saida de curvas fechadas.'),
    (1765, 1, 'Todos os Carros (P1)', 'Hyper Grip (Curva Travada)', 'tecnica_secreta', 'Manter Acelerador pressionado + tocar/segurar Freio ao virar na Lock Speed', 'Somente Player 1 e sem Nitro ativo', 'Permite fazer curvas fechadas em maxima aderencia sem derrapar (White 201 km/h, Blue 212 km/h, Purple 217 km/h, Red 230 km/h).'),
    (1765, 1, 'Pit Stop', 'Abastecimento Acelerado', 'habilidade', 'Segurar ↑ (Cima) no D-Pad dentro do Pit Lane', 'Durante parada nos boxes', 'Acelera visivelmente a velocidade de reabastecimento de combustivel, economizando segundos cruciais.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1765, 2, 'Passwords de Paises (Amateur)', 'Menu Principal -> Continue Country (Dificuldade Amateur)', 'Controle 1', 'South America: MOONBATH | Japan: GEARBOX_ | Germany: CAR_PARK | Scandinavia: ROAD_HOG | France: EMULATOR | Italy: ANALYSER | U.K.: HORIZONS', 'Carrega diretamente o pais escolhido', 'Permite saltar para qualquer campeonato na dificuldade Amateur (use espaco onde houver "_").'),
    (1765, 2, 'Passwords de Paises (Pro)', 'Menu Principal -> Continue Country (Dificuldade Pro)', 'Controle 1', 'South America: FOUR_MEG | Japan: LEGEND_ | Germany: THEWORLD | Scandinavia: LETSRACE | France: ALCHEMY_ | Italy: A_LOOPER | U.K.: SEASONAL', 'Carrega diretamente o pais escolhido', 'Permite saltar para qualquer campeonato na dificuldade Pro.'),
    (1765, 2, 'Passwords de Paises (Champion)', 'Menu Principal -> Continue Country (Dificuldade Champion)', 'Controle 1', 'South America: EDUCATED | Japan: OILCLOTH | Germany: WRECKAGE | Scandinavia: CARACOLE | France: EPYLLION | Italy: GLUCAGON | U.K.: KEELSON_', 'Carrega diretamente o pais escolhido', 'Permite acessar diretamente qualquer campeonato na dificuldade mais alta (Champion).'),
    (1765, 2, 'Tela Secreta de Creditos', 'Menu Principal -> Modo 2 Players -> Tela de Nomes', 'Controle 1 e 2', 'Nome P1: "_DISPLAY" | Nome P2: "_CREDITS" (iniciando com espaco em branco) -> End', 'Os creditos da equipe comecam a rolar', 'Exibe a tela oculta de creditos dos desenvolvedores da Gremlin Graphics.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1765, 3, 'Detonado dos 8 Campeonatos e Estrategia de Pit Stop', 1, 'USA, South America, Japan, Germany, Scandinavia, France, Italy e U.K.', 'medio', '1. Inicio da corrida: Nunca gaste Nitro na largada com o pelotao fechado; aguarde ultrapassar o trafego inicial.\n2. Gerenciamento de combustivel: Observe o medidor de gasolina a partir da penultima volta. Entre no Pit Lane apenas quando realmente precisar, segurando ↑ no D-Pad para abastecer mais rapido.\n3. Curvas cegas e colinas: Memorize as placas de sinalizacao no topo da pista; reduza levemente antes das curvas em "S" de Alemanha, Franca e Reino Unido.\n4. Use o Nitro restante na reta final da ultima volta para garantir a lideranca nos metros decisivos.', 'Na dificuldade Champion, carros com menor consumo (Sidewinder e Weasel) muitas vezes evitam uma parada extra nos boxes, compensando a velocidade final menor.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1765, 4, 'Tutorial de Escolha de Carros e Cambio Manual vs Automatico', 'iniciante', 'Selecao de Veiculo e Direcao', 'Cada um dos 4 carros de Top Gear atende a um perfil de jogador:\n- Cannibal (Vermelho): Maior velocidade maxima (236 km/h) e aceleracao rapida, mas baixa aderencia e alto consumo de combustivel (ideal para veteranos).\n- Sidewinder (Branco): Menor velocidade (210 km/h), porem otima estabilidade e baixissimo consumo (excelente para iniciantes e corridas longas).\n- Razor (Roxo): Equilibrio solido entre velocidade, curvas e consumo.\n- Weasel (Azul): Boa estabilidade e economia de combustivel com desempenho consistente.\nDica: Trocar para Cambio Manual permite segurar a marcha mais tempo nas subidas e alcancar aceleracao superior ao cambio automatico.', 'Acelerador / Freio / Troca de Marcha / Nitro');
