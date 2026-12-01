-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Top Gear 3000
-- ID no Catalogo: 1767 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: corrida
-- Ano: 1995 | Desenvolvedora: Gremlin Interactive
-- Arquivo: sql/por_jogo/83_top_gear_3000.sql
-- Conteudos: 1 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1767, 'top-gear-3000', 'Top Gear 3000', 'The Planet''s Champ TG3000 (JP)', 'corrida', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1995, '1995-04-28', '1995-02', '1995', 'Gremlin Interactive', 'Kemco', 4, 'Corrida futurista interplanetaria usando o chip DSP-4 no SNES, com suporte para ate 4 jogadores em tela dividida, bifurcacoes nas pistas, Warp Drive, Jump, Magnet e nave alienigena secreta.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1767, 1, 'Nave/Carro Futurista', 'Habilidades Especiais (Jump, Warp, Attractor/Magnet, Boost)', 'habilidade', 'Comprar modulos na oficina: Jump (pula obstaculos/rivais), Warp (teleporta para frente!), Attractor (puxa energia/rivais)', 'Apos comprar na oficina entre planetas', 'Transforma completamente as corridas interplanetarias, permitindo saltar sobre adversarios e usar Warp nas retas!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1767, 2, 'Passwords: 1 Milhao de Creditos e Supercarro Alienigena', 'Championship -> Password', 'Controle 1', '1 Milhao de Creditos: WJMR BCPR 22T1 BPL0 112 | Supercarro Alienigena (pecas ocultas!): 0MD1 LFJ6 QW86 KR16 L68', 'Inicia com fortuna ou com o carro alienigena secreto', 'Desbloqueia o lendario carro alienigena com cores especiais e desempenho acima do limite normal!'),
    (1767, 2, 'Codigos de Palavras (Sound Test, Creditos e Musica Relaxante)', 'Championship -> Password', 'Controle 1', 'INFODATA (Sound Test e selecao de circuitos) | DISPLAY CREDITS (Creditos) | RELAX (Trilha especial)', 'Menus ocultos / efeitos liberados', 'Codigos escondidos pela equipe da Gremlin no menu de passwords.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1767, 3, 'Detonado da Galaxia: Bifurcacoes, Faixas de Recarga e Upgrades', 1, '47 Pistas em 12 Sistemas Planetarios', 'medio', '1. Diferente do primeiro Top Gear, voce recarrega combustivel/energia passando por cima das faixas luminosas azuis/verdes na pista — nao perca essas faixas em corridas longas!\n2. Compre o modulo JUMP assim que possivel para pular sobre carros lentos e obstaculos sem perder velocidade, e depois evolua para o WARP DRIVE.\n3. Fique atento as placas de bifurcacao (exclusivas gracas ao chip DSP-4): alguns caminhos sao mais curtos, enquanto outros oferecem faixas extras de recarga.', 'Para jogar em 4 jogadores simultaneos na mesma tela (raridade no SNES!), conecte o acessorio Super Multitap.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1767, 4, 'Tutorial de Faixas de Energia e Modulos Futuristas', 'iniciante', 'Sistemas Top Gear 3000', 'Na oficina, lembre-se de que cada peca tem niveis de evolucao (Motor, Cambio, Pneus, Armadura e Arma/Especial). Equilibrar Motor + Pneus garante curvas estaveis mesmo acima de 500 km/h nos planetas finais.', 'Password: WJMR BCPR 22T1 BPL0 112 (1 Milhao) | INFODATA (Sound Test)');
