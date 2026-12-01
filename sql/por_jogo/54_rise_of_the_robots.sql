-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Rise of the Robots
-- ID no Catalogo: 1182 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1994 | Desenvolvedora: Mirage
-- Arquivo: sql/por_jogo/54_rise_of_the_robots.sql
-- Conteudos: 7 poderes/comandos | 3 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1182, 'rise-of-the-robots', 'Rise of the Robots', NULL, 'luta', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1994, '1994-12-22', '1994-12', '1995-01', 'Mirage', 'Absolute Entertainment', 2, 'Jogo de luta futurista famoso pelos graficos renderizados em 3D (e trilha com Brian May do Queen), com o ciborgue ECO35-2 (Cyborg) contra 5 robos industriais e a Supervisor.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1182, 1, 'Cyborg (ECO35-2)', 'Voadora (Jump Kick), Socos Direcionais e Chute Giratorio', 'habilidade', 'Voadora: Pulo + Ataque (golpe principal!) | Soco/Chute Alto, Medio e Baixo: ↑/→/↓ + Botao de Ataque | Bloqueio: ←', 'Unico personagem jogavel no Modo 1P', 'O chute voador cronometrado vence praticamente toda a campanha no modo 1 Jogador.'),
    (1182, 1, 'Loader (Robo 1)', 'Garra Hidraulica e Investida Pesada', 'golpe_especial', 'Ataque Frontal: → + Ataque | Esmagamento com Garra: ↓/↑ + Ataque | Jogavel pelo P2 no modo Versus', 'Primeiro oponente / P2 no VS', 'Robo industrial lento de carga pesada com grande alcance frontal.'),
    (1182, 1, 'Builder (Robo 2)', 'Braco Esticavel e Martelo Pneumatico', 'golpe_especial', 'Soco Telescopico: → + Ataque | Golpe Baixo: ↓ + Ataque | Jogavel pelo P2 no modo Versus', 'Segundo oponente / P2 no VS', 'Robo construtor capaz de acertar a media distancia com o braco extensivel.'),
    (1182, 1, 'Crusher (Robo 3)', 'Esmagamento Corporal e Cabecada Blindada', 'golpe_especial', 'Investida Brutal: → + Ataque | Golpe Pesado: ↑/↓ + Ataque | Jogavel pelo P2 no modo Versus', 'Terceiro oponente / P2 no VS', 'Unidade de demolicao extremamente resistente e de alto dano por impacto.'),
    (1182, 1, 'Military Droid (Robo 4)', 'Canhao Laser e Ataques Taticos', 'golpe_especial', 'Disparo de Longo Alcance / Rajada: direcional + Ataque | Jogavel pelo P2 no modo Versus', 'Quarto oponente / P2 no VS', 'Robo militar equipado com ataques de longo alcance que exigem bloqueio preciso.'),
    (1182, 1, 'Sentry (Robo 5)', 'Choque Eletrico e Agilidade Defensiva', 'golpe_especial', 'Descarga / Ataque Rapido: direcional + Ataque | Jogavel pelo P2 no modo Versus', 'Quinto oponente / P2 no VS', 'Guarda robotico veloz com ataques rapidos antes da batalha final.'),
    (1182, 1, 'Supervisor (Chefe Final)', 'Descarga Eletrica, Metamorfose e Golpes Rapidos', 'golpe_especial', 'Liberada no modo 2P via codigo ↑, →, ↓, ←, B no menu principal | Ataques eletricos de longo alcance e alta prioridade', 'Chefe final / Jogavel no 2P via codigo', 'Lider feminina metamorfa da fabrica Electrocorp com maior velocidade do jogo.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1182, 2, 'Invencibilidade (Sem Dano)', 'Tela de Selecao de Jogadores (Player Select)', 'Controle 1', '↓, B, ↑, B, ↓, ←, →, B', 'Confirmacao ativa invencibilidade', 'Impede que seu robo sofra qualquer dano durante as lutas.'),
    (1182, 2, 'Jogar com a Chefe Supervisor (Modo 2P VS)', 'Menu Principal', 'Controle 1', '↑, →, ↓, ←, B', 'Supervisor liberada no modo 2P', 'Permite selecionar a chefe final feminina Supervisor no modo Versus.'),
    (1182, 2, 'Modificadores de Menu (Invisibilidade, Controles Invertidos, Sem Especiais)', 'Menu Principal / Opcoes', 'Controle 1', 'Invisibilidade: ↑ (4x) + botao | Sem Especiais: ↓ (4x) + botao | Inverter controles do rival: → (4x) + botao', 'Efeito ativado na partida', 'Aplica modificadores curiosos durante os duelos.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1182, 3, 'Detonado da Fabrica Electrocorp ate a Supervisor', 1, 'Loader -> Builder -> Crusher -> Military -> Sentry -> Supervisor', 'medio', '1. No modo 1 Jogador voce so pode jogar com o Cyborg. Como o jogo nao permite pular por cima do oponente (cross-up) e tem IA previsivel, mantenha distancia media e aplique chutes voadores no tempo certo.\n2. Contra o Military Droid e Sentry, proteja-se dos ataques de longo alcance e encaixe golpes baixos seguidos de recuo.\n3. Contra a Supervisor, bloqueie os golpes eletricos e use voadoras curtas para vence-la.', 'No modo 2 jogadores, o Player 2 pode controlar os outros robos da fabrica (alem da Supervisor via codigo).');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1182, 4, 'Tutorial de Espacamento Rigido em Rise of the Robots', 'iniciante', 'Regras do Jogo', 'Em Rise of the Robots, o jogador nao pode passar por cima da cabeca do rival e o jogo usa apenas 1 botao principal de ataque combinado com direcoes no D-Pad. Controlar o ritmo de defesa e distancia do chute voador e a chave para vencer.', 'D-Pad + Botao de Ataque | Tela Player Select: ↓, B, ↑, B, ↓, ←, →, B (Invencibilidade)');
