-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Star Fox
-- ID no Catalogo: 1379 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: shoot 'em up
-- Ano: 1993 | Desenvolvedora: Nintendo EAD / Argonaut Software
-- Arquivo: sql/por_jogo/60_star_fox.sql
-- Conteudos: 1 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1379, 'star-fox', 'Star Fox', 'Starwing (PAL)', 'shoot ''em up', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1993, '1993-02-21', '1993-03-23', '1993-06-03', 'Nintendo EAD / Argonaut Software', 'Nintendo', 1, 'Revolucionario shooter espacial 3D usando o primeiro chip Super FX no SNES, com 3 rotas de dificuldade (Level 1, 2 e 3), equipe Star Fox (Fox, Falco, Peppy, Slippy) e a fase surreal secreta Out of This Dimension!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (1379, 1, 'Arwing (Fox McCloud)', 'Barrel Roll (Defletor de Tiros), Boost, Freio e Nova Bomb', 'habilidade', 'Dois toques rapidos em L ou R (Barrel Roll — rebate tiros!) | Y (Laser) | A (Nova Bomb) | X (Boost/Turbo) | B (Freio)', 'Em voo espacial/planetario', 'O Barrel Roll deflete lasers inimigos; combinar Boost e Freio permite atravessar portas fechando e desviar de chefes.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (1379, 2, 'Acessar a Fase Secreta "Out of This Dimension" (Dimensao Surreal)', 'Rota Level 3 (Asteroide -> Segundo Asteroide gigante com rosto)', 'Controle 1', 'Na Rota 3 (Asteroide), atirar no grande asteroide isolado com rachadura/rosto ate surgir o passaro espacial e atravessar o portal que aparece', 'Arwing entra em uma dimensao psicodelica com musica unica e chefe slot-machine!', 'Desbloqueia o famoso nivel secreto "Out of This Dimension" — vencer o chefe caca-niquel libera um final secreto unico (sem sair para Venom)!'),
    (1379, 2, 'Atalho do Buraco Negro (Black Hole Warp)', 'Rota Level 1 (Asteroide) -> Atirar nos 3 asteroides giratorios em sequencia', 'Controle 1', 'Na Rota 1 (Asteroid), destruir os asteroides especiais alinhados na zona final para abrir o portal do Buraco Negro', 'Transporta a equipe para o Black Hole com 3 aneis de warp (para Rota 2, Rota 3 ou direto para Venom!)', 'Permite saltar entre rotas ou cortar caminho diretamente para o planeta final Venom.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (1379, 3, 'Detonado das 3 Rotas (Level 1, 2 e 3) ate o Cerebro de Andross', 1, 'Corneria -> 3 Rotas -> Venom (Andross)', 'medio', '1. Proteja seus companheiros (Falco, Peppy e Slippy) quando eles pedirem ajuda — manter a equipe viva garante suporte contra inimigos e pontuacao alta.\n2. Colete dois icones de Twin Blaster para obter o poderoso Laser Duplo/Hiper Laser (mas cuidado: se sua asa quebrar batendo em paredes, voce perde o upgrade!).\n3. Chefe Final Andross (Venom): Destrua os dois olhos da mascara poligonal, esquive das placas voadoras nas extremidades da tela e dispare continuamente dentro da boca/nucleo cubico quando ela abrir.', 'Pressione Select durante o voo para alternar entre a camera externa da nave e a visao em primeira pessoa (Cockpit) — mais facil para desviar dentro de tuneis!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (1379, 4, 'Tutorial de Barrel Roll, Protecao das Asas e Visao Cockpit', 'iniciante', 'Pilotagem Arwing', '1. Sempre de dois toques rapidos em L ou R quando tiros inimigos vierem em sua direcao: o Barrel Roll rebate os disparos.\n2. Evite raspar as pontas das asas em pilares ou paredes — perder uma asa reduz sua estabilidade e remove o Twin Blaster (voce pode consertar asas pegando o icone verde de reparo).', 'L/R (Inclinar) | L, L ou R, R (Barrel Roll) | X (Turbo) | B (Freio) | Select (Camera)');
