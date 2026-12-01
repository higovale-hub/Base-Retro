-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Zombies Ate My Neighbors
-- ID no Catalogo: 1952 | Sistema: SNES | Regioes: NA, PAL
-- Tipo do Jogo: ação
-- Ano: 1993 | Desenvolvedora: LucasArts
-- Arquivo: sql/por_jogo/91_zombies_ate_my_neighbors.sql
-- Conteudos: 1 poderes/comandos | 3 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1952, 'zombies-ate-my-neighbors', 'Zombies Ate My Neighbors', 'Zombies (PAL)', 'ação', 'SNES', 'NA, PAL', 'Oficial Retail', 1993, NULL, '1993-09', '1993-10-04', 'LucasArts', 'Konami', 2, 'Cultuado jogo cooperativo da LucasArts com 48 fases + bonus homenageando filmes de terror (zumbis, bebês gigantes, mumias, motosserras e discos voadores) e vasto arsenal criativo.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1952, 1, 'Zeke e Julie', 'Arsenal Anti-Monstros (Pistola d''Agua, Bazuca, Talheres de Prata, Cruz, Pocao Monstro)', 'magia_item', 'Y (Atirar arma selecionada) | X (Usar item especial) | L/R (Trocar arma/item) | B (Radar de vizinhos)', 'Conforme coleta itens pelo mapa', 'Cada monstro tem fraqueza especifica: Lobisomens morrem facil para Talheres de Prata; Bebes Gigantes para Bazuca/Pocao Monstro; Bolhas para Extintor de Incendio!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1952, 2, 'Passwords de Fases Bonus Secretas e Fase dos Creditos', 'Menu Principal -> Password', 'Controle 1', 'Bonus Secretos: BCDF ou GYLM | Fase Secreta dos Creditos (Escritorio LucasArts + Purple Tentacle): XWJR', 'Inicia fases secretas repletas de armas ou a fase dos desenvolvedores', 'A fase secreta XWJR coloca Zeke e Julie dentro do escritorio da LucasArts enfrentando o Tentaculo Roxo de Maniac Mansion!'),
    (1952, 2, 'Passwords de Fases (com 10 Vizinhos Salvos)', 'Menu Principal -> Password', 'Controle 1', 'Fase 5: XHRS (ou CYZQ) | Fase 9: WBGR | Fase 13: CFGY | Fase 17: KKYM | Fase 21: BXBS', 'Salta para marcos da campanha mantendo todos os 10 vizinhos', 'Facilita avançar pelas 48 fases sem perder o progresso.'),
    (1952, 2, 'Easter Egg no Logo da LucasArts', 'Tela inicial do Logo LucasArts', 'Controle 1', 'Pressionar L (grito humano) ou R (latido de cachorro)', 'Efeitos sonoros secretos tocam na abertura', 'Segredo sonoro escondido pela equipe da LucasArts.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1952, 3, 'Detonado de Sobrevivencia: Fraquezas dos Chefes e Economia de Armas', 1, '48 Fases + 7 Bonus -> Dr. Tongue e Aranha Gigante', 'dificil', '1. Ative o Radar (B) frequentemente para priorizar vizinhos cercados por monstros antes que sejam eliminados (cada vizinho perdido reduz o total disponivel na fase seguinte!).\n2. NUNCA desperdice Bazucas, Pocoes Monstro ou Caixas de Pandora em zumbis comuns — guarde-as para o Bebe Gigante (Fase 4), Vermes Gigantes (Fase 12), Mumias e a Aranha Gigante final (Fase 48).\n3. Use a Bazuca tambem para quebrar paredes e cercas de madeira, criando atalhos imediatos ate vizinhos presos.', 'As latas de refrigerante (Soda Cans) explodem paredes rachadas e destroem grupos inteiros de mumias e vampiros!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1952, 4, 'Tutorial de Radar, Fraquezas de Monstros e Chaves Esqueleto', 'iniciante', 'Sobrevivencia', 'Fique atento as Chaves Esqueleto (Skeleton Keys): elas abrem portas com caveira escondendo salas de armas pesadas e passagens bonus. Sempre que encontrar um trampolim ou Pocao Monstro, guarde para atravessar lagos ou vencer chefes gigantes sem levar dano.', 'Y (Arma) | X (Item) | B (Ligar/Desligar Radar) | L/R (Alternar arsenal)');
