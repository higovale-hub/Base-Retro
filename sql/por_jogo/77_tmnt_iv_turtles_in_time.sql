-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Teenage Mutant Ninja Turtles IV: Turtles in Time
-- ID no Catalogo: 1653 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: beat 'em up
-- Ano: 1992 | Desenvolvedora: Konami
-- Arquivo: sql/por_jogo/77_tmnt_iv_turtles_in_time.sql
-- Conteudos: 3 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1653, 'tmnt-iv-turtles-in-time', 'Teenage Mutant Ninja Turtles IV: Turtles in Time', 'Teenage Mutant Hero Turtles IV: Turtles in Time (PAL) / Teenage Mutant Ninja Turtles: Turtles in Time (JP)', 'beat ''em up', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1992, '1992-07-24', '1992-08-15', '1992-11-19', 'Konami', 'Konami', 2, 'Beat em up cooperativo das Tartarugas Ninja viajando no tempo, famoso por arremessar inimigos contra a tela e pelo codigo Konami.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1653, 1, 'Todas as Tartarugas', 'Arremesso Contra a Tela (Mode 7 Throw)', 'habilidade', 'Aproximar-se de um Foot Soldier para agarrar -> ↑ ou ↓ + Y', 'Exclusivo da versao SNES', 'Arremessa o inimigo diretamente na direcao da camera/tela; essencial para derrotar o Shredder no Technodrome.'),
    (1653, 1, 'Todas as Tartarugas', 'Ataque Especial Giratorio', 'golpe_especial', 'Y + B simultaneamente', 'Custa pequena parcela de vida se acertar', 'Ataque defensivo giratorio em area que limpa inimigos cercando a Tartaruga com frames de invencibilidade.'),
    (1653, 1, 'Todas as Tartarugas', 'Backflip (Salto Mortal para Tras)', 'habilidade', '↓ + B', 'A qualquer momento no chao', 'Esquiva acrobatica para tras util para escapar de projeteis e ataques em area de chefes.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1653, 2, '10 Vidas Extras (Konami Code)', 'Tela de Titulo -> Destacar "Options"', 'Controle 2', '↑, ↑, ↓, ↓, ←, →, ←, →, B, A (no Controle 2) e depois Start no Controle 1', 'Opcao de vidas no menu aumenta ate 10', 'Libera configurar ate 10 vidas iniciais antes de comecar a campanha.'),
    (1653, 2, 'Remix Secreto da Musica STAFF', 'Menu Options -> Sound Test', 'Controle 1', 'Selecionar a musica "STAFF", tocar com B e apertar Y repetidamente', 'A musica muda para um arranjo remixado', 'Easter egg sonoro escondido no Sound Test pela equipe da Konami.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1653, 3, 'Detonado de Chefes Principais e Batalha contra Super Shredder', 1, 'Big Apple 3 A.M. ate Technodrome (Super Shredder)', 'medio', '1. Baxter Stockman (Fase 1): Mantenha-se em movimento na diagonal para escapar da mira e puna com ataque aereo quando ele descer.\n2. Shredder no Technodrome (Fase 4): Ele fica protegido no fundo da tela; agarre os Foot Soldiers que surgem e arremesse-os contra a camera (↑ ou ↓ + Y) para atingir o vidro do veiculo de Shredder!\n3. Tokka e Rahzar: Evite ficar na linha horizontal durante o golpe de impacto no chao; contra-ataque logo apos a animacao deles.\n4. Slash (Era Pre-Historica): Ele defende ataques frontais; use ataques pelas costas ou Dash Attacks apos ele errar o avanco.\n5. Super Shredder (Chefe Final): Desvie lateralmente dos raios de fogo, gelo e regressao; aproveite o intervalo entre magias para combos curtos.', 'Economize Pizzas inteiras no cenario quando estiver com a vida quase cheia: deixe-as na tela e volte para pega-las apenas apos limpar a onda de inimigos.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1653, 4, 'Tutorial de Escolha das 4 Tartarugas e Controle de Multidoes no Eixo Y', 'iniciante', 'Personagens e Posicionamento', 'Escolha a Tartaruga conforme seu estilo:\n- Leonardo: Totalmente equilibrado (otimo para iniciantes).\n- Donatello: Mais lento, mas possui o maior alcance com o bastao Bo, mantendo inimigos afastados.\n- Raphael: Muito veloz e agressivo em curta distancia.\n- Michelangelo: Rapido e com ataques giratorios eficazes.\nRegra de Ouro em Beat ''em Ups: Nunca fique parado na mesma linha horizontal (eixo Y) de varios inimigos. Mova-se levemente para cima ou para baixo e ataque assim que eles entrarem no seu alcance para evitar ser cercado.', 'Y (Ataque) | B (Pulo) | Y + B (Especial) | ←← ou →→ + Y (Dash Attack)');
