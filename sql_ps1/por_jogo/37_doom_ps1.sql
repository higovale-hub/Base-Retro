-- ============================================================================
-- JOGO PLAYSTATION 1: Doom
-- ID no Catalogo PS1: 850 | Sistema: PlayStation 1 (Multirregião) | Regioes: JP, NA, PAL
-- Tipo do Jogo: tiro
-- Ano: 1995 | Desenvolvedora: Williams Entertainment / id Software
-- Arquivo: sql_ps1/por_jogo/37_doom_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (850, 'doom-ps1', 'Doom', 'PlayStation Doom (Ultimate Doom + Doom II PS1)', 'tiro', 'PlayStation 1 (Multirregião)', 'JP, NA, PAL', 'Oficial Retail', 1995, '1996-04-19', '1995-11-16', '1995-12', 'Williams Entertainment / id Software', 'Williams Entertainment', 2, 'Celebrada conversao sombria de Ultimate Doom + Doom II no PlayStation 1 com iluminacao dinamica colorida, trilha ambiente de terror de Aubrey Hodges, 59 fases, suporte a Link Cable (2 consoles) e codigos de pausa classicos.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (850, 1, 'Arsenal Completo do Doomguy (Incluindo Super Shotgun e BFG 9000!)', 'Motosserra, Shotgun, Super Shotgun (Doom II), Chaingun, Rocket Launcher, Plasma Rifle e BFG 9000', 'magia_item', 'A Super Shotgun (cano duplo de Doom II) derruba Pinkies, Imps e Cacodemons em 1-2 disparos a curta distancia | A BFG 9000 dispara uma esfera verde gigante + raios invisiveis na direcao para onde voce olha no momento do impacto, limpando salas inteiras de Barons e Cyberdemons!', 'Obtidas nas fases ou via codigo de Pausa', 'A Motosserra trava Pinkies e Cacodemons em stun infinito sem gastar nenhuma bala!'),
    (850, 1, 'Sistema de Iluminacao e Inimigos Exclusivos da Versao PS1', 'Nightmare Spectre (Sombrio) e Trilha de Terror', 'habilidade', 'A versao PS1 adiciona o temivel NIGHTMARE SPECTRE (versao translucida mais resistente com o dobro de HP!) e fases exclusivas como Club Doom (fase secreta cheia de luzes estroboscopicas e musica techno!)', 'Inclui fases de Ultimate Doom + Doom II + exclusivas PS1', 'O controle com Strafe dedicado em L1/R1 (andar de lado enquanto atira!) torna desviar de bolas de fogo e misseis super fluido!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (850, 2, 'Todos os Codigos de Pausa do Doom (PS1): God Mode, Todas as Armas, Selecao de Fases e Mapa!', 'Menu de Pausa (Start durante qualquer fase)', 'Controle 1', '• MODO DEUS (Invencibilidade): ↓, L2, □, R1, →, L1, ←, ○\n• TODAS AS ARMAS, ARMADURA 200% E TODAS AS CHAVES: ✕, △, L1, ↑, ↓, R2, ←, ←\n• MENU DE SELECAO DE FASES (Warp): →, ←, R2, R1, △, L1, ○, ✕ (use ←/→ para escolher qualquer uma das 59 fases!)\n• MAPA COMPLETO + INIMIGOS E ITENS: △, △, L2, R2, L2, R2, R1, □\n• VISAO RAIO-X / PAREDES: L1, R2, L2, R1, →, △, ✕, →', 'Mensagem no topo da tela confirma a ativacao!', 'Senha de exemplo (Fase 1 Hangar — Too Young to Die): VBVXVVXVVV — mas o codigo de Selecao de Fases na pausa permite pular direto ate a fase secreta Club Doom!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (850, 3, 'Detonado de Sobrevivencia: Ultimate Doom (Fases 1-30) -> Doom II (Fases 31-59) + Club Doom', 1, '59 Fases (Hangar ate Redemption Denied + Fases Secretas)', 'dificil', '1. Use SEMPRE Strafe (L1/R1) andando em circulos ao redor de salas cheias: monstros que acertam uns aos outros comecam a brigar entre si ("Monster Infighting"), economizando muita municao!\n2. Procure paredes com texturas levemente desalinhadas ou iluminacao diferente (aperte ✕) para achar salas secretas com Soul Spheres (+100% HP) e Megaarmor.\n3. Contra o Cyberdemon, nunca fique perto de paredes (o dano em area dos foguetes mata instantaneamente) — circule em terreno aberto com Plasma Rifle ou BFG 9000!\n4. Para achar a fase secreta "Club Doom" (Fase 59), encontre a saida secreta na fase 58 (The Mansion)!', 'Anote o Password de 10 letras ao terminar cada fase — o Doom de PS1 usa Passwords em vez de Memory Card para progresso!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (850, 4, 'Tutorial de Strafe-Running, Monster Infighting e Mapa (Select)', 'iniciante', 'Sobrevivendo ao Inferno', 'Andar para frente (↑) e para o lado (L1/R1) ao mesmo tempo aumenta sua velocidade ("Strafe-Running") — essencial para cruzar abismos e esquivar de foguetes.\nAperte Select a qualquer momento para checar o Automap e ver portas coloridas (Azul, Amarela, Vermelha) e corredores ainda nao explorados.', 'R2/○ (Atirar) | L1/R1 (Strafe Esq/Dir) | □ (Correr) | ✕ (Abrir Portas/Botoes) | Select (Mapa)');
