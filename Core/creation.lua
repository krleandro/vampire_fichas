local Creation = {}

local function safeNum(val, default)
    local n = tonumber(val)
    if n == nil or n ~= n or n == math.huge or n == -math.huge then
        return default
    end
    return n
end

local function safeInt(val, default)
    return math.floor(safeNum(val, default or 0))
end

local function safeNonNegInt(val, default)
    return math.max(0, safeInt(val, default or 0))
end

Creation.FREEBIE_COSTS = {
    attributes = 5,
    abilities = 2,
    disciplines = 7,
    backgrounds = 1,
    virtues = 2,
    morality = 1,
    willpower = 1,
    merits = 1, -- multiplicado pelos pontos da qualidade
}

local FREEBIE_KEYS_ORDER = {
    "attributes", "abilities", "disciplines", "backgrounds",
    "virtues", "morality", "willpower", "merits",
}

Creation.PROFILES = {
    vampire_neonate = {
        attr = { 7, 5, 3 }, abilities = { 13, 9, 5 }, disciplines = 3, backgrounds = 5, virtues = 7, freebies = 15, disciplineFreebieCost = 7,
    },
    mortal_standard_643 = {
        attr = { 6, 4, 3 }, abilities = { 11, 7, 4 }, disciplines = 0, backgrounds = 5, virtues = 7, freebies = 21, disciplineFreebieCost = 10,
    },
    mortal_heroic_753 = {
        attr = { 7, 5, 3 }, abilities = { 13, 9, 5 }, disciplines = 0, backgrounds = 5, virtues = 7, freebies = 15, disciplineFreebieCost = 10,
    },
    ghoul_standard_643 = {
        attr = { 6, 4, 3 }, abilities = { 11, 7, 4 }, disciplines = 1, backgrounds = 5, virtues = 7, freebies = 21, disciplineFreebieCost = 10,
    },
    ghoul_heroic_753 = {
        attr = { 7, 5, 3 }, abilities = { 13, 9, 5 }, disciplines = 1, backgrounds = 5, virtues = 7, freebies = 15, disciplineFreebieCost = 10,
    },
}

local function sortedDesc(list)
    local copy = {}
    if type(list) == "table" then
        for i, v in ipairs(list) do
            copy[i] = safeInt(v, 0)
        end
    end
    table.sort(copy, function(a, b) return a > b end)
    return copy
end

local function matchesTargets(given, targets, errors, label)
    local s = sortedDesc(given)
    for i = 1, #targets do
        local val = s[i] or 0
        if val > targets[i] then
            table.insert(errors, string.format("%s excede o limite do grupo %d (%d > %d).", label, i, val, targets[i]))
        elseif val < targets[i] then
            table.insert(errors, string.format("%s possui pontos não distribuídos no grupo %d (%d < %d).", label, i, val, targets[i]))
        end
    end
    for i = #targets + 1, #s do
        if (s[i] or 0) ~= 0 then
            table.insert(errors, string.format("%s possui grupo excedente inválido na posição %d.", label, i))
        end
    end
end

