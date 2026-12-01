-- ============================================================================
-- JOGO PLAYSTATION 1: Tenchu: Stealth Assassins
-- ID no Catalogo PS1: 3597 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: ação/aventura
-- Ano: 1998 | Desenvolvedora: Acquire
-- Arquivo: sql_ps1/por_jogo/119_tenchu_stealth_assassins_ps1.sql
-- Conteudos: 2 poderes/comandos | 2 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (3597, 'tenchu-stealth-assassins-ps1', 'Tenchu: Stealth Assassins', 'Rittai Ninja Katsugeki Tenchu (JP)', 'ação/aventura', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1998, '1998-02-26', '1998-08-31', '1998-10-30', 'Acquire', 'Activision', 1, 'Pioneiro absoluto do Stealth Ninja em 3D no PlayStation 1, permitindo jogar com Rikimaru ou Ayame pelos telhados do Japao Feudal com gancho (Grappling Hook), Stealth Kills cinematograficos e o famoso Debug Mode.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (3597, 1, 'Rikimaru vs Ayame (Estilos Ninja e Stealth Kills)', 'Katanas, Gancho (Grappling Hook) e Execucoes Furtivas', 'golpe_especial', 'Rikimaru: 1 katana poderosa, alcance longo, Stealth Kills diretos | Ayame: 2 adagas ultra-rapidas, combos ageis e saltos acrobaticos | Stealth Kill: aproxime-se sem ser visto (indicador Ki em "?" ou "!") e aperte □!', 'Execucao instantanea de 1 golpe', 'Agachar com R1 e usar o Grappling Hook (△) para se manter nos telhados garante notas Grand Master (400+ pontos)!'),
    (3597, 1, 'Itens Ninja de Grand Master', 'Caltrops, Smoke Bomb, Poison Rice, Decoy Whistle, Chameleon Spell e Fire Eater', 'magia_item', 'Conquistar nota GRAND MASTER (sem ser visto + muitos Stealth Kills) em cada fase libera itens secretos definitivos como: Super Shuriken, Fire Eater, Chameleon Spell (disfarce de guarda!), Dog Bone e Ninja Armor!', 'Selecionaveis antes de cada missao', 'Arroz Envenenado (Poison Rice) atrai guardas de costas, permitindo um Stealth Kill facil ou a morte silenciosa pelo veneno!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (3597, 2, 'Cheats Classicos: Vida Cheia, Todas as Fases, Itens Grand Master e 99 Itens', 'Pausa / Selecao de Missoes / Selecao de Itens', 'Controle 1', '• Encher Vida (Menu de Pausa): ←, ←, ↓, ↓, □, □, △, □\n• Selecao de Todas as Fases (Tela Mission Select + SEGURAR R2): ←, ←, ↓, ↓, □, □, △, □\n• Todos os Itens Grand Master (Tela Item Select + SEGURAR R1): ←, ←, ↓, ↓, □, □, △, ○\n• 99 Unidades de Itens (Tela Item Select + SEGURAR L1): ←, ←, ↓, ↓, □, □, △, □', 'Som de confirmacao ao concluir a sequencia', 'A base "←, ←, ↓, ↓, □, □, △, □" funciona em quase todas as telas do jogo variando apenas o gatilho segurado!'),
    (3597, 2, 'Menu Debug Secreto (Trocar Skins, Voar, Modo Deus e Testar Inimigos)', 'Menu de Pausa durante uma missao', 'Controle 1', 'Pause o jogo, SEGURE L1 + R2 e aperte: ↑, △, ↓, ✕, ←, □, →, ○ -> solte L1+R2 -> aperte L1, R1, L2, R2 -> aguarde 1 segundo -> aperte Start -> segure L2 + R2!', 'Abre o Menu Debug dos desenvolvedores na tela!', 'Um dos menus debug mais completos do PS1 — permite colocar inimigos, trocar roupas e testar animacoes!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (3597, 3, 'Detonado Ninja: Como Tirar Rank Grand Master nas 10 Missoes', 1, 'Missao 1 (Punish the Evil Merchant) ate Missao 10 (Free the Princess / Lord Mei-Oh)', 'dificil', '1. Fique de olho no medidor Ki no canto inferior esquerdo: numero alto (99) significa inimigo muito perto; "?" indica suspeita; "!" indica alerta (perde pontos de Stealth!).\n2. Use os telhados com o Grappling Hook (△) e observe a rota dos guardas em 1ª pessoa (L1) antes de descer para o Stealth Kill.\n3. Contra chefes (Onikage e Lord Mei-Oh), use Smoke Bombs para cega-los e encaixe combos pelas costas, ou use Minas e Caltrops no chao!\n4. Complete as 10 missoes com Rikimaru e Ayame para ver ambos os desfechos da historia.', 'Cair de costas ou de lado sem chamar atencao e matar o inimigo em 1 golpe concede +20 pontos cada; ser visto tira pontos preciosos!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (3597, 4, 'Tutorial de Furtividade, Grappling Hook e Medidor Ki', 'iniciante', 'Arte do Shinobi', 'Segurar R1 mantem seu ninja agachado e silencioso (evita passos ruidosos); R1 + direcao faz rolamento ninja agil para escapar de flechas.\nUse L2/R2 para trocar rapidamente entre Gancho, Shurikens, Bombas de Fumaca e Porcoes de Cura sem precisar pausar.', '□ (Atacar / Stealth Kill) | ✕ (Pular) | △ (Usar Item/Gancho) | R1 (Agachar/Defender) | L1 (Olhar ao redor)');
