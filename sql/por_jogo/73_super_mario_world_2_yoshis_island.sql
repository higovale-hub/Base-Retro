-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Super Mario World 2: Yoshi's Island
-- ID no Catalogo: 1530 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: plataforma
-- Ano: 1995 | Desenvolvedora: Nintendo EAD
-- Arquivo: sql/por_jogo/73_super_mario_world_2_yoshis_island.sql
-- Conteudos: 3 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1530, 'super-mario-world-2-yoshis-island', 'Super Mario World 2: Yoshi''s Island', 'Super Mario: Yossy Island (JP)', 'plataforma', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1995, '1995-08-05', '1995-10', '1995-10-05', 'Nintendo EAD', 'Nintendo', 1, 'Obra-prima de plataforma usando o chip Super FX2, onde os Yoshis protegem Baby Mario atraves de 6 mundos cheios de segredos, transformacoes e chefes gigantes.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1530, 1, 'Yoshi', 'Flutter Jump (Voo de Pedalada) e Ground Pound', 'habilidade', 'Segurar B no ar para pedalar e ganhar altura | ↓ no ar para sentada esmagadora (Ground Pound)', 'A qualquer momento', 'Estende drasticamente o alcance dos saltos e esmaga estacas, caixas e inimigos blindados.'),
    (1530, 1, 'Yoshi', 'Arremesso de Ovos com Mira (Travar / Cancelar)', 'habilidade', 'Engolir inimigo (Y) + ↓ para fazer ovo | A para abrir mira e A novamente para disparar | ↓ para cancelar mira', 'Possuir ovos na fila', 'Acerta nuvens aladas ocultas, moedas vermelhas, flores e chefes; ovos quicam em paredes ficando amarelos/vermelhos (dando moedas/estrelas).'),
    (1530, 1, 'Baby Mario (Estrela)', 'Superstar Mario (Corrida pelas Paredes)', 'magia_item', 'Pegar estrela brilhante para transformar Baby Mario temporariamente', 'Em trechos especificos das fases', 'Permite correr em altissima velocidade por paredes e tetos, alcancando areas secretas e moedas vermelhas.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1530, 2, 'Menu Secreto de Minigames (Mini-Battles)', 'Tela do Mapa de Selecao de Mundos', 'Controle 1', 'Segurar Select e pressionar: X, X, Y, B, A', 'Abre tela especial com todos os 6 minigames (inclusive 2 Jogadores!)', 'Permite jogar diretamente qualquer um dos minigames competitivos e bonus sem precisar encontra-los nas fases.'),
    (1530, 2, 'Liberar Fases Extras (Extra 1 a Extra 6)', 'Mapa de cada Mundo', 'Controle 1', 'Alcancando 100 pontos em TODAS as 8 fases de um mundo (30 estrelas, 20 moedas vermelhas e 5 flores)', 'Fase "Extra" e fase Bonus daquele mundo sao liberadas', 'Desbloqueia os 6 estagios mais desafiadores e criativos de todo o cartucho.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1530, 3, 'Detonado 100% dos 6 Mundos e Batalha Final contra Baby Bowser Gigante', 1, 'Mundos 1 a 6 -> Castelo de Baby Bowser', 'medio', '1. Para fechar 100 pontos em uma fase voce precisa terminar com 30 estrelas (o medidor maximo), 20 moedas vermelhas (escondidas como moedas de tom avermelhado/laranja) e 5 flores.\n2. Chefes marcantes: Em Naval Piranha (3-8), voce pode acerta-la com um ovo ANTES de Kamek transforma-la para vencer em 1 segundo! Em Raphael the Raven (5-8), faca Ground Pound nos pinos da lua quando ele passar do lado oposto.\n3. Chefe Final Baby Bowser Gigante (6-8): Mire os ovos gigantes lancados pelos Toadies no horizonte enquanto ele avanca destruindo as plataformas; antecipe a trajetoria da mira enquanto ele caminha.', 'Use itens especiais no menu de pausa (como +10 estrelas, +20 estrelas e lupa) antes de cruzar o anel final da fase para garantir os 30/30 de estrelas!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1530, 4, 'Tutorial de Controle de Mira (Hasty vs Patient) e Flutter Infinito', 'iniciante', 'Controles Yoshi', 'Nas opcoes iniciais, escolha entre mira "Patient" (aperta A uma vez para abrir a mira e A outra vez para atirar — mais precisa) ou "Hasty" (segura A e solta para atirar — mais rapida).\nPara atravessar abismos gigantes, solte B e aperte-o novamente no ponto mais baixo da pedalada para encadear varios Flutter Jumps.', 'Y (Lingua) | B (Pulo/Flutter) | A (Mirar/Lancar Ovo) | L/R (Travar mira)');
