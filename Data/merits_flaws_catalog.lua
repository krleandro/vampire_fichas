local MFCatalog = {}

local function mf(id, name, tipo, categoria, pontos, effect, summary)
    return {
        id = id,
        name = name,
        tipo = tipo,
        categoria = categoria,
        pontos = pontos,
        effect = effect,
        summary = summary,
    }
end

MFCatalog.ORDER = {
    -- Físicas (Qualidades)
    "acute_senses",
    "ambidextrous",
    "catlike_balance",
    "early_riser",
    "friendly_face",
    "blush_of_health",
    "enchanting_voice",
    "light_sleeper",
    "daredevil",
    "efficient_digestion",
    "huge_size",
    -- Físicas (Defeitos)
    "bad_sight",
    "hard_of_hearing",
    "short_stature",
    "tic_twitch",
    "deep_sleeper",
    "disfigured",
    "addiction",
    "child_flaw",
    "lame",
    "permanent_wound",
    "slow_healing",
    "gen_14th",
    "gen_15th",
    "mute",
    "deaf",
    "flesh_of_the_corpse",
    "blind",
    -- Mentais (Qualidades)
    "coldly_logical",
    "common_sense",
    "concentration",
    "introspection",
    "language",
    "time_sense",
    "eidetic_memory",
    "iron_will",
    "calm_heart",
    -- Mentais (Defeitos)
    "impatient",
    "nightmares",
    "prey_exclusion",
    "shy",
    "soft_hearted",
    "amnesia",
    "phobia",
    "short_fuse",
    "vengeance",
    "weak_willed",
    -- Sociais (Qualidades)
    "harpy",
    "natural_leader",
    "prestigious_sire",
    "former_ghoul",
    "open_road",
    "elysium_regular",
    -- Sociais (Defeitos)
    "dark_secret",
    "infamous_sire",
    "enemy_flaw",
    "sire_resentment",
    "clan_enmity",
    "hunted",
    "probationary_sect_member",
    -- Sobrenaturais (Qualidades)
    "deceptive_aura",
    "inoffensive_to_animals",
    "medium",
    "magic_resistance",
    "oracular_ability",
    "luck",
    "true_love",
    "additional_disc",
    "unbondable",
    "nine_lives",
    -- Sobrenaturais (Defeitos)
    "cast_no_reflection",
    "cold_breeze",
    "repulsed_by_garlic",
    "touch_of_frost",
    "cursed",
    "eerie_presence",
    "haunted",
    "grip_of_the_damned",
    "dark_fate",
    "light_sensitive",
}

