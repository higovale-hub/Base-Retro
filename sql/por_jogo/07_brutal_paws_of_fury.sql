-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Brutal: Paws of Fury
-- ID no Catalogo: 165 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1994 | Desenvolvedora: Imagitec Design
-- Arquivo: sql/por_jogo/07_brutal_paws_of_fury.sql
-- Conteudos: 10 poderes/comandos | 3 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (165, 'brutal-paws-of-fury', 'Brutal: Paws of Fury', 'Brutal: Animal Buranden (JP)', 'luta', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1994, '1994-12-22', '1994-12', '1994', 'Imagitec Design', 'GameTek', 2, 'Jogo de luta com animais antropomorficos mestres em artes marciais (Kung-Fu Bunny, Prince Leon, Foxy Roxy, Dali Llama), onde voce aprende novos golpes ("katas") conforme ganha cinturoes.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (165, 1, 'Kung-Fu Bunny', 'Katas de Shaolin Kung Fu (Cinturoes / Password Completo)', 'golpe_especial', 'Especiais desbloqueados por faixa (Password todos os katas: OOOOOOOOCL8PC): Chutes voadores, investidas rapidas e projetil espiritual', 'Aprende katas vencendo lutas ou via password', 'Coelho equilibrado estilo Shaolin, ideal para iniciantes.'),
    (165, 1, 'Prince Leon (O Leao)', 'Katas de Karate / Estilo Real', 'golpe_especial', 'Password todos os katas: OOBOOOOOCL8QD | Golpes pesados de garra, rugido e chutes giratorios de alto dano', 'Aprende katas vencendo lutas ou via password', 'Leao poderoso com ataques pesados de grande impacto.'),
    (165, 1, 'Foxy Roxy', 'Katas de Ninja / Agilidade', 'golpe_especial', 'Password todos os katas: O↑COOOOOCL8VD | Movimentos acrobaticos, rasteiras velozes e chutes aereos', 'Aprende katas vencendo lutas ou via password', 'Raposa velocissima com excelente alcance de pernas e esquivas.'),
    (165, 1, 'Rhei Rat', 'Katas de Thai Boxing (Muay Thai)', 'golpe_especial', 'Katas de joelhada voadora, cotoveladas e sequencias rapidas de chutes baixos', 'Desbloqueia novos golpes a cada cinturao', 'Rato lutador de Muay Thai especialista em pressao de curta distancia.'),
    (165, 1, 'Ivan the Bear', 'Katas de Luta Livre / Forca Bruta', 'golpe_especial', 'Agarroes esmagadores, investida de ombro e golpes de peso extremo', 'Desbloqueia novos golpes a cada cinturao', 'Urso peso-pesado com o maior dano fisico por acerto do elenco.'),
    (165, 1, 'Tai Cheetah', 'Katas de Tai Chi e Velocidade', 'golpe_especial', 'Contra-ataques fluidos, avancos rapidissimos e chutes em sequencia', 'Desbloqueia novos golpes a cada cinturao', 'Guepardo agil que castiga ataques lentos com contra-golpes.'),
    (165, 1, 'Kendo Coyote', 'Katas de Kendo / Espada de Bambu', 'golpe_especial', 'Estocadas de longo alcance com shinai, cortes antiaereos e investida rapida', 'Desbloqueia novos golpes a cada cinturao', 'Maior alcance de ataques normais usando sua espada de kendo.'),
    (165, 1, 'Chung Poe', 'Katas de Kung Fu Antigo / Transformacao', 'golpe_especial', 'Tecnicas misticas de mestre, ataques giratorios e golpes evasivos', 'Desbloqueia novos golpes a cada cinturao', 'Mestre veterano com movimentacao enganosa e alto dano tecnico.'),
    (165, 1, 'Dali Llama (Chefe Final Secreto)', 'Katas Espirituais de Mestre', 'golpe_especial', 'Titulo: X, A, B, A, ←, A | Password especial: 74YGDXY | Projeteis misticos, levitacao e golpes de longo alcance', 'Chefe final / Jogavel via codigo na tela titulo', 'Anfitriao do torneio com o repertorio mais forte e completo do jogo.'),
    (165, 1, 'Todos os Lutadores', 'Taunt Curativo (Recuperar Vida!) e Golpes Direcionais', 'tecnica_secreta', 'TAUNT CURATIVO: A + B juntos (recupera barra de vida!) | Roundhouse: ← + Ataque | Reach Attack: → + Ataque | Ataque Aereo: Ataque no pulo', 'A qualquer momento seguro da luta', 'Mecanica secreta crucial: provocar com A + B regenera sua energia durante a luta!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (165, 2, 'Desbloquear o Chefe Secreto Dali Llama', 'Tela de Titulo Principal', 'Controle 1', 'X, A, B, A, ←, A', 'Voz/som de confirmacao', 'Libera o mestre final Dali Llama na tela de selecao de personagens!'),
    (165, 2, 'Password de Invencibilidade', 'Tela de Password', 'Controle 1', 'NINE SPROGS', 'Codigo aceito', 'Ativa invencibilidade durante as lutas do torneio.'),
    (165, 2, 'Passwords com Todos os Golpes (Katas) Liberados', 'Tela de Password', 'Controle 1', 'Kung-Fu Bunny: OOOOOOOOCL8PC | Prince Leon: OOBOOOOOCL8QD | Foxy Roxy: O↑COOOOOCL8VD | Dali Llama: 74YGDXY (O = Circulo)', 'Personagem carrega com todos os katas desbloqueados', 'Permite usar o repertorio completo de golpes especiais sem precisar subir todas as faixas antes.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (165, 3, 'Detonado da Ilha Brutal: Conquistando Faixas ate Dali Llama', 1, '8 Animais Lutadores -> Chefe Final Dali Llama', 'medio', '1. Nas primeiras lutas, seu lutador conhece poucos golpes especiais — foque em chutes medios, defesa e use o Taunt (A + B) de longe para recuperar vida!\n2. Anote o password apos cada vitoria para nao perder os golpes aprendidos.\n3. Chefe Final Dali Llama: Possui golpes espirituais e longo alcance; use o codigo ou passwords completos se quiser encara-lo com todo o arsenal liberado.', 'O estilo de animacao cartunesco e fluido e cada animal representa uma arte marcial diferente (Karate, Kung Fu, Muay Thai, Kendo, etc.).');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (165, 4, 'Tutorial do Sistema de Aprendizado de Golpes e Taunt Curativo', 'iniciante', 'Sistema de Progressao', 'Diferente de outros jogos de luta, em Brutal: Paws of Fury seu personagem desbloqueia cada movimento ("belt/kata") vencendo lutas e salvando via passwords. Alem disso, apertar A + B para provocar (Taunt) recupera vida!', 'A + B (Taunt que cura vida!) | Titulo: X, A, B, A, ←, A (Dali Llama)');
