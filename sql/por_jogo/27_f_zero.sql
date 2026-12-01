-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: F-Zero
-- ID no Catalogo: 403 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: corrida
-- Ano: 1990 | Desenvolvedora: Nintendo EAD
-- Arquivo: sql/por_jogo/27_f_zero.sql
-- Conteudos: 3 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (403, 'f-zero', 'F-Zero', NULL, 'corrida', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1990, '1990-11-21', '1991-08-23', '1992-04-11', 'Nintendo EAD', 'Nintendo', 1, 'Titulo de lancamento do SNES que popularizou o Mode 7 com corridas futuristas em altissima velocidade e sistema de boost S-JET.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (403, 1, 'Todos os Veiculos', 'Super Jet (S-JET Boost)', 'habilidade', 'Pressionar A (com pelo menos 1 carga "S" acumulada)', 'Ganha 1 S-JET por volta concluida (max. 3)', 'Ativa propulsao extra que eleva a nave bem acima da velocidade maxima; use em retas ou apos rampas de salto.'),
    (403, 1, 'Todos os Veiculos', 'Curva com Inclinacao Lateral', 'habilidade', 'L (inclinar esquerda) ou R (inclinar direita) + D-Pad + soltar/tocar B', 'Curvas fechadas de 90° e hairpins', 'Estabiliza a derrapagem nas curvas sem bater nas muretas eletricas que drenam energia e velocidade.'),
    (403, 1, 'Todos os Veiculos', 'Controle Aereo em Jump Plates', 'habilidade', 'Segurar ↓ (planagem longa) ou ↑ (queda rapida) no ar', 'Apos passar por placas amarelas de salto', 'Controla a distancia do salto para vencer abismos longos ou evitar cair fora da pista.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (403, 2, 'Desbloquear Dificuldade Master', 'Menu de Selecao de Liga e Dificuldade', 'Controle 1', 'Vencer todas as 3 Ligas (Knight, Queen e King) na dificuldade Expert', 'Opcao "Master" surge na selecao de classe', 'Libera a classe de dificuldade maxima com adversarios extremamente agressivos e ritmo implacavel.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (403, 3, 'Detonado das 3 Ligas: Knight, Queen e King League', 1, 'Knight League -> Queen League -> King League (Fire Field)', 'dificil', '1. Knight League: Aprenda o tempo das curvas em Big Blue e compense o vento lateral constante em Death Wind I.\n2. Queen League: Em Port Town I, use freio leve nas curvas de 90°; em White Land I e II, evite virar bruscamente sobre placas magneticas escorregadias.\n3. King League: A pista final Fire Field combina minas terrestres, pistas estreitas sobre lava e curvas fechadissimas. Reduza o ritmo na faixa rosa do Pit Area para recuperar mais energia e guarde seus S-JETs para a reta final da 5ª volta.', 'A cada 10.000 pontos voce ganha uma nave reserva extra. Na King League, Fire Stingray oferece a melhor velocidade de ponta, enquanto Wild Goose resiste melhor as minas.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (403, 4, 'Tutorial de Pilotagem em Mode 7 e Escolha da Nave Ideal', 'intermediario', 'Pilotagem Avancada', 'Em F-Zero, bater nas muretas drena energia e derruba drasticamente a velocidade. Nas curvas fechadas, solte o acelerador por uma fracao de segundo (ou toque levemente o freio) enquanto usa L ou R para inclinar a nave e reacelere na saida.\nEscolha da nave:\n- Blue Falcon: Equilibrada para aprender a Knight League.\n- Golden Fox: Aceleracao absurda para circuitos tecnicos, mas armadura fragil.\n- Wild Goose: Alta resistencia para suportar impactos e minas.\n- Fire Stingray: Maior velocidade maxima (>400 km/h), imbativel nas maos de quem evita colisoes.', 'B (Acelerar) | L/R (Inclinar curva) | A (S-JET Boost)');
