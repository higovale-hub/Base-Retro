-- ============================================================================
-- JOGO PLAYSTATION 1: Wipeout 3
-- ID no Catalogo PS1: 4117 | Sistema: PlayStation 1 (Ocidente NA/PAL) | Regioes: NA
-- Tipo do Jogo: corrida
-- Ano: 1999 | Desenvolvedora: Psygnosis Leeds
-- Arquivo: sql_ps1/por_jogo/139_wipeout_3_ps1.sql
-- Conteudos: 2 poderes/comandos | 1 macetes de tela | 1 detonados | 1 tutoriais
-- ============================================================================

USE snes_retrogames;

INSERT IGNORE INTO jogos_ps1 (id, slug, titulo, titulo_alternativo, tipo_jogo, sistema, regioes, tipo_lancamento, ano_lancamento, lancamento_jp, lancamento_na, lancamento_pal, desenvolvedora, publicadora, jogadores_max, descricao) VALUES
    (4117, 'wipeout-3-ps1', 'Wipeout 3', 'Wip3out (Psygnosis PS1)', 'corrida', 'PlayStation 1 (Ocidente NA/PAL)', 'NA', 'Oficial Retail', 1999, '1999-11-11', '1999-08-31', '1999-09-08', 'Psygnosis Leeds', 'Psygnosis / Sony', 2, 'Obra-prima de corrida antigravitacional futurista no PS1 com design grafico minimalista da Designers Republic, trilha eletronica (The Chemical Brothers, Underworld, Sasha), Hyperthrust e tela dividida para 2 jogadores.');

-- 1) Poderes e Comandos
INSERT INTO poderes_comandos_ps1 (jogo_id, categoria_dado_id, personagem_ou_item, nome_poder, subtipo, comando_botoes, condicao_uso, efeito_descricao) VALUES
    (4117, 1, 'Airbrakes (Freios Aereos L2/R2) e Hyperthrust (Escudo -> Turbo)', 'Curvas Fechadas em 800 km/h e Troca de Energia por Velocidade', 'habilidade', 'L2 (Freio Aereo Esquerdo) e R2 (Freio Aereo Direito): essenciais para contornar curvas fechadas em alta velocidade sem bater nos muros! | Hyperthrust (R1): converte diretamente sua barra de Escudo em aceleracao explosiva! | Pit Lane: passe pelos boxes da pista para recarregar o escudo!', 'Mecanica assinatura da serie Wipeout', 'Use o Hyperthrust nas retas finais logo antes de entrar no Pit Lane para ganhar segundos de graça e recarregar o escudo em seguida!'),
    (4117, 1, 'As 8 Equipes da Liga F7200', 'Feisar, AG Systems, Auricom, Assegai, Qirex, Goteki 45, Piranha e Icaras', 'magia_item', 'FEISAR & ASSEGAI: melhor manobrabilidade (perfeitos para aprender todas as pistas e classe Phantom!) | QIREX & AURICOM: escudo pesado | PIRANHA & ICARAS: velocidade maxima extrema para recordes de Time Trial!', 'Icaras e pistas Prototype liberadas ao vencer medalhas', 'Comece dominando a Feisar ou Assegai na classe Vector/Venom antes de migrar para a velocissima Icaras na classe Phantom!');

-- 2) Macetes de Tela e Codigos
INSERT INTO macetes_tela_ps1 (jogo_id, categoria_dado_id, nome_macete, tela_aplicacao, controle_usado, codigo_ou_sequencia, confirmacao_esperada, efeito_descricao) VALUES
    (4117, 2, 'Todos os Codigos de Nome (Profile Name) do Wipeout 3!', 'Options -> Profile / Enter Name (digite como nome e confirme!)', 'Controle 1', '• AVINIT: Desbloqueia TODAS as Naves!\n• WIZZPIG: Desbloqueia TODAS as Pistas (incluindo Prototypes)!\n• PHANTOM: Libera a Classe de Velocidade Maxima PHANTOM!\n• NO FEAR: Invulnerabilidade + Hyperthrust Infinito!\n• GEORDIE: Energia de Escudo Infinita!\n• MOONFACE ou NO PAIN: Hyperthrust Infinito!\n• DEPUTY ou UNLIMIT: Armas Infinitas!', 'Cheat ativado e salvo no perfil!', 'Nota: se voce tambem jogar o classico anterior WipEout XL (2097), no menu principal segure L1 + R1 + Select e aperte □, ○, △, ○, □ para liberar Todas as Pistas e Classe Phantom (e segure L1+R2+Start+Select no loading para naves malucas de animais/OVNIs)!');

-- 3) Detonados (Walkthroughs)
INSERT INTO detonados_ps1 (jogo_id, categoria_dado_id, titulo, ordem_secao, parte_ou_mundo, dificuldade, conteudo_passo_a_passo, dicas_chefes_ou_segredos) VALUES
    (4117, 3, 'Detonado da Liga F7200: Vector -> Venom -> Rapier -> Phantom (Todas as Medalhas)', 1, '8 Pistas Oficiais + 4 Pistas Prototype + Modo Eliminator', 'dificil', '1. Vença primeiro as classes Vector e Venom usando Feisar ou Assegai para memorizar o traçado de Porto Kora, Mega Mall, Sampa Run e Stanza Inter.\n2. Use sempre os Pads de Turbo (setas azuis no chao) e absorva/dispare armas estrategicamente (Escudo, Autopilot e Quake sao os mais valiosos!).\n3. Em pistas dificeis como Manor Top e Terminal na classe Phantom, use L2/R2 em toques curtos ANTES de entrar na curva e segure o nariz da nave para baixo (↑) nas rampas para nao perder tracao no ar.\n4. Vença todos os desafios e torneios para destravar a equipe secreta Icaras e as 4 pistas Prototype!', 'Nunca use Hyperthrust se o seu escudo estiver no vermelho piscando — destruir a nave elimina voce instantaneamente da corrida!');

-- 4) Tutoriais e Mecanicas
INSERT INTO tutoriais_ps1 (jogo_id, categoria_dado_id, titulo, nivel, topico, conteudo_tutorial, comandos_relacionados) VALUES
    (4117, 4, 'Tutorial dos Airbrakes (L2/R2) e Controle de Arfagem (Pitch)', 'intermediario', 'Pilotagem Antigravitacional', 'Em Wipeout 3, o direcional nao vira sozinho nas curvas de 90° em Rapier/Phantom: aperte L2 junto com ← (ou R2 junto com →) para deslizar a traseira da nave paralelamente ao muro.\nEmpurrar ↑ (nariz para baixo) nas subidas impede que a nave decole e perca velocidade!', '✕ (Acelerar) | L2 / R2 (Airbrakes Esq/Dir) | R1 (Hyperthrust) | ○ (Disparar Arma)');
