local MoralityVirtues = {}

MoralityVirtues.PATHS = {
    {
        id = "humanidade",
        name = "Humanidade",
        v1 = "consciencia",
        v2 = "autocontrole",
        sins = {
            [10] = "Pensamentos egoístas.",
            [9]  = "Pequenos atos egoístas.",
            [8]  = "Ferir outra pessoa (acidentalmente ou não).",
            [7]  = "Furto ou roubo.",
            [6]  = "Destruição apaixonada / dano inconsequente à propriedade.",
            [5]  = "Destruição intencional e fria de propriedade (incêndio, vandalismo).",
            [4]  = "Crime passional / homicídio culposo sem intenção prévia.",
            [3]  = "Assassinato planejado ou violação deliberada.",
            [2]  = "Violação casual / matar por impulso ou capricho.",
            [1]  = "Atos mais hediondos, cruéis e dementes concebíveis.",
        },
    },
    {
        id = "metamorfose",
        name = "Trilha da Metamorfose",
        v1 = "conviccao",
        v2 = "instinto",
        sins = {
            [10] = "Adiar alimentação quando faminto.",
            [9]  = "Entregar-se ao prazer carnal ou hedonismo mundano.",
            [8]  = "Solicitar conhecimento ou segredos de outrem em vez de descobri-los só.",
            [7]  = "Compartilhar seus conhecimentos de evolução com outro ser.",
            [6]  = "Recusar-se a matar quando isso trouxer estudo útil da morte/transcendência.",
            [5]  = "Deixar de cavalgar o Frenesi quando ele surgir.",
            [4]  = "Considerar as necessidades de outros seres acima de sua metamorfose.",
            [3]  = "Falhar em realizar um experimento por medo ou hesitação.",
            [2]  = "Alterar o corpo de outro sem propósito evolutivo superior.",
            [1]  = "Demonstrar compaixão ou piedade humana.",
        },
    },
    {
        id = "noite",
        name = "Trilha da Noite",
        v1 = "conviccao",
        v2 = "instinto",
        sins = {
            [10] = "Matar um mortal apenas para se alimentar.",
            [9]  = "Agir no interesse de outro vampiro sem servir à danação.",
            [8]  = "Pedir ajuda a outra pessoa em vez de testar os próprios limites sombrios.",
            [7]  = "Causar morte acidental sem extrair terror ou lição.",
            [6]  = "Ceder aos desejos de outro Cainita.",
            [5]  = "Matar um mortal sem arrependimento provocado ou propósito aterrorizante.",
            [4]  = "Aceitar a supremacia de qualquer líder ou senhor.",
            [3]  = "Assassinato intencional e banal sem semear pavor.",
            [2]  = "Ajudar espontaneamente outro ser sem corrompê-lo.",
            [1]  = "Arrepender-se da maldição vampírica ou buscar redenção.",
        },
    },
    {
        id = "ossos",
        name = "Trilha dos Ossos",
        v1 = "conviccao",
        v2 = "autocontrole",
        sins = {
            [10] = "Demonstrar medo visível da morte.",
            [9]  = "Falhar em estudar uma morte interessante quando presenciada.",
            [8]  = "Matar por acidente sem observação tanatológica.",
            [7]  = "Sentir pena ou luto emocional pelos vivos.",
            [6]  = "Ceder ao Frenesi ou à paixão descontrolada.",
            [5]  = "Adiar ou impedir uma morte desnecessariamente.",
            [4]  = "Recusar-se a matar quando uma oportunidade valiosa de estudo surgir.",
            [3]  = "Realizar um ato de puro altruísmo pelos vivos.",
            [2]  = "Prevenir ativamente uma morte inevitável.",
            [1]  = "Buscar a imortalidade sentimental ou negar o ciclo da morte.",
        },
    },
    {
        id = "sangue",
        name = "Trilha do Sangue",
        v1 = "conviccao",
        v2 = "autocontrole",
        sins = {
            [10] = "Quebrar a palavra dada a outro membro do Clã Assamita.",
            [9]  = "Matar um mortal quando não há necessidade ou contrato.",
            [8]  = "Falhar em destruir um vampiro degenerado fora do contrato quando seguro.",
            [7]  = "Desrespeitar um ancião ou mestre de Haqim.",
            [6]  = "Falhar em buscar vitae cainita para elevar-se a Haqim.",
            [5]  = "Sucumbir ao Frenesi em combate ou caçada.",
            [4]  = "Poupar a vida de um Cainita corrupto por misericórdia.",
            [3]  = "Recusar auxílio a um irmão de clã em missão sagrada.",
            [2]  = "Aceitar ou formar Laço de Sangue com um não-Assamita.",
            [1]  = "Trair os filhos de Haqim ou renegar suas leis.",
        },
    },
    {
        id = "tifao",
        name = "Trilha de Tifão",
        v1 = "conviccao",
        v2 = "autocontrole",
        sins = {
            [10] = "Buscar gratificação própria em detrimento do culto de Set.",
            [9]  = "Recusar ajuda a outro Seguidor de Set em obra de corrupção.",
            [8]  = "Perder oportunidade de descobrir segredos místicos ou fraquezas ocultas.",
            [7]  = "Destruir um inimigo em vez de corrompê-lo e escravizá-lo pelo vício.",
            [6]  = "Confiar cegamente nas intenções de estranhos.",
            [5]  = "Sucumbir às próprias tentações e vícios que usa contra os outros.",
            [4]  = "Perturbar os planos de outro Setita sem ganho para Set.",
            [3]  = "Falhar em semear discórdia e decadência onde há ordem rígida.",
            [2]  = "Auxiliar aqueles que se opõem ao retorno de Set.",
            [1]  = "Impedir ou sabotar a ressurreição e glória de Set.",
        },
    },
    {
        id = "paradoxo",
        name = "Trilha do Paradoxo",
        v1 = "conviccao",
        v2 = "autocontrole",
        sins = {
            [10] = "Tomar posse permanente de bens mundanos desnecessários.",
            [9]  = "Ficar preso a um único refúgio ou rotina estagnada.",
            [8]  = "Recusar-se a enganar quem tenta explorar os outros.",
            [7]  = "Matar um mortal para alimentar-se (desequilibrando o ciclo cármico).",
            [6]  = "Deixar um vampiro preso a ilusões sem empurrá-lo ao seu svadharma.",
            [5]  = "Tornar-se vinculado por Laço de Sangue a outro Cainita.",
            [4]  = "Apegar-se emocionalmente a coisas transitórias.",
            [3]  = "Destruir outro Cainita fora da necessidade de destruir um Antediluviano.",
            [2]  = "Negar ou fugir do próprio propósito cósmico (svadharma).",
            [1]  = "Auxiliar um Antediluviano ou agente da estagnação absoluta.",
        },
    },
    {
        id = "reis",
        name = "Trilha dos Reis / Honra",
        v1 = "conviccao",
        v2 = "autocontrole",
        sins = {
            [10] = "Esquecer o dever nobre para com seus vassalos ou senhor.",
            [9]  = "Tratar um igual ou superior com descortesia indigna.",
            [8]  = "Colocar caprichos pessoais acima do dever feudal.",
            [7]  = "Tratar mortais como iguais aos senhores Cainitas.",
            [6]  = "Demonstrar covardia ou ceder ao Rötschreck diante de subordinados.",
            [5]  = "Desobedecer uma ordem legítima de seu suserano reconhecido.",
            [4]  = "Ferir ou trair quem está sob sua proteção jurada.",
            [3]  = "Falhar em punir severamente um traidor ou perjuro.",
            [2]  = "Quebrar um juramento solene empenhado.",
            [1]  = "Renegar sua linhagem, coroa ou direito divino de governar.",
        },
    },
    {
        id = "caim",
        name = "Trilha de Caim",
        v1 = "conviccao",
        v2 = "instinto",
        sins = {
            [10] = "Deixar de estudar a história cainita ou própria natureza vampírica num dia.",
            [9]  = "Negligenciar o treino das potencialidades das Disciplinas.",
            [8]  = "Tratar mortais como algo além de presas e instrumentos.",
            [7]  = "Submeter-se servilmente a vampiros apegados à Humanidade.",
            [6]  = "Falhar em cavalgar o Frenesi ou temer a própria Besta.",
            [5]  = "Desperdiçar oportunidade de diablerizar um Cainita indigno da maldição.",
            [4]  = "Recusar conhecimento ou orientação a outro estudante sincero de Caim.",
            [3]  = "Sucumbir ao Rötschreck sem lutar pelo domínio do sangue.",
            [2]  = "Permitir que laços mortais ou piedade limitem sua ascensão cainita.",
            [1]  = "Negar a superioridade dos filhos de Caim ou servir aos Antediluvianos.",
        },
    },
    {
        id = "cataros",
        name = "Trilha dos Cátaros",
        v1 = "conviccao",
        v2 = "instinto",
        sins = {
            [10] = "Negar a si mesmo um prazer carnal ou material disponível.",
            [9]  = "Moderar um excesso quando havia oportunidade de ir além.",
            [8]  = "Demonstrar contrição ou vergonha por atos de vício e paixão.",
            [7]  = "Desencorajar um mortal ou Cainita de ceder às suas paixões.",
            [6]  = "Recusar-se a cavalgar a paixão ou o Frenesi.",
            [5]  = "Agir de modo ascético, altruísta ou puritano.",
            [4]  = "Perdoar uma ofensa sem extrair prazer ou vingança.",
            [3]  = "Permitir que uma alma pura escape ilesa da tentação mundana.",
            [2]  = "Abraçar um mortal durante o Frenesi ou sem propósito corruptor.",
            [1]  = "Promover pureza espiritual no mundo material corrupto.",
        },
    },
    {
        id = "coracao_feral",
        name = "Trilha do Coração Feral",
        v1 = "conviccao",
        v2 = "instinto",
        sins = {
            [10] = "Usar armas ou ferramentas artificiais quando garras e presas bastam.",
            [9]  = "Depender de abrigos luxuosos e confortos urbanos supérfluos.",
            [8]  = "Envolver-se em intrigas políticas palacianas sem ganho de sobrevivência.",
            [7]  = "Matar sem necessidade de caça, defesa territorial ou proteção da matilha.",
            [6]  = "Domesticar-se ou aceitar coleira política de príncipes/arcebispos.",
            [5]  = "Recusar o chamado do instinto predatório em perigo real.",
            [4]  = "Abandonar sua matilha/bando na hora da caçada ou batalha.",
            [3]  = "Torturar uma presa por crueldade humana (predadores matam, não torturam).",
            [2]  = "Reprimir totalmente a Besta negando sua natureza selvagem.",
            [1]  = "Submeter-se ao cativeiro ou trair o equilíbrio natural da predação.",
        },
    },
    {
        id = "acordo_honroso",
        name = "Trilha do Acordo Honroso",
        v1 = "consciencia",
        v2 = "autocontrole",
        sins = {
            [10] = "Mentir desnecessariamente quando a franqueza era possível.",
            [9]  = "Demonstrar desrespeito gratuito a um aliado ou adversário digno.",
            [8]  = "Recusar hospitalidade devida segundo as leis de cavalaria da seita.",
            [7]  = "Associar-se voluntariamente a traidores e covardes sem honra.",
            [6]  = "Fugir de um combate justo abandonando seus companheiros.",
            [5]  = "Deixar uma dívida ou Favor (Boon) legítimo sem retribuição.",
            [4]  = "Desobedecer ordem legítima de superior a quem jurou lealdade.",
            [3]  = "Atacar à traição alguém sob trégua ou salvo-conduto.",
            [2]  = "Proteger um covarde ou perjuro da punição merecida.",
            [1]  = "Quebrar sua palavra empenhada ou trair seu juramento sagrado.",
        },
    },
    {
        id = "lilith",
        name = "Trilha de Lilith",
        v1 = "conviccao",
        v2 = "instinto",
        sins = {
            [10] = "Buscar conforto fácil evitando dor ou provação instrutiva.",
            [9]  = "Temer a dor física ou emocional em vez de aprender com ela.",
            [8]  = "Aceitar passivamente os dogmas patriarcais de Caim.",
            [7]  = "Acumular riqueza mundana sem usá-la para despertar dor/iluminação.",
            [6]  = "Matar uma vítima antes que ela compreenda a lição do sofrimento.",
            [5]  = "Pedir misericórdia ou clemência durante o tormento.",
            [4]  = "Recusar-se a partilhar os ensinamentos dos jardins de Lilith com iniciados.",
            [3]  = "Formar vínculo de submissão amorosa ou Laço de Sangue servil.",
            [2]  = "Desperdiçar uma crise traumática sem extrair iluminação espiritual.",
            [1]  = "Venerar Caim ou negar a soberania primordial da Mãe Sombria.",
        },
    },
    {
        id = "poder_voz_interior",
        name = "Trilha do Poder e a Voz Interior",
        v1 = "conviccao",
        v2 = "instinto",
        sins = {
            [10] = "Aceitar derrota ou revés menor sem planejar retaliação.",
            [9]  = "Tratar subalternos com brandura que enfraqueça sua autoridade.",
            [8]  = "Delegar decisão vital que deveria estar sob seu próprio controle.",
            [7]  = "Respeitar quem não conquistou poder real por mérito próprio.",
            [6]  = "Assumir culpa alheia ou desculpar-se por exercer domínio.",
            [5]  = "Deixar passar oportunidade clara de ampliar seu poder e influência.",
            [4]  = "Permitir que uma afronta direta à sua autoridade fique impune.",
            [3]  = "Ajudar um rival ou igual sem obter vantagem superior sobre ele.",
            [2]  = "Submeter-se voluntariamente à vontade de alguém mais fraco.",
            [1]  = "Abdicar do próprio poder ou aceitar a condição de servo permanente.",
        },
    },
}

