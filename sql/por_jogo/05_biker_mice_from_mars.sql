-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Biker Mice from Mars
-- ID no Catalogo: 128 | Sistema: SNES | Regioes: NA, PAL
-- Tipo do Jogo: corrida
-- Ano: 1994 | Desenvolvedora: Konami
-- Arquivo: sql/por_jogo/05_biker_mice_from_mars.sql
-- Conteudos: 1 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (128, 'biker-mice-from-mars', 'Biker Mice from Mars', NULL, 'corrida', 'SNES', 'NA, PAL', 'Oficial Retail', 1994, NULL, '1994-12', '1995-01', 'Konami', 'Konami', 2, 'Corrida isometrica frenetica da Konami baseada no desenho Esquadrao Marte (Throttle, Modo, Vinnie, Limburger, Greasepit e Karbunkle), com armas, upgrades e modo Super Hard secreto.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (128, 1, 'Throttle / Modo / Vinnie / Viloes', 'Ataques Especiais de Cada Piloto e Turbo', 'habilidade', 'Y (Usar arma/ataque especial — ex: Modo dispara misseis, Vinnie gira em chamas, Throttle derruba com pancada lateral) | B (Acelerar) | A (Frear)', 'Cargas ganhas por volta / upgrades na oficina', 'Cada piloto possui arma exclusiva e dirigibilidade propria; Vinnie e o favorito pela velocidade e ataque giratorio 360°.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (128, 2, 'Desbloquear Dificuldade Super Hard', 'Tela de Titulo Principal', 'Controle 2', 'No Controle 2 pressionar: ↑, X, ←, Y, ↓, B, →, A, ↑, X', 'Risada/som confirma o desbloqueio', 'Libera a dificuldade secreta Super Hard na tela de selecao de dificuldade!'),
    (128, 2, 'Largada Turbo (Turbo Start)', 'Contagem regressiva da largada', 'Controle 1', 'Quando a contagem chegar em "1" / "GO!", apertar B rapidamente varias vezes', 'A moto dispara na frente como se usasse nitro', 'Garante lideranca imediata nas curvas iniciais da corrida.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (128, 3, 'Detonado da Oficina de Charley e Temporadas de Corrida', 1, 'Main Race (5 Temporadas / 30 Corridas)', 'medio', '1. Entre as corridas, visite a oficina de Charley para investir o dinheiro em Engine (Motor), Tires (Pneus — essencial para nao derrapar no gelo e lama!), Armor e Weapon.\n2. Fique atento aos terremotos e raios que caem na pista nas temporadas avancadas, observando a sombra no chao.\n3. Use o dinheiro das primeiras corridas para melhorar Pneus e Motor antes de maximizar o numero de cargas de arma.', 'Em 2 jogadores, o modo Battle Race permite duelos diretos de eliminacao usando armas e colisoes.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (128, 4, 'Tutorial de Escolha de Piloto (Throttle, Modo, Vinnie) e Curvas Isometricas', 'iniciante', 'Pilotagem', 'Os 6 personagens tem perfis distintos:\n- Vinnie: Excelente velocidade e ataque giratorio facil de acertar.\n- Modo: Otimos misseis teleguiados frontais e boa resistencia.\n- Throttle: Muito equilibrado em curvas e aceleracao.\nAperte o botao de direcao suavemente nas curvas de 90° em vez de segurar ate o fim para nao bater nos muros.', 'Titulo (Controle 2): ↑, X, ←, Y, ↓, B, →, A, ↑, X (Super Hard)');
