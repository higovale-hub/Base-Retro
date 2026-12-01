-- ============================================================================
-- CATALOGO ALFABETICO SNES & SUPER FAMICOM - LETRA: V
-- Arquivo: sql/catalogo_por_letra/V.sql
-- Total de jogos nesta letra: 8
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (1827, 'valuable-part-megaton-punch-satellaview', 'Valuable Part Megaton Punch', 'Kachiwari Megaton Panchi (JP)', NULL, 'Super Famicom (Satellaview)', 'JP', 'Satellaview (BS-X)', NULL, NULL, NULL, NULL, 'Nintendo / St.GIGA', 'Nintendo / St.GIGA', 2, 'Lancamento Satellaview (BS-X) para Super Famicom (Satellaview). Regioes: JP. Tambem conhecido como: Kachiwari Megaton Panchi (JP).'),
    (1828, 'vegas-stakes', 'Vegas Stakes', 'Las Vegas Dream (JP)', 'simulação', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1993, '1993-09-10', '1993-04', '1993', 'HAL Laboratory', 'Imagineer (JP) / Nintendo (NA/PAL)', 2, 'Lancamento Oficial Retail para SNES / Super Famicom. Regioes: JP, NA, PAL. Tambem conhecido como: Las Vegas Dream (JP).'),
    (1829, 'venom-spider-man-separation-anxiety', 'Venom/Spider-Man: Separation Anxiety', NULL, 'beat ''em up', 'SNES', 'NA, PAL', 'Oficial Retail', 1995, NULL, '1995-11', '1995', 'Software Creations', 'Acclaim Entertainment', 2, 'Lancamento Oficial Retail para SNES. Regioes: NA, PAL.'),
    (1830, 'verne-world', 'Verne World', NULL, 'RPG', 'Super Famicom', 'JP', 'Oficial Retail', 1995, '1995-09-29', NULL, NULL, 'Dual', 'Banpresto', 2, 'Lancamento Oficial Retail para Super Famicom. Regioes: JP.'),
    (1831, 'virtual-bart', 'Virtual Bart', NULL, 'plataforma', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1994, '1994-09-30', '1994-09', '1994', 'Sculptured Software', 'Acclaim Entertainment', 2, 'Lancamento Oficial Retail para SNES / Super Famicom. Regioes: JP, NA, PAL.'),
    (1832, 'virtual-soccer', 'Virtual Soccer', 'J.League Super Soccer (JP)', 'esporte', 'SNES / Super Famicom', 'JP, PAL', 'Oficial Retail', 1994, '1994-03-18', NULL, '1994', 'Probe Entertainment', 'Hudson Soft', 2, 'Lancamento Oficial Retail para SNES / Super Famicom. Regioes: JP, PAL. Tambem conhecido como: J.League Super Soccer (JP).'),
    (1833, 'vortex', 'Vortex', 'Vortex: The FX Robot Battle (JP)', 'corrida', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1994, '1994-12-09', '1994-09', '1994-12', 'Argonaut Software', 'Pack-In-Video (JP) / Electro Brain (NA) / Sony Imagesoft (PAL)', 2, 'Lancamento Oficial Retail para SNES / Super Famicom. Regioes: JP, NA, PAL. Tambem conhecido como: Vortex: The FX Robot Battle (JP).'),
    (1834, 'vs-collection', 'VS. Collection', NULL, 'puzzle', 'Super Famicom', 'JP', 'Oficial Retail', 1996, '1996-11-29', NULL, NULL, 'Bottom Up', 'Bottom Up', 2, 'Lancamento Oficial Retail para Super Famicom. Regioes: JP.');