MoralityVirtues.FRENZY_STIMULI = {
    { label = "Cheiro de sangue (faminto)", diff = 4 },
    { label = "Visão de sangue (faminto)",  diff = 6 },
    { label = "Humilhação / Provocação",    diff = 4 },
    { label = "Ameaça à vida / Amado ferido", diff = 6 },
    { label = "Gosto de sangue (faminto)",  diff = 8 },
}

MoralityVirtues.ROTSCHRECK_STIMULI = {
    { label = "Acender isqueiro / vela",    diff = 3 },
    { label = "Tocha / Fogueira pequena",   diff = 5 },
    { label = "Fogo próximo / Incêndio",    diff = 7 },
    { label = "Queimadura / Luz solar velada", diff = 8 },
    { label = "Luz solar direta",           diff = 9 },
}

function MoralityVirtues.getPath(pathId)
    if type(pathId) ~= "string" or pathId == "" then return nil end
    for _, p in ipairs(MoralityVirtues.PATHS) do
        if p.id == pathId then
            return p
        end
    end
    return nil
end

function MoralityVirtues.getSinForLevel(pathId, level)
    local p = MoralityVirtues.getPath(pathId) or MoralityVirtues.PATHS[1]
    local lvl = tonumber(level)
    if lvl == nil or lvl ~= lvl then lvl = 7 end
    lvl = math.max(1, math.min(10, math.floor(lvl)))
    return p and p.sins and p.sins[lvl] or ""
end

function MoralityVirtues.getAuraModifier(score)
    local s = tonumber(score)
    if s == nil or s ~= s then s = 7 end
    s = math.floor(s)
    if s >= 10 then return { diffMod = -2, label = "Radiante (-2 dif Social)" } end
    if s >= 8  then return { diffMod = -1, label = "Calorosa (-1 dif Social)" } end
    if s >= 4  then return { diffMod = 0,  label = "Neutra (0 dif Social)" } end
    if s >= 2  then return { diffMod = 1,  label = "Fria / Predatória (+1 dif Social)" } end
    if s == 1  then return { diffMod = 2,  label = "Monstruosa (+2 dif Social)" } end
    return { diffMod = 5, label = "Perdido para a Besta" }
end

return MoralityVirtues
