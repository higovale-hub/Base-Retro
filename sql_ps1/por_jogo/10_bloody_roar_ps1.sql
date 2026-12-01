-- ============================================================================
-- JOGO PLAYSTATION 1: Bloody Roar
-- ID no Catalogo PS1: 361 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1997 | Desenvolvedora: Eighting / Raizing
-- Arquivo: sql_ps1/por_jogo/10_bloody_roar_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (361, 'bloody-roar-ps1', 'Bloody Roar', 'Bloody Roar: Hyper Beast Duel (Hudson Soft PS1)', 'luta', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1997, '1997-11-06', '1998-01-02', '1998-03', 'Eighting / Raizing', 'Hudson Soft / Sony', 2, 'O jogo que iniciou a cultuada franquia de luta de Zoanthropes no PS1, permitindo transformar os 8 lutadores (Yugo, Alice, Long, Gado, Bakuryu, Fox, Mitsuko e Greg) em feras em pleno combo, com paredes quebraveis e cheats de Cabecao e Kid Mode!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (361, 1, 'Os 8 Lutadores Zoanthropes (Transformacao Fera em Pleno Combo!)', 'Yugo (Lobo), Long (Tigre), Bakuryu (Toupeira), Alice (Coelha), Gado (Leao), Greg (Gorila), Mitsuko (Javali) e Fox (Raposa)', 'golpe_especial', 'Transformar em Fera (quando a barra Beast piscar): aperte ○ (Beast) — a explosao de transformacao repele inimigos e regenera parte da vida azul!\n• Yugo (Lobo): ↓, ↘, → + □ (Spiral Fang) | Long (Tigre): combos infinitos de arte marcial (Circle Combo!) | Bakuryu (Ninja Toupeira): teleporte ↓, ↙, ← + ○ | Gado (Leao): golpes devastadores que quebram paredes da arena!', 'Botao ○ ativa golpes de Fera exclusivos apos transformar!', 'Usar o comando Rave (R1/L1 — modo furia de velocidade!) permite cancelar golpes e estender combos devastadores na forma de fera!'),
    (361, 1, 'Rave Mode (Velocidade Extrema) e Paredes Destrutiveis', 'Quebrar a Jaula da Arena + Ring Out', 'combo_tecnica', 'Arremessar ou finalizar um combo forte contra a parede da arena QUEBRA o muro causando dano extra (e, em arenas abertas, Ring Out!). Ativar Rave consome sua barra de Fera para acelerar absurdamente todos os golpes!', 'Exclusivo do Bloody Roar 1', 'Long (o Tigre) possui sequencias encadeadas de 6 a 10 golpes que drenam quase toda a vida do adversario se ele nao esquivar!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (361, 2, 'Codigos da Tela de Selecao: Modo Cabecao, Kid Mode (Mini Lutadores) e Traje Alternativo!', 'Tela de Selecao de Personagem', 'Controle 1', '• MODO CABECAO (Big Head): SEGURE L2 e selecione seu personagem com ✕!\n• KID MODE (Lutadores Pequenos!): SEGURE R2 e selecione seu personagem com ✕ ou ○!\n• ROUPA ALTERNATIVA: Pressione ○ em vez de ✕ ao escolher seu lutador!\n• ALICE COLEGIAL (School Girl Alice!): Complete o modo Time Attack em MENOS DE 10 MINUTOS!', 'Visual alterado imediatamente na luta!', 'Tambem: zerar o Arcade Mode na dificuldade 4 ou superior com cada personagem libera opcoes extras no menu Bonus Options (como Life Recovery, Arenas Gigantes, Sem Barra e Sem Paredes)!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (361, 3, 'Detonado do Arcade Mode e Time Attack (<10 Minutos para Alice Colegial)', 1, '8 Lutas Arcade -> Chefe Final (Gado / Rave) -> Bonus Options', 'facil', '1. Mantenha a pressao ofensiva e transforme-se em Fera (○) logo no meio de um combo para cancelar a recuperacao e ganhar dano/alcance extras.\n2. Para liberar todas as opcoes secretas (Bonus Options), suba a dificuldade para o Nivel 4+ nas opcoes e zere o Arcade com diferentes lutadores.\n3. Para liberar a School Girl Alice no Time Attack (<10 minutos), escolha Bakuryu, Long ou Yugo, abuse de combos rapidos com transformacao imediata e empurre os rivais contra as paredes quebraveis!', 'Quando sua barra de vida tiver parte azul (recuperavel), transforme-se em Fera rapidamente para regenerar essa vida!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (361, 4, 'Tutorial de Transformacao, Regeneracao de Vida Azul e Guard Escape', 'iniciante', 'Fundamentos Bloody Roar', 'Bloody Roar usa 4 botoes simples: □ (Soco), △ (Chute), ○ (Fera/Transformacao) e ✕ (Defesa/Esquiva lateral!).\nApertar ✕ no instante exato de um golpe inimigo faz um Guard Escape (esquiva perfeita para o lado), deixando as costas do rival totalmente abertas!', '□ (Soco) | △ (Chute) | ○ (Fera/Beast) | ✕ (Defesa / Esquiva Lateral)');
