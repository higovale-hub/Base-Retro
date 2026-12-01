-- ============================================================================
-- JOGO SNES / SUPER FAMICOM: Fatal Fury: King of Fighters
-- ID no Catalogo: 420 | Sistema: SNES / Super Famicom | Regioes: JP, NA, PAL
-- Tipo do Jogo: luta
-- Ano: 1992 | Desenvolvedora: Takara / SNK
-- Arquivo: sql/por_jogo/30_fatal_fury.sql
-- Conteudos: 11 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (420, 'fatal-fury', 'Fatal Fury: King of Fighters', 'Garō Densetsu Shukumei no Tatakai (JP)', 'luta', 'SNES / Super Famicom', 'JP, NA, PAL', 'Oficial Retail', 1992, '1992-11-27', '1993-04', '1993', 'Takara / SNK', 'Takara', 2, 'Estreia da serie Garou Densetsu no SNES com sistema de 2 planos de profundidade, modos cooperativo 2v1 e a jornada contra Geese Howard.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (420, 1, 'Terry Bogard', 'Power Wave, Burn Knuckle, Crack Shoot e Rising Tackle', 'golpe_especial', 'Power Wave: ↓↘→ + P | Burn Knuckle: ↓↙← + P | Crack Shoot: ↓↙← + K | Rising Tackle: segurar ↓ (2s), ↑ + P', 'No chao', 'Kit completo do protagonista: onda rasteira de energia, investida flamejante, chute arco e parafuso antiaereo.'),
    (420, 1, 'Andy Bogard', 'Hishouken, Zan''ei Ken, Kuuhadan e Shoryuudan', 'golpe_especial', 'Hishouken: ↓↙← + P | Zan''ei Ken: ↙(2s), → + P | Kuuhadan: ↙(2s), ↗ + K | Shoryuudan: ↓↘→ + P', 'No chao', 'Projetil curto de energia, investida veloz de cotovelo, mergulho giratorio e gancho flamejante.'),
    (420, 1, 'Joe Higashi', 'Hurricane Upper, Tiger Kick, Slash Kick e Bakuretsuken', 'golpe_especial', 'Hurricane Upper: ←↙↓↘→ + P | Tiger Kick: ↓↘→↗ + K | Slash Kick: ↙(2s), ↗ + K | Bakuretsuken: tocar P rapido', 'No chao', 'Tornado de Muay Thai, joelhada ascendente antiaerea, voadora deslizante e rajada de socos.'),
    (420, 1, 'Duck King (VS)', 'Head Spin Attack e Spinning Attack', 'golpe_especial', 'Head Spin: ↓↙← + P (ou ←→ + P) | Spinning Attack: ↓↘→ + K | Agarrao: → + P de perto', 'Jogavel no modo VS SNES', 'Estilo breakdance rapido com investida giratoria horizontal e giros acrobaticos.'),
    (420, 1, 'Richard Meyer (VS)', 'Capoeira Kicks e Handstand Spin', 'golpe_especial', 'Chute Giratorio / Planta Bananeira: ↓↘→ + K | Rasteira Capoeira: ↓↙← + K | Ataque no teto/topo', 'Jogavel no modo VS SNES', 'Mestre de capoeira com chutes de alcance imprevisivel e ataques acrobaticos giratorios.'),
    (420, 1, 'Michael Max (VS)', 'Tornado Upper e Dash Punch', 'golpe_especial', 'Tornado Upper: ↓↘→ + P | Dash Straight: ←(2s), → + P | Gancho Pesado: →↓↘ + P', 'Jogavel no modo VS SNES', 'Boxeador capaz de disparar tornados de vento e avancos diretos velozes.'),
    (420, 1, 'Tung Fu Rue (VS)', 'Transformacao Gigante e Senpuuken', 'golpe_especial', 'Senpuuken (Tornado): tocar P rapido / ↓↙← + P | Modo Gigante Musculoso: ativa automaticamente ou com pouca vida', 'Jogavel no modo VS SNES', 'Mestre idoso dos irmaos Bogard que amplia sua forca transformando-se em gigante musculoso.'),
    (420, 1, 'Hwa Jai (VS)', 'Dragon Kick e Bebida Energizante (Drink)', 'golpe_especial', 'Dragon Kick: ↓↘→ + K | Bebida Especial (Power-Up): Joe/Hwa Jai bebe garrafa ficando vermelho e muito mais forte/rapido', 'Jogavel no modo VS SNES', 'Lutador de Muay Thai que ganha aumento brutal de dano e velocidade apos beber sua garrafa.'),
    (420, 1, 'Raiden (VS)', 'Poison Mist, Giant Bomb e Bear Hug', 'golpe_especial', 'Poison Mist (Nevoa Venenosa): ↓↘→ + P | Giant Bomb (Investida): ←(2s), → + P | Agarrao: perto + P', 'Jogavel no modo VS SNES', 'Gigante da luta livre com nuvem toxica de curto alcance e ombrada imparavel.'),
    (420, 1, 'Billy Kane (VS)', 'Sansetsu Kon (Bastao) e Senpuu Kon', 'golpe_especial', 'Extensao de Bastao: ↓↘→ + P | Senpuu Kon (Giro): tocar P rapidamente | Salto com Bastao: ↓↙← + K', 'Jogavel no modo VS SNES', 'Guarda-costas de Geese com alcance extremo usando seu bastao de tres secoes.'),
    (420, 1, 'Geese Howard (Chefe)', 'Reppuken, Double Reppuken e Atemi Nage (Counter)', 'golpe_especial', 'Reppuken: ↓↘→ + P | Double Reppuken: ↓↘→ + P forte | Atemi Nage (Contra-Ataque): →↘↓↙← + P/K', 'Chefe final do torneio', 'Dispara ondas cortantes pelo solo e contra-ataca instantaneamente golpes fisicos descuidados.');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (420, 2, 'Jogar com Todos os Lutadores no Modo Versus', 'Modo 2P Versus', 'Controle 1 e 2', 'Na versao SNES da Takara, alem de Terry, Andy e Joe, os chefes intermediarios (Duck King, Richard Meyer, Michael Max, Tung Fu Rue, Hwa Jai, Raiden, Billy Kane) ficam disponiveis no modo VS', 'Selecao expandida de lutadores', 'Permite controlar praticamente todo o elenco de oponentes do torneio em partidas contra amigos.');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (420, 3, 'Detonado do Torneio King of Fighters ate Geese Howard', 1, '4 Oponentes Iniciais -> Billy Kane -> Geese Howard', 'dificil', '1. Voce pode escolher a ordem dos 4 primeiros adversarios (Duck King, Richard Meyer, Michael Max e Tung Fu Rue).\n2. Billy Kane: Mantenha distancia segura do bastao longo dele; use a troca de plano (fundo/frente) quando ele estender o golpe para contra-atacar nas costas.\n3. Chefe Final Geese Howard: Evite pular de frente contra seu Reppuken e nunca ataque sem cuidado quando ele estiver em guarda pronta para o contra-ataque (Atemi Nage). Puna logo apos o fim do Reppuken com Burn Knuckle ou Power Wave.', 'No SNES, voce pode se unir a um amigo (2P Co-op) contra a CPU em lutas de 2 contra 1 para facilitar a derrota dos chefes.');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (420, 4, 'Tutorial do Sistema de Dois Planos (Line Sway)', 'iniciante', 'Movimentacao em Planos', 'O diferencial de Fatal Fury e o combate em dois planos (frente e fundo). Pressionar o comando de troca de plano (ou dois toques para cima/baixo conforme a configuracao) faz o lutador saltar para a faixa traseira, desviando completamente de projeteis e ataques lineares, e permitindo retornar com um ataque surpresa.', 'Troca de Plano (Frente/Fundo) para esquivar projeteis e reposicionar');
