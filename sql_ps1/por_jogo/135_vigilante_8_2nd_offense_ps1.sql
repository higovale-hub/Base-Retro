-- ============================================================================
-- JOGO PLAYSTATION 1: Vigilante 8: 2nd Offense
-- ID no Catalogo PS1: 4011 | Sistema: PlayStation 1 (Ocidente NA/PAL) | Regioes: NA
-- Tipo do Jogo: corrida
-- Ano: 1999 | Desenvolvedora: Luxoflux
-- Arquivo: sql_ps1/por_jogo/135_vigilante_8_2nd_offense_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (4011, 'vigilante-8-2nd-offense-ps1', 'Vigilante 8: 2nd Offense', 'Vigilante 8: Second Offense (Luxoflux PS1)', 'corrida', 'PlayStation 1 (Ocidente NA/PAL)', 'NA', 'Oficial Retail', 1999, NULL, '1999-10-31', '2000-02-11', 'Luxoflux', 'Activision', 2, 'O grande rival de Twisted Metal no PS1, trazendo combate veicular anos 70 com cenarios destrutiveis, evolucao de carros por Salvage Points, acessorios anfibios/hover/esteira, 3 faccoes e dezenas de passwords oficiais!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (4011, 1, 'Comandos Especiais de Armas (3 Golpes Secretos por Arma!)', 'Mortar, Missiles, Cannon, Rockets e Mines (Comandos Estilo Luta!)', 'golpe_especial', 'Cada arma padrao possui 3 ataques secretos digitados no D-Pad + Metralhadora (L2/R1) gastando municao extra:\n• SKY HAMMER MORTAR: ↓, ↓, ↓ (Turtle Turnover) | ↓, ↓, ↑ (Crater Maker)\n• INTERCEPTOR MISSILES: ↑, ↑, ↓ (Halo Decoy) | ↑, ↑, ↑ (Afterburner)\n• BULL''S EYE ROCKETS: ↑, ↓, ↑ (Road Runner) | ↑, ↓, ↓ (Stampede — saraivada!)\n• BRUISER CANNON: ↓, ↑, ↓ (Cow Puncher — joga inimigos longe!) | ↓, ↑, ↑ (Buckshot)\n• ROADKILL MINES: ←, →, ↓ (Cactus Patch) | ←, →, ↑ (Bear Hug)', 'Funcionam com qualquer carro que possua a arma', 'O "Cow Puncher" (↓, ↑, ↓ com Cannon) e o "Stampede" (↑, ↓, ↓ com Rockets) causam Totaling instantaneo em carros leves!'),
    (4011, 1, '3 Acessórios de Terreno e Evolucao de Carros (Salvage Points)', 'Skis (Neve/Hover), Floats (Agua), Treads (Lama) e Evolucao Visual', 'magia_item', 'Colete pontos verdes de Salvage destruindo inimigos para evoluir visualmente e melhorar os atributos do seu carro! Tambem pegue acessorios nos mapas para andar sobre agua (Floats), voar/planar (Hoverpods) ou subir paredes de gelo (Treads)!', 'Progresso salvo no Memory Card para cada personagem', 'Alem disso, usar o disco do primeiro Vigilante 8 no menu permite jogar TODAS as arenas do 1º jogo no motor melhorado do 2nd Offense!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (4011, 2, 'Todos os Passwords Secretos (Liberar Tudo, Invencibilidade, Monster Wheels e Tiro Rapido!)', 'Options -> Game Status -> Destaque qualquer personagem -> SEGURE L1 + R1 para abrir a tela de Passwords!', 'Controle 1', '• LLA_KCOLNU ("UNLOCK_ALL" ao contrario!): DESBLOQUEIA TODOS OS CARROS, PERSONAGENS E ARENAS!\n• ELBICNIVNI ("INVINCIBLE" ao contrario!): INVENCIBILIDADE!\n• GO_MONSTER: Rodas Gigantes (Monster Wheels)!\n• RAPID_FIRE: Sem intervalo entre tiros (Tiro Rapido)!\n• HI_CEILING: Gravidade Baixa / Hover mais alto!\n• HOME_ALONE: Modo Sem Inimigos (Explorar arenas livremente)!\n• LONG_MOVIE: Ver todos os finais!\n• MIX_N_MATCH: Permite carros repetidos no multiplayer!', 'Mensagem confirma a ativacao do password!', 'Atenção: os underlines "_" fazem parte dos codigos! Segure L1 + R1 na tela Game Status para revelar o campo de senha!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (4011, 3, 'Detonado do Modo Quest: 3 Faccoes (Vigilantes, Coyotes e Drifters) + Totaling', 1, 'Missoes com Objetivos de Cenario + Chefes + Upgrade Completo', 'medio', '1. No modo Quest, leia sempre o objetivo da fase ANTES de sair atirando (muitas fases exigem proteger um predio, destruir antenas ou impedir comboios alem de eliminar rivais!).\n2. Sempre finalize um inimigo com vida baixa usando um golpe especial de arma (ex: Cow Puncher ou Stampede) para causar "TOTALING" — o que dobra os pontos de Salvage dropados!\n3. Interaja com os cenarios (ex: foguete na base da NASA, reator nuclear, avalanches no Alasca) para causar destruicao em massa nos adversarios.\n4. Complete o Quest com todos os personagens iniciais para desbloquear as faccoes secretas e finais completos!', 'Use o Whammy (combo de 2+ ataques especiais seguidos no mesmo inimigo) para ejetar itens e armas dele!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (4011, 4, 'Tutorial de Whammy, Salvage Points e Cenarios Interativos', 'iniciante', 'Combate Veicular Luxoflux', 'Cada arena de Vigilante 8: 2nd Offense e um parque de destruicao — atire em torres, barris, geradores e pontes para abrir passagens secretas e achar armas especiais.\nAcertar um combo de arma (ex: ↑, ↓, ↓ + tiro) logo apos sua arma especial gera um "WHAMMY!" multiplicando o dano.', '□ (Acelerar) | ✕ (Freio/Re) | R1 (Disparar Arma) | L1 (Trocar Arma) | D-Pad + Tiro (Golpes Especiais)');