MFCatalog.ITEMS = {
    -- Físicas (Qualidades)
    acute_senses        = mf("acute_senses",        "Sentidos Aguçados",             "qualidade", "fisica",       1, "perception_diff_-2",      "Reduz em -2 a dificuldade de testes de Percepção ligados ao sentido aguçado (V20, p. 479)."),
    ambidextrous        = mf("ambidextrous",        "Ambidestro",                    "qualidade", "fisica",       1, "no_offhand_penalty",      "Elimina a penalidade de dificuldade por usar a mão inábil em ações físicas (V20, p. 480)."),
    catlike_balance     = mf("catlike_balance",     "Equilíbrio Felino",             "qualidade", "fisica",       1, "balance_diff_-2",         "Reduz em -2 a dificuldade de testes de equilíbrio e acrobacias estreitas (V20, p. 480)."),
    early_riser         = mf("early_riser",         "Madrugador (Despertar Cedo)",   "qualidade", "fisica",       1, "early_riser",             "Desperta naturalmente antes do pôr do sol completo sem penalidades noturnas (V20, p. 480)."),
    friendly_face       = mf("friendly_face",       "Rosto Amigável",                "qualidade", "fisica",       1, "strangers_social_-1",     "Reduz em -1 a dificuldade de testes Sociais iniciais com estranhos (V20, p. 480)."),
    blush_of_health     = mf("blush_of_health",     "Rubor de Saúde",                "qualidade", "fisica",       2, "blush_of_health",         "Pele quente e corada permanente que simula aparência mortal viva sem gastar vitae (V20, p. 480)."),
    enchanting_voice    = mf("enchanting_voice",    "Voz Encantadora",               "qualidade", "fisica",       2, "voice_social_-2",         "Reduz em -2 a dificuldade de testes envolvendo canto, sedução vocal, comando ou persuasão (V20, p. 480)."),
    light_sleeper       = mf("light_sleeper",       "Sono Leve",                     "qualidade", "fisica",       2, "ignore_daytime_cap",      "Desperta instantaneamente diante de perigo e ignora o teto de dados pela Humanidade durante o dia (V20, p. 480)."),
    daredevil           = mf("daredevil",           "Temerário (Daredevil)",         "qualidade", "fisica",       3, "daredevil_bonus",         "Soma +3 dados e ignora um '1' em acrobacias e façanhas físicas de alto risco dif 8+ (V20, p. 480)."),
    efficient_digestion = mf("efficient_digestion", "Digestão Eficiente",            "qualidade", "fisica",       3, "efficient_digestion",     "Extrai +1 ponto adicional de sangue a cada 2 pontos ingeridos durante a alimentação (V20, p. 480)."),
    huge_size           = mf("huge_size",           "Tamanho Grande",                "qualidade", "fisica",       4, "extra_bruised_box",       "Corpo imenso; concede 1 nível adicional de Vitalidade Escoriado sem penalidade (V20, p. 480)."),

    -- Físicas (Defeitos)
    bad_sight           = mf("bad_sight",           "Deficiência Visual",            "defeito",   "fisica",       1, "perception_diff_+2",      "Aumenta em +2 a dificuldade de testes de Percepção visual não corrigidos (V20, p. 481)."),
    hard_of_hearing     = mf("hard_of_hearing",     "Duro de Ouvido",                "defeito",   "fisica",       1, "perception_diff_+2",      "Aumenta em +2 a dificuldade de testes de Percepção auditiva (V20, p. 480)."),
    short_stature       = mf("short_stature",       "Baixa Estatura",                "defeito",   "fisica",       1, "short_stature",           "Dificuldade para alcançar objetos altos e metade da velocidade de corrida normal (V20, p. 480)."),
    tic_twitch          = mf("tic_twitch",          "Tique / Espasmo",               "defeito",   "fisica",       1, "tic_twitch",              "Movimento repetitivo involuntário sob tensão; custa 1 FdV para reprimir (V20, p. 480)."),
    deep_sleeper        = mf("deep_sleeper",        "Sono Pesado",                   "defeito",   "fisica",       1, "daytime_awaken_diff_+2",  "Aumenta em +2 a dificuldade de qualquer teste para despertar durante o dia (V20, p. 480)."),
    disfigured          = mf("disfigured",          "Desfigurado",                   "defeito",   "fisica",       2, "disfigured",              "Cicatriz ou deformidade grotesca reduz Aparência máxima a 2 e dificulta trato social (V20, p. 481)."),
    addiction           = mf("addiction",           "Vício em Substância",           "defeito",   "fisica",       3, "addiction",               "Exige consumir sangue contaminado pela droga/álcool viciante (ex.: Ruby, ópio, álcool) (V20, p. 482)."),
    child_flaw          = mf("child_flaw",          "Criança",                       "defeito",   "fisica",       3, "child_flaw",              "Abraçado na infância: Força e Vigor máx. 2 e +2 dif para ser levado a sério por adultos (V20, p. 481)."),
    lame                = mf("lame",                "Aleijado / Manco",              "defeito",   "fisica",       3, "lame",                    "Perde 2 dados em testes de corrida/movimentação e não pode correr em velocidade plena (V20, p. 481)."),
    permanent_wound     = mf("permanent_wound",     "Ferimento Permanente",          "defeito",   "fisica",       3, "permanent_wound",         "Desperta todas as noites no nível Ferido (-1 dado), exigindo vitae para curar pela noite (V20, p. 482)."),
    slow_healing        = mf("slow_healing",        "Cura Lenta",                    "defeito",   "fisica",       3, "slow_healing",            "Exige 2 pontos de sangue para curar 1 nível normal e 5 dias/pts para 1 Agravado (V20, p. 482)."),
    gen_14th            = mf("gen_14th",            "Décima Quarta Geração",         "defeito",   "fisica",       2, "force_gen_14",            "Sangue-Fraco de 14ª Geração: apenas 8 de 10 pontos de sangue usáveis e Disciplinas máx. 4 (V20, p. 481)."),
    gen_15th            = mf("gen_15th",            "Décima Quinta Geração",         "defeito",   "fisica",       4, "force_gen_15",            "Sangue-Fraco de 15ª Geração: 6 pontos usáveis, custo dobrado de sangue e Disciplinas máx. 3 (V20, p. 481)."),
    mute                = mf("mute",                "Mudo",                          "defeito",   "fisica",       4, "mute",                    "Aparelho fonador inoperante; comunicação apenas por escrita ou sinais (V20, p. 482)."),
    deaf                = mf("deaf",                "Surdo",                         "defeito",   "fisica",       4, "deaf",                    "Falha automática em testes auditivos e +3 na dificuldade de Prontidão contra emboscadas (V20, p. 482)."),
    flesh_of_the_corpse = mf("flesh_of_the_corpse", "Carne Cadavérica",              "defeito",   "fisica",       5, "flesh_of_the_corpse",     "Tecido não regenera aparência: todo corte permanece visível mesmo após curar os níveis (V20, p. 483)."),
    blind               = mf("blind",               "Cego",                          "defeito",   "fisica",       6, "perception_diff_+2",      "Falha automática em ações puramente visuais e +2 dif em coordenação/combate (V20, p. 483)."),

    -- Mentais (Qualidades)
    coldly_logical      = mf("coldly_logical",      "Friamente Lógico",              "qualidade", "mental",       1, "logic_resist_-1",         "Separa emoção de razão; -1 dif para resistir a manipulação puramente emocional (V20, p. 483)."),
    common_sense        = mf("common_sense",        "Bom Senso",                     "qualidade", "mental",       1, "common_sense",            "O Narrador alerta preventivamente quando uma ação está prestes a ser desastrosa (V20, p. 484)."),
    concentration       = mf("concentration",       "Concentração",                  "qualidade", "mental",       1, "concentration",           "Ignora penalidades de dificuldade por distrações externas, barulho ou estresse ambiental (V20, p. 484)."),
    introspection       = mf("introspection",       "Introspecção",                  "qualidade", "mental",       1, "introspection",           "Compreensão profunda dos próprios motivos subconscientes e gatilhos da Besta (V20, p. 484)."),
    language            = mf("language",            "Idioma Adicional",              "qualidade", "mental",       1, "extra_language",          "Domínio fluente falado e escrito de um idioma adicional além do nativo (V20, p. 484)."),
    time_sense          = mf("time_sense",          "Senso de Tempo",                "qualidade", "mental",       1, "time_sense",              "Calcula passagem exata das horas e proximidade da aurora sem relógio (V20, p. 484)."),
    eidetic_memory      = mf("eidetic_memory",      "Memória Eidética",              "qualidade", "mental",       2, "eidetic_memory",          "Recorda detalhes visuais/auditivos perfeitamente (teste Inteligência+Prontidão sob estresse; V20, p. 484)."),
    iron_will           = mf("iron_will",           "Vontade de Ferro",              "qualidade", "mental",       3, "resist_dominate_+3",      "Gasta 1 FdV para sacudir Dominação ou soma +3 dados contra controle mental (V20, p. 485)."),
    calm_heart          = mf("calm_heart",          "Coração Calmo",                 "qualidade", "mental",       3, "frenzy_bonus_+2",         "Recebe +2 dados em todos os testes de Autocontrole para resistir ao Frenesi (V20, p. 485)."),

    -- Mentais (Defeitos)
    impatient           = mf("impatient",           "Impaciente",                    "defeito",   "mental",       1, "impatient",               "Testa Autocontrole para aguardar passivamente em emboscadas ou negociações longas (V20, p. 485)."),
    nightmares          = mf("nightmares",          "Pesadelos",                     "defeito",   "mental",       1, "nightmares",              "Testa FdV dif 7 ao despertar; falha crítica impõe -1 dado em todas as ações da noite (V20, p. 486)."),
    prey_exclusion      = mf("prey_exclusion",      "Exclusão de Presa",             "defeito",   "mental",       1, "prey_exclusion",          "Recusa-se a caçar determinada classe de mortais; testa Frenesi/Degeneração se o fizer (V20, p. 486)."),
    shy                 = mf("shy",                 "Tímido",                        "defeito",   "mental",       1, "shy",                     "+2 dif em interações sociais com desconhecidos e +1 dif quando centro das atenções (V20, p. 486)."),
    soft_hearted        = mf("soft_hearted",        "Coração Mole",                  "defeito",   "mental",       1, "soft_hearted",            "Não suporta presenciar sofrimento; exige gastar 1 FdV para permanecer na cena de tortura/dor (V20, p. 486)."),
    amnesia             = mf("amnesia",             "Amnésia",                       "defeito",   "mental",       2, "amnesia",                 "Não recorda nada de seu passado mortal, mas velhos inimigos e segredos ainda existem (V20, p. 486)."),
    phobia              = mf("phobia",              "Fobia",                         "defeito",   "mental",       2, "phobia",                  "Terror irracional de um objeto/situação; exige teste de Coragem para aproximar-se (V20, p. 487)."),
    short_fuse          = mf("short_fuse",          "Pavio Curto",                   "defeito",   "mental",       2, "short_fuse",              "Soma +2 na dificuldade de todos os testes para resistir ao Frenesi por provocação (V20, p. 487)."),
    vengeance           = mf("vengeance",           "Vingança",                      "defeito",   "mental",       2, "vengeance",               "Conta pendente obsessiva; exige gastar FdV para adiar oportunidade de retaliação (V20, p. 487)."),
    weak_willed         = mf("weak_willed",         "Vontade Fraca",                 "defeito",   "mental",       3, "weak_willed",             "Não resiste automaticamente à Dominação de gerações iguais/maiores e -2 dif contra si (V20, p. 487)."),

    -- Sociais (Qualidades)
    harpy               = mf("harpy",               "Harpia / Língua Ferina",        "qualidade", "social",       1, "harpy_social",            "Reconhecido formador de opinião nas cortes do Elísio (-1 dif em intriga de Status; V20, p. 488)."),
    natural_leader      = mf("natural_leader",      "Líder Natural",                 "qualidade", "social",       1, "leadership_+2",           "Recebe +2 dados em testes de Liderança (exige Carisma 3+; V20, p. 488)."),
    prestigious_sire    = mf("prestigious_sire",    "Senhor Prestigioso",            "qualidade", "social",       1, "prestigious_sire",        "Seu Senhor possui alto renome na seita, rendendo deferência inicial nas cortes (V20, p. 488)."),
    former_ghoul        = mf("former_ghoul",        "Ex-Carniçal",                   "qualidade", "social",       1, "former_ghoul",            "Décadas de serviço pré-Abraço: -1 dif em Conhecimento da Sociedade Cainita e Etiqueta (V20, p. 487)."),
    open_road           = mf("open_road",           "Estrada Aberta",                "qualidade", "social",       2, "open_road",               "Conhece rotas seguras de viagem entre domínios sem depender do transporte urbano comum (V20, p. 489)."),
    elysium_regular     = mf("elysium_regular",     "Frequentador do Elísio",        "qualidade", "social",       1, "elysium_regular",         "Figura assídua e bem-vista nos salões do Elísio local, facilitando audiências (V20, p. 487)."),

    -- Sociais (Defeitos)
    dark_secret         = mf("dark_secret",         "Segredo Sombrio",               "defeito",   "social",       1, "dark_secret",             "Guarda crime grave contra a Máscara ou a Seita cuja revelação custaria Caçada de Sangue (V20, p. 489)."),
    infamous_sire       = mf("infamous_sire",       "Senhor Infame",                 "defeito",   "social",       1, "infamous_sire",           "Seu Senhor é desprezado ou traidor na cidade, manchando sua reputação por associação (V20, p. 490)."),
    enemy_flaw          = mf("enemy_flaw",          "Inimigo",                       "defeito",   "social",       2, "enemy_flaw",              "Possui um adversário mortal ou cainita ativo dedicado a prejudicar seus planos (V20, p. 491)."),
    sire_resentment     = mf("sire_resentment",     "Ressentimento do Senhor",       "defeito",   "social",       1, "sire_resentment",         "Seu Senhor o odeia e trabalha ativamente nos bastidores contra sua ascensão (V20, p. 490)."),
    clan_enmity         = mf("clan_enmity",         "Inimizade de Clã",              "defeito",   "social",       2, "clan_enmity",             "Um clã inteiro guarda rancor específico contra você (+2 dif Social com aquele clã; V20, p. 491)."),
    hunted              = mf("hunted",              "Caçado",                        "defeito",   "social",       4, "hunted",                  "Perseguido incansavelmente por um caçador de bruxas ou inquisidor fanático letal (V20, p. 491)."),
    probationary_sect_member = mf("probationary_sect_member", "Membro em Provação",  "defeito",   "social",       4, "probationary_sect",       "Desertor recente sob constante suspeita dos Arcontes, Xerife e Príncipe local (V20, p. 491)."),

    -- Sobrenaturais (Qualidades)
    deceptive_aura      = mf("deceptive_aura",      "Aura Enganosa",                 "qualidade", "sobrenatural", 1, "deceptive_aura",          "Sua aura aparenta cores brilhantes e vibrantes como a de um mortal comum sob Auspícios 2 (V20, p. 492)."),
    inoffensive_to_animals = mf("inoffensive_to_animals", "Inofensivo aos Animais",  "qualidade", "sobrenatural", 1, "inoffensive_animals",     "Animais naturais não sentem repulsa nem pânico instintivo pela sua presença vampírica (V20, p. 492)."),
    medium              = mf("medium",              "Médium",                        "qualidade", "sobrenatural", 2, "medium",                  "Ouve e sente naturalmente espíritos e aparições próximas através da Mortalha (V20, p. 492)."),
    magic_resistance    = mf("magic_resistance",    "Resistência à Magia",           "qualidade", "sobrenatural", 2, "magic_resistance",        "Aumenta em +2 a dificuldade de Taumaturgia/feitiçaria hostil lançada contra você, mas nunca aprende Taumaturgia (V20, p. 492)."),
    oracular_ability    = mf("oracular_ability",    "Habilidade Oracular",           "qualidade", "sobrenatural", 3, "oracular_ability",        "Interpreta presságios e sinais místicos (Percepção + Ocultismo pelo Narrador; V20, p. 493)."),
    luck                = mf("luck",                "Sorte",                         "qualidade", "sobrenatural", 3, "luck",                    "Permite repetir até 3 rolagens fracassadas por história (1 vez por rolagem; V20, p. 493)."),
    true_love           = mf("true_love",           "Amor Verdadeiro",               "qualidade", "sobrenatural", 4, "true_love",               "Concede 1 sucesso automático em qualquer teste de FdV e esforço movido para proteger a pessoa amada (V20, p. 494)."),
    additional_disc     = mf("additional_disc",     "Disciplina Adicional",          "qualidade", "sobrenatural", 5, "additional_in_clan_disc", "Adota 1 Disciplina extra tratada como Disciplina de Clã para custos de evolução (V20, p. 494)."),
    unbondable          = mf("unbondable",          "Invinculável (Unbondable)",     "qualidade", "sobrenatural", 5, "unbondable",              "Imune ao Laço de Sangue por vitae vampírica comum ou drogas derivadas (ex.: Ruby) (V20, p. 494)."),
    nine_lives          = mf("nine_lives",          "Nove Vidas",                    "qualidade", "sobrenatural", 6, "nine_lives",              "Até 9 vezes na crônica, uma rolagem que causaria Morte Final é repetida pelo atacante (V20, p. 494)."),

    -- Sobrenaturais (Defeitos)
    cast_no_reflection  = mf("cast_no_reflection",  "Sem Reflexo",                   "defeito",   "sobrenatural", 1, "cast_no_reflection",      "Não projeta imagem em espelhos ou superfícies reflexivas mesmo sem ser Lasombra (V20, p. 494)."),
    cold_breeze         = mf("cold_breeze",         "Brisa Gélida",                  "defeito",   "sobrenatural", 1, "cold_breeze",             "Vento sobrenatural frio acompanha seus passos, apagando velas e denunciando presença (V20, p. 494)."),
    repulsed_by_garlic  = mf("repulsed_by_garlic",  "Repelido por Alho",             "defeito",   "sobrenatural", 1, "repulsed_by_garlic",      "Não entra onde houver alho sem teste de FdV baseado na intensidade do odor (V20, p. 494)."),
    touch_of_frost      = mf("touch_of_frost",      "Toque de Geada",                "defeito",   "sobrenatural", 1, "touch_of_frost",          "Plantas murcham ao seu toque e sua pele congela levemente objetos pequenos (V20, p. 494)."),
    cursed              = mf("cursed",              "Amaldiçoado",                   "defeito",   "sobrenatural", 2, "cursed",                  "Carrega uma maldição sobrenatural específica que só pode ser quebrada em trama árdua (V20, p. 494)."),
    eerie_presence      = mf("eerie_presence",      "Presença Sinistra",             "defeito",   "sobrenatural", 2, "eerie_presence",          "Mortais sentem calafrio desconfortável perto de você (+2 dif em testes Sociais amigáveis c/ humanos; V20, p. 495)."),
    haunted             = mf("haunted",             "Assombrado",                    "defeito",   "sobrenatural", 3, "haunted",                 "Perseguido por uma aparição furiosa que sabota suas ações nos piores momentos (V20, p. 495)."),
    grip_of_the_damned  = mf("grip_of_the_damned",  "Aperto dos Condenados",         "defeito",   "sobrenatural", 4, "grip_of_the_damned",      "Seu Beijo não causa êxtase: mortais gritam e lutam em terror ao serem mordidos (V20, p. 495)."),
    dark_fate           = mf("dark_fate",           "Destino Sombrio",               "defeito",   "sobrenatural", 5, "dark_fate",               "Fadado à Morte Final inevitável ou tragédia pior; pressentimentos constantes o assombram (V20, p. 495)."),
    light_sensitive     = mf("light_sensitive",     "Sensível à Luz",                "defeito",   "sobrenatural", 5, "light_sensitive",         "Luz solar causa o dobro de dano Agravado e luz forte/luar pleno subtrai -1 dado (V20, p. 495)."),
}

MFCatalog.NUMINA_ORDER = {
    "true_faith", "hedge_magic", "psychic",
}

MFCatalog.NUMINA = {
    true_faith = {
        id = "true_faith",
        name = "Fé Verdadeira",
        poolAttr = "attr_fdv_ref",
        defaultDiff = 7,
        summary = "Repele vampiros (teste de Fé vs FdV/Autocontrole) e protege contra Dominação (V20, p. 372).",
    },
    hedge_magic = {
        id = "hedge_magic",
        name = "Magia de Cerca",
        poolAttr = "attr_inteligencia",
        defaultDiff = 7,
        summary = "Trilhas lineares de feitiçaria mortal ritualística e encantamentos (V20, p. 375).",
    },
    psychic = {
        id = "psychic",
        name = "Fenômeno Psíquico",
        poolAttr = "attr_percepcao",
        defaultDiff = 7,
        summary = "Aptidão psíquica humana como telepatia, pirocinese ou clarividência (V20, p. 492).",
    },
}

return MFCatalog
