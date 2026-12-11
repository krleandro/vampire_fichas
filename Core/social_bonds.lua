local SocialBonds = {}

SocialBonds.MAX_BOND_SLOTS = 3
SocialBonds.MAX_BOON_SLOTS = 4

SocialBonds.BOON_WEIGHTS = {
    trivial = "Trivial",
    menor   = "Menor",
    maior   = "Maior",
    sangue  = "De Sangue",
    vida    = "De Vida",
}

SocialBonds.BOON_DIRECTIONS = {
    devo   = "Devo a",
    deveme = "Deve-me",
}

SocialBonds.BOON_STATUSES = {
    aberto   = "Em Aberto",
    quitado  = "Quitado",
    quebrado = "Quebrado",
}

local function copyState(s)
    local o = {}
    for k, v in pairs(s or {}) do o[k] = v end
    return o
end

local function isTrue(v)
    return v == true or v == "true" or v == 1 or v == "1"
end

local function nonEmpty(s)
    return type(s) == "string" and s:match("%S") ~= nil
end

local function safeNonNegInt(v, default)
    local n = tonumber(v)
    if n == nil or n ~= n or n == math.huge or n == -math.huge then
        return default or 0
    end
    n = math.floor(n)
    return n < 0 and 0 or n
end

function SocialBonds.getMaxBondStep(clanId)
    return (clanId == "tremere") and 2 or 3
end

function SocialBonds.formatBondStatus(steps, maxSteps, isUnbondable)
    local maxS = (maxSteps == 2) and 2 or 3
    if isTrue(isUnbondable) then
        return "Invinculável (Imune — V20, p. 494)"
    end
    local st = math.max(0, math.min(maxS, safeNonNegInt(steps, 0)))
    if st <= 0 then
        return string.format("Sem Laço (0/%d)", maxS)
    end
    if st >= maxS then
        return string.format("LAÇO COMPLETO (%d/%d — Devoção Absoluta)", maxS, maxS)
    end
    if maxS == 2 and st == 1 then
        return "Laço Parcial Tremere (1/2 — Atração)"
    end
    if st == 1 then
        return "1º Gole (1/3 — Emoções / Sonhos)"
    end
    return "2º Gole (2/3 — Influência +1 dif resistir)"
end

function SocialBonds.computeDecayMonths(fdvPerm)
    local wp = math.max(1, math.min(10, safeNonNegInt(fdvPerm, 5)))
    return math.max(1, 12 - wp)
end

function SocialBonds.recordDrink(state, slotIdx, opts)
    state = state or {}
    opts = opts or {}
    local idx = math.max(1, math.min(SocialBonds.MAX_BOND_SLOTS, safeNonNegInt(slotIdx, 1)))
    local override = isTrue(opts.storytellerOverride) or isTrue(state.storytellerOverride)
    local maxStep = SocialBonds.getMaxBondStep(state.cla_id)

    if isTrue(state.unbondable) and not override then
        return {
            ok = false,
            blocked = true,
            step = safeNonNegInt(state["laco" .. idx .. "_goles"], 0),
            fullBond = false,
            newState = copyState(state),
            error = "Qualidade Invinculável ativa: o personagem é imune a Laços de Sangue (V20, p. 494).",
        }
    end

    if not override then
        for j = 1, SocialBonds.MAX_BOND_SLOTS do
            if j ~= idx and safeNonNegInt(state["laco" .. j .. "_goles"], 0) >= maxStep then
                local regName = nonEmpty(state["laco" .. j .. "_regente"]) and state["laco" .. j .. "_regente"] or ("Regente #" .. j)
                return {
                    ok = false,
                    blocked = true,
                    step = safeNonNegInt(state["laco" .. idx .. "_goles"], 0),
                    fullBond = false,
                    newState = copyState(state),
                    error = string.format(
                        "Já possui Laço de Sangue Completo ativo com %s: imune a novos vínculos até romper ou decair o laço atual (V20, p. 287).",
                        regName
                    ),
                }
            end
        end
    end

    local nextSt = copyState(state)
    local cur = safeNonNegInt(nextSt["laco" .. idx .. "_goles"], 0)
    local step = math.min(maxStep, cur + 1)
    nextSt["laco" .. idx .. "_goles"] = step
    nextSt["laco" .. idx .. "_status"] = SocialBonds.formatBondStatus(step, maxStep, false)

    if nextSt.cla_id == "tremere" and idx == 1 then
        nextSt.tremere_laco_goles = step
        if nonEmpty(nextSt.laco1_regente) then
            nextSt.tremere_regente_nome = nextSt.laco1_regente
        end
    end

    return {
        ok = true,
        blocked = false,
        step = step,
        maxStep = maxStep,
        fullBond = (step >= maxStep),
        newState = nextSt,
        error = nil,
    }
