local Archetypes = {}

local function a(id, name, regainSummary)
    return {
        id = id,
        name = name,
        regainSummary = regainSummary,
    }
end

Archetypes.ORDER = {
    "architect",
    "autocrat",
    "bon_vivant",
    "bravo",
    "caregiver",
    "celebrant",
    "chameleon",
    "child",
    "competitor",
    "conformist",
    "conniver",
    "creep_show",
    "curmudgeon",
    "dabbler",
    "deviant",
    "director",
    "enigma",
    "eye_of_the_storm",
    "fanatic",
    "gallant",
    "guru",
    "idealist",
    "judge",
    "loner",
    "martyr",
    "masochist",
    "monster",
    "pedagogue",
    "penitent",
    "perfectionist",
    "rebel",
    "rogue",
    "sadist",
    "scientist",
    "sociopath",
    "soldier",
    "survivor",
    "thrill_seeker",
    "traditionalist",
    "trickster",
    "visionary",
}

Archetypes.ITEMS = {
    architect        = a("architect",        "Arquiteto",            "Recupera 1 FdV ao estabelecer ou construir algo de valor e importância duradoura (V20, p. 88)."),
    autocrat         = a("autocrat",         "Autocrata",            "Recupera 1 FdV ao assumir o comando incontestável de um grupo ou empreendimento (V20, p. 88)."),
    bon_vivant       = a("bon_vivant",       "Bon Vivant",           "Recupera 1 FdV ao entregar-se plenamente ao prazer hedonista e expressar sua exultação (V20, p. 88)."),
    bravo            = a("bravo",            "Valentão (Bravo)",     "Recupera 1 FdV ao alcançar seu objetivo por meio de intimidação direta ou força física bruta (V20, p. 88)."),
    caregiver        = a("caregiver",        "Cuidador",             "Recupera 1 FdV ao proteger, consolar ou amparar com sucesso alguém vulnerável (V20, p. 89)."),
    celebrant        = a("celebrant",        "Celebrante",           "Recupera 1 FdV ao entregar-se à sua paixão/causa ou converter outrem à mesma devoção (V20, p. 89)."),
    chameleon        = a("chameleon",        "Camaleão",             "Recupera 1 FdV ao usar mimetismo social para se passar convincentemente por outro papel (V20, p. 89)."),
    child            = a("child",            "Criança",              "Recupera 1 FdV ao convencer outra pessoa a cuidar ou protegê-lo sem custo próprio (V20, p. 89)."),
    competitor       = a("competitor",       "Competidor",           "Recupera 1 FdV ao triunfar em uma disputa acirrada ou superar um desafio árduo (V20, p. 90)."),
    conformist       = a("conformist",       "Conformista",          "Recupera 1 FdV quando o grupo ou líder a quem serve conquista um objetivo graças ao seu apoio (V20, p. 90)."),
    conniver         = a("conniver",         "Esperto (Manipulador)","Recupera 1 FdV ao induzir ou enganar outra pessoa a realizar o trabalho em seu lugar (V20, p. 90)."),
    creep_show       = a("creep_show",       "Aberração (Creep Show)","Recupera 1 FdV ao chocar, enojar ou aterrorizar alguém a ponto de paralisá-lo ou afastá-lo (V20, p. 90)."),
    curmudgeon       = a("curmudgeon",       "Ranzinza",             "Recupera 1 FdV ao apontar a falha fatal na ideia de outrem e provar que estava certo (V20, p. 90)."),
    dabbler          = a("dabbler",          "Diletante",            "Recupera 1 FdV ao descobrir um novo fascínio ou trocar um hábito antigo por novidade promissora (V20, p. 91)."),
    deviant          = a("deviant",          "Desviante",            "Recupera 1 FdV ao transgredir abertamente tabus sociais vigentes sem sofrer represália imediata (V20, p. 91)."),
    director         = a("director",         "Diretor",              "Recupera 1 FdV ao organizar e conduzir um grupo até concluir uma missão complexa (V20, p. 91)."),
    enigma           = a("enigma",           "Enigma",               "Recupera 1 FdV quando um ato seu produz efeito real deixando testemunhas perplexas (V20, p. 91)."),
    eye_of_the_storm = a("eye_of_the_storm", "Olho da Tempestade",   "Recupera 1 FdV quando o caos e a destruição eclodem ao seu redor e você emerge ileso (V20, p. 91)."),
    fanatic          = a("fanatic",          "Fanático",             "Recupera 1 FdV ao cumprir uma ação decisiva que faz avançar diretamente sua causa suprema (V20, p. 92)."),
    gallant          = a("gallant",          "Galante",              "Recupera 1 FdV ao deslumbrar alguém ou conquistar admiração genuína em cena (V20, p. 92)."),
    guru             = a("guru",             "Guru",                 "Recupera 1 FdV quando alguém busca seu conselho espiritual/filosófico e prospera ao segui-lo (V20, p. 92)."),
    idealist         = a("idealist",         "Idealista",            "Recupera 1 FdV quando um ato seu promove seus princípios elevados e valida essa crença (V20, p. 92)."),
    judge            = a("judge",            "Juiz",                 "Recupera 1 FdV ao solucionar uma controvérsia difícil com imparcialidade e provas sólidas (V20, p. 93)."),
    loner            = a("loner",            "Solitário",            "Recupera 1 FdV ao realizar sozinho uma façanha relevante sem aceitar ajuda de ninguém (V20, p. 93)."),
    martyr           = a("martyr",           "Mártir",               "Recupera 1 FdV ao sofrer dano ou privação real e voluntária pelo bem de outrem ou de um ideal (V20, p. 93)."),
    masochist        = a("masochist",        "Masoquista",           "Recupera 1 FdV ao testar seus limites suportando dor inédita e emergir vitorioso (V20, p. 93)."),
    monster          = a("monster",          "Monstro",              "Recupera 1 FdV ao consumar uma atrocidade específica ligada à sua escuridão interior (V20, p. 93)."),
    pedagogue        = a("pedagogue",        "Pedagogo",             "Recupera 1 FdV ao testemunhar alguém prosperar aplicando diretamente um ensinamento seu (V20, p. 94)."),
    penitent         = a("penitent",         "Penitente",            "Recupera 1 FdV ao alcançar expiação ou redenção proporcional por uma culpa grave (V20, p. 94)."),
    perfectionist    = a("perfectionist",    "Perfeccionista",       "Recupera 1 FdV ao concluir um objetivo difícil sem cometer qualquer erro, falha ou concessão (V20, p. 94)."),
    rebel            = a("rebel",            "Rebelde",              "Recupera 1 FdV quando sua rebeldia ou sabotagem abala efetivamente a autoridade estabelecida (V20, p. 94)."),
    rogue            = a("rogue",            "Ladino (Egoísta)",     "Recupera 1 FdV quando sua ambição egoísta lhe rende lucro material ou vantagem sem punição (V20, p. 94)."),
    sadist           = a("sadist",           "Sádico",               "Recupera 1 FdV ao infligir sofrimento deliberado a uma vítima por puro deleite cruel (V20, p. 95)."),
    scientist        = a("scientist",        "Cientista",            "Recupera 1 FdV quando análise lógica e método experimental desvendam um problema crítico (V20, p. 95)."),
    sociopath        = a("sociopath",        "Sociopata",            "Recupera 1 FdV ao eliminar friamente obstáculos humanos ou subverter regras sociais em proveito próprio (V20, p. 95)."),
    soldier          = a("soldier",          "Soldado",              "Recupera 1 FdV ao cumprir com disciplina os objetivos táticos de uma missão apesar das adversidades (V20, p. 95)."),
    survivor         = a("survivor",         "Sobrevivente",         "Recupera 1 FdV ao sobreviver a perigo extremo por pura tenacidade e recurso próprio (V20, p. 95)."),
    thrill_seeker    = a("thrill_seeker",    "Caçador de Emoções",   "Recupera 1 FdV ao encarar voluntariamente risco mortal extremo e superar o perigo (V20, p. 95)."),
    traditionalist   = a("traditionalist",   "Tradicionalista",      "Recupera 1 FdV ao defender costumes consagrados e provar sua eficácia sobre mudanças modernas (V20, p. 95)."),
    trickster        = a("trickster",        "Trapaceiro (Bufão)",   "Recupera 1 FdV ao aliviar a dor alheia ou humilhar arrogantes através de humor e astúcia (V20, p. 95)."),
    visionary        = a("visionary",        "Visionário",           "Recupera 1 FdV ao inspirar outros a abraçar sua visão de futuro e agir por ela (V20, p. 95)."),
}

local function normKey(s)
    if type(s) ~= "string" then return "" end
    local trimmed = s:match("^%s*(.-)%s*$") or ""
    return trimmed:lower()
end

local NAME_LOOKUP = {}
for _, id in ipairs(Archetypes.ORDER) do
    local item = Archetypes.ITEMS[id]
    NAME_LOOKUP[normKey(id)] = item
    NAME_LOOKUP[normKey(item.name)] = item
    local shortName = item.name:match("^(.-)%s*%(")
    if shortName then
        NAME_LOOKUP[normKey(shortName)] = item
    end
end

function Archetypes.resolve(idOrName)
    if type(idOrName) ~= "string" or idOrName == "" then return nil end
    if Archetypes.ITEMS[idOrName] ~= nil then
        return Archetypes.ITEMS[idOrName]
    end
    return NAME_LOOKUP[normKey(idOrName)]
end

return Archetypes
