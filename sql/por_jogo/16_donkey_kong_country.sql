-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Donkey Kong Country
-- ID no Catalogo: 322 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: plataforma
-- Ano: 1994 | Desenvolvedora: Rare
-- Arquivo: sql/por_jogo/16_donkey_kong_country.sql
-- Conteudos: 3 poderes/comandos | 4 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (322, 'donkey-kong-country', 'Donkey Kong Country', 'Super Donkey Kong (JP, KR)', 'plataforma', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1994, '1994-11-26', '1994-11-21', '1994-11-24', 'Rare', 'Nintendo', 2, 'Plataforma revolucionaria em graficos pre-renderizados com Donkey e Diddy Kong, animais ajudantes e codigos classicos como BARRAL.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (322, 1, 'Donkey / Diddy Kong', 'Roll Jump (Salto Apos Rolamento)', 'habilidade', 'Pressionar Y para rolar alem da beirada da plataforma -> Pressionar B no ar', 'Qualquer plataforma com beirada', 'Permite saltar mesmo apos sair da borda rolando, alcancando plataformas distantes e barris escondidos.'),
    (322, 1, 'Donkey Kong', 'Hand Slap (Tapa no Chao)', 'habilidade', '↓ + Y', 'No chao com Donkey Kong', 'Golpeia o solo derrotando inimigos pequenos como Klumps/Gnawties e revelando cachos de bananas enterrados.'),
    (322, 1, 'Rambi / Winky / Enguarde', 'Habilidades dos Animais Amigos', 'habilidade', 'Rambi: Y (Investida) | Enguarde: B/Y (Estocada aquatica) | Winky: B (Super Pulo)', 'Montado no animal correspondente', 'Rambi quebra paredes secretas para fases de bonus; Enguarde derrota inimigos marinhos; Winky alcanca areas muito altas.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (322, 2, 'Codigo BARRAL (50 Vidas)', 'Tela de Selecao de Arquivo -> Destacar "Erase Game"', 'Controle 1', 'B, A, R, R, A, L', 'Som de bonus/macaco confirmando', 'Inicia qualquer arquivo de jogo com 50 vidas extras em vez das 5 padrao.'),
    (322, 2, 'Menu de Pratica de Fases Bonus (DYDDY)', 'Abertura com Cranky Kong tocando musica na vitrola', 'Controle 1', '↓, Y, ↓, ↓, Y', 'Abre menu especial de selecao de bonus', 'Permite escolher e praticar qualquer sala de bonus do jogo diretamente.'),
    (322, 2, 'Modo 2 Jogadores "Bad Buddy"', 'Tela de Selecao de Arquivo -> Destacar "Erase Game"', 'Controle 1', 'B, A, ↓, B, ↑, ↓, ↓, Y', 'Som de confirmacao', 'No modo cooperativo 2P Team, o jogador inativo pode roubar o controle a qualquer momento apertando Select.'),
    (322, 2, 'Music Test (Darby Day)', 'Tela de Selecao de Arquivo -> Destacar "Erase Game"', 'Controle 1', '↓, A, R, B, Y, ↓, A, Y', 'Som de confirmacao', 'Permite alternar e ouvir todas as musicas da trilha sonora apertando Select no menu.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (322, 3, 'Detonado: Atalhos Secretos, Fases Criticas e Chefe King K. Rool', 1, 'Kongo Jungle ate Gang-Plank Galleon (King K. Rool)', 'medio', '1. Jungle Hijinxs: Pegue o rinoceronte Rambi e volte/avance derrubando paredes rachadas para abrir salas de bonus e ganhar vidas cedo.\n2. Mine Cart Madness: Pule sobre o primeiro barril de carrinho e caia na parede esquerda para ativar o atalho classico da fase.\n3. Chefe Final King K. Rool (Gang-Plank Galleon): Salte sobre a coroa arremessada e pise na cabeca dele enquanto estiver sem protecao. Na segunda fase, desvie das balas de canhao caindo do ceu; cuidado com os creditos falsos ("Kredits") — a luta recomeca de surpresa!', 'Para atingir 101%, encontre todas as salas de bonus; fases com todas as salas descobertas exibem um ponto de exclamacao "!" ao lado do nome no mapa.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (322, 4, 'Tutorial de Diferencas entre Donkey e Diddy Kong e Busca pelos 101%', 'iniciante', 'Personagens e Exploracao', 'Alternar entre os dois Kongs (botao Select) e fundamental:\n- Diddy Kong: Mais rapido, salta mais longe e segura barris a frente do corpo (funcionando como escudo contra inimigos frontais!).\n- Donkey Kong: Mais pesado e forte, capaz de esmagar inimigos grandes como Krushas pisando neles diretamente e revelar segredos com o Hand Slap (↓ + Y).\nDica de Ouro: Pratique o Roll Jump (rolar alem da borda com Y e pular no ar com B) para alcancar barris bonus inacessiveis com saltos normais.', 'Select (Trocar Kong) | Y (Correr/Rolar/Segurar Barril) | B (Pular)');
