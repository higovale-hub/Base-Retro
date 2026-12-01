-- ============================================================================
-- JOGO PLAYSTATION 1: Yu-Gi-Oh! Forbidden Memories
-- ID no Catalogo PS1: 4230 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: tabuleiro/cartas
-- Ano: 1999 | Desenvolvedora: KCEJ / Konami
-- Arquivo: sql_ps1/por_jogo/143_yu_gi_oh_forbidden_memories_ps1.sql
-- Conteudos: 1 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (4230, 'yu-gi-oh-forbidden-memories-ps1', 'Yu-Gi-Oh! Forbidden Memories', 'Yu-Gi-Oh! Shin Duel Monsters (JP)', 'tabuleiro/cartas', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1999, '1999-12-09', '2002-03-20', '2002-11-22', 'KCEJ / Konami', 'Konami', 2, 'Fenomeno absoluto de duelo de cartas no PS1, ambientado no Egito Antigo com sistema unico de fusao direta na mao, estrelas guardias, Star Chips e senhas de 8 digitos das cartas reais.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (4230, 1, 'Fusoes Essenciais da Mao (Sobrevivencia)', 'Twin-Headed Thunder Dragon (2800 ATK), Crimson Sunbird e Bracchio-raidus', 'combo_tecnica', 'TWIN-HEADED THUNDER DRAGON (2800 ATK — a fusao mais importante do jogo!): qualquer Dragao (<2800 ATK) + qualquer Trovao (ou Trovao + Dragao >= 1600 ATK)! | Mystic Sand (2100): Mulher + Rocha | Crimson Sunbird (2300): Fera Alada + Pyro | Metal Dragon (1850): Maquina + Dragao', 'Combinar cartas direto na mao com ↑ + ✕', 'Dominar a fusao do Twin-Headed Thunder Dragon e o que permite zerar a campanha!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (4230, 2, 'Senhas de 8 Digitos das Cartas Mais Uteis (Menu Password -> Star Chips)', 'Menu Password (requer Star Chips)', 'Controle 1', 'Raigeki: 12580477 | Dark Hole: 53129443 | Megamorph: 22046459 | Bright Castle: 82878489 | Dragon Treasure: 01435851 | Twin-Headed Thunder Dragon: 54752875 | Thunder Dragon: 31786629 | Kurama / Dragoes base para fusao', 'Carta liberada para compra com Star Chips', 'Mesmo que cartas raras custem muitos Star Chips, equipamentos (Megamorph/Bright Castle) e dragoes/trovoes baratos aceleram muito o deck!'),
    (4230, 2, 'Farmar Cartas Fortes no Free Duel (S-TEC vs S-POW)', 'Modo Free Duel (Vitoria Rapida vs Vitoria Tecnica)', 'Controle 1', 'S-POW (vencer rapido em 1-4 turnos): dropa monstros fortes (ex: Meadow Mage dropa Meteor B. Dragon 3500 ATK e Dark Magician!) | S-TEC (vencer esgotando deck inimigo / usando muitas magias e armadilhas): dropa magias raras (ex: Pegasus S-TEC dropa Megamorph, Bright Castle e Widespread Ruin!)', 'Rank S-POW ou S-TEC ao fim do duelo', 'Entender a diferenca entre S-POW (monstros) e S-TEC (magias/armadilhas) e o maior segredo do jogo!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (4230, 3, 'Detonado da Campanha: Como Vencer Heishin, Seto 3 e Nitemare', 1, 'Egito -> Torneio -> Templos dos Magos -> Final 6 Duelos Seguidos', 'dificil', '1. Monte um deck focado em Dragoes + Trovoes + Equipamentos (Dragon Treasure, Bright Castle, Megamorph) para invocar Twin-Headed Thunder Dragon (2800 ATK) ja no Turno 1!\n2. Antes da sequencia final de 6 duelos sem poder salvar (Sebek, Neku, Heishin 2, Seto 3, DarkNite e Nitemare), farme no Free Duel contra Meadow Mage (S-POW) ate conseguir Meteor B. Dragon (3500 ATK) e contra Pegasus (S-TEC) para pegar Megamorph e Raigeki!\n3. Aproveite as Estrelas Guardias (ex: Mercurio vence Sol; Marte vence Jupiter) para ganhar +500 de ATK gratis nos choques decisivos!', 'No inicio do jogo, nao precisa vencer Heishin 1 (a historia continua mesmo perdendo para ele).');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (4230, 4, 'Tutorial de Estrelas Guardias (+500 ATK) e Fusao Multipla', 'iniciante', 'Regras Forbidden Memories', 'Diferente do card game tradicional, voce pode fundir 2, 3 ou ate 5 cartas de uma so vez direto da sua mao sem precisar de Polymerization!\nSempre cheque a Estrela Guardia do inimigo: escolher uma estrela superior garante +500 de ATK e DEF no combate.', '↑ (Selecionar cartas para fusao) | △ (Mudar modo Ataque/Defesa) | L1/R1 (Ver Campo)');
