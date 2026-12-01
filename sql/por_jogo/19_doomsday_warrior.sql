-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Doomsday Warrior
-- ID no Catalogo: 328 | Sistema: SNES / Super Famicom | Regioes: JP, NA
-- Tipo do Jogo: luta
-- Ano: 1992 | Desenvolvedora: Laser Soft / Telenet
-- Arquivo: sql/por_jogo/19_doomsday_warrior.sql
-- Conteudos: 8 poderes/comandos | 3 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (328, 'doomsday-warrior', 'Doomsday Warrior', 'Taiketsu!! Brass Numbers (JP)', 'luta', 'SNES / Super Famicom', 'JP, NA', 'Oficial Retail', 1992, '1992-11-20', '1993-04', NULL, 'Laser Soft / Telenet', 'Renovation Products', 2, 'Jogo de luta sci-fi/fantasia da Renovation no SNES (Taiketsu!! Brass Numbers) com 7 guerreiros base, 3 chefes, evolucao de atributos entre combates e bloqueio dedicado em L/R.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (328, 1, 'Sledge (Hero of Earth)', 'Super Punch Throw e Projetil de Energia', 'golpe_especial', 'Projetil: segurar ←, → + Y | Super Punch / Arremesso Cinematico: segurar ←/↓ + ataque de perto | Bloqueio: L ou R', 'Atributos evoluem apos cada vitoria', 'Atleta terrestre equilibrado com socos pesados e projetil direto.'),
    (328, 1, 'Layban (Military Deserter)', 'Super Kick e Projetil Militar', 'golpe_especial', 'Projetil: segurar ←, → + Y | Super Kick: segurar ↓, ↑ + X (ou ←→ + X) | Bloqueio: L ou R', 'Rival de Sledge', 'Especialista em chutes rapidos de longo alcance e contra-ataques.'),
    (328, 1, 'Amon (Heavy Metal King)', 'Ataques Explosivos e Investida Punk', 'golpe_especial', 'Explosao / Projetil: segurar ←, → + Y | Investida Aerea / Chute Forte: direcional + X | Bloqueio: L ou R', 'Atributos evoluem apos cada vitoria', 'Lutador punk/metal feroz com golpes explosivos de alto dano.'),
    (328, 1, 'Daisy (Dancing Plant)', 'Agarrao Vegetal e Velocidade Extrema', 'golpe_especial', 'Agarrao/Latching Super: perto + direcao + Y/X | Golpes rapidos com cipós: direcao + Y | Bloqueio: L ou R', 'Personagem mais veloz', 'Hibrido planta-humano extremamente agil especialista em prender inimigos.'),
    (328, 1, 'P-Lump (Fat Bomber)', 'Body Slam e Chicote de Cabelo', 'golpe_especial', 'Chicote de Cabelo: → + Y | Body Slam Esmagador: segurar ←/↓ + X | Bloqueio: L ou R', 'Peso-pesado resistente', 'Lutador gordo de artes marciais com alto HP e esmagamentos corporais.'),
    (328, 1, 'Grimrock (Dizzen Lizard)', 'Tail Reach, Ground Headbutt e Lightning Strike', 'golpe_especial', 'Lightning Strike: segurar ←, → + Y | Ground Headbutt: → + Y/X | Chicote de Cauda: X | Bloqueio: L ou R', 'Longo alcance com a cauda', 'Fera reptiliana com excelente alcance de cauda e ataques eletricos.'),
    (328, 1, 'Nuform (Living Liquid)', 'Ataques Metamorfos de Metal Liquido', 'golpe_especial', 'Deformacao / Lanca Liquida: segurar ←, → + Y/X | Esquiva elastica | Bloqueio: L ou R', 'Hitbox mutavel', 'Entidade de metal liquido capaz de esticar membros e surpreender a media distancia.'),
    (328, 1, 'Chefes Finais (Shadow, Ashura e Main)', 'Tecnicas dos Chefes do Doom Squad', 'golpe_especial', 'Shadow (clone sombrio), Ashura (multi-ataques) e Main (chefe final com rajadas de energia de tela inteira)', 'Acessiveis na campanha ou via passwords de chefe', 'Os tres chefes finais exigem uso constante do bloqueio L/R e atributos elevados.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (328, 2, 'Passwords dos Chefes Finais (Saltar para o Fim)', 'Tela de Password', 'Controle 1', 'Sledge: 12342B97 | Amon: 82241BD3 | Daisy: 81BF1BG5 | Grimrock: 3550CF72', 'Carrega direto nas lutas finais com stats elevados', 'Permite ir diretamente para os combates contra o chefe final com o guerreiro escolhido.'),
    (328, 2, 'Revelar Password no Modo Easy', 'Tela de Distribuicao de Pontos (Easy Mode)', 'Controle 1 e 2', 'Segurar L + R no Controle 2 enquanto aperta OK no Controle 1', 'Exibe o password normalmente oculto no modo Easy', 'Permite anotar e reutilizar passwords mesmo jogando na dificuldade Facil.'),
    (328, 2, 'Menu Secreto Visual Test', 'Resetando o Console', 'Controle 2', 'Segurar A + X + L + R no Controle 2 e pressionar Reset', 'Abre menu de teste visual', 'Exibe tela oculta de teste de sprites e graficos do cartucho.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (328, 3, 'Detonado da Campanha do Doom Squad ate Main', 1, '7 Guerreiros -> Clones -> Shadow, Ashura e Main', 'medio', '1. Apos cada vitoria, invista os pontos de experiencia principalmente em Forca (Power) e Velocidade (Speed).\n2. Use os botoes L ou R para bloquear com seguranca antes de contra-atacar — diferente de SF2, segurar para tras nao e o unico metodo.\n3. Contra o chefe final Main, mantenha guarda alta durante as rajadas e aproveite as aberturas curtas com chutes rapidos.', 'Se quiser ver o final rapidamente, use um dos passwords de chefe listados acima na tela inicial.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (328, 4, 'Tutorial de Controles e Progressao RPG em Doomsday Warrior', 'iniciante', 'Controles e Atributos', 'Doomsday Warrior mistura luta 1v1 com leve progressao de atributos: vencer lutas da pontos para melhorar Vida, Forca, Defesa e Agilidade, salvos atraves de passwords de 8 caracteres.', 'Y (Soco) | X (Chute) | B (Pulo) | L/R (Bloqueio)');
