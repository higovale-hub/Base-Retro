-- ============================================================================
-- JOGO PLAYSTATION 1: Soul Blade
-- ID no Catalogo PS1: 3345 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1996 | Desenvolvedora: Project Soul / Namco
-- Arquivo: sql_ps1/por_jogo/102_soul_blade_ps1.sql
-- Conteudos: 3 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (3345, 'soul-blade-ps1', 'Soul Blade', 'Soul Edge (JP)', 'luta', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1996, '1996-12-20', '1997-01', '1997-05-01', 'Project Soul / Namco', 'Namco', 2, 'Marco da luta 3D com armas brancas no PS1 (origem de Soulcalibur), celebre pela abertura lendaria, Edge Master Mode com armas colecionaveis, Guard Impact e Critical Edges.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (3345, 1, 'Mitsurugi / Taki / Sophitia / Siegfried / Voldo / Rock / Li Long / Seong Mina / Hwang / Cervantes', 'Ataques Horizontais, Verticais, Guard Impact e Critical Edge', 'combo_tecnica', '□ (Corte Horizontal) | △ (Corte Vertical) | ○ (Chute) | ✕ (Defesa) | Guard Impact (Parry): → + ✕ no instante do golpe inimigo | Critical Edge: □+△+○ com arma cheia (seguido da sequencia do personagem!)', 'Todos os 10 lutadores iniciais + armas do Edge Master', 'Combate tatico com armas, quebra de barra de arma e contra-ataques Guard Impact.'),
    (3345, 1, 'Soul Edge (Chefe Secreto)', 'Espada Demoniaca e Ataques de Alta Prioridade', 'golpe_especial', 'Desbloqueado zerando Arcade com os 10 lutadores base (ou 12h acumuladas de jogo) | Possui alcance brutal e ataques sombrios', 'Chefe final destravavel', 'Encarnacao demoniaca da espada amaldicoada Soul Edge.'),
    (3345, 1, 'Han Myong (Personagem Secreto)', 'Estilo Coreano de Espada Longa', 'golpe_especial', 'Apos liberar Soul Edge: zerar Arcade com Hwang e imediatamente em seguida zerar Arcade com Seong Mina', 'Personagem oculto mestre de Hwang', 'Pai de Seong Mina e mestre de Hwang, combinando tecnicas de espada e lanca.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (3345, 2, 'Desbloquear Soul Edge, Han Myong e Armas Secretas', 'Modo Arcade e Edge Master Mode', 'Controle 1', 'Soul Edge: zerar Arcade com os 10 iniciais (ou 12h jogadas) | Han Myong: apos liberar Soul Edge, zerar com Hwang e logo depois com Seong Mina | Escolher arma conquistada: apertar Select ou ↑ na selecao', 'Novos personagens e armas liberados', 'Expande o elenco para 12 lutadores e dezenas de armas com atributos unicos!'),
    (3345, 2, 'Finais Alternativos Interativos no Modo Arcade', 'Cutscenes Finais de Cada Personagem', 'Controle 1', 'Durante o final de cada personagem, pressionar comandos no momento certo altera o desfecho (ex: Hwang = apertar □; Seong Mina = segurar ✕ + ←/→; Siegfried = lutar contra Soul Edge)', 'Final alternativo secreto exibido', 'Quase todos os personagens tem 2 finais diferentes dependendo dos comandos na cena!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (3345, 3, 'Detonado do Modo Edge Master (Todas as Armas Supremas)', 1, 'Mapa Mundial do Edge Master Mode', 'medio', '1. No Edge Master Mode voce viaja pelo mapa cumprindo desafios especificos (ex: vencer apenas com Ring Out, vencer sem defender, sobreviver a veneno) para desbloquear 7 armas extras para cada guerreiro.\n2. Leia atentamente a condicao de cada livro/capitulo antes de entrar na luta.\n3. As armas finais (como a Soul Edge de cada heroi) podem ser equipadas no Modo Versus pressionando Select na tela de selecao!', 'A trilha sonora permite escolher entre versao Arcade, Arrange e Khan Super Session nas opcoes!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (3345, 4, 'Tutorial de Guard Impact, Barra de Arma e Ring Out', 'iniciante', 'Fundamentos Soul Blade', 'Diferente de Tekken, cada defesa consome a "Barra de Arma" abaixo da sua vida — se ela zerar, sua arma quebra e voce precisa lutar de maos vazias!\nUse o Guard Impact (→ + ✕ no momento exato do impacto) para desviar o ataque inimigo sem gastar a barra da arma.', '□ (Horizontal) | △ (Vertical) | ○ (Chute) | ✕ (Defesa) | → + ✕ (Guard Impact)');
