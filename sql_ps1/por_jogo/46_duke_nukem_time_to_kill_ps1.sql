-- ============================================================================
-- JOGO PLAYSTATION 1: Duke Nukem: Time to Kill
-- ID no Catalogo PS1: 892 | Sistema: PlayStation 1 (Ocidente NA/PAL) | Regioes: NA, PAL
-- Tipo do Jogo: tiro
-- Ano: 1998 | Desenvolvedora: n-Space
-- Arquivo: sql_ps1/por_jogo/46_duke_nukem_time_to_kill_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (892, 'duke-nukem-time-to-kill-ps1', 'Duke Nukem: Time to Kill', 'Duke Nukem: Time to Kill (n-Space PS1)', 'tiro', 'PlayStation 1 (Ocidente NA/PAL)', 'NA, PAL', 'Oficial Retail', 1998, NULL, '1998-09-30', '1999-02-15', 'n-Space', 'GT Interactive', 2, 'Aventura de acao e tiro em 3ª pessoa (no estilo Tomb Raider com atitude explosiva!) de Duke Nukem viajando no tempo — Velho Oeste, Europa Medieval e Roma Antiga — com arsenal absurdo, Jet Pack e multiplayer de tela dividida.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (892, 1, 'Duke Nukem (Arsenal Temporal e Itens de Suporte)', 'Desert Eagle, Shotgun, Dynamite, Gatling Gun, Freeze Ray, Energy Weapon e Jet Pack', 'magia_item', 'Cada era historica adiciona armas tematicas ao arsenal de Duke: Dinamite e Rifle no Velho Oeste, Besta/Lanca-Chamas na Era Medieval, e armas futuristas como Freeze Ray (congela porcos policiais para estilhaça-los com 1 chute!), RPG e Laser Gatling!', 'Coletadas nas fases ou via codigo de Pausa', 'O Jet Pack (encontrado em varias fases) permite voar ate areas secretas repletas de cristais de armadura e armas pesadas!'),
    (892, 1, 'Movimentacao em 3ª Pessoa (Mira Automatica, Rolar e Subir Bordas)', 'Lock-On (R1), Rolamento Lateral e Escalar', 'habilidade', 'Segure R1 para travar a mira automaticamente no inimigo mais proximo enquanto pula ou rola lateralmente para esquivar de tiros! | Embaixo d''agua, use o Scuba Gear para explorar passagens submersas!', 'Controle inspirado em Tomb Raider com foco em acao frenetica', 'Atire nas jukeboxes, teloes e objetos interativos da fase inicial "Downtown" para ouvir falas classicas de Duke e achar passagens ocultas!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (892, 2, 'Todos os Codigos de Pausa: Armas Secretas, Dano Dobrado, Invencibilidade, Chaves e Selecao de Fases!', 'Menu de Pausa (Start durante a jogabilidade)', 'Controle 1', '• ARMAS SECRETAS / TODAS AS ARMAS: R1, R2, L2, L1, R1, R2, L2, L1, Select, Select\n• TODAS AS CHAVES DA FASE: ↑, →, ↑, ←, ↓, ↑, →, ←, →, ↓\n• DANO DOBRADO (Double Damage): L2, R2, L2, R2, L2, R2, L2, R2, L2, R2\n• INVENCIBILIDADE TEMPORARIA: R1, L2, L1, L2, R1, L1, R1, L2, L1, L2\n• SELECAO DE FASES: Aperte ↓ (Baixo) 9 VEZES, depois ↑ (Cima) -> volte ao Menu Principal!\n• CABECAO NO DUKE: R1 (9 vezes), ↑ | CABECA MINIATURA: →, R1 (8 vezes), ↓ | CABECAO NOS INIMIGOS: R1 (9 vezes), ←', 'Confirmacao na tela de Pausa!', 'Bonus: segurar L1 + L2 + R1 + R2 durante o logo da GT Interactive na abertura exibe um video promocional secreto de Rogue Trip!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (892, 3, 'Detonado Temporal: Downtown -> Velho Oeste -> Idade Media -> Roma Antiga -> Moloch', 1, '4 Eras Temporais + 3 Chefes Gigantes + Fases Secretas de Desafio', 'medio', '1. Downtown (Presente): encontre os 3 cristais/chaves no bar, metro e boate para ativar a maquina do tempo.\n2. Velho Oeste: use o rifle e dinamites contra os Porcos Cowboys e derrote o chefe no forte/trem.\n3. Europa Medieval: fique atento a armadilhas de espinhos e use o Freeze Ray + Shotgun contra os cavaleiros mutantes no castelo.\n4. Roma Antiga (Final): atravesse o Coliseu, recarregue armadura e municao de RPG/Energy Weapon e derrote o chefe alienigena final usando rolamentos laterais!', 'Concluir os Desafios Secretos escondidos nas fases (como "Target Range") libera fases extras de Deathmatch para 2 jogadores!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (892, 4, 'Tutorial de Mira Travada (Lock-On) e Economia de Medkits', 'iniciante', 'Acao 3ª Pessoa no PS1', 'Sempre mantenha R1 (Lock-On) pressionado durante tiroteios enquanto faz movimentos laterais (L1/L2) — Duke acompanhara o alvo automaticamente enquanto voce esquiva!\nUse o Portable Medkit manualmente pelo inventario quando o HP cair abaixo de 40% para nao morrer em explosoes.', 'R1 (Travar Mira) | □ (Atirar) | ✕ (Pular/Agarrar) | △ (Acao/Usar) | L1/R2 (Trocar Armas/Itens)');
