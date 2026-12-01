// ============================================================================
// PRINCIPAIS CLASSICOS DO SNES - LOTE 1: PLATAFORMA, ACAO E TIRO (14 JOGOS)
// Yoshi's Island, DKC2, DKC3, Mega Man X2, Mega Man X3, Super Castlevania IV,
// Castlevania: Dracula X, Contra III, Super Ghouls 'n Ghosts, Demon's Crest,
// Disney's Aladdin, The Lion King, Kirby Super Star, Sunset Riders
// ============================================================================

export const classicosLote01 = [
  {
    slug: 'super-mario-world-2-yoshis-island',
    titulo: "Super Mario World 2: Yoshi's Island",
    tipo_jogo: 'plataforma',
    ano: 1995,
    dev: 'Nintendo EAD',
    pub: 'Nintendo',
    jogadores: 1,
    descricao: 'Obra-prima de plataforma usando o chip Super FX2, onde os Yoshis protegem Baby Mario atraves de 6 mundos cheios de segredos, transformacoes e chefes gigantes.',
    poderes: [
      ['Yoshi', 'Flutter Jump (Voo de Pedalada) e Ground Pound', 'habilidade', 'Segurar B no ar para pedalar e ganhar altura | ↓ no ar para sentada esmagadora (Ground Pound)', 'A qualquer momento', 'Estende drasticamente o alcance dos saltos e esmaga estacas, caixas e inimigos blindados.'],
      ['Yoshi', 'Arremesso de Ovos com Mira (Travar / Cancelar)', 'habilidade', 'Engolir inimigo (Y) + ↓ para fazer ovo | A para abrir mira e A novamente para disparar | ↓ para cancelar mira', 'Possuir ovos na fila', 'Acerta nuvens aladas ocultas, moedas vermelhas, flores e chefes; ovos quicam em paredes ficando amarelos/vermelhos (dando moedas/estrelas).'],
      ['Baby Mario (Estrela)', 'Superstar Mario (Corrida pelas Paredes)', 'magia_item', 'Pegar estrela brilhante para transformar Baby Mario temporariamente', 'Em trechos especificos das fases', 'Permite correr em altissima velocidade por paredes e tetos, alcancando areas secretas e moedas vermelhas.'],
    ],
    macetes: [
      ['Menu Secreto de Minigames (Mini-Battles)', 'Tela do Mapa de Selecao de Mundos', 'Controle 1', 'Segurar Select e pressionar: X, X, Y, B, A', 'Abre tela especial com todos os 6 minigames (inclusive 2 Jogadores!)', 'Permite jogar diretamente qualquer um dos minigames competitivos e bonus sem precisar encontra-los nas fases.'],
      ['Liberar Fases Extras (Extra 1 a Extra 6)', 'Mapa de cada Mundo', 'Controle 1', 'Alcancando 100 pontos em TODAS as 8 fases de um mundo (30 estrelas, 20 moedas vermelhas e 5 flores)', 'Fase "Extra" e fase Bonus daquele mundo sao liberadas', 'Desbloqueia os 6 estagios mais desafiadores e criativos de todo o cartucho.'],
    ],
    detonados: [
      ['Detonado 100% dos 6 Mundos e Batalha Final contra Baby Bowser Gigante', 1, 'Mundos 1 a 6 -> Castelo de Baby Bowser', 'medio', '1. Para fechar 100 pontos em uma fase voce precisa terminar com 30 estrelas (o medidor maximo), 20 moedas vermelhas (escondidas como moedas de tom avermelhado/laranja) e 5 flores.\n2. Chefes marcantes: Em Naval Piranha (3-8), voce pode acerta-la com um ovo ANTES de Kamek transforma-la para vencer em 1 segundo! Em Raphael the Raven (5-8), faca Ground Pound nos pinos da lua quando ele passar do lado oposto.\n3. Chefe Final Baby Bowser Gigante (6-8): Mire os ovos gigantes lancados pelos Toadies no horizonte enquanto ele avanca destruindo as plataformas; antecipe a trajetoria da mira enquanto ele caminha.', 'Use itens especiais no menu de pausa (como +10 estrelas, +20 estrelas e lupa) antes de cruzar o anel final da fase para garantir os 30/30 de estrelas!'],
    ],
    tutoriais: [
      ['Tutorial de Controle de Mira (Hasty vs Patient) e Flutter Infinito', 'iniciante', 'Controles Yoshi', 'Nas opcoes iniciais, escolha entre mira "Patient" (aperta A uma vez para abrir a mira e A outra vez para atirar — mais precisa) ou "Hasty" (segura A e solta para atirar — mais rapida).\nPara atravessar abismos gigantes, solte B e aperte-o novamente no ponto mais baixo da pedalada para encadear varios Flutter Jumps.', 'Y (Lingua) | B (Pulo/Flutter) | A (Mirar/Lancar Ovo) | L/R (Travar mira)'],
    ],
  },
  {
    slug: 'donkey-kong-country-2',
    titulo: "Donkey Kong Country 2: Diddy's Kong Quest",
    tipo_jogo: 'plataforma',
    ano: 1995,
    dev: 'Rare',
    pub: 'Nintendo',
    jogadores: 2,
    descricao: 'Aclamada sequencia estrelada por Diddy e Dixie Kong na Ilha dos Kremlings, com 102% de conclusao, Lost World, Moedas DK, Kremkoins e Kaptain K. Rool.',
    poderes: [
      ['Dixie Kong', 'Helicopter Spin (Planar com o Cabelo)', 'habilidade', 'Segurar B no ar apos o pulo', 'Jogando com Dixie Kong', 'Faz Dixie planar lentamente na horizontal, facilitando saltos precisos sobre espinhos e abismos.'],
      ['Diddy + Dixie', 'Team Throw (Arremesso de Parceiro)', 'habilidade', 'Pressionar A para colocar o parceiro nos ombros -> Y para arremessar (↑ + Y joga para cima)', 'Com ambos os Kongs ativos', 'Alcanca barris de bonus no alto da tela, destroi inimigos resistentes e revela passagens secretas.'],
      ['Rambi / Squitter / Rattly / Squawks', 'Habilidades Especiais dos Animais Amigos', 'habilidade', 'Squitter: Y (Teia de ataque) / R (Teia plataforma) | Rattly: segurar A (Super Salto) | Rambi: segurar A (Super Investida)', 'Montado ou transformado no animal', 'Squitter cria plataformas de teia no ar para alcancar moedas DK impossíveis de outro modo.'],
    ],
    macetes: [
      ['Codigo de 50 Vidas (Cheat Mode)', 'Menu Principal -> Two Player Contest', 'Controle 1', '1) Em Two Player Contest apertar ↓ 5 vezes (abre Music Test) | 2) Apertar ↓ mais 5 vezes (abre Cheat Mode) | 3) Digitar: Y, A, Select, A, ↓, ←, A, ↓', 'Som de confirmacao (Kremkoin/efeito)', 'Inicia o arquivo de jogo com 50 vidas extras!'],
      ['Modo Dificil (Sem Barris DK e Sem Checkpoints)', 'Menu Cheat Mode (mesmo acesso acima)', 'Controle 1', 'No Cheat Mode digitar: B, A, →, →, A, ←, A, X (Sem Barris DK) ou Y, A, Select, A, ↓, ←, A, ↓', 'Confirmacao sonora', 'Remove todos os barris de parceiro DK das fases para um desafio extremo.'],
    ],
    detonados: [
      ['Detonado 102%: Kremkoins, Lost World e Verdadeiro Final contra Kaptain K. Rool', 1, '7 Mundos + Lost World (Krokodile Kore)', 'dificil', '1. Para desbloquear o Lost World, visite Klubba\'s Kiosk em cada mundo pagando 15 Kremkoins por passagem (total de 75 Kremkoins obtidas em salas de bonus e chefes).\n2. Coletar todas as 40 Moedas DK (Hero Coins) faz voce superar Mario, Yoshi e Link no ranking de herois de Cranky Kong.\n3. Kaptain K. Rool (Flying Krock): Jogue balas de canhao no bacamarte dele quando ele tentar sugar voce; na fase das nuvens coloridas, lembre que a vermelha desacelera, a azul congela e a roxa inverte seus controles!\n4. Complete as 5 fases do Lost World (incluindo Animal Antics) e derrote K. Rool novamente em Krokodile Kore para o verdadeiro final de 102%.', 'Se precisar de moedas Banana para salvar no Wrinkly\'s Save Cave, entre e saia de fases iniciais como Pirate Panic (1-1) para coletar facil.'],
    ],
    tutoriais: [
      ['Tutorial de Diddy vs Dixie e Coleta de 102%', 'iniciante', 'Estrategia DKC2', 'Dixie Kong e ideal para plataformas dificeis e fases de vento gracas ao Helicopter Spin; ja Diddy e mais veloz no Roll Jump (rolar alem da borda + pulo).\nVerifique o nome da fase no mapa: um "!" indica todas as Kremkoins coletadas e o simbolo "DK" indica que a Hero Coin ja foi encontrada.', 'A (Carregar parceiro) | Segurar B com Dixie (Planar) | Y + B na beirada (Roll Jump)'],
    ],
  },
  {
    slug: 'donkey-kong-country-3',
    titulo: "Donkey Kong Country 3: Dixie Kong's Double Trouble!",
    tipo_jogo: 'plataforma',
    ano: 1996,
    dev: 'Rare',
    pub: 'Nintendo',
    jogadores: 2,
    descricao: 'Terceiro capitulo da trilogia da Rare no SNES com Dixie e Kiddy Kong, exploracao livre de mapa com barcos/hovercraft, Irmaos Urso, Krematoa e sistema de codigos por palavras.',
    poderes: [
      ['Kiddy Kong', 'Water Skip (Quicar na Agua) e Quebrar Pisos', 'habilidade', 'Rolar com Y em direcao a agua e pressionar B no exato toque na superficie | Ser arremessado por Dixie com A -> ↓ + Y', 'Jogando com Kiddy Kong', 'Permite quicar sobre a superficie da agua para alcancar segredos e quebrar pisos rachados quando arremessado por Dixie.'],
      ['Ellie / Enguarde / Squitter / Parry', 'Habilidades dos Novos Animais', 'habilidade', 'Ellie (Elefante): Y (Sugar barris/agua e disparar) | Squawks: Y (Cuspir ovos)', 'Transformado no animal', 'Ellie puxa barris distantes com a tromba e dispara jatos de agua para derrotar inimigos e revelar segredos.'],
    ],
    macetes: [
      ['Abrir Tela Secreta de Codigos (Palavras)', 'Tela de Selecao de Arquivo (destacar um save)', 'Controle 1', 'L, R, R, L, R, R, L, R, L, R', 'Dixie ri e abre a tela "Enter Code"', 'Libera a tela oficial de insercao de codigos de 5 letras de Donkey Kong Country 3!'],
      ['Codigos de Palavras (LIVES, WATER, MERRY, ASAVE, COLOR, MUSIC, HARDR, TUFST)', 'Tela "Enter Code" (apos L, R, R, L, R, R, L, R, L, R)', 'Controle 1', 'LIVES (50 vidas) | WATER (85 Moedas Bonus na cachoeira!) | MERRY (Bonus de Natal!) | ASAVE (Salva automatico) | COLOR (Cores alternativas) | MUSIC (Teste de Som) | HARDR / TUFST (Modos dificeis de 105%)', 'Som confirmando cada palavra aceita', 'Colecao completa dos codigos secretos oficiais do cartucho (TUFST permite atingir 105%!).'],
    ],
    detonados: [
      ['Detonado 103% / 105%: Desbloqueando Krematoa e Baron K. Roolenstein', 1, 'Northern Kremisphere -> Krematoa (Mundo Secreto)', 'dificil', '1. Para fazer a ilha vulcanica secreta Krematoa emergir do mar: navegue de barco ate o circulo de 4 pedras no centro do mapa e de voltas completas em torno delas (no sentido horario/anti-horario) ate ouvir um som e o vulcao surgir!\n2. Em Krematoa, entregue as 5 Engrenagens (Cogs) ganhas ao concluir cada fase secreta para Boomer abrir o chefe final verdadeiro.\n3. Moedas DK (Koin): Todo estagio tem um Koin com escudo — jogue o barril de aco atras dele (batendo na parede) para acertar suas costas!\n4. Dica de 105%: Crie um arquivo novo com o codigo TUFST para liberar a porcentagem maxima secreta de 105%.', 'Troque moedas de Urso com os Brothers Bear pelo mapa para conseguir os Passaros Banana (Banana Birds) e ver o final especial da Rainha Banana Bird.'],
    ],
    tutoriais: [
      ['Tutorial de Como Derrotar os Koins (Moedas DK) e Explorar o Mapa', 'iniciante', 'Segredos DKC3', 'Cada fase possui um Koin segurando a Moeda DK com um escudo frontal indestrutivel. Procure o Barril de Aco proximo, fique em cima do Koin ou de costas para uma parede e arremesse o barril na parede para que ele volte e atinja o Koin pelas costas! No mapa, leve pecas encontradas ao Funky\'s Rentals para construir o Hovercraft e o Turbo Ski.', 'Menu Save: L, R, R, L, R, R, L, R, L, R -> digitar ASAVE e LIVES'],
    ],
  },
  {
    slug: 'mega-man-x2',
    titulo: 'Mega Man X2',
    tipo_jogo: 'ação/plataforma',
    ano: 1994,
    dev: 'Capcom',
    pub: 'Capcom',
    jogadores: 1,
    descricao: 'Sequencia com chip Cx4 no SNES trazendo Air Dash, X-Hunters, coleta das partes de Zero, Giga Crush e o lendario golpe secreto Shoryuken!',
    poderes: [
      ['X (Armadura Completa)', 'Shoryuken Secreto (Dragon Punch)', 'tecnica_secreta', '→, ↓, ↘ + Y (Tiro)', 'Vida 100% cheia, no chao, apos coletar a capsula secreta em X-Hunter Stage 2', 'Golpe flamejante ascendente de Street Fighter que elimina praticamente qualquer chefe ou inimigo em 1 unico acerto!'],
      ['X (Botas e Bracos X2)', 'Air Dash e Tiro Duplo Carregado', 'habilidade', 'A no ar (Air Dash) | Segurar Y para carregar dois disparos consecutivos de plasma', 'Apos pegar as capsulas de pernas (Overdrive Ostrich) e bracos (Wheel Gator)', 'Permite cruzar abismos no ar e dobrar o poder de fogo do X-Buster.'],
      ['X (Peitoral X2)', 'Giga Crush (Ataque de Tela Inteira)', 'magia_item', 'Equipar Giga Crush no menu e apertar Y quando a barra especial encher', 'Enche recebendo dano com o peitoral da armadura', 'Explosao energetica massiva que destrói todos os inimigos na tela instantaneamente.'],
    ],
    macetes: [
      ['Password Completo (Todos os Upgrades + Partes de Zero)', 'Menu Principal -> Tela de Password', 'Controle 1', '1172 3367 6182 3246 (X-Hunter Stage 1 com todos upgrades) | 8377 8143 6822 7651 (Com partes de Zero)', 'Carrega na fortaleza X-Hunter com tudo completo', 'Evita repetir a coleta de todos os Heart Tanks, Sub-Tanks e partes da armadura.'],
      ['Truque de Password com Shoryuken ja Ativado', 'Tela de Password (apos digitar o password completo acima)', 'Controle 1', 'Posicionar o cursor em "Start", segurar ↓ + ← no D-Pad e, mantendo segurado, apertar e segurar R, B e Y', 'Jogo inicia ja com o Shoryuken desbloqueado', 'Contorna a limitacao do sistema de passwords para iniciar direto com o Shoryuken pronto!'],
    ],
    detonados: [
      ['Detonado: Ordem Exata dos 8 Mavericks, Partes de Zero e Capsula do Shoryuken', 1, '8 Mavericks -> X-Hunters (Violen, Serges, Agile) -> Sigma', 'medio', '1. Ordem ideal de fraquezas dos 8 Mavericks:\n   - Overdrive Ostrich (X-Buster) -> ganha Sonic Slicer\n   - Wire Sponge (fraco a Sonic Slicer) -> ganha Strike Chain\n   - Wheel Gator (fraco a Strike Chain) -> ganha Spin Wheel\n   - Bubble Crab (fraco a Spin Wheel) -> ganha Bubble Splash\n   - Flame Stag (fraco a Bubble Splash) -> ganha Speed Burner\n   - Morph Moth (fraco a Speed Burner) -> ganha Silk Shot\n   - Magna Centipede (fraco a Silk Shot) -> ganha Magnet Mine\n   - Crystal Snail (fraco a Magnet Mine) -> ganha Crystal Hunter.\n2. X-Hunters: Derrote Violen, Serges e Agile nas salas secretas das fases (onde o icone deles aparece no mapa) para recuperar todas as 3 partes de Zero e evitar enfrenta-lo como chefe!\n3. Shoryuken: Com todas as armaduras, coracoes e sub-tanks, entre em X-Hunter Stage 2 com vida cheia, suba a escada acima da sala com blocos de espinhos usando Air Dash + Crystal Hunter/Speed Burner e entre na capsula do Dr. Light.', 'Usar o Speed Burner carregado no ar da um impulso extra horizontal que facilita muito chegar a capsula do Shoryuken!'],
    ],
    tutoriais: [
      ['Tutorial de Speed Burner Aereo e Localizacao das 4 Capsulas de Armadura', 'intermediario', 'Upgrades e Movimentacao', 'As 4 capsulas de Mega Man X2 ficam em:\n- Pernas (Air Dash): Overdrive Ostrich (na pista de dunas, quebrando parede com Spin Wheel).\n- Bracos (Tiro Duplo): Wheel Gator (no comeco da fase, usando Air Dash + Strike Chain).\n- Capacete (Item Tracer): Crystal Snail (no buraco perto do final, quebrando parede oculta).\n- Peitoral (Giga Crush): Morph Moth (no solo abaixo do teto de sucata, quebrando com Spin Wheel).', 'A no ar (Air Dash) | Speed Burner carregado (Dash flamejante)'],
    ],
  },
  {
    slug: 'mega-man-x3',
    titulo: 'Mega Man X3',
    tipo_jogo: 'ação/plataforma',
    ano: 1995,
    dev: 'Capcom',
    pub: 'Capcom',
    jogadores: 1,
    descricao: 'Terceiro episodio de Mega Man X no SNES com Zero jogavel pela primeira vez, 4 Ride Armors, 4 Chips especiais, a lendaria Gold Armor (Hyper Chip) e o Z-Saber!',
    poderes: [
      ['X (Com Z-Saber)', 'Z-Saber (Espada de Energia de Zero)', 'tecnica_secreta', 'Carregar o X-Buster ao maximo -> disparar os tiros carregados e apertar Y novamente para o corte de sabre', 'Apos Zero entregar o Z-Saber em Doppler Stage 2', 'Onda cortante verde devastadora que elimina chefes em 2 a 3 golpes (inclusive Kaiser Sigma!).'],
      ['X (Gold Armor / Hyper Chip)', 'Armadura Dourada (Todos os 4 Chips Simultaneos)', 'habilidade', 'Air Dash duplo (inclusive vertical ↑ + A), escudo de reducao de dano, regeneracao de vida ao ficar parado e localizador de itens', 'Coletar capsula dourada secreta em Doppler Stage 1 SEM ter pegado nenhum chip rosa antes', 'Combina todos os poderes das 4 capsulas de chip de uma unica vez, tornando X praticamente imparavel.'],
      ['Zero (Troca de Personagem)', 'Chamar Zero na Fase', 'habilidade', 'Menu Start -> Call Zero (1 vez por fase fora de chefes)', 'Enquanto Zero nao tiver sido derrotado', 'Permite controlar Zero com sabre de energia e tiros duplos de altissimo dano (se Zero morrer, ele sai do resto da campanha!).'],
    ],
    macetes: [
      ['Passwords Completos (Tudo + Gold Armor + Z-Saber)', 'Menu Principal -> Tela de Password', 'Controle 1', '5414 6585 6872 3112 (Todos upgrades, Ride Armors e pronto para Doppler Stage 1) | 1454 3535 6162 7162 (Fase final com Gold Armor e Z-Saber!)', 'Carrega na fortaleza do Dr. Doppler completamente equipado', 'Permite experimentar a Gold Armor e o Z-Saber imediatamente na reta final.'],
    ],
    detonados: [
      ['Detonado: Ordem dos 8 Mavericks, Gold Armor e Z-Saber', 1, '8 Mavericks -> Bit, Byte e Vile -> Fortaleza Doppler', 'dificil', '1. Ordem ideal de fraquezas:\n   - Blizzard Buffalo (X-Buster) -> ganha Frost Shield\n   - Toxic Seahorse (fraco a Frost Shield) -> ganha Acid Burst\n   - Tunnel Rhino (fraco a Acid Burst) -> ganha Tornado Fang\n   - Volt Catfish (fraco a Tornado Fang) -> ganha Triad Thunder\n   - Crush Crawfish (fraco a Triad Thunder) -> ganha Spinning Blade\n   - Neon Tiger (fraco a Spinning Blade) -> ganha Ray Splasher\n   - Gravity Beetle (fraco a Ray Splasher) -> ganha Gravity Well\n   - Blast Hornet (fraco a Gravity Well) -> ganha Parasitic Bomb.\n2. Gold Armor: NAO pegue nenhuma das 4 capsulas de Chips rosa durante o jogo! Com todas as 4 armaduras, 8 Heart Tanks, 4 Sub-Tanks e 4 Ride Armors, entre em Doppler Stage 1, caia no primeiro abismo apos a bola de espinhos com vida cheia e deslize na parede esquerda para entrar na capsula dourada!\n3. Z-Saber: Derrote Vile com a fraqueza dele (Spinning Blade ou Ray Splasher) na fase secreta; em Doppler Stage 2, chame Zero antes da porta do sub-chefe mosquito (Vajurila/Mosquitus) e derrote-o com Zero para herdar o Z-Saber!', 'Kaiser Sigma tem uma caixa de acerto minuscula na cabeca: a onda do Z-Saber facilita enormemente o combate final!'],
    ],
    tutoriais: [
      ['Tutorial de Air Dash Vertical, Ride Armors e Cuidados com Zero', 'intermediario', 'Sistemas de Mega Man X3', '1. As botas de X3 permitem Air Dash para CIMA (↑ + A no ar), essencial para alcancar varios Heart Tanks.\n2. Para usar as 4 Ride Armors (Chimera, Kangaroo, Hawk, Frog), voce precisa primeiro encontrar a Chimera na fase de Blast Hornet.\n3. Se quiser pegar a Gold Armor, ignore deliberadamente as 4 capsulas rosas de chips — se pegar uma delas, a capsula dourada em Doppler Stage 1 nao aparecera!', '↑ + A no ar (Air Dash Vertical) | Start -> Call Zero'],
    ],
  },
  {
    slug: 'super-castlevania-iv',
    titulo: 'Super Castlevania IV',
    tipo_jogo: 'ação',
    ano: 1991,
    dev: 'Konami',
    pub: 'Konami',
    jogadores: 1,
    descricao: 'Reimaginacao 16-bit de Castlevania no SNES com chicote controlavel em 8 direcoes, efeitos Mode 7 giratorios, trilha atmosferica lendaria e 11 fases ate o Conde Dracula.',
    poderes: [
      ['Simon Belmont', 'Chicote em 8 Direcoes e Giro Defensivo (Limp Whip)', 'habilidade', 'Y + qualquer direcao no D-Pad | Segurar Y e girar o D-Pad para balancar o chicote frouxo', 'A qualquer momento', 'Ataca em diagonais, para cima e para baixo, alem de bloquear projeteis pequenos girando o chicote!'],
      ['Simon Belmont', 'Sub-Armas (Boomerang/Cruz, Machado, Agua Benta, Adaga, Relogio)', 'magia_item', 'Pressionar R para usar a sub-arma equipada (consome Coracoes)', 'Possuir sub-arma e Coracoes', 'A Cruz (Boomerang) com multiplicador II ou III e a arma mais forte do jogo contra chefes.'],
    ],
    macetes: [
      ['Sistema de Passwords em Grade e Second Quest (Hard Mode)', 'Menu Principal -> Password (deixar o nome em branco!)', 'Controle 1', 'Deixe o nome em branco na tela inicial para usar grades padrao de fase; apos zerar uma vez, o jogo inicia automaticamente a Second Quest mais dificil com inimigos extras', 'Permite saltar para fases avancadas ou jogar o modo Hard', 'No SNES, o password utiliza icones (Vazio, Coracao, Machado, Pocao) em uma grade 4x4 vinculada ao nome digitado.'],
    ],
    detonados: [
      ['Detonado das 11 Fases: Da Entrada do Castelo ate a Sala do Trono de Dracula', 1, 'Estagios 1 a 11 (Slogra, Gaibon, Morte e Dracula)', 'dificil', '1. Nos Estagios 4 e 6 (salas giratorias em Mode 7 e candelabros), aproveite os ganchos com o chicote (segurar Y na argola) para balancar com seguranca.\n2. Fase Final (Stage B / Tesouro): Antes de subir as escadas para os 3 sub-chefes finais (Slogra, Gaibon e Morte), quebre a parede/plataformas invisiveis na sala do tesouro para recuperar vida completa, Cruz e multiplicador III!\n3. Conde Dracula: Na 1ª forma, chicoteie as bolas de fogo para ganhar coracoes e acerte a cabeca dele com a Cruz; na 2ª forma (raios), observe os sinais no chao para se posicionar entre os relampagos e chicoteie para cima.', 'Em Super Castlevania IV, voce pode controlar o salto de Simon no ar e andar agachado (↓ + ←/→), tornando-o muito mais responsivo que os jogos de NES!'],
    ],
    tutoriais: [
      ['Tutorial de Chicote Livre (Defensive Spin) e Ganchos', 'iniciante', 'Dominando o Chicote', 'Segurar o botao Y apos estalar o chicote deixa a corrente solta: girar o D-Pad cria um escudo giratorio que destroi projeteis frageis e atinge morcegos e medusas sem precisar acertar o tempo exato!\nUse o botao R dedicado para sub-armas (sem risco de apertar ↑ + ataque por acidente).', 'Y (Chicote 8 direcoes) | Segurar Y + girar D-Pad (Escudo) | R (Sub-arma)'],
    ],
  },
  {
    slug: 'castlevania-dracula-x',
    titulo: 'Castlevania: Dracula X',
    tipo_jogo: 'ação',
    ano: 1995,
    dev: 'Konami',
    pub: 'Konami',
    jogadores: 1,
    descricao: 'Adaptacao de Rondo of Blood para o SNES estrelada por Richter Belmont, apresentando Item Crashes devastadores, caminhos alternativos e resgate de Maria e Annet para o melhor final.',
    poderes: [
      ['Richter Belmont', 'Item Crash (Super Magia da Sub-Arma)', 'magia_item', 'Pressionar X com coracoes suficientes (consome 10 a 20 coracoes)', 'Equipado com qualquer sub-arma (ou sem arma para chicote flamejante)', 'Libera ataques massivos como Hydro Storm (Agua Benta) ou Grand Cross (Cruz), essenciais para derreter chefes.'],
      ['Richter Belmont', 'Backflip (Salto Mortal para Tras)', 'habilidade', 'Pressionar B duas vezes rapidamente (ou botao de salto reverso)', 'No chao', 'Esquiva acrobatica rapida que permite pular para tras escapando de ataques diretos e alcancar beiradas.'],
    ],
    macetes: [
      ['Passwords de Fases e Melhor Final (Grade de Icones)', 'Tela de Password', 'Controle 1', 'Fase 2: Vazio, Agua, Machado, Machado, Machado, Machado, Machado, Agua, Agua | Fase 3: Agua, Vazio, Vazio, Machado, Machado, Vazio, Vazio, Agua, Agua | Fase 4: Machado, Machado, Machado, Vazio, Agua, Agua, Machado, Coracao, Coracao | Ultima Fase (Melhor Final): Coracao, Machado, Agua, Fogo, Fogo, Fogo, Machado, Agua, Fogo', 'Carrega na fase escolhida (com Maria e Annet salvas no ultimo codigo)', 'Permite saltar direto para qualquer estagio ou para a batalha final com o melhor final garantido.'],
    ],
    detonados: [
      ['Detonado do Melhor Final: Resgatando Maria e Annet ate Dracula', 1, 'Fases 1 a 7 (Rotas Alternativas -> Dracula)', 'dificil', '1. Para obter o Melhor Final, voce precisa resgatar Maria Renard (na fase 3 alternativa usando a Chave no lugar da sub-arma sem perde-la!) e Annet (na fase 4 alternativa/masmorra com a Chave).\n2. Na fase 2, caia deliberadamente no buraco especifico para acessar a rota subterranea onde a Chave e encontrada.\n3. Chefe Final Dracula: A batalha acontece sobre pilares acima de um abismo! Tenha cuidado extremo para nao ser derrubado pelo recuo (knockback) — use o Item Crash da Cruz ou Machado e acerte a cabeca de Dracula quando ele teleportar.', 'Nunca troque a Chave por outra sub-arma antes de abrir a cela de Maria ou Annet!'],
    ],
    tutoriais: [
      ['Tutorial de Item Crash e Sobrevivencia nos Pilares de Dracula', 'intermediario', 'Tecnicas de Richter', 'A chave para vencer Castlevania: Dracula X e economizar coracoes para usar o Item Crash (X) nos chefes (especialmente Hydro Storm da Agua Benta e Grand Cross da Cruz, que da invencibilidade breve durante a animacao).', 'Y (Chicote) | ↑ + Y (Sub-arma) | X (Item Crash) | B, B (Backflip)'],
    ],
  },
  {
    slug: 'contra-iii-the-alien-wars',
    titulo: 'Contra III: The Alien Wars',
    tipo_jogo: 'tiro',
    ano: 1992,
    dev: 'Konami',
    pub: 'Konami',
    jogadores: 2,
    descricao: 'Explosivo run-and-gun da Konami no SNES com 2 armas equipaveis simultaneamente, bombas inteligentes, fases aereas em Mode 7 e batalhas cinematograficas contra chefes gigantes.',
    poderes: [
      ['Bill / Lance', 'Troca de 2 Armas e Tiro Duplo Giratorio (Spin Fire)', 'habilidade', 'X (Trocar entre Arma A e Arma B) | Segurar L + R + Y (Dispara as duas armas juntas em 360 graus!)', 'Equipado com 2 armas', 'Permite combinar Spread (S) + Homing (H) ou Laser (L) e varrer a tela inteira em 360° enquanto pula!'],
      ['Bill / Lance', 'Smart Bomb (Bomba de Tela Inteira) e Travar Posicao', 'magia_item', 'A (Lancar Smart Bomb) | Segurar R (Travar os pes no chao para mirar em 8 direcoes sem andar)', 'Possuir bombas no estoque', 'A Smart Bomb limpa projeteis e causa alto dano a chefes; segurar R garante precisao cirurgica.'],
    ],
    macetes: [
      ['Configuracao de 7 Vidas e Final Verdadeiro (Modo Hard)', 'Menu Options', 'Controle 1', 'Ajustar "Players" para 7 no menu Options | Zerar no nivel HARD para enfrentar a forma final secreta do Cerebro Alienigena', '7 vidas por continue e batalha final estendida no Hard', 'No SNES (versao americana), o final verdadeiro completo com o chefe extra so e exibido na dificuldade Hard!'],
    ],
    detonados: [
      ['Detonado das 6 Fases: Moto, Misseis Aereos e Red Falcon', 1, 'Fases 1 a 6 (Modo Normal e Hard)', 'dificil', '1. Melhor combinacao de armas: Spread (S) + Homing (H) para fases normais, e Crush (C) + Laser (L) para derreter chefes rapidamente.\n2. Fase 2 e 5 (Mode 7 vista de cima): Use L e R para girar o cenario rapidamente e destruir os ninhos vermelhos piscando no radar.\n3. Fase 4 (Rodovia e Misseis): Pendure-se nos misseis do aviao enquanto dispara para cima com Homing ou Spread.\n4. Fase 6 (Covil Alienigena): Guarde suas Smart Bombs para o cerebro final; na dificuldade Hard, prepare-se para uma perseguicao extra no helicoptero!', 'Segure L + R + Y durante chefes com multiplos alvos para disparar ambas as armas ao mesmo tempo em movimento circular!'],
    ],
    tutoriais: [
      ['Tutorial de Arma Dupla (L+R+Y) e Uso do Botao de Travar Mira (R)', 'iniciante', 'Combate Contra III', 'Muitos jogadores esquecem que em Contra III voce carrega DUAS armas: se morrer, perde apenas a arma que estava selecionada na mao! Antes de um trecho perigoso, troque com X para a arma menos valiosa para proteger seu Spread ou Crush.', 'Y (Atirar) | B (Pular) | X (Trocar Arma) | A (Bomba) | R (Travar posicao) | L+R+Y (Tiro Duplo 360°)'],
    ],
  },
  {
    slug: 'super-ghouls-n-ghosts',
    titulo: "Super Ghouls 'n Ghosts",
    tipo_jogo: 'plataforma',
    ano: 1991,
    dev: 'Capcom',
    pub: 'Capcom',
    jogadores: 1,
    descricao: 'Um dos jogos mais desafiadores do SNES, trazendo Arthur com pulo duplo, 4 tipos de armaduras (ate a Armadura Dourada com magias) e o famoso 2º ciclo obrigatorio com o Bracelete da Deusa.',
    poderes: [
      ['Arthur', 'Pulo Duplo (Double Jump) e Magias da Armadura Dourada', 'magia_item', 'Pressionar B no ar para 2º pulo | Com Armadura Dourada: segurar Y para carregar magia especifica da arma equipada', 'Equipado com Gold Armor', 'Cada arma ganha uma magia unica com a Armadura Dourada (ex: Raio com Lanca, Tornados com Foice, Escudo de Fogo com Tocha, Busca automatica com Besta).'],
      ['Arthur', 'Escudo do Sol / Lua (Bloqueio de Projeteis)', 'habilidade', 'Ficar parado de frente para projeteis usando Armadura Dourada', 'Gold Armor intacta', 'O escudo da Armadura Dourada absorve projeteis inimigos automaticamente sem quebrar sua armadura!'],
    ],
    macetes: [
      ['Truque de Selecao de Fases (Level Select no Menu Options)', 'Menu Options -> Destacar "Exit"', 'Controle 1 e 2', 'No Controle 2 segurar L + Start, enquanto no Controle 1 aperta Start sobre "Exit" nas opcoes', 'Abre tela de selecao de fases (Stage Select)', 'Permite treinar qualquer estagio e chefe diretamente sem precisar recomecar do cemiterio.'],
    ],
    detonados: [
      ['Detonado do Verdadeiro Final: 1º e 2º Ciclos + Bracelete da Deusa', 1, 'Fases 1 a 7 (Loop 1) + Loop 2 com Goddess Bracelet -> Sardius', 'especial', '1. Melhor arma geral: Adaga (Dagger) pela altissima cadencia de tiro, ou Besta (Crossbow) com Armadura Verde/Dourada porque suas flechas perseguem inimigos!\n2. Atencao ao 1º ciclo: Ao vencer o chefe da Fase 7 pela primeira vez, a princesa avisa que voce precisa do Bracelete da Deusa (Goddess Bracelet) — o jogo volta a Fase 1 para o 2º ciclo!\n3. No 2º ciclo, abra baus secretos (pulando em locais especificos) usando a Armadura Dourada para obter o Goddess Bracelet e mantenha-o equipado ate entrar na sala final de Sardius (Samael).', 'Baus secretos sempre aparecem nos mesmos pontos invisiveis: pule nos locais certos para conseguir a Armadura Verde e Dourada logo na Fase 1!'],
    ],
    tutoriais: [
      ['Tutorial de Disciplina no Pulo Duplo e Hierarquia de Armaduras', 'intermediario', 'Sobrevivencia em Super Ghouls n Ghosts', 'Em Super Ghouls \'n Ghosts voce NAO controla a trajetoria do pulo no ar depois que salta: use o 2º pulo (Double Jump) exclusivamente para corrigir direcao ou desviar de inimigos de ultima hora.\nEvolucao das armaduras: Cueca -> Prata (basica) -> Verde (melhora armas) -> Dourada (libera magias carregadas + escudo).', 'B -> B (Pulo Duplo) | Segurar Y com Armadura Dourada (Magia)'],
    ],
  },
  {
    slug: 'demons-crest',
    titulo: "Demon's Crest",
    tipo_jogo: 'ação/aventura',
    ano: 1994,
    dev: 'Capcom',
    pub: 'Capcom',
    jogadores: 1,
    descricao: 'Obra cult gotica da Capcom estrelada por Firebrand (Gargoyle\'s Quest), combinando exploracao nao linear estilo Metroidvania, 6 Cristas de transformacao, multiplos finais e chefe secreto Dark Demon.',
    poderes: [
      ['Firebrand', 'Transformacoes das Cristas (Fogo, Terra, Agua, Ar, Tempo e Ceu)', 'magia_item', 'Menu Start -> Equipar Crista coletada (Earth, Water, Air, Time, Ultimate Gargoyle)', 'Apos coletar as Cristas nas fases secretas', 'Cada Crista transforma o corpo de Firebrand: Earth quebra rochas pesadas, Water nada livremente, Air voa sem limite de altura e Ultimate Gargoyle reune todos os poderes!'],
      ['Firebrand', 'Voo Planar, Agarrar Paredes e Cabecada (Headbutt)', 'habilidade', 'B -> B no ar (Planar) | Encostar em paredes para escalar | A no chao/ar (Cabecada para quebrar estatuas)', 'A qualquer momento', 'Permite explorar tetos, paredes ocultas e encontrar Pergaminhos, Talismaes e Urnas escondidas.'],
    ],
    macetes: [
      ['Passwords de Fases, Boss Mode e Ultimate Gargoyle', 'Menu Principal -> Password', 'Controle 1', 'Boss Mode (so chefes): RBNL XHGB VGBB LYLD | Todos os Itens (pronto para Phalanx Final e Dark Demon): TDGM JRMB DBWB ZWSB | Modo Ultimate Gargoyle: FDQP QRMB FGNH GTKL | Fase 2: GDBF YLFV HZJS ZHCS | Fase 7: PBGX RVNG KGKX WRSB', 'Carrega estado completo ou modos especiais', 'Destrava acesso imediato ao chefe secreto Dark Demon, modo so-chefes e a forma Suprema (Ultimate Gargoyle).'],
    ],
    detonados: [
      ['Detonado do Final Verdadeiro e Chefe Secreto Dark Demon', 1, '7 Areas + Coleta de 100% -> Phalanx Final -> Dark Demon', 'dificil', '1. Para liberar o verdadeiro final e o chefe secreto Dark Demon, voce precisa coletar 100% dos itens (todas as Cristas, todos os Talismaes, Pergaminhos, 5 Frascos e todos os upgrades de vida) antes de vencer a forma final de Phalanx.\n2. Reexplore fases antigas no mapa mundi (voando em Mode 7) assim que conseguir Earth, Water e Air Gargoyle para abrir caminhos antes inacessiveis.\n3. Apos finalizar com 100%, o jogo entrega um password especial que leva diretamente ao combate secreto contra o Dark Demon (o desafio mais dificil do jogo)!', 'Use o Talisma Fang (dobra dano) ou Armor (reduz dano pela metade) nas batalhas contra Phalanx e Dark Demon.'],
    ],
    tutoriais: [
      ['Tutorial de Exploracao com Cristas e Uso de Talismaes/Pocoes', 'iniciante', 'Sistemas de Demon\'s Crest', 'Demon\'s Crest tem 4 finais diferentes dependendo de quantas Cristas e itens voce coletou antes de derrotar Phalanx. Sempre visite as lojas no mapa para comprar Pergaminhos de magia (como Ginseng para cura) e encher seus frascos de pocao antes dos chefes.', 'B -> B (Voar) | A (Headbutt) | Start (Trocar Crista/Talisma)'],
    ],
  },
  {
    slug: 'disneys-aladdin',
    titulo: "Disney's Aladdin",
    tipo_jogo: 'plataforma',
    ano: 1993,
    dev: 'Capcom',
    pub: 'Capcom',
    jogadores: 1,
    descricao: 'Classico de plataforma da Capcom (dirigido por Shinji Mikami) com animacao fluida, acrobacias em toldos e barras, fuga no Tapete Magico, Gemas Vermelhas e passwords por retratos.',
    poderes: [
      ['Aladdin', 'Pulo Acrobatico, Planagem com Lenco e Arremesso de Macas', 'habilidade', 'R no ar (Planar com o lenco) | Y (Jogar Maca para atordoar inimigos) | B sobre guardas (Quicar na cabeca)', 'A qualquer momento', 'Permite planar com precisao entre plataformas estreitas, derrubar guardas e acionar interruptores distantes.'],
    ],
    macetes: [
      ['Passwords de Todas as Fases (Retratos de Personagens)', 'Menu Principal -> Password', 'Controle 1', 'Fase 2 (Caverna): Genie - Abu - Aladdin - Sultan | Fase 3 (Fuga): Jafar - Abu - Jasmine - Genie | Fase 4 (Lampada): Genie - Jafar - Aladdin - Abu | Fase 5 (Piramide): Abu - Aladdin - Genie - Jasmine | Fase 6 (Palacio): Jafar - Jasmine - Aladdin - Jafar | Fase 7 (Jafar Final): Aladdin - Jasmine - Abu - Sultan | Bonus Tapete: Jasmine - Jafar - Sultan - Jasmine', 'Salta diretamente para a fase escolhida', 'Lista completa dos passwords oficiais de 4 retratos da versao Capcom de SNES.'],
      ['Selecao de Fases (Stage Select)', 'Menu Options', 'Controle 2', 'No Controle 2 pressionar: L, R, Start, Select, X, Y, A, B', 'Libera escolha direta de fase', 'Permite acessar qualquer estagio diretamente pelo menu de opcoes.'],
    ],
    detonados: [
      ['Detonado das 7 Fases, 70 Gemas Vermelhas e Batalha contra Jafar Cobra', 1, 'Agrabah -> Caverna -> Lampada do Genio -> Jafar', 'medio', '1. Colete os Escaravelhos Dourados (Golden Scarabs) em cada fase para girar a roleta do Genio ao final e ganhar vidas e continues.\n2. Colete todas as 70 Gemas Vermelhas (10 por fase) para ver o final estendido especial de Aladdin e Jasmine!\n3. Fuga da Caverna (Fase 3): Memorize os avisos de pedras caindo e ondas de lava; mantenha o Tapete no terco esquerdo da tela para ter tempo de reacao.\n4. Chefe Final Jafar: Na forma humana, quique sobre a cabeca dele e desvie dos raios; na forma de Cobra Gigante, pule sobre o fogo no chao, acerte a cabeca com pulos ou macas quando ela baixar.', 'Diferente da versao de Mega Drive (onde Aladdin usa espada), no SNES Aladdin e focado em acrobacias, saltos e macas!'],
    ],
    tutoriais: [
      ['Tutorial de Pulo com Impulso em Barras e Planagem com o Lenco', 'iniciante', 'Acrobacias em Aladdin', 'Segurar R no ar abre o lenco de Aladdin para desacelerar a queda — essencial nas fases da Lampada do Genio e da Piramide. Ao girar em barras horizontais, solte no angulo superior para ganhar impulso extra ate areas secretas.', 'B (Pular) | R no ar (Planar) | Y (Maca) | X/A (Correr/Agarrar)'],
    ],
  },
  {
    slug: 'the-lion-king',
    titulo: 'The Lion King',
    tipo_jogo: 'plataforma',
    ano: 1994,
    dev: 'Westwood Studios',
    pub: 'Virgin Interactive',
    jogadores: 1,
    descricao: 'Celebrado e desafiador classico da Disney no SNES acompanhando Simba de filhote a leao adulto, famoso pela fase das girafas, o codigo BARRY e a batalha final contra Scar.',
    poderes: [
      ['Simba Filhote', 'Rugido (Roar) e Rolamento', 'habilidade', 'Y (Rugir para virar inimigos de costas e virar macacos) | ↓ correndo (Rolar por tuneis e derrubar hienas)', 'Fases 1 a 6 (Simba jovem)', 'O rugido atordoa besouros/porcos-espinhos e gira os macacos rosas na fase 2!'],
      ['Simba Adulto', 'Garras, Salto de Ataque e Arremesso (Maul / Throw)', 'habilidade', 'Y (Pata/Garras) | A (Rugido poderoso) | De perto quando o inimigo estiver cansado: pressionar Y/ataque para arremessa-lo por cima das costas!', 'Fases 7 a 10 (Simba adulto)', 'O arremesso (Throw) e o UNICO golpe capaz de derrubar Scar do topo da Pedra do Rei no confronto final!'],
    ],
    macetes: [
      ['Menu Secreto BARRY (Selecao de Fases e Invencibilidade)', 'Menu Options', 'Controle 1', 'Na tela de Options, pressionar em sequencia: B, A, R, R, Y', 'Mensagem "Cheat Enabled" e menu secreto liberado', 'Abre o lendario menu de desenvolvedor (em homenagem ao programador Barry Marx) com Level Select e Invencibilidade!'],
    ],
    detonados: [
      ['Detonado das Fases Mais Dificeis: Fase 2 (Macacos) e Batalha contra Scar', 1, 'Pride Lands -> Can\'t Wait to Be King -> Stampede -> Pride Rock (Scar)', 'dificil', '1. Fase 2 (Can\'t Wait to Be King — Enigma dos Macacos): Os macacos ROSAS mudam a direcao para onde jogam voce quando voce ruge (Y) perto deles! Faca o primeiro macaco rosa jogar para cima/direita e alterne os rugidos nos seguintes para chegar ao avestruz.\n2. Fase 2 (Avestruz): Pule nos galhos baixos, agache nos galhos altos e faca salto duplo nos ninhos duplos.\n3. Chefe Final Scar (Pride Rock): Socar Scar nao o derrota — lute ate ele ficar ofegante (piscando/arquejando) perto da beira esquerda da pedra, chegue bem perto e use o golpe de ARREMESSO para joga-lo precipicio abaixo (como no filme)!', 'Na fase da debandada (Stampede), desvie das pedras pulando no ultimo instante e observe os avisos de seta dos gnus antes que eles aparecam.'],
    ],
    tutoriais: [
      ['Tutorial do Arremesso de Simba Adulto (Obrigatorio contra Scar)', 'iniciante', 'Combate de Simba', 'Muitos jogadores travam no chefe final Scar por achar que ele tem vida infinita! Scar so morre quando e arremessado da beirada da Pedra do Rei: bata nele ate ele ficar ofegante, posicione-se de costas para a borda e execute o arremesso de perto.', 'Options: B, A, R, R, Y (Menu Cheat) | Y perto de Scar ofegante (Arremesso)'],
    ],
  },
  {
    slug: 'kirby-super-star',
    titulo: 'Kirby Super Star',
    tipo_jogo: 'plataforma',
    ano: 1996,
    dev: 'HAL Laboratory',
    pub: 'Nintendo',
    jogadores: 2,
    descricao: 'Coletanea "8 jogos em 1" no SNES usando o chip SA-1 (Spring Breeze, Dyna Blade, Gourmet Race, Great Cave Offensive, Revenge of Meta Knight, Milky Way Wishes e The Arena), com golpes estilo jogo de luta para cada poder.',
    poderes: [
      ['Kirby', 'Criar Ajudante (Helper Co-op) e Guarda (Guard)', 'habilidade', 'X (Transformar poder atual em Helper controlado pela IA ou P2!) | L ou R (Bloquear ataques)', 'Com qualquer habilidade copiada', 'Permite jogar cooperativamente a 2 jogadores e bloquear ataques de chefes com L/R!'],
      ['Kirby (Habilidades)', 'Comandos Avancados de Poderes (Suplex, Fighter, Plasma, Sword, Hammer)', 'golpe_especial', 'Cada poder possui multiplos golpes com D-Pad + Y (ex: Plasma: sacudir D-Pad para carregar raio maximo; Fighter: Hadouken; Hammer: ↑ + Y chama gigante)', 'Com habilidade equipada', 'Kirby Super Star foi o primeiro jogo da serie a dar listas completas de golpes (pressione Start para ver os comandos do poder atual!).'],
    ],
    macetes: [
      ['Desbloquear The Arena e Sound Test', 'Menu Principal (Selecao de Jogos)', 'Controle 1', 'Concluir Milky Way Wishes (o modo final) libera "The Arena" (19 chefes seguidos) e completar 100% libera o Sound Test completo', 'Novos modos surgem no menu principal', 'The Arena e o desafio definitivo de chefes de Kirby Super Star.'],
    ],
    detonados: [
      ['Detonado: Great Cave Offensive (60 Tesouros) e Milky Way Wishes', 1, '8 Modos (Spring Breeze ate The Arena)', 'medio', '1. The Great Cave Offensive: Explore Sub-Tree, Crystal, Old Tower e Garden buscando todos os 60 tesouros (incluindo referencias a Triforce, Mr. Saturn, Screw Attack e Koopa Shell).\n2. Milky Way Wishes: Neste modo voce NAO copia poderes engolindo inimigos — colete os pedestais permanentes "Deluxe Copy Essence" em cada planeta (pegue Plasma, Wing e Hammer cedo!) para trocar de poder quando quiser apertando Start ou Select!\n3. The Arena: Equipe Hammer ou Plasma + um Helper (como Rocky/Stone ou Plasma Wisp) e economize os 5 Maxim Tomatoes entre os 19 chefes.', 'O poder Stone (Pedra) deixa Kirby completamente invencivel enquanto transformado, otimo para chefes dificeis como Marx e Computer Virus.'],
    ],
    tutoriais: [
      ['Tutorial de Guard (L/R), Helpers (X) e Lista de Golpes no Pausa', 'iniciante', 'Mecanicas Kirby Super Star', 'Sempre que copiar uma nova habilidade, aperte Start para conferir na hora todos os comandos exclusivos daquele poder.\nSegurar L ou R ativa o escudo Guard, reduzindo drasticamente ou anulando ataques de chefes que parecem impossiveis de desviar.', 'Y (Sugar/Atacar) | B (Pular/Voar) | X (Criar Helper) | L/R (Guard)'],
    ],
  },
  {
    slug: 'sunset-riders',
    titulo: 'Sunset Riders',
    tipo_jogo: 'tiro',
    ano: 1993,
    dev: 'Konami',
    pub: 'Konami',
    jogadores: 2,
    descricao: 'Classico arcade de faroeste da Konami no SNES com os 4 pistoleiros (Steve, Billy, Bob e Cormano), fases a cavalo e trem, chefes inesqueciveis e codigos de selecao de fases.',
    poderes: [
      ['Steve / Billy (Revolveres) vs Bob / Cormano (Espingardas)', 'Tiro Continuo, Escorregao (Slide) e Troca de Andares', 'habilidade', 'Y (Atirar em 8 direcoes) | B (Pular) | ↓ + B (Slide/Rasteira invencivel curta) | ↑ + B (Subir varandas)', 'A qualquer momento', 'Steve/Billy tem tiro mais rapido; Bob/Cormano usam espingarda com leque mais largo (facilita acertar inimigos!).'],
    ],
    macetes: [
      ['Codigo de Vidas / Continues / Dificuldade Extra', 'Tela de Titulo (com "1 PLAYER / 2 PLAYERS / OPTION" visivel)', 'Controle 1', 'R, L, R, L, R, L, A, R, L, R, L, R, L, Y', 'Som de confirmacao', 'Libera ajustes extras de dificuldade e vidas no menu.'],
      ['Selecao de Fases e Sound Test', 'Tela de Selecao de Personagem', 'Controle 1', 'L, L, L, L, L, R, R, R, R, R', 'Abre selecao de fases / som', 'Permite praticar qualquer um dos 8 chefes do velho oeste diretamente.'],
    ],
    detonados: [
      ['Detonado dos 8 Procurados (Simon Greedwell ate Sir Richard Rose)', 1, 'Fases 1 a 8 (Velho Oeste)', 'medio', '1. Pegue sempre os dois distintivos nas portas/barris: Estrela de Ouro (Tiro Rapido automatico) e Estrela de Prata (Tiro Duplo).\n2. Chefes principais:\n   - Simon Greedwell (Fase 1): Destrua os barris e atire nele enquanto corre.\n   - Hawkeye Hank Hatfield (Fase 2): Esconda-se atras das caixas quando ele sair do saloon.\n   - Dark Horse (Fase 3): Atire constantemente cavalgando e pule sobre os disparos baixos.\n   - El Greco (Fase 5 — Trem): Use o chicote como aviso, pule para cima do vagao e puna com tiro diagonal.\n   - Chief Scalpem (Fase 6): Pule as facas rasteiras e agache nas facas altas.\n   - Sir Richard Rose (Fase 8): Fique atras das estatuas de leao e cuidado: quando ele cair a primeira vez, a placa de metal no peito dele quebra e a luta continua!', 'Cormano e o personagem favorito para jogar sozinho porque o tiro aberto de espingarda + tiro duplo cobre quase toda a tela!'],
    ],
    tutoriais: [
      ['Tutorial de Uso do Slide (↓ + B) e Escolha de Pistoleiro', 'iniciante', 'Dicas Sunset Riders', 'O Slide (↓ + B) e sua melhor ferramenta defensiva: alem de desviar de tiros altos, permite sair rapidamente debaixo de dinamites (que tambem podem ser jogadas de volta apertando Y perto delas antes de explodirem!).', '↓ + B (Slide) | Y perto de dinamite (Jogar de volta) | ↑ + B (Subir telhado)'],
    ],
  },
];
