-- ============================================================================
-- JOGO PLAYSTATION 1: Twisted Metal 4
-- ID no Catalogo PS1: 3929 | Sistema: PlayStation 1 (Ocidente NA/PAL) | Regioes: NA
-- Tipo do Jogo: corrida
-- Ano: 1999 | Desenvolvedora: 989 Studios
-- Arquivo: sql_ps1/por_jogo/131_twisted_metal_4_ps1.sql
-- Conteudos: 2 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (3929, 'twisted-metal-4-ps1', 'Twisted Metal 4', 'Twisted Metal 4 (989 Studios PS1)', 'corrida', 'PlayStation 1 (Ocidente NA/PAL)', 'NA', 'Oficial Retail', 1999, NULL, '1999-11-16', NULL, '989 Studios', 'Sony Computer Entertainment', 4, 'O capitulo mais insano e cheio de extras de Twisted Metal no PS1, com Sweet Tooth no comando do torneio, suporte a 4 jogadores (Multitap), Editor de Carros (Create-A-Car), Rob Zombie jogavel e 8 chefes destravaveis por senha!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (3929, 1, 'Comandos de Energia Secreta em Batalha (Energy Attacks)', 'Freeze, Shield, Rear Fire, Jump, Invisibility e Minion''s Special', 'golpe_especial', 'Digite rapidamente no D-Pad durante a batalha (consome barra de Energia):\n• CONGELAR (Freeze): ←, →, ↑\n• ESCUDO (Shield): ↑, ↑, →\n• PULAR (Jump): ↑, ↑, ←\n• TIRO TRASEIRO (Rear Attack): ←, →, ↓\n• INVISIBILIDADE: ↓, ↓, ↑\n• MINA: →, ←, ↓\n• GOLPE DO MINION (Super Combo): ↑, ↓, ↑, ↑, R2!', 'Funcionam com TODOS os carros do jogo!', 'O Freeze (←, →, ↑) seguido do Especial do seu carro e o combo basico mais mortal de toda a serie Twisted Metal!'),
    (3929, 1, 'Create-A-Car (Monte seu Proprio Carro e Especial!)', 'Chassi, Pintura, Cor e Escolha de Arma Especial', 'habilidade', 'O modo Create-A-Car permite escolher o corpo do veiculo, ajustar equilibrio entre Armadura/Velocidade/Especial e equipar quase qualquer golpe especial do jogo!', 'Disponivel direto no menu de selecao de veiculos', 'Perfeito para criar um tanque ultra-blindado com o especial teleguiado de Rob Zombie ou Orbital!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (3929, 2, 'Todas as Senhas dos 8 Chefes Secretos (Incluindo Sweet Tooth e Minion!)', 'Menu Principal -> Options -> Passwords (som de risada confirma!)', 'Controle 1', '• SWEET TOOTH: Start, R1, →, →, ←\n• MINION: △, L1, L1, ←, ↑\n• MOON BUGGY: Start, △, →, L1, Start\n• CRUSHER: ↓, R1, →, R1, L1\n• SUPER AXEL: ↑, →, ↓, ↑, L1\n• SUPER SLAMM: →, L1, Start, ○, Start\n• SUPER THUMPER: ○, △, Start, ○, ←\n• R.C. CAR: ↑, ↓, ←, Start, →', 'Som de risada maligna confirma -> chefe liberado na selecao!', 'Tambem e possivel destravar todos os chefes permanentemente zerando o torneio 1 vez com qualquer personagem!'),
    (3929, 2, 'Senhas de Cheats: Invencibilidade, Armas Infinitas e Especiais Infinitos!', 'Menu Principal -> Options -> Passwords (ou atalhos em jogo)', 'Controle 1', '• INVENCIBILIDADE (God Mode): ↓, ←, L1, ←, →\n• ESPECIAIS INFINITOS: △, L1, ↓, △, ↑\n• ARMAS INFINITAS / MAXIMAS: ↓, Start, R1, ↑, Start\n• SEM PICKUPS DE CURA (Hardcore): △, ←, L1, ↑, Start\n• SUPER POWER-UPS (Dano Dobrado): R1, ↑, Start, →, ←', 'Risada confirma a ativacao do cheat!', 'Combinar Sweet Tooth + Invencibilidade + Especiais Infinitos transforma o torneio num caos absoluto de 4 jogadores!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (3929, 3, 'Detonado do Torneio de Sweet Tooth: Construction Yard ate The Carnival', 1, '8 Arenas + 8 Chefes (Crusher, Moon Buggy, Super Thumper, RC Car, Super Axel, Super Slamm, Minion, Sweet Tooth)', 'medio', '1. Aprenda onde ficam os itens de Cura (Health) e Teleportes de cada arena antes de partir para o ataque aberto.\n2. Contra chefes gigantes (como Crusher, Moon Buggy e Minion), NUNCA fique parado na frente deles! Use Freeze (←, →, ↑), descarregue Especial + Power Missiles e fuja usando Turbo.\n3. Na arena final (The Carnival), elimine primeiro os ajudantes de Sweet Tooth antes de focar nele, usando Shield (↑, ↑, →) sempre que ele disparar a cabeca de palhaco explosiva!\n4. Zerar o torneio libera permanentemente todos os chefes no Save do Memory Card!', 'Em arenas com abismos ou lava, use o Shockwave ou Lightning perto da beirada para empurrar rivais para fora!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (3929, 4, 'Tutorial de Combate Veicular e Gerenciamento de Energia', 'iniciante', 'Sobrevivendo em Twisted Metal 4', 'A barra de energia (verde) recarrega sozinha com o tempo — use-a o tempo todo para congelar inimigos (←, →, ↑) e ativar Escudo (↑, ↑, →) antes de colisoes.\nPressione L1/R1 para alternar armas rapidamente e sempre guarde Power Missiles e Remote Bombs para os chefes!', '□ (Acelerar) | ✕ (Freio/Re) | R2 (Atirar Arma) | L2 (Metralhadora) | L1/R1 (Trocar Arma)');