function Creation.validate(state)
    state = type(state) == "table" and state or {}
    local prof = Creation.PROFILES[state.profile or "vampire_neonate"] or Creation.PROFILES.vampire_neonate
    local errors = {}

    matchesTargets(state.attrGroups or { 0, 0, 0 }, prof.attr, errors, "Atributos")
    matchesTargets(state.abilityGroups or { 0, 0, 0 }, prof.abilities, errors, "Habilidades")

    if safeNum(state.maxBaseAbility, 0) > 3 then
        table.insert(errors, "Nenhuma Habilidade pode ultrapassar 3 pontos antes dos Pontos de Bônus (V20, p. 80).")
    end

    if state.cla_id == "nosferatu" and safeNum(state.attr_aparencia, 0) ~= 0 then
        table.insert(errors, "Nosferatu possui Aparência obrigatoriamente igual a 0.")
    end

    if safeInt(state.baseDisciplines, 0) ~= prof.disciplines then
        table.insert(errors, string.format("Disciplinas iniciais devem somar %d pontos.", prof.disciplines))
    end
    local targetBg = (state.targetBackgrounds ~= nil) and safeNonNegInt(state.targetBackgrounds, prof.backgrounds) or prof.backgrounds
    if safeInt(state.baseBackgrounds, 0) ~= targetBg then
        table.insert(errors, string.format("Antecedentes iniciais devem somar %d pontos.", targetBg))
    end
    if safeInt(state.baseVirtues, 0) ~= prof.virtues then
        table.insert(errors, string.format("Virtudes iniciais devem somar %d pontos.", prof.virtues))
    end

    if state.generationDots ~= nil then
        local maxGenDots = (state.maxGenerationDots ~= nil) and safeNonNegInt(state.maxGenerationDots, 5) or 5
        local gDots = safeNonNegInt(state.generationDots, 0)
        if gDots > maxGenDots then
            table.insert(errors, string.format("Antecedente Geração (%d) excede o teto inicial permitido (%d; V20, p. 114).", gDots, maxGenDots))
        end
    end

    if state.outOfClanBaseDisciplines ~= nil and safeNonNegInt(state.outOfClanBaseDisciplines, 0) > 0 then
        table.insert(errors, "Os pontos iniciais de Disciplina na criação devem pertencer às Disciplinas do Clã (V20, p. 80).")
    end

    if type(state.missingSpecialties) == "table" and #state.missingSpecialties > 0 then
        table.insert(errors, string.format("Características com 4+ pontos exigem Especialidade preenchida (V20, p. 96): %s.", table.concat(state.missingSpecialties, ", ")))
    end

    if state.pathVirtueError ~= nil and type(state.pathVirtueError) == "string" and state.pathVirtueError ~= "" then
        table.insert(errors, state.pathVirtueError)
    end

    local flawBonus = math.min(7, safeNonNegInt(state.flawsBonus, 0))
    local available = prof.freebies + flawBonus
    local fp = type(state.freebiePurchases) == "table" and state.freebiePurchases or {}
    local spent = 0
    for _, k in ipairs(FREEBIE_KEYS_ORDER) do
        local cost = (k == "disciplines" and prof.disciplineFreebieCost) or Creation.FREEBIE_COSTS[k]
        local rawQty = safeNum(fp[k], 0)
        if rawQty < 0 then
            table.insert(errors, string.format("Compra negativa inválida de Pontos de Bônus em '%s'.", k))
            rawQty = 0
        end
        local qty = math.floor(rawQty)
        spent = spent + (qty * cost)
    end

    if state.moralityVal ~= nil and state.expectedBaseMorality ~= nil then
        local expMoral = math.min(10, safeNonNegInt(state.expectedBaseMorality, 0) + safeNonNegInt(fp.morality, 0))
        local actualMoral = safeNonNegInt(state.moralityVal, 0)
        if actualMoral ~= expMoral then
            table.insert(errors, string.format("Moralidade inicial (%d) deve ser igual à soma das duas primeiras Virtudes + Bônus (%d; V20, p. 80).", actualMoral, expMoral))
        end
    end

    if state.willpowerPerm ~= nil and state.expectedBaseWillpower ~= nil then
        local expWP = math.min(10, safeNonNegInt(state.expectedBaseWillpower, 0) + safeNonNegInt(fp.willpower, 0))
        local actualWP = safeNonNegInt(state.willpowerPerm, 0)
        if actualWP ~= expWP then
            table.insert(errors, string.format("Força de Vontade permanente inicial (%d) deve ser igual a Coragem + Bônus (%d; V20, p. 80).", actualWP, expWP))
        end
    end

    if spent > available then
        table.insert(errors, string.format("Pontos de Bônus excedidos (%d gastos de %d disponíveis).", spent, available))
    end

    return {
        valid = (#errors == 0),
        freebiesAvailable = available,
        freebiesSpent = spent,
        freebiesRemaining = available - spent,
        errors = errors,
    }
end

function Creation.applyMortalSupernaturalMode(state, mode)
    local nextSt = {}
    if type(state) == "table" then
        for k, v in pairs(state) do
            nextSt[k] = v
        end
    end

    if mode == "carnical" then
        nextSt.mortal_sobrenatural_modo = "carnical"
        nextSt.isGhoul = true
        nextSt.hasNumina = false
        nextSt.sangue_max = 2
        nextSt.sangue_por_turno = 1
        nextSt.ghoulPotence = 1
    elseif mode == "numina" then
        nextSt.mortal_sobrenatural_modo = "numina"
        nextSt.isGhoul = false
        nextSt.hasNumina = true
        nextSt.sangue_max = 0
        nextSt.sangue_por_turno = 0
        nextSt.ghoulPotence = 0
    else
        nextSt.mortal_sobrenatural_modo = "humano"
        nextSt.isGhoul = false
        nextSt.hasNumina = false
        nextSt.sangue_max = 0
        nextSt.sangue_por_turno = 0
        nextSt.ghoulPotence = 0
    end

    return nextSt
end

return Creation
