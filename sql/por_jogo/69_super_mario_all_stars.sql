-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Super Mario All-Stars
-- ID no Catalogo: 1525 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: NULL (sem categoria definida)
-- Ano: 1993 | Desenvolvedora: Nintendo EAD
-- Arquivo: sql/por_jogo/69_super_mario_all_stars.sql
-- Conteudos: 2 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1525, 'super-mario-all-stars', 'Super Mario All-Stars', 'Super Mario Collection (JP)', NULL, 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1993, '1993-07-14', '1993-08', '1993-12-16', 'Nintendo EAD', 'Nintendo', 2, 'Coletanea remasterizada com 4 jogos classicos do Mario e sistema de save em cartucho. Registrada como tipo_jogo = NULL por ser uma coletanea multi-titulo sem categoria unica fixa.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1525, 1, 'Mario (Super Mario Bros. 3)', 'Voo com Super Leaf / Tanooki e Estatua', 'habilidade', 'Correr com Y ate encher medidor P -> Pressionar B repetidamente | ↓ + B (Estatua com Tanooki)', 'Equipado com Super Leaf ou Tanooki Suit', 'Permite voar por areas secretas e, com a roupa Tanooki, transformar-se em estatua invulneravel a quase todos os inimigos.'),
    (1525, 1, 'Princesa Toadstool (SMB2)', 'Flutuacao Aerea', 'habilidade', 'Segurar B no ar apos o pulo', 'Em Super Mario Bros. 2 dentro da coletanea', 'Permite planar horizontalmente por alguns segundos sobre abismos longos, facilitando fases avancadas.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1525, 2, 'Continuar no Mesmo Mundo apos Game Over (SMB1 / Lost Levels)', 'Tela de Titulo apos Game Over', 'Controle 1', 'Segurar A e pressionar Start (ou usar o sistema de Save de fases da coletanea)', 'Jogo recomeca no inicio do mundo onde ocorreu o Game Over', 'Evita perder o progresso ao recomecar a partir do primeiro estagio do ultimo mundo alcancado.'),
    (1525, 2, 'Flautas Mágicas no Mundo 1 (Super Mario Bros. 3)', 'Fases 1-3 e 1-Fortress de SMB3', 'Controle 1', 'Fase 1-3: agachar no bloco branco por 5s para cair atras do cenario ate o final | 1-Fortress: voar com folha acima da parede final', 'Sala oculta com bau da Warp Whistle', 'Coletando as 2 Flautas no Mundo 1 e usando uma dentro da Warp Zone leva diretamente ao Mundo 8 (Dark Land).');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1525, 3, 'Detonado de Warp Zones e Atalhos nos 4 Jogos da Coletanea', 1, 'SMB1, The Lost Levels, SMB2 e SMB3', 'facil', '1. Super Mario Bros. 1: Na fase 1-2, suba no teto perto do final para acessar a Warp Zone (Mundos 2, 3 e 4); na fase 4-2, ative a videira oculta para a Warp Zone direta aos Mundos 6, 7 e 8.\n2. Super Mario Bros. 3: Pegue a 1ª Flauta Magica agachando no bloco branco da fase 1-3 e correndo atras do cenario ate o final; pegue a 2ª Flauta voando acima do teto no fim da 1-Fortress. Use uma Flauta e, ja dentro da Warp Zone, use a segunda para ir direto ao Mundo 8.\n3. The Lost Levels: Aproveite o sistema de Save da coletanea, pois o jogo salva a cada fase individual (e nao apenas por mundo).', 'Em Super Mario Bros. 3 da coletanea, derrotar os chefes com a roupa de Sapo ou Tanooki gera dialogos especiais dos reis transformados.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1525, 4, 'Tutorial do Sistema de Save da Coletanea e Diferencas entre os 4 Jogos', 'iniciante', 'Recursos da Coletanea SNES', 'O grande diferencial de Super Mario All-Stars em relacao aos cartuchos originais de NES e a bateria interna com 4 arquivos de Save por jogo:\n- Em SMB1, SMB2 e SMB3, o progresso e salvo ao concluir mundos ou a qualquer momento via menu de Pausa ("Save & Continue" ou "Save & Quit"), retomando do inicio do mundo atual.\n- Em The Lost Levels, o save registra a fase exata!\nDica de Fisica: Em SMB1 e Lost Levels na coletanea, a fisica de quebra de tijolos foi suavemente ajustada, mantendo o impulso ascendente ao quebrar blocos.', 'Start -> Save & Continue / Save & Quit');
