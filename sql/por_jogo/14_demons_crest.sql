-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Demon's Crest
-- ID no Catalogo: 294 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: ação/aventura
-- Ano: 1994 | Desenvolvedora: Capcom
-- Arquivo: sql/por_jogo/14_demons_crest.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (294, 'demons-crest', 'Demon''s Crest', 'Demon''s Blazon Makaimura Monshō-hen (JP)', 'ação/aventura', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1994, '1994-10-21', '1994-11', '1995-03-01', 'Capcom', 'Capcom', 1, 'Obra cult gotica da Capcom estrelada por Firebrand (Gargoyle''s Quest), combinando exploracao nao linear estilo Metroidvania, 6 Cristas de transformacao, multiplos finais e chefe secreto Dark Demon.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (294, 1, 'Firebrand', 'Transformacoes das Cristas (Fogo, Terra, Agua, Ar, Tempo e Ceu)', 'magia_item', 'Menu Start -> Equipar Crista coletada (Earth, Water, Air, Time, Ultimate Gargoyle)', 'Apos coletar as Cristas nas fases secretas', 'Cada Crista transforma o corpo de Firebrand: Earth quebra rochas pesadas, Water nada livremente, Air voa sem limite de altura e Ultimate Gargoyle reune todos os poderes!'),
    (294, 1, 'Firebrand', 'Voo Planar, Agarrar Paredes e Cabecada (Headbutt)', 'habilidade', 'B -> B no ar (Planar) | Encostar em paredes para escalar | A no chao/ar (Cabecada para quebrar estatuas)', 'A qualquer momento', 'Permite explorar tetos, paredes ocultas e encontrar Pergaminhos, Talismaes e Urnas escondidas.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (294, 2, 'Passwords de Fases, Boss Mode e Ultimate Gargoyle', 'Menu Principal -> Password', 'Controle 1', 'Boss Mode (so chefes): RBNL XHGB VGBB LYLD | Todos os Itens (pronto para Phalanx Final e Dark Demon): TDGM JRMB DBWB ZWSB | Modo Ultimate Gargoyle: FDQP QRMB FGNH GTKL | Fase 2: GDBF YLFV HZJS ZHCS | Fase 7: PBGX RVNG KGKX WRSB', 'Carrega estado completo ou modos especiais', 'Destrava acesso imediato ao chefe secreto Dark Demon, modo so-chefes e a forma Suprema (Ultimate Gargoyle).');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (294, 3, 'Detonado do Final Verdadeiro e Chefe Secreto Dark Demon', 1, '7 Areas + Coleta de 100% -> Phalanx Final -> Dark Demon', 'dificil', '1. Para liberar o verdadeiro final e o chefe secreto Dark Demon, voce precisa coletar 100% dos itens (todas as Cristas, todos os Talismaes, Pergaminhos, 5 Frascos e todos os upgrades de vida) antes de vencer a forma final de Phalanx.\n2. Reexplore fases antigas no mapa mundi (voando em Mode 7) assim que conseguir Earth, Water e Air Gargoyle para abrir caminhos antes inacessiveis.\n3. Apos finalizar com 100%, o jogo entrega um password especial que leva diretamente ao combate secreto contra o Dark Demon (o desafio mais dificil do jogo)!', 'Use o Talisma Fang (dobra dano) ou Armor (reduz dano pela metade) nas batalhas contra Phalanx e Dark Demon.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (294, 4, 'Tutorial de Exploracao com Cristas e Uso de Talismaes/Pocoes', 'iniciante', 'Sistemas de Demon''s Crest', 'Demon''s Crest tem 4 finais diferentes dependendo de quantas Cristas e itens voce coletou antes de derrotar Phalanx. Sempre visite as lojas no mapa para comprar Pergaminhos de magia (como Ginseng para cura) e encher seus frascos de pocao antes dos chefes.', 'B -> B (Voar) | A (Headbutt) | Start (Trocar Crista/Talisma)');
