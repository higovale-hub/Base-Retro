-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: The Lion King
-- ID no Catalogo: 1711 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: plataforma
-- Ano: 1994 | Desenvolvedora: Westwood Studios
-- Arquivo: sql/por_jogo/80_the_lion_king.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1711, 'the-lion-king', 'The Lion King', NULL, 'plataforma', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1994, '1994-12-09', '1994-11-09', '1994-11-11', 'Westwood Studios', 'Virgin Interactive', 1, 'Celebrado e desafiador classico da Disney no SNES acompanhando Simba de filhote a leao adulto, famoso pela fase das girafas, o codigo BARRY e a batalha final contra Scar.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1711, 1, 'Simba Filhote', 'Rugido (Roar) e Rolamento', 'habilidade', 'Y (Rugir para virar inimigos de costas e virar macacos) | ↓ correndo (Rolar por tuneis e derrubar hienas)', 'Fases 1 a 6 (Simba jovem)', 'O rugido atordoa besouros/porcos-espinhos e gira os macacos rosas na fase 2!'),
    (1711, 1, 'Simba Adulto', 'Garras, Salto de Ataque e Arremesso (Maul / Throw)', 'habilidade', 'Y (Pata/Garras) | A (Rugido poderoso) | De perto quando o inimigo estiver cansado: pressionar Y/ataque para arremessa-lo por cima das costas!', 'Fases 7 a 10 (Simba adulto)', 'O arremesso (Throw) e o UNICO golpe capaz de derrubar Scar do topo da Pedra do Rei no confronto final!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1711, 2, 'Menu Secreto BARRY (Selecao de Fases e Invencibilidade)', 'Menu Options', 'Controle 1', 'Na tela de Options, pressionar em sequencia: B, A, R, R, Y', 'Mensagem "Cheat Enabled" e menu secreto liberado', 'Abre o lendario menu de desenvolvedor (em homenagem ao programador Barry Marx) com Level Select e Invencibilidade!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1711, 3, 'Detonado das Fases Mais Dificeis: Fase 2 (Macacos) e Batalha contra Scar', 1, 'Pride Lands -> Can''t Wait to Be King -> Stampede -> Pride Rock (Scar)', 'dificil', '1. Fase 2 (Can''t Wait to Be King — Enigma dos Macacos): Os macacos ROSAS mudam a direcao para onde jogam voce quando voce ruge (Y) perto deles! Faca o primeiro macaco rosa jogar para cima/direita e alterne os rugidos nos seguintes para chegar ao avestruz.\n2. Fase 2 (Avestruz): Pule nos galhos baixos, agache nos galhos altos e faca salto duplo nos ninhos duplos.\n3. Chefe Final Scar (Pride Rock): Socar Scar nao o derrota — lute ate ele ficar ofegante (piscando/arquejando) perto da beira esquerda da pedra, chegue bem perto e use o golpe de ARREMESSO para joga-lo precipicio abaixo (como no filme)!', 'Na fase da debandada (Stampede), desvie das pedras pulando no ultimo instante e observe os avisos de seta dos gnus antes que eles aparecam.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1711, 4, 'Tutorial do Arremesso de Simba Adulto (Obrigatorio contra Scar)', 'iniciante', 'Combate de Simba', 'Muitos jogadores travam no chefe final Scar por achar que ele tem vida infinita! Scar so morre quando e arremessado da beirada da Pedra do Rei: bata nele ate ele ficar ofegante, posicione-se de costas para a borda e execute o arremesso de perto.', 'Options: B, A, R, R, Y (Menu Cheat) | Y perto de Scar ofegante (Arremesso)');
