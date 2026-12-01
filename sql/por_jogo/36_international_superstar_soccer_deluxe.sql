-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: International Superstar Soccer Deluxe
-- ID no Catalogo: 627 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: esporte
-- Ano: 1995 | Desenvolvedora: Konami Computer Entertainment Osaka
-- Arquivo: sql/por_jogo/36_international_superstar_soccer_deluxe.sql
-- Conteudos: 2 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (627, 'international-superstar-soccer-deluxe', 'International Superstar Soccer Deluxe', 'Jikkyō World Soccer 2: Fighting Eleven (JP)', 'esporte', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1995, '1995-09-22', '1995-11', '1996-01-25', 'Konami Computer Entertainment Osaka', 'Konami', 2, 'Classico do futebol 16-bit no SNES com Modo Scenario, taticas profundas e o celebre macete do Arbitro Cachorro.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (627, 1, 'Jogador com a Bola', 'Tabela Rapida (One-Two Pass)', 'habilidade', 'Pressionar X para tocar e correr -> receber de volta com B ou Y', 'Durante a construcao de jogada ofensiva', 'O jogador toca a bola e dispara em velocidade nas costas da zaga adversaria para receber em profundidade.'),
    (627, 1, 'Jogador com a Bola', 'Chute com Efeito / Encoberto', 'habilidade', 'Segurar direcao no D-Pad ao chutar (Y) ou tocar levemente para cavadinha', 'Na entrada da area ou em cobrancas de falta', 'Aplica curva acentuada na bola para fugir do goleiro em faltas e chutes colocados.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (627, 2, 'Arbitro Cachorro (Konami Code)', 'Tela de Titulo Principal', 'Controle 2', '↑, ↑, ↓, ↓, ←, →, ←, →, B, A (no Controle 2)', 'Latido de cachorro confirma o codigo', 'Substitui o juiz humano das partidas por um cachorro que corre pelo campo e aplica cartoes normalmente.'),
    (627, 2, 'Desbloquear Time All-Star', 'Tela de Titulo Principal', 'Controle 1', 'R, ↑, ↓, L, X, B, ←, A, →, Y', 'Latido de cachorro confirma o desbloqueio', 'Libera a selecao All-Star com os melhores jogadores do jogo para disputar amistosos e torneios.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (627, 3, 'Detonado do Modo Scenario e Estrategia da Copa Internacional', 1, 'Modo Scenario (12 Desafios) e International Cup', 'medio', '1. Modo Scenario: Cada cenario coloca voce em desvantagem nos minutos finais de jogos historicos. Aumente a mentalidade ofensiva (formacao 3-4-3 ou 4-3-3) e abuse das tabelas rapidas pelas pontas.\n2. Jogada mortal pelas laterais: Corra com o ponta ate a linha de fundo, cruze rasteiro ou alto para o atacante central e finalize de primeira (voleio/cabecada).\n3. Na defesa, evite dar carrinhos dentro da grande area; acompanhe o atacante fechando o angulo do chute e use o goleiro manualmente quando necessario.', 'No modo International Cup, observe a seta de condicionamento fisico (carinha/seta verde ou amarela) antes de cada jogo e substitua jogadores com seta roxa para baixo.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (627, 4, 'Tutorial de Cobrancas de Falta, Escanteios e Formacoes Taticas', 'intermediario', 'Bolas Paradas e Tatica', '1. Cobrancas de Falta: Mire rente a trave oposta ao goleiro, aperte Y controlando a barra de forca (entre 50% e 70% perto da area) e imediatamente segure ↓ + direcao da curva no D-Pad para fazer a bola passar por cima da barreira e cair no angulo.\n2. Escanteios: Use efeito para dentro (fechado na primeira trave) e aperte o botao de cabecada no ponto mais alto do salto do atacante.\n3. Formacao: Contra selecoes fortes (Brasil, Alemanha, Italia), use 4-4-2 com marcacao por zona ou 3-5-2 para dominar o meio-campo.', 'Y (Chute/Lancamento) | B (Passe) | X (Tabela/Corrida) | D-Pad apos chute (Curva)');