end

function SocialBonds.decayBond(state, slotIdx)
    state = state or {}
    local idx = math.max(1, math.min(SocialBonds.MAX_BOND_SLOTS, safeNonNegInt(slotIdx, 1)))
    local maxStep = SocialBonds.getMaxBondStep(state.cla_id)
    local nextSt = copyState(state)
    local cur = safeNonNegInt(nextSt["laco" .. idx .. "_goles"], 0)
    local step = math.max(0, cur - 1)
    nextSt["laco" .. idx .. "_goles"] = step
    nextSt["laco" .. idx .. "_status"] = SocialBonds.formatBondStatus(step, maxStep, nextSt.unbondable)

    if nextSt.cla_id == "tremere" and idx == 1 then
        nextSt.tremere_laco_goles = step
    end

    local months = SocialBonds.computeDecayMonths(nextSt.fdv_perm)
    return {
        ok = true,
        step = step,
        maxStep = maxStep,
        monthsPerDecay = months,
        newState = nextSt,
    }
end

function SocialBonds.summarizeBoons(state)
    state = state or {}
    local owedOpen = 0
    local receivableOpen = 0
    local settledCount = 0

    for i = 1, SocialBonds.MAX_BOON_SLOTS do
        local target = state["favor" .. i .. "_alvo"]
        if nonEmpty(target) then
            local dir = state["favor" .. i .. "_direcao"] or "devo"
            local st = state["favor" .. i .. "_status"] or "aberto"
            if st == "quitado" then
                settledCount = settledCount + 1
            elseif st == "aberto" then
                if dir == "deveme" then
                    receivableOpen = receivableOpen + 1
                else
                    owedOpen = owedOpen + 1
                end
            end
        end
    end

    return {
        owedOpen = owedOpen,
        receivableOpen = receivableOpen,
        settledCount = settledCount,
        summaryText = string.format(
            "Prestação (Elísio): %d favor(es) a pagar | %d a receber | %d quitado(s)",
            owedOpen, receivableOpen, settledCount
        ),
    }
end

function SocialBonds.toggleBoonSettled(state, slotIdx)
    state = state or {}
    local idx = math.max(1, math.min(SocialBonds.MAX_BOON_SLOTS, safeNonNegInt(slotIdx, 1)))
    local nextSt = copyState(state)
    local curStatus = nextSt["favor" .. idx .. "_status"] or "aberto"
    local nextStatus = (curStatus == "quitado") and "aberto" or "quitado"
    nextSt["favor" .. idx .. "_status"] = nextStatus

    local wKey = nextSt["favor" .. idx .. "_tipo"] or "menor"
    local wLabel = SocialBonds.BOON_WEIGHTS[wKey] or "Menor"
    local dirKey = nextSt["favor" .. idx .. "_direcao"] or "devo"
    local dirLabel = SocialBonds.BOON_DIRECTIONS[dirKey] or "Devo a"
    local target = nonEmpty(nextSt["favor" .. idx .. "_alvo"]) and nextSt["favor" .. idx .. "_alvo"] or ("Contraparte #" .. idx)
    local actor = nonEmpty(nextSt.nome) and nextSt.nome or "Personagem"

    local announcement = string.format(
        "⚖️ [%s] Registro da Harpia — Favor %s (%s %s): status alterado para %s.",
        actor,
        wLabel,
        dirLabel,
        target,
        (nextStatus == "quitado") and "QUITADO" or "EM ABERTO"
    )

    return {
        ok = true,
        status = nextStatus,
        announcement = announcement,
        newState = nextSt,
    }
end

return SocialBonds
