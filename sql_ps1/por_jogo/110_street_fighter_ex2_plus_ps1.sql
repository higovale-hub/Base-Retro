-- ============================================================================
-- JOGO PLAYSTATION 1: Street Fighter EX2 Plus
-- ID no Catalogo PS1: 3453 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1999 | Desenvolvedora: Arika
-- Arquivo: sql_ps1/por_jogo/110_street_fighter_ex2_plus_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (3453, 'street-fighter-ex2-plus-ps1', 'Street Fighter EX2 Plus', 'Street Fighter EX2 Plus (Arika / Capcom PS1)', 'luta', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1999, '1999-06-11', '1999-12-30', '2000', 'Arika', 'Capcom', 2, 'Evolucao espetacular de SF EX no PlayStation 1, introduzindo os cinematograficos Meteor Combos (Nivel 3!), Excel Combos (Custom Combos!), Guard Break gratuito, Sagat, Vega, Blanka, Sharon, Hayate, Shadow Geist, Kairi e Bison II!');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (3453, 1, 'Meteor Combos (Super Nivel 3!) e Excel Combos (Custom Combo)', 'Shin Shoryuken, Shun Goku Satsu, Meteor Tag e Excel Cancels', 'combo_tecnica', '• METEOR COMBO (3 Barras!): cada lutador ganhou um golpe definitivo cinematografico devastador! Exemplos: Ryu (Shin Shoryuken: ↓↘→↓↘→ + 2 Chutes ou comando especifico), Ken (Shinryuken: ↓↘→↓↘→ + 2 Chutes), Guile (Sonic Hurricane/Opening Gambit), Sagat (Tiger Storm), Garuda (Souenbu)!\n• EXCEL COMBO (1 Barra): Soco + Chute de forca DIFERENTE (ex: □+○) ativa uma aura onde TODOS os golpes normais e especiais podem ser cancelados uns nos outros em velocidade turbo!', 'Evolucao total do sistema do primeiro EX!', 'O modo Director permite ate gravar e assistir seus proprios replays de Excel Combos e Meteor Combos!'),
    (3453, 1, 'Elenco Expandido (Sagat, Vega, Blanka, Zangief, Skullomania, Garuda, Kairi, Shadow Geist e Bison II)', 'Vega com/sem Mascara e Kairi Aprimorado', 'golpe_especial', 'Destaque para os novos lutadores: Sagat (Tiger Cannon + Tiger Raid), Vega (Rolling Izuna Drop + tirar mascara!), Blanka (Shout of Earth), Hayate, Sharon, Vulcano Rosso, Area, Nanase, Garuda, Kairi e Shadow Geist!', 'M. Bison II e Garuda sao os chefes finais do Arcade', 'Para jogar com Vega SEM mascara (ou manter mascara) no inicio: escolha Vega e segure Soco Fraco + Chute Medio + Soco Forte durante o loading da luta!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (3453, 2, 'Todos os Codigos Secretos da Tela de Modos (Liberar TODOS os Personagens, Bonus Games e Maniac Mode!)', 'Menu de Selecao de Modos (Destacar "Bonus Game" ou "Practice")', 'Controle 1', '• LIBERAR TODOS OS PERSONAGENS SECRETOS (destaque "Bonus Game"): Select (2x), ↑, Select (4x), ↑, Select, ←, Select (4x)!\n• LIBERAR TODOS OS BONUS GAMES (destaque "Bonus Game"): Select (5x), ←, Select (3x), ↑, Select, →, Select (2x)!\n• MANIAC MODE (destaque "Practice"): Select (5x), ←, Select (4x), ↓ (3x), Select, ↓, Select, →, Select, ↓, Select (4x)!', 'Som/mensagem de confirmacao libera tudo na hora!', 'Atencao ao contar o numero exato de toques em Select — esse codigo abre imediatamente Garuda, Kairi, Shadow Geist, Hayate e Bison II!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (3453, 3, 'Detonado do Arcade Mode (Contra Garuda e M. Bison II) e Modo Expert', 1, 'Arcade Mode -> Bonus Games (Satelites/Barril) -> Garuda -> Bison II', 'medio', '1. Diferente do EX1, o Guard Break (S+C mesma forca) agora e GRATUITO (nao gasta barra de Super, apenas exige timing!), sendo perfeito para quebrar a defesa dos chefes.\n2. Guarde suas 3 barras de energia para finalizar Garuda e M. Bison II com seu Meteor Combo cinematografico.\n3. Use o codigo de "Bonus Game" na tela de modos se quiser liberar instantaneamente todo o elenco secreto para partidas Versus com amigos!', 'No Modo Excel (S+C de forcas diferentes), aperte sequencias alternadas de Soco Fraco -> Medio -> Forte -> Especial para atingir combos de 15 a 25 hits!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (3453, 4, 'Tutorial de Excel Combo vs Meteor Combo vs Super Cancel', 'intermediario', 'Sistemas SF EX2 Plus', 'Voce tem 3 formas de gastar suas barras de Super: 1 barra para Super Combo normal (ou Excel Combo de velocidade), 2 barras para encadear Super Cancels, ou 3 barras para o devastador Meteor Combo cinematografico!\nComece treinando o Excel Combo no modo Practice com Ryu ou Ken para entender a janela de cancelamento.', 'S+C mesma forca (Guard Break) | S+C forcas diferentes (Excel Combo) | 3 Barras (Meteor Combo)');
