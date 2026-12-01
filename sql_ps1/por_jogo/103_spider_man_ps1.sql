-- ============================================================================
-- JOGO PLAYSTATION 1: Spider-Man
-- ID no Catalogo PS1: 3390 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: ação/aventura
-- Ano: 2000 | Desenvolvedora: Neversoft
-- Arquivo: sql_ps1/por_jogo/103_spider_man_ps1.sql
-- Conteudos: 2 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (3390, 'spider-man-ps1', 'Spider-Man', 'Spider-Man (2000 Neversoft PS1)', 'ação/aventura', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 2000, '2001-04-26', '2000-08-30', '2000-09-15', 'Neversoft', 'Activision', 1, 'O primeiro grande Spider-Man em 3D, desenvolvido pela Neversoft (mesmo motor de Tony Hawk) com narracao de Stan Lee, combates contra Venom, Carnage, Doc Ock e Mysterio, e dezenas de trajes e codigos lendarios.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (3390, 1, 'Homem-Aranha (Habilidades de Teia)', 'Web Balls, Impact Webbing, Web Gloves, Web Dome e Web Zip', 'golpe_especial', 'Teia normal / prender inimigo: △ | Bolas de Teia (Web Balls): → + △ (ou direcao + △) | Luvas de Teia (dano dobrado): ← + △ | Domo de Teia (escudo explosivo): ↓ + △ | Web Zip (puxar-se rapido): L1 | Balancar com teia: R2', 'Consomem cartuchos de teia recarregaveis', 'As Luvas de Teia (← + △) e o Domo de Teia (↓ + △) tornam lutas contra Rhino, Venom e Monster Ock muito mais faceis!'),
    (3390, 1, 'Trajes Desbloqueaveis com Poderes Especiais', 'Symbiote, Spider-Man 2099, Captain Universe e Scarlet Spider', 'magia_item', 'Symbiote (Preto): Teia INFINITA! | Captain Universe (Cosmic): Invencibilidade + Teia Infinita + Dano Dobrado! | Spider-Man 2099: Dano dobrado! | Spider-Armor: Armadura extra! | Unlimited: Modo Invisivel (L2)!', 'Selecionaveis no menu Costumes apos coletar gibis ou usar cheats', 'O traje Captain Universe (codigo S COSMIC) e literalmente o modo deus oficial do jogo!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (3390, 2, 'Codigo Mestre EEL NATS e Cheats de Jogabilidade', 'Menu Principal -> Special -> Cheats', 'Controle 1', 'EEL NATS ("STAN LEE" ao contrario!): DESBLOQUEIA TUDO (fases, trajes, gibis, galerias e What If?)! | GBHSRSPM ou UATUSEES: Modo "What If?" (dialogos malucos e easter eggs em todas as fases!) | XCLSIOR: Selecao de Fases | RUSTCRST: Invencibilidade | STRUDL: Teia Infinita | DULCE: Modo Cabecao', 'Mensagem de confirmacao na tela de Cheats', 'EEL NATS e um dos codigos mais iconicos da historia do PlayStation 1!'),
    (3390, 2, 'Todos os Codigos de Trajes Secretos', 'Menu Principal -> Special -> Cheats', 'Controle 1', 'BLKSPIDR: Traje Simbionte (Preto, teia infinita) | S COSMIC: Captain Universe (Invencivel + super forca) | TWNTYNDN: Spider-Man 2099 | LETTER S: Scarlet Spider | PARALLEL: Spider-Man Unlimited | BNREILLY: Ben Reilly | AMZBGMAN: Amazing Bag-Man | MJS STUD: Peter Parker | ALMSTPKR: Quick Change Spidey', 'Libera o uniforme no menu Costumes', 'Cada uniforme altera habilidades reais de combate e teia!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (3390, 3, 'Detonado Completo: Banco -> Scorpion -> Rhino -> Venom -> Mysterio -> Monster Ock', 1, 'Bank Approach -> Scorpion -> Venom -> Sewer -> Mysterio -> Underwater Base -> Monster Ock', 'medio', '1. Scorpion: mantenha J. Jonah Jameson vivo usando Web Balls (→ + △) e chutes aereos em Scorpion.\n2. Rhino: atraia-o para bater nas cercas eletricas e nos barris explosivos; nao tente soca-lo de frente.\n3. Venom: use o Sentido Aranha para esquivar quando ele ficar invisivel e acerte com Luvas de Teia (← + △).\n4. Carnage: atraia-o para dentro da bolha sonica no centro da arena para enfraquece-lo.\n5. Fuga do Monster Ock: NAO olhe para tras! Use Web Zip (L1) nos tuneis retos e pule/balance sem perder velocidade ate a saida!', 'O modo "What If?" (codigo GBHSRSPM) adiciona dancinhas, cenas hilarias com Venom/Daredevil e submarinos secretos nas fases!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (3390, 4, 'Tutorial de Balanco com Teia, Web Zip e Escalada', 'iniciante', 'Dominando Nova York', 'Para atravessar predios rapido, alterne R2 (balanco de teia) + ✕ (soltar com impulso) e use L1 (Web Zip) para grudar instantaneamente no topo de qualquer parede ou teto.\nSempre use o Sentido Aranha (aura azul na cabeca) para pular antes de disparos ou investidas de chefes.', 'R2 (Balancar) | L1 (Web Zip) | △ + Direcao (Poderes de Teia) | □/○ (Soco/Chute)');
