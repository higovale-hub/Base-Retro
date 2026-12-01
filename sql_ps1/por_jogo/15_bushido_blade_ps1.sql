-- ============================================================================
-- JOGO PLAYSTATION 1: Bushido Blade
-- ID no Catalogo PS1: 435 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1997 | Desenvolvedora: Lightweight
-- Arquivo: sql_ps1/por_jogo/15_bushido_blade_ps1.sql
-- Conteudos: 2 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (435, 'bushido-blade-ps1', 'Bushido Blade', 'Bushido Blade 1 (Squaresoft / Lightweight PS1)', 'luta', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1997, '1997-03-14', '1997-10-01', '1998-02-01', 'Lightweight', 'Square / Sony', 2, 'O jogo de luta mais realista e ousado do PlayStation 1: SEM barra de vida e SEM tempo! Um unico golpe bem acertado de katana mata instantaneamente, ferimentos mutilam bracos ou pernas, e voce deve respeitar o Codigo do Bushido para vencer de verdade.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (435, 1, 'Sistema Realista sem Barra de Vida + 3 Posturas (High / Mid / Low)', 'Morte em 1 Golpe, Ferimentos em Membros e 8 Armas', 'tecnica_secreta', '• SEM BARRA DE VIDA: acertar o tronco ou cabeca mata em 1 golpe! Acertar o braco impede de usar golpes pesados; acertar a perna faz o samurai mancar/rastejar!\n• 3 POSTURAS: L1 (Postura Alta — forte contra ataques altos), L2 (Postura Media — equilibrada) e R2 (Postura Baixa — ataques rapidos nas pernas) | Correr livremente pelo castelo inteiro: segurar R1!\n• 8 ARMAS: Katana, Nodachi, Naginata, Broadsword, Rapier, Sledgehammer, Sabre e Longsword!', 'Cada personagem tem 1 arma favorita que libera ataques especiais extras!', 'A Rapier (Florete) e a Naginata (Alabarda) tem alcance imenso — excelentes para manter inimigos longe em Slash Mode!'),
    (435, 1, 'Codigo de Honra do Bushido (O que NUNCA Fazer no Story Mode!)', 'Regras de Honra para Desbloquear o Final Verdadeiro', 'habilidade', 'Para que o jogo reconheça voce como verdadeiro mestre no Story Mode:\n1) NUNCA ataque pelas costas!\n2) NUNCA ataque enquanto o oponente fala antes do duelo!\n3) NUNCA ataque um oponente caido no chao ou jogue areia nos olhos (Sub-weapon ○)!\nQuebrar o Codigo do Bushido faz voce ser repreendido e bloqueia o final verdadeiro!', 'O jogo avalia sua honra invisivelmente em cada luta', 'Um dos sistemas narrativos mais geniais ja feitos num jogo de luta!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (435, 2, 'Desbloquear KATZE (O Vilao de Pistola!) no Modo Slash (100 Inimigos)', 'Slash Mode (Sobrevivencia contra 100 Inimigos)', 'Controle 1', 'Derrote TODOS os 100 inimigos seguidos no SLASH MODE sem morrer nenhuma vez! Isso desbloqueia o vilao secreto KATZE — o unico personagem do jogo que luta usando uma PISTOLA (arma de fogo que mata de longe em 1 tiro!)!', 'Katze fica jogavel no modo Versus e Slash!', 'Dica para os 100 inimigos: use Kannuki ou Red Shadow com a Naginata ou Katana em postura Media/Baixa mantendo distancia e acertando inimigos assim que correm em sua direcao!'),
    (435, 2, 'Modo em 1ª Pessoa (POV Mode) e Final Secreto Perfeito', 'Menu Principal (POV Mode) / Story Mode sem Levar Dano', 'Controle 1', '• POV MODE: Jogue os duelos de espada inteiramente em 1ª PESSOA pelos olhos do samurai!\n• FINAL SECRETO (Sem Dano + Honra Perfeita): Conclua o Story Mode seguindo estritamente o Codigo do Bushido, sem usar Continues e sem sofrer nenhum golpe (nem bloqueios pesados que quebrem postura) para ver a cena secreta do dojo!', 'Experiencia unica de duelo de espadas em 1ª pessoa no PS1!', 'Use o botao ○ apenas fora do Story Mode honrado: ele joga terra/pedras no rosto ou arremessa a arma secundaria (em Versus e super divertido!).');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (435, 3, 'Detonado do Story Mode Honrado (6 Samurais + Castelo Meikyokan)', 1, 'Duelos pelo Castelo -> Bamboo Forest -> Poço -> Chefe Final', 'dificil', '1. Escolha a arma favorita do seu samurai (ex: Tatsumi = Katana, Kannuki = Nodachi, Black Lotus = Longsword, Red Shadow = Naginata) para ter acesso aos golpes especiais secretos.\n2. Espere SEMPRE o oponente terminar a fala e sacar a arma antes de atacar (respeite o Bushido!).\n3. Use a corrida (R1) pelo cenario aberto (jardim, bambuzal, corredor, telhado) para atrair inimigos e contra-atacar no instante em que errarem um corte largo (Whiff Punish)!\n4. No final contra Katze (que atira de pistola!), corra em zigue-zague usando R1 atras de arvores/pilares e corte-o assim que ele recarregar!', 'Nunca dê ataques lentos (□) de perto contra inimigos de Rapier ou Katana — mantenha o alcance exato da ponta da sua lamina!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (435, 4, 'Tutorial de Posturas, Parrying (Aparar) e Ferimentos', 'iniciante', 'Arte do Duelo Realista', 'Segurar a direcao certa apara golpes automaticamente na postura compativel, mas a melhor defesa em Bushido Blade e ESPACAMENTO (sair do alcance correndo com R1 e punir a recuperacao do inimigo).\nSe sofrer um golpe na perna, voce ainda pode vencer arrastando-se e usando ataques baixos surpresa!', '△ (Golpe Rapido) | □ (Golpe Forte) | ✕ (Pular) | ○ (Areia/Sub-arma) | L1/L2/R2 (Posturas) | R1 (Correr)');
