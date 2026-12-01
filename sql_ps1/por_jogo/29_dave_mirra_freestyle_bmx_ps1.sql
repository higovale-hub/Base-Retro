-- ============================================================================
-- JOGO PLAYSTATION 1: Dave Mirra Freestyle BMX
-- ID no Catalogo PS1: 730 | Sistema: PlayStation 1 (Ocidente NA/PAL) | Regioes: NA, PAL
-- Tipo do Jogo: esporte
-- Ano: 2000 | Desenvolvedora: Z-Axis
-- Arquivo: sql_ps1/por_jogo/29_dave_mirra_freestyle_bmx_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (730, 'dave-mirra-freestyle-bmx-ps1', 'Dave Mirra Freestyle BMX', 'Dave Mirra Freestyle BMX: Maximum Remix (PS1)', 'esporte', 'PlayStation 1 (Ocidente NA/PAL)', 'NA, PAL', 'Oficial Retail', 2000, NULL, '2000-09-30', '2000', 'Z-Axis', 'Acclaim Max Sports', 2, 'O grande classico de BMX do PlayStation 1 no estilo Tony Hawk, com fisica ragdoll hilária nas quedas, sistema de Modificadores de manobras em 2 estagios, trilha explosiva (Deftones, Sublime, Rancid) e o personagem secreto Slim Jim!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (730, 1, 'Sistema de Manobras em 2 Estagios (Base + Modificador)', 'Backflips, Tailwhips, Superman Seat Grabs, Barspins e Grinds', 'combo_tecnica', 'Diferente de jogos comuns, voce pode MODIFICAR qualquer manobra no ar apertando o botao de manobra uma segunda vez + direcao (ex: iniciar um Tabletop e emendar um No-Hander ou Tailwhip no mesmo salto!), multiplicando drasticamente a pontuacao!', 'Permite centenas de variacoes de manobras aereas', 'Use Grinds (△) saindo com Backflip (↓, ↓ + ✕) e modificadores para destruir os recordes de Pro Quest!'),
    (730, 1, 'Desbloqueaveis de Cada Piloto no Pro Quest', 'Modos Ghost Rider, Exorcist, Night Vision, 1ª Pessoa e Suspensao', 'magia_item', 'Zerar o Pro Quest com pilotos especificos libera cheats oficiais no menu Options:\n• Joey Garcia -> Ghost Rider Mode\n• Troy McMurray -> Exorcist Mode\n• Shaun Butler -> Night Vision Mode\n• Mike Laird -> First Person View (1ª Pessoa!)\n• Chad Kagy -> Bike Suspension Mode\n• Kenan Harkin -> Sticky Crash Mode', 'Ativaveis no menu de cheats apos zerar', 'O modo 1ª Pessoa (Mike Laird) e o Sticky Crash (onde o piloto gruda nas paredes ao cair!) sao hilarios!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (730, 2, 'Codigos de Selecao: Desbloquear SLIM JIM, Todos os Estilos e Todas as Pistas!', 'Telas de Selecao no Modo Pro Quest', 'Controle 1', '• DESBLOQUEAR SLIM JIM (Mascote Secreto!): Na tela de Selecao de Piloto, aperte ↓, ↓, ←, →, ↑, ↑, ○!\n• TODAS AS PISTAS (Levels): Na tela de Selecao de Pista, aperte ←, ↑, →, ↓, ←, ↓, →, ↑, ←, ○!\n• TODOS OS ESTILOS (Styles): Na tela de Selecao de Estilo, aperte ←, ↑, →, ↓, ←, ↓, →, ↑, ←, ○!', 'Som de confirmacao libera o conteudo imediatamente!', 'Slim Jim (o boneco de salaminho dos comerciais!) tem status altissimos e animacoes exclusivas!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (730, 3, 'Detonado do Pro Quest: Woodward -> Greenville -> Trainyards -> Competicoes', 1, 'Objetivos Amador, Pro e Hardcore + Bicicletas Melhores', 'medio', '1. Conclua primeiro os objetivos faceis (Amador) de cada pista para destravar bicicletas melhores (mais altura de salto e giro mais rapido!).\n2. Nos objetivos Hardcore (ex: acertar gaps especificos ou quebrar objetos em lugares altos), use a melhor bike desbloqueada e pegue impulso descendo rampas antes do salto.\n3. Nas competicoes, garanta 2 baterias limpas sem quedas usando Backflips/Frontflips com modificadores e Grinds longos!\n4. Zere o Pro Quest com pilotos diferentes para liberar todos os modos especiais e filmes bonus.', 'Nos gaps dificeis (saltos de um lado a outro), dê um Bunny Hop no ultimo instante da rampa soltando ✕ no pico!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (730, 4, 'Tutorial de Bunny Hop, Modificadores e Fisica Ragdoll', 'iniciante', 'Dominando a BMX', 'Segure ✕ para agachar na bike e solte no topo da rampa para altura maxima; aperte □ ou ○ + direcao para iniciar uma manobra e aperte novamente no ar para aplicar o Modificador!\nSempre alinhe as duas rodas com a inclinacao da rampa antes de pousar para nao ativar o boneco de pano (ragdoll).', '✕ (Bunny Hop) | □ / ○ (Manobras + Modificador) | △ (Grind) | L1/R1 (Girar)');
