-- ============================================================================
-- JOGO PLAYSTATION 1: Twisted Metal 2
-- ID no Catalogo PS1: 3928 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: ação
-- Ano: 1996 | Desenvolvedora: SingleTrac
-- Arquivo: sql_ps1/por_jogo/130_twisted_metal_2_ps1.sql
-- Conteudos: 1 poderes/comandos | 3 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (3928, 'twisted-metal-2-ps1', 'Twisted Metal 2', 'Twisted Metal 2: World Tour (PS1)', 'ação', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1996, '1997-08-28', '1996-11-08', '1997-02-10', 'SingleTrac', 'Sony Computer Entertainment', 2, 'O auge do combate veicular no PlayStation 1, levando o torneio de Calypso ao redor do mundo (Los Angeles, Paris, Moscou, Nova York, Hong Kong) com Sweet Tooth, Minion e ataques avancados por comando.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (3928, 1, 'Todos os Veiculos (12 Base + Minion & Sweet Tooth)', 'Comandos Secretos de Energia (Freeze, Shield, Rear Fire, Jump, Invisibility)', 'tecnica_secreta', 'Freeze Blast (Congela rival!): ←, →, ↑ | Shield (Escudo): ↑, ↑, → | Jump (Pulo): ↑, ↑, ← | Rear Fire (Tiro traseiro): ←, →, ↓ | Mine (Mina): →, ←, ↓ | Invisibility: →, ↓, ←, ↑ | Minion Special (qualquer carro!): segurar Metralhadora + ↑, ↓, ↑, ↑', 'Consome a barra de Energia especial', 'Saber usar Freeze (←→↑) e Shield (↑↑→) transforma qualquer partida em dominio total!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (3928, 2, 'Desbloquear Minion e Sweet Tooth (Tela de Selecao de Veiculo)', 'Tela de Selecao de Carro', 'Controle 1', 'Minion: L1, ↑, ↓, ← | Sweet Tooth: ↑, L1, △, →', 'Retrato do chefe aparece selecionado', 'Permite dirigir o tanque infernal Minion e o caminhao de sorvete Sweet Tooth!'),
    (3928, 2, 'God Mode, Municao Infinita e Trocar Armas por Vida (Durante a Luta)', 'Durante o Combate', 'Controle 1', 'God Mode (Invencivel): segurar L1+R1+L2+R2 e apertar ↑, ↓, ←, →, →, ←, ↓, ↑ | Municao Infinita: segurar L2+R2 + ↑, ↓, ←, →, →, ←, ↓, ↑ | Super Metralhadora: segurar R2 + ↑, ↓, ←, →, →, ←, ↓, ↑ | Trocar Armas por Vida: ↓, ↑, →, ←, ↑, ↑, ↓, ↓', 'Mensagem ou efeito imediato na arena', 'Os codigos mais famosos da era PS1 para destruir Paris (inclusive a Torre Eiffel!) sem limites.'),
    (3928, 2, 'Pistas Bonus no Modo 2 Jogadores', 'Tela de Selecao de Arena (2P Challenge)', 'Controle 1', 'Jet Moto Track: ↑, ↓, →, R1 | Rooftops: ↓, ←, R1, ↓ | Cyburbia: ↓, ↑, L1, R1', 'Arena secreta carregada', 'Libera arenas exclusivas incluindo a pista de Jet Moto!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (3928, 3, 'Detonado do World Tour ate Minion e Dark Tooth', 1, 'Los Angeles -> Moscou -> Paris -> Amazonia (Minion) -> Nova York -> Antartida -> Holanda -> Hong Kong (Dark Tooth)', 'dificil', '1. Paris Monumental: voce pode explodir a Torre Eiffel com bombas/especiais para derruba-la criando uma ponte ate os telhados secretos!\n2. Amazonia (Minion): use Freeze (←→↑) + Shield (↑↑→) continuamente para anular o combo devastador dele.\n3. Hong Kong (Chefe Final Dark Tooth): mantenha distancia no metro subterraneo, congele-o com ←→↑ e descarregue misseis Homing e Napalm; cuidado com a segunda forma (cabeca de palhaco em chamas)!', 'Em 2 jogadores cooperativo, um jogador pode congelar os inimigos enquanto o outro finaliza com Especial.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (3928, 4, 'Tutorial dos Comandos de Barra de Energia (Freeze e Shield)', 'iniciante', 'Combate Veicular TM2', 'Muitos jogadores jogavam Twisted Metal 2 usando apenas as armas coletadas na pista, mas o verdadeiro segredo e a barra de Energia: os comandos direcionais como Freeze (←, →, ↑) e Escudo (↑, ↑, →) estao disponiveis para TODOS os carros!', '←, →, ↑ (Freeze) | ↑, ↑, → (Escudo) | ↑, ↑, ← (Pulo)');
