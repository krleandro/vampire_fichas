local Blood = require("Core.generation_blood")

local Health = {}

Health.STANDARD_LEVELS = {
    { name = "Escoriado",         penalty = 0,  incapacitated = false },
    { name = "Machucado",         penalty = -1, incapacitated = false },
    { name = "Ferido",            penalty = -1, incapacitated = false },
    { name = "Ferido Gravemente", penalty = -2, incapacitated = false },
    { name = "Espancado",         penalty = -2, incapacitated = false },
    { name = "Aleijado",          penalty = -5, incapacitated = false },
    { name = "Incapacitado",      penalty = 0,  incapacitated = true  },
}

local function copyState(s)
    local o = {}
    for k, v in pairs(s or {}) do o[k] = v end
    return o
end

local function isTrue(v)
    return v == true or v == "true" or v == 1 or v == "1"
end

local TORPOR_DURATION_BY_MORALITY = {
    [10] = "1 dia",
    [9]  = "3 dias",
    [8]  = "1 semana",
    [7]  = "2 semanas",
    [6]  = "1 mês",
    [5]  = "1 ano",
    [4]  = "1 década",
    [3]  = "5 décadas",
    [2]  = "1 século",
    [1]  = "5 séculos",
    [0]  = "Milênio+ (Besta)",
}

function Health.getTorporDuration(moralityScore)
    local m = tonumber(moralityScore)
    if m == nil or m ~= m or m == math.huge or m == -math.huge then
        m = 7
    end
    m = math.max(0, math.min(10, math.floor(m)))
    return TORPOR_DURATION_BY_MORALITY[m] or "2 semanas"
end

local function buildLevels(hugeSize)
    local levels = {}
    if hugeSize then
        table.insert(levels, { name = "Escoriado (Extra)", penalty = 0, incapacitated = false })
    end
    for _, lv in ipairs(Health.STANDARD_LEVELS) do
        table.insert(levels, lv)
    end
    return levels
end

function Health.getStatus(state)
    state = state or {}
    local levels = buildLevels(isTrue(state.hugeSize))
    local totalBoxes = #levels
    local agg = math.max(0, math.floor(tonumber(state.aggravated) or 0))
    local let = math.max(0, math.floor(tonumber(state.lethal) or 0))
    local bas = math.max(0, math.floor(tonumber(state.bashing) or 0))

    local boxes = {}
    for i = 1, totalBoxes do
        if i <= agg then
            boxes[i] = "*"
        elseif i <= (agg + let) then
            boxes[i] = "X"
        elseif i <= (agg + let + bas) then
            boxes[i] = "/"
        else
            boxes[i] = ""
        end
    end

    local filled = math.min(totalBoxes, agg + let + bas)
    local currentLevelName = "Saudável"
    local penalty = 0
    local incapacitated = false

    if filled > 0 then
        local lv = levels[filled]
        currentLevelName = lv.name
        penalty = lv.penalty
        incapacitated = lv.incapacitated
    end

    local finalDeath = isTrue(state.finalDeath) or isTrue(state.morte_final)
    local inTorpor = (not finalDeath) and (isTrue(state.inTorpor) or isTrue(state.em_torpor))
    local torporDuration = Health.getTorporDuration(state.morality ~= nil and state.morality or state.moralidade_val)

    local torporOrDeath = nil
    if finalDeath then
        incapacitated = true
        torporOrDeath = isTrue(state.isVampire) and "Morte Final" or "Morte"
    elseif inTorpor then
        incapacitated = true
        if isTrue(state.isVampire) then
            torporOrDeath = string.format("Torpor (%s — V20, p. 283)", torporDuration)
        else
            torporOrDeath = "Morte"
        end
    end

    return {
        totalBoxes = totalBoxes,
        boxes = boxes,
        currentLevelName = currentLevelName,
        penalty = penalty,
        incapacitated = incapacitated,
        inTorpor = inTorpor,
        finalDeath = finalDeath,
        torporDuration = torporDuration,
        torporOrDeath = torporOrDeath,
    }
end

