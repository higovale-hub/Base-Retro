-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Harvest Moon
-- ID no Catalogo: 549 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: simulação
-- Ano: 1996 | Desenvolvedora: Amccus
-- Arquivo: sql/por_jogo/35_harvest_moon.sql
-- Conteudos: 1 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (549, 'harvest-moon', 'Harvest Moon', 'Bokujō Monogatari (JP)', 'simulação', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1996, '1996-08-09', '1997-06', '1998-01-29', 'Amccus', 'Natsume', 1, 'Precursor dos simuladores de fazenda (Bokujou Monogatari) no SNES, onde voce tem 2,5 anos para restaurar a fazenda do avo, plantar, criar gado, encontrar Power Berries e construir uma familia.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (549, 1, 'Fazendeiro', 'Ferramentas Douradas (Super Tools) e Power Berries', 'habilidade', 'Desbloquear Super Hoe, Super Sickle, Super Axe, Super Hammer, Sprinkler e coletar as 10 Power Berries para aumentar o vigor maximo', 'Ao longo das estacoes e eventos da montanha', 'Reduz drasticamente o gasto de energia e tempo diario, permitindo cuidar de plantacoes gigantes antes do anoitecer.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (549, 2, 'Truque das 18:00 (Tempo Congelado a Noite!)', 'Qualquer noite na fazenda ou montanha', 'Controle 1', 'Apos as 18:00 (6 PM), o relogio do jogo PARA de avancar! Voce pode capinar, plantar, regar, cortar madeira e usar a fonte termal infinitamente na mesma noite!', 'O relogio permanece parado ate voce dormir', 'Estrategia fundamental de Harvest Moon (SNES): faca todas as vendas antes das 17:00 e use a noite infinita + fonte termal na montanha para limpar toda a fazenda e plantar!'),
    (549, 2, 'Localizacao de Power Berries Secretas', 'Fazenda, Montanha e Festivais', 'Controle 1', 'Cavar na fazenda (varias enterradas) | Jogar um peixe grande na lagoa do pescador | Plantar no inverno | Trocar galinha no evento do mascote | Quebrar a pedra na montanha apos o terremoto do 2º verao', 'Cada Power Berry aumenta permanentemente a barra de estamina', 'Coletar todas as 10 Power Berries maximiza sua energia e pontuacao na avaliacao final.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (549, 3, 'Detonado dos 2,5 Anos para o Melhor Final (Avaliacao Perfeita)', 1, 'Primavera Ano 1 ate Verao Ano 3 (Avaliacao do Pai)', 'medio', '1. Ano 1 (Primavera): Use a noite infinita (apos as 18:00) + a Fonte Termal (Hot Spring) na montanha para limpar toda a fazenda, cortar tocos e plantar Nabos (Turnips) e Batatas (Potatoes).\n2. Plante GRAMA (Grass) cedo no pasto: ela e perene e alimenta vacas automaticamente, poupando fortunas em racao.\n3. Casamento (Ann, Ellen, Eve, Maria ou Nina): De presentes favoritos diariamente (bolos, frutas, ovos, flores) e participe dos festivais; amplie a casa duas vezes para casar e ter filhos antes do final do 3º verao.\n4. Cuide diariamente do cachorro (afasta lobos) e do cavalo (serve como caixa de envio movel!).', 'Sempre entregue as colheitas na caixa de envio ANTES das 17:00 (5 PM), quando o cobrador passa!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (549, 4, 'Tutorial de Estacoes, Grama Perene e Melhor Forma de Ganhar Dinheiro', 'iniciante', 'Gestao da Fazenda', '1. Primavera: Batatas e Nabos.\n2. Verao: Tomates e Milho (colheitas continuas que crescem varias vezes sem replantar!).\n3. Outono/Inverno: Foque em ovos de galinha, leite de vaca e madeira para ampliar a casa.\nSempre fale e escove o cavalo e as vacas todos os dias para obter leite Grande (Large Milk) e coracoes maximos.', 'Y (Usar ferramenta) | A (Pegar/Interagir) | B (Correr/Guardar) | Select (Trocar ferramenta)');
