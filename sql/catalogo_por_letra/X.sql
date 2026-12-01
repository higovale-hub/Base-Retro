-- ============================================================================
-- CATALOGO ALFABETICO SNES & SUPER FAMICOM - LETRA: X
-- Arquivo: sql/catalogo_por_letra/X.sql
-- Total de jogos nesta letra: 6
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1901, 'x-kaliber-2097', 'X-Kaliber 2097', 'Sword Maniac (JP)', 'ação', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1994, '1994-02-11', '1994-02', '1994-12', '|Fupac, Winds', 'Toshiba EMI (JP) / Activision (NA) / Sony Imagesoft (PAL)', 2, 'Lancamento Oficial Retail para SNES / Super Famicom. Regioes: JP, NA, PAL. Tambem conhecido como: Sword Maniac (JP).'),
    (1902, 'x-men-mutant-apocalypse', 'X-Men: Mutant Apocalypse', NULL, 'beat ''em up', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1994, '1995-01-03', '1994-11', '1995', 'Capcom', 'Capcom', 2, 'Lancamento Oficial Retail para SNES / Super Famicom. Regioes: JP, NA, PAL.'),
    (1903, 'x-terminator-2-sasuke', 'X-Terminator 2 Sasuke', NULL, NULL, 'Super Famicom', 'JP', 'Software Não-Jogo', 1994, '1994-01-01', NULL, NULL, 'GameTech', 'GameTech', 2, 'Lancamento Software Não-Jogo para Super Famicom. Regioes: JP.'),
    (1904, 'x-zone', 'X-Zone', NULL, 'ação', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1992, '1993-08-27', '1992-11', '1993', 'Kemco', 'Kemco', 2, 'Lancamento Oficial Retail para SNES / Super Famicom. Regioes: JP, NA, PAL.'),
    (1905, 'xak-the-art-of-visual-stage', 'Xak: The Art of Visual Stage', NULL, 'ação', 'Super Famicom', 'JP', 'Oficial Retail', 1993, '1993-02-26', NULL, NULL, 'Micro Cabin', 'Sunsoft', 2, 'Lancamento Oficial Retail para Super Famicom. Regioes: JP.'),
    (1906, 'xardion', 'Xardion', 'Chōkō Gasshin Sādion (JP)', 'plataforma', 'SNES / Super Famicom', 'JP, NA', 'Oficial Retail', 1992, '1992-03-20', '1992-04', NULL, 'Asmik Ace Entertainment', 'Asmik Ace Entertainment', 2, 'Lancamento Oficial Retail para SNES / Super Famicom. Regioes: JP, NA. Tambem conhecido como: Chōkō Gasshin Sādion (JP).');