function Health.applyDamage(state, amount, damageType, opts)
    opts = opts or {}
    local nextSt = copyState(state)
    local dmg = math.max(0, math.floor(tonumber(amount) or 0))
    local dtype = damageType or "bashing"

    local isVampire
    if opts.isVampire ~= nil then
        isVampire = isTrue(opts.isVampire)
    else
        isVampire = isTrue(nextSt.isVampire)
    end

    if isVampire and opts.isFirearm and not opts.headshot and dtype == "lethal" then
        dtype = "bashing"
    end

    if isVampire and dtype == "bashing" and opts.halveBashing then
        dmg = math.floor(dmg / 2)
    end

    local levels = buildLevels(isTrue(nextSt.hugeSize))
    local cap = #levels
    local agg = math.max(0, math.floor(tonumber(nextSt.aggravated) or 0))
    local let = math.max(0, math.floor(tonumber(nextSt.lethal) or 0))
    local bas = math.max(0, math.floor(tonumber(nextSt.bashing) or 0))
    local inTorpor = isTrue(nextSt.inTorpor) or isTrue(nextSt.em_torpor)
    local finalDeath = isTrue(nextSt.finalDeath) or isTrue(nextSt.morte_final)

    for _ = 1, dmg do
        if dtype == "aggravated" then
            if (agg + let + bas) < cap then
                agg = agg + 1
            elseif bas > 0 then
                bas = bas - 1
                agg = agg + 1
            elseif let > 0 then
                -- Já estava Incapacitado com Letal+Agravado (agg+let == cap): converte 1 Letal em Agravado e entra em Torpor (ou morre se mortal)
                let = let - 1
                agg = agg + 1
                if isVampire then
                    inTorpor = true
                else
                    finalDeath = true
                end
            else
                -- Trilha já totalmente preenchida com Agravado (agg == cap): +1 Agravado causa Morte Final / Morte (V20, p. 284)
                finalDeath = true
            end
        elseif dtype == "lethal" then
            if (agg + let + bas) < cap then
                let = let + 1
            elseif bas > 0 then
                bas = bas - 1
                let = let + 1
            else
                -- Trilha já totalmente preenchida com Letal/Agravado (Incapacitado): +1 Letal causa Torpor (Vampiro) ou Morte (Mortal) (V20, pp. 283-284)
                if isVampire then
                    inTorpor = true
                else
                    finalDeath = true
                end
            end
        else -- bashing
            if (agg + let + bas) < cap then
                bas = bas + 1
            elseif bas > 0 then
                bas = bas - 1
                let = let + 1
            end
        end
    end

    if finalDeath then
        inTorpor = false
    end
    nextSt.aggravated = math.min(cap, agg)
    nextSt.lethal = math.min(cap - nextSt.aggravated, let)
    nextSt.bashing = math.min(cap - nextSt.aggravated - nextSt.lethal, bas)
    nextSt.inTorpor = inTorpor
    nextSt.em_torpor = inTorpor
    nextSt.finalDeath = finalDeath
    nextSt.morte_final = finalDeath
    return nextSt
end

function Health.buildSoakPool(state, damageType)
    state = state or {}
    local vigor = math.max(0, (tonumber(state.attr_vigor) or 1) + (tonumber(state.buff_vigor) or 0))
    local fort = math.max(0, tonumber(state.fortitude) or 0)
    local armor = math.max(0, tonumber(state.armor) or 0)
    local diff = tonumber(state.soakDifficulty) or 6
    local isVampOrGhoul = (state.isVampire == true) or (state.isGhoul == true)

    if damageType == "aggravated" then
        if fort <= 0 then
            return { canSoak = false, pool = 0, difficulty = diff, reason = "Dano Agravado exige Fortitude para absorção." }
        end
        return { canSoak = true, pool = fort, difficulty = diff, reason = nil }
    elseif damageType == "lethal" then
        if not isVampOrGhoul and armor <= 0 and fort <= 0 then
            return { canSoak = false, pool = 0, difficulty = diff, reason = "Mortais não absorvem dano Letal sem armadura." }
        end
        local base = isVampOrGhoul and vigor or 0
        return { canSoak = true, pool = base + fort + armor, difficulty = diff, reason = nil }
    end

    return { canSoak = true, pool = vigor + fort + armor, difficulty = diff, reason = nil }
end

function Health.healWithBlood(state, damageType, opts)
    state = state or {}
    opts = opts or {}
    if not state.isVampire and not state.isGhoul then
        return { ok = false, newState = copyState(state), error = "Apenas vampiros e carniçais curam ferimentos com sangue." }
    end

    if damageType == "aggravated" then
        if (tonumber(state.aggravated) or 0) <= 0 then
            return { ok = false, newState = copyState(state), error = "Nenhum nível de dano Agravado para curar." }
        end
        local wp = tonumber(state.fdv_temp) or 0
        if opts.useWillpowerForExtra == true and wp < 1 and not opts.storytellerOverride then
            return {
                ok = false,
                newState = copyState(state),
                error = "Força de Vontade temporária insuficiente para curar nível Agravado adicional.",
            }
        end
        local sp = Blood.spend(state, 5, {
            forDisciplineOrHeal = true,
            bypassTurnLimit = true,
            storytellerOverride = opts.storytellerOverride,
        })
        if not sp.ok then
            return { ok = false, newState = sp.newState, error = sp.error }
        end
        local nextSt = sp.newState
        nextSt.aggravated = math.max(0, (tonumber(nextSt.aggravated) or 0) - 1)
        if opts.useWillpowerForExtra then
            nextSt.fdv_temp = math.max(0, wp - 1)
        end
        return { ok = true, newState = nextSt, error = nil }
    end

    local field = (damageType == "lethal") and "lethal" or "bashing"
    if (tonumber(state[field]) or 0) <= 0 then
        return { ok = false, newState = copyState(state), error = "Nenhum dano desse tipo para curar." }
    end

    local sp = Blood.spend(state, 1, {
        forDisciplineOrHeal = true,
        bypassTurnLimit = opts.bypassTurnLimit,
        storytellerOverride = opts.storytellerOverride,
    })
    if not sp.ok then
        return { ok = false, newState = sp.newState, error = sp.error }
    end
    local nextSt = sp.newState
    nextSt[field] = math.max(0, (tonumber(nextSt[field]) or 0) - 1)
    return { ok = true, newState = nextSt, error = nil }
end

return Health
