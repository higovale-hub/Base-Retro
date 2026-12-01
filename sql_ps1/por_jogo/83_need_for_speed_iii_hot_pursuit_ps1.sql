-- ============================================================================
-- JOGO PLAYSTATION 1: Need for Speed III: Hot Pursuit
-- ID no Catalogo PS1: 2320 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: corrida
-- Ano: 1998 | Desenvolvedora: EA Canada
-- Arquivo: sql_ps1/por_jogo/83_need_for_speed_iii_hot_pursuit_ps1.sql
-- Conteudos: 1 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (2320, 'need-for-speed-iii-hot-pursuit-ps1', 'Need for Speed III: Hot Pursuit', 'NFS3: Hot Pursuit (PS1)', 'corrida', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1998, '1998-09-23', '1998-03-25', '1998-04-03', 'EA Canada', 'Electronic Arts', 2, 'Um dos jogos de corrida arcade mais adorados do PS1 (NFS3), inaugurando o modo Hot Pursuit com perseguicoes policiais, supercarros (Lamborghini Diablo, Ferrari 550, El Nino) e codigos de perfil.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (2320, 1, 'Modo Hot Pursuit (Corredor & Policia)', 'Bloqueios, Tapetes de Pregos e Supercarro El Nino', 'habilidade', 'Desviar de bloqueios passando pelas margens/atalhos das pistas | No modo Policia (jogar como viatura), acionar sirene e encurralar corredores para aplicar multas e prisoes!', ' Supercarro El Nino liberado via codigo "rocket"', 'O prototipo futurista El Nino e o carro mais rapido do jogo inteiro!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (2320, 2, 'Codigos de Nome de Perfil (El Nino, CLK GTR, Jaguar e Todas as Pistas)', 'Tela de Perfil / User Name (Options)', 'Controle 1', 'rocket (Libera El Nino!) | amgmrc (Mercedes-Benz CLK GTR) | 1jagx (Jaguar XJR-15) | mcityz (Pista secreta Empire City) | spoilt (Libera todos os carros e pistas padrao!) | seeall (Todas as cameras)', 'Carro ou pista imediatamente desbloqueados!', 'A maneira mais rapida de dirigir o lendario El Nino e a Mercedes CLK GTR no PS1.'),
    (2320, 2, 'Codigos de Loading (Carros Saltitantes e Carro Pesado)', 'Apos confirmar a corrida -> Segurar durante a tela de Loading', 'Controle 1', 'Jumping Beans (Buzinar faz rivais voarem!): segurar Start + Select + R1 + L2 | Heavy Car (Atropela trafego sem desacelerar!): segurar Select + □ + ✕', 'Manter segurado ate a corrida comecar', 'Efeitos hilarios funcionam direto na pista!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (2320, 3, 'Detonado dos Torneios Knockout e Hot Pursuit', 1, 'Beginner -> Expert -> Tournament -> Knockout', 'medio', '1. Aprenda os atalhos secretos de cada pista (como os desvios nas florestas de Hometown e cavernas de Atlantica) para abrir vantagem facil sobre a IA.\n2. No modo Hot Pursuit, nunca pare completamente perto de uma viatura — a barra de prisao (Busted) enche rapido se sua velocidade cair a zero.\n3. Use o codigo "spoilt" ou conclua o modo Knockout para desbloquear as pistas finais e a classe A completa.', 'Pressionar △ buzina e acende os farois — excelente com o codigo Jumping Beans ativado!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (2320, 4, 'Tutorial de Cambio Manual, Atalhos e Esquiva de Pregos', 'iniciante', 'Corrida Arcade PS1', 'O radar policial no painel avisa com antecedencia quando ha viaturas ou bloqueios a frente. Reduza ligeiramente para enxergar o espaco livre ao lado dos tapetes de pregos (Spike Strips) e passe sem furar os pneus!', 'User Name: "spoilt" (Tudo liberado) | "rocket" (El Nino)');
