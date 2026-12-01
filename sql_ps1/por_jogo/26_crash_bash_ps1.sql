-- ============================================================================
-- JOGO PLAYSTATION 1: Crash Bash
-- ID no Catalogo PS1: 626 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: ação
-- Ano: 2000 | Desenvolvedora: Eurocom
-- Arquivo: sql_ps1/por_jogo/26_crash_bash_ps1.sql
-- Conteudos: 2 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (626, 'crash-bash-ps1', 'Crash Bash', 'Crash Bandicoot Carnival (JP)', 'ação', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 2000, '2000-12-14', '2000-11-10', '2000-12-01', 'Eurocom', 'Sony Computer Entertainment', 4, 'Party game competitivo de ate 4 jogadores no PS1 opondo os times de Aku Aku e Uka Uka em 28 arenas de minigames (Ballistix, Polar Push, Crate Crush, Tank Wars, Pogo Padlock e Medieval Mayhem), famoso pelo desafio extremo de 200%.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (626, 1, 'Times Aku Aku e Uka Uka (4 Arquetipos)', 'Crash/Coco, Cortex/Brio, Tiny/Kong e Dingodile/Rilla Roo', 'habilidade', 'Crash & Coco: agilidade e giro rapido (bom em Ballistix/Pogo) | Tiny & Koala Kong: arremesso longo de caixas pesadas em Crate Crush | Cortex & N. Brio: ataque a distancia/raio em Crate Crush | Dingodile & Rilla Roo: empurrao forte em Polar Push', 'Cada par de personagens possui fisica distinta', 'Escolher um personagem pesado como Tiny facilita muito os desafios de Crate Crush e Polar Push.'),
    (626, 1, 'Modos de Desafio de Cada Arena', 'Trofeu, Gema, Cristal e Reliquias de Ouro/Platina', 'tecnica_secreta', 'Trofeu: vencer 3 rodadas normais | Gema: vencer com desvantagem (tempo curto ou HP reduzido) | Cristal: vencer sob regra especial (ex: bolas gigantes, minas, gelo escorregadio) | Reliquia Ouro: vencer 2x seguidas contra campeoes | Reliquia Platina: vencer 3x seguidas contra CPU nivel extremo!', 'Necessarios para abrir Warp Rooms e chegar a 200%', 'Um dos desafios de 200% mais dificeis de toda a geracao PS1!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (626, 2, 'Menu Secreto de Cheats (Versao Europeia PAL)', 'Menu Principal (Versao PAL — SLES-02834)', 'Controle 1', 'Inserir rapidamente: ←, →, ←, →, →, ←, →, →, →, ←, →, →, →, →, ←, →, →, →, →, → (padrao 1← e 1→, 2→, 3→, 4→, 5→)', 'Som de confirmacao libera Cheat Menu no menu de Pausa!', 'Permite destravar todas as Warp Rooms e testar todos os minigames na hora (exclusivo da build PAL; na versao NTSC requer GameShark ou progresso normal).'),
    (626, 2, 'Como Alcancar 200% (Final Secreto de Desempate)', 'Modo Adventure (2 Jogadores ou 1 Jogador)', 'Controle 1 e 2', 'Para ultrapassar 100% e chegar a 200%: obtenha TODOS os Trofeus, Gemas, Cristais, Reliquias de Ouro e Reliquias de Platina (com um personagem do bem e um do mal em 2P, a partida final de desempate ocorre automaticamente!)', 'Libera batalha extra e registro de 200%', 'Jogar em Co-op (2P) com um personagem de cada time economiza uma campanha inteira!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (626, 3, 'Detonado Estrategico das 5 Warp Rooms e Chefes (Papu Papu a Oxide)', 1, 'Warp Rooms 1 a 5 -> Chefes -> Reliquias de Platina', 'dificil', '1. Vença os Trofeus iniciais para liberar Papu Papu, Bearminator, Komodo Bros. e Nitros Oxide.\n2. Em Space Bash (Crate Crush) e Sky Balls (Ballistix), foque em derrubar o lider do placar em vez de disputar pontos isolados.\n3. Para Reliquias de Ouro/Platina, decore o padrao de spawn dos power-ups (sapatos de velocidade e nitro) e nunca deixe a CPU acumular escudos.\n4. Em Oxide Ride (chefe final), memorize os obstaculos do corredor espacial antes da fase de Ballistix contra Oxide.', 'Em Polar Panic / Tilt Panic, use o botao de investida (□) carregado na beirada para derrubar 2 rivais de uma vez.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (626, 4, 'Tutorial de Dominio em Ballistix, Polar Push e Pogo Padlock', 'intermediario', 'Minigames Competitivos', 'Em Ballistix, segurar □ imanta a bola de metal por um instante para devolver com curva em direção ao gol aberto.\nEm Pogo Padlock, pinte grandes retangulos usando setas de impulso e passe pelos botoes de "!" para converter os quadrados antes que um rival roube sua cor.', '□ (Acao/Empurrao/Imantar) | ✕ (Pulo/Turbo) | R1/L1 (Giro de mira em Tank Wars)');
