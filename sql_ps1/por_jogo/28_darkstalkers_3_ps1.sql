-- ============================================================================
-- JOGO PLAYSTATION 1: Darkstalkers 3
-- ID no Catalogo PS1: 727 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1998 | Desenvolvedora: Capcom
-- Arquivo: sql_ps1/por_jogo/28_darkstalkers_3_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (727, 'darkstalkers-3-ps1', 'Darkstalkers 3', 'Vampire Savior: EX Edition (JP)', 'luta', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1998, '1998-11-05', '1998-11-30', '1999-11-15', 'Capcom', 'Capcom', 2, 'Edicao completa de Vampire Savior no PlayStation 1 reunindo TODOS os 18 monstros classicos (incluindo Donovan, Huitzil e Pyron que faltavam no arcade original!) e sistema Dark Force.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (727, 1, 'Morrigan / Lilith / Demitri / Felicia / Jon Talbain / Hsien-Ko / B.B. Hood / Jedah', 'ES Moves, EX Specials e Dark Force', 'combo_tecnica', 'ES Move (1 barra): comando do especial com 2 Socos ou 2 Chutes | EX Super (1-2 barras): ex. Morrigan Darkness Illusion (LP, LP, →, LK, HP), Demitri Midnight Bliss (↓↘→ + 2K), Jedah Finale Rosso | DARK FORCE: P+K do mesmo nivel (consome 1 barra)', 'Elenco completo de 18 monstros no PS1!', 'Sistema frenetico sem pausa entre rounds (Damage Gauge com recuperacao branca).'),
    (727, 1, 'Rikuo / Sasquatch / Anakaris / Victor / Lord Raptor / Q-Bee / Bishamon / Donovan / Huitzil / Pyron', 'Arsenal dos 10 Outros Monstros (Incl. Exclusivos PS1)', 'combo_tecnica', 'Donovan, Huitzil e Pyron foram restaurados exclusivamente nos consoles! | Pushblock (Advancing Guard): apertar P rapido defendendo | Pursuit Attack (no inimigo caido): ↑ + P/K', 'Todos os 18 personagens reunidos', 'Combina todos os elencos de Vampire Hunter e Vampire Savior em um unico disco.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (727, 2, 'Jogar com Marionette, Shadow e Oboro Bishamon', 'Tela de Selecao de Personagem', 'Controle 1', 'Destacar "?" (Random) -> segurar Select + apertar botao (Marionette copia o rival; Shadow possui o corpo do adversario vencido!) | Oboro Bishamon: segurar Select ao escolher Bishamon (apos desbloquear)', 'Personagens secretos ativados', 'Libera as tres variacoes ocultas mais curiosas da serie Darkstalkers!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (727, 3, 'Detonado do Modo Arcade e Original Character Mode ate Jedah', 1, 'Torneio de Majigen -> Jedah Dohma', 'dificil', '1. Em Darkstalkers 3 nao existem rounds tradicionais: cada personagem tem duas barras de vida seguidas e o dano branco se recupera se voce evitar levar golpes.\n2. Use Pursuit Attacks (↑ + P/K) sempre que derrubar a CPU para causar dano extra garantido.\n3. Contra Jedah, avance com Pushblock nos discos giratorios e ative Dark Force para finalizar rapidamente.', 'No modo Original Character voce cria e evolui seu proprio monstro gastando pontos de habilidades!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (727, 4, 'Tutorial de Sistema de Barras Continuas, ES Moves e Dark Force', 'intermediario', 'Mecanicas Vampire Savior', 'Quando um lutador perde a primeira barra de vida, a luta continua imediatamente sem resetar a posicao! O trecho branco na barra representa vida recuperavel.\n- ES Move: faca qualquer especial apertando 2 botoes juntos (1 barra).\n- Dark Force: P+K do mesmo nivel ativa poderes unicos (ex: clone de Morrigan ou voo livre).', '2 botoes no especial (ES Move) | P+K (Dark Force) | ↑ + P/K (Ataque no chao)');
