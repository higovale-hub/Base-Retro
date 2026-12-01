-- ============================================================================
-- JOGO PLAYSTATION 1: Pepsiman
-- ID no Catalogo PS1: 2608 | Sistema: PlayStation 1 (Japão) | Regioes: JP
-- Tipo do Jogo: ação
-- Ano: 1999 | Desenvolvedora: KID
-- Arquivo: sql_ps1/por_jogo/90_pepsiman_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (2608, 'pepsiman-ps1', 'Pepsiman', 'Pepsiman: The Running Hero (JP PS1)', 'ação', 'PlayStation 1 (Japão)', 'JP', 'Oficial Retail', 1999, '1999-03-04', NULL, NULL, 'KID', 'KID', 1, 'O lendario "endless runner" cult japones exclusivo do PS1 estrelado pelo super-heroi da Pepsi correndo freneticamente por 4 estagios (e fugindo de uma lata gigante, caminhões e postes) com cutscenes live-action icônicas.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (2608, 1, 'Pepsiman (Os 4 Movimentos Essenciais de Sobrevivencia)', 'Pulo, Super Pulo, Dash (Arrancada) e Slide (Deslize)', 'habilidade', 'Pular: ✕ (aperte 2x para Pulo Duplo em obstaculos altos!) | Dash (quebrar caixas/atravessar portas e acelerar): □ ou ↑ + □ | Slide (deslizar por baixo de caminhoes, cercas e tubulacoes!): ○ ou ↓ + ○ | Frear levemente: ↓ (util em trechos com carros cruzando!)', 'Controles super responsivos exigem reflexo puro', 'Quando Pepsiman enfia a cabeca num tambor/lata de lixo, os controles ESQUERDA e DIREITA ficam INVERTIDOS ate voce bater de raspao ou terminar o trecho — decore isso na Fase 2!'),
    (2608, 1, 'As 3 Skins Secretas Desbloqueaveis', 'Old Pepsiman, Stealth Pepsiman (Invisivel) e Wireframe Pepsiman', 'magia_item', '• OLD PEPSIMAN (visual classico 1996) + FREE PLAY: conclua o jogo 1 vez!\n• EXPERT MODE (sem avisos de seta e mais rapido!): termine o jogo em tempo rapido!\n• STEALTH PEPSIMAN (Invisivel!): conclua o Expert Mode!\n• WIREFRAME PEPSIMAN (Aramado 3D!): colete TODAS as 100 latas de Pepsi em cada fase!', 'Selecionaveis na tela de opcoes/titulo apos desbloquear', 'O jogo nao possui cheats nativos de botao na pausa — todas as recompensas sao puro merito de reflexo e memoria!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (2608, 2, 'Como Desbloquear Free Play, Expert Mode, Old, Stealth e Wireframe Pepsiman', 'Campanha Principal (4 Estagios: San Francisco, Subway, Texas e Pepsi City)', 'Controle 1', '1) Zerar o jogo 1 vez -> libera modo FREE PLAY e a skin OLD PEPSIMAN!\n2) Zerar o jogo rapidamente (sem continuar demais / tempo limite curto) -> libera o EXPERT MODE!\n3) Zerar o EXPERT MODE -> libera o STEALTH PEPSIMAN (transparente/invisivel)!\n4) Coletar TODAS as 100 latas em TODAS as fases -> libera o WIREFRAME PEPSIMAN!', 'Novas opcoes aparecem no menu principal!', 'Dica de ouro nos trechos de fuga (correndo DE FRENTE para a camera fugindo da lata gigante): pule (✕) bem cedo antes dos carros estacionados porque a perspectiva engana a distancia!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (2608, 3, 'Detonado dos 4 Estagios: San Francisco -> Subway -> Texas -> Pepsi City (4-3 Final)', 1, '12 Secoes (4 Estagios x 3 Partes cada)', 'dificil', '1. Estagio 1 (San Francisco): pratique Slide (○) sob os caminhoes e Dash (□) pelas paredes de madeira; na parte 1-3, fuja da lata gigante mantendo-se no centro da rua para desviar rapido.\n2. Estagio 2 (Subway/Construction): atencao maxima ao trecho do tambor na cabeca (controles invertidos!) e aos buracos nos trilhos do metro.\n3. Estagio 3 (Texas): na fase do skate e da fuga do caminhao de toras, memorize o lado de cada obstaculo — deslize sob as barreiras vermelhas.\n4. Estagio 4 (Pepsi City — Fabrica da Pepsi): o maior desafio do jogo! Use pulo duplo sobre as esteiras eletricas e mantenha sangue frio na fuga final da lata colossal dentro da fabrica para salvar a cidade da sede!', 'Cada 100 latas coletadas concedem 1 vida extra — memorize as fileiras de latas nas Fases 1 e 2 para chegar em Pepsi City com o maximo de vidas!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (2608, 4, 'Tutorial de Memorizacao, Controles Invertidos e Cancelamento de Dash', 'iniciante', 'Sobrevivendo em Pepsiman', 'Pepsiman e um jogo de ritmo e memoria: nao tenha medo de perder vidas aprendendo o padrao das secoes 3 e 4.\nLembre-se que voce pode deslizar (○) mesmo logo apos pousar de um pulo para passar por sequencias imediatas de "pula caixa -> desliza sob caminhao"!', '✕ (Pular / Pulo Duplo) | ○ (Slide) | □ (Dash) | ←/→ (Mudar de faixa)');
