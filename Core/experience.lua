local Generations = require("Data.generations")

local Experience = {}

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

local function isTrue(v)
    return v == true or v == "true" or v == 1 or v == "1"
end

local function isFalse(v)
    return v == false or v == "false" or v == 0 or v == "0"
end

local VALID_TRAIT_KINDS = {
    attribute = true,
    ability = true,
    discipline = true,
    secondary_path = true,
    virtue = true,
    morality = true,
    willpower = true,
}

local function checkCoreCeiling(state, traitKind, field, targetVal)
    local genNum = state.generation or state.geracao or 13
    local genStats = Generations.get(genNum)

    if traitKind == "attribute" then
        if state.cla_id == "nosferatu" and field == "attr_aparencia" and targetVal > 0 then
            return false, "Nosferatu não pode aumentar Aparência acima de 0 (V20, p. 60)."
        end
        local cap = (state.atributo_max_geracao ~= nil) and safeInt(state.atributo_max_geracao, genStats.traitMax) or genStats.traitMax
        if targetVal > cap then
            return false, string.format("Teto máximo de Atributo atingido para a geração (%d).", cap)
        end
    elseif traitKind == "ability" then
        local cap = math.max(5, (state.atributo_max_geracao ~= nil) and safeInt(state.atributo_max_geracao, genStats.traitMax) or genStats.traitMax)
        if targetVal > cap then
            return false, string.format("Teto máximo de Habilidade atingido (%d).", cap)
        end
    elseif traitKind == "discipline" then
        local isGhoul = isTrue(state.isGhoul) or (state.mortal_sobrenatural_modo == "carnical")
        local isPureMortal = (isFalse(state.isVampire) or isFalse(state.is_vampire)) and (not isGhoul)
        if isPureMortal then
            return false, "Mortal humano sem vitae vampírica não pode adquirir Disciplinas (teto 0)."
        end
        local defaultCap = isGhoul and math.max(1, safeNonNegInt(state.carnical_disc_max, 1)) or genStats.discMax
        local cap = (state.disciplina_max_geracao ~= nil) and safeInt(state.disciplina_max_geracao, defaultCap) or defaultCap
        if cap <= 0 or targetVal > cap then
            return false, string.format("Teto máximo de Disciplina atingido (%d).", math.max(0, cap))
        end
    elseif traitKind == "secondary_path" then
        local cap = math.min(5, (state.disciplina_max_geracao ~= nil) and safeInt(state.disciplina_max_geracao, genStats.discMax) or genStats.discMax)
        if cap <= 0 or targetVal > cap then
            return false, string.format("Teto máximo de Linha Secundária atingido (%d).", math.max(0, cap))
        end
    elseif traitKind == "virtue" then
        if targetVal > 5 then
            return false, "Virtudes possuem teto máximo igual a 5 na V20."
        end
    elseif traitKind == "morality" then
        if targetVal > 10 then
            return false, "Moralidade possui teto máximo igual a 10 na V20."
        end
    elseif traitKind == "willpower" then
        if targetVal > 10 then
            return false, "Força de Vontade permanente possui teto máximo igual a 10 na V20."
        end
    end
    return true, nil
end

function Experience.calculateUpgradeCost(traitKind, currentRating, opts)
    opts = type(opts) == "table" and opts or {}
    local cur = safeNonNegInt(currentRating, 0)

    if traitKind == "attribute" then
        return cur * 4
    elseif traitKind == "ability" then
        return (cur == 0) and 3 or (cur * 2)
    elseif traitKind == "discipline" then
        local cat = opts.costCategory or "fora_cla"
        local isGhoul = isTrue(opts.isGhoul) or (cat == "carnical_cla" or cat == "carnical_fora")
        if cur == 0 then
            return isGhoul and 20 or 10
        end
        if isGhoul then
            if cat == "cla" or cat == "carnical_cla" then return cur * 6 end
            return cur * 7
        end
        if cat == "cla" then return cur * 5 end
        if cat == "caitiff" then return cur * 6 end
        return cur * 7
    elseif traitKind == "secondary_path" then
        return (cur == 0) and 7 or (cur * 4)
    elseif traitKind == "virtue" then
        return cur * 2
    elseif traitKind == "morality" then
        return cur * 2
    elseif traitKind == "willpower" then
        return math.max(1, cur)
    end
    return 0
end

function Experience.submitUpgrade(state, request, opts)
    opts = type(opts) == "table" and opts or {}
    local nextSt = {}
    if type(state) == "table" then
        for k, v in pairs(state) do
            nextSt[k] = v
        end
    end

    if type(request) ~= "table" or not VALID_TRAIT_KINDS[request.traitKind] then
        return {
            ok = false,
            newState = nextSt,
            auditEntry = nil,
            error = "Solicitação de evolução por XP inválida.",
        }
    end

    if nextSt.cla_id == "nosferatu" and request.field == "attr_aparencia" then
        return {
            ok = false,
            newState = nextSt,
            auditEntry = nil,
            error = "Nosferatu não pode aumentar Aparência acima de 0 (V20, p. 60).",
        }
    end

    local cur
    if request.currentRating ~= nil then
        cur = safeNonNegInt(request.currentRating, 0)
    elseif request.field then
        cur = safeNonNegInt(nextSt[request.field], 0)
    else
        cur = 0
    end

    local hasOverride = isTrue(opts.storytellerOverride)
    if not hasOverride then
        local okCeil, ceilErr = checkCoreCeiling(nextSt, request.traitKind, request.field, cur + 1)
        if not okCeil then
            return {
                ok = false,
                newState = nextSt,
                auditEntry = nil,
                error = ceilErr,
            }
        end
    end

    local isGhoul = isTrue(request.isGhoul) or isTrue(nextSt.isGhoul) or (nextSt.mortal_sobrenatural_modo == "carnical")
    local cost = safeNonNegInt(Experience.calculateUpgradeCost(request.traitKind, cur, {
        costCategory = request.costCategory,
        isGhoul = isGhoul,
    }), 0)
    local xpTotal = safeNonNegInt(nextSt.xp_total, 0)
    local xpSpent = safeNonNegInt(nextSt.xp_gasto, 0)
    local avail = xpTotal - xpSpent

    if cost > avail and not hasOverride then
        return {
            ok = false,
            newState = nextSt,
            auditEntry = nil,
            error = string.format("XP insuficiente (custo %d, disponível %d).", cost, avail),
        }
    end

    local exigeAprovacao = (nextSt.xp_exige_aprovacao ~= false and nextSt.xp_exige_aprovacao ~= "false")
    local isMestre = (opts.isMestre == true or opts.isMestre == "true")
    local requiresApproval = exigeAprovacao and (not isMestre)

    local entry = {
        autor_login = request.author or "Jogador",
        tipo_evento = "evolucao_xp",
        descricao = request.label or request.field,
        custo_xp = cost,
        campo_alvo = request.field,
        novo_valor = cur + 1,
        status = requiresApproval and "pendente" or "aprovado",
    }

    if not requiresApproval then
        nextSt.xp_gasto = xpSpent + cost
        if request.field then
            nextSt[request.field] = cur + 1
        end
    end

    return { ok = true, newState = nextSt, auditEntry = entry, error = nil }
end

function Experience.resolvePending(state, auditEntry, approve, masterLogin)
    local nextSt = {}
    if type(state) == "table" then
        for k, v in pairs(state) do
            nextSt[k] = v
        end
    end

    local updated = {}
    if type(auditEntry) == "table" then
        for k, v in pairs(auditEntry) do
            updated[k] = v
        end
    end

    if updated.status ~= "pendente" then
        return {
            ok = false,
            newState = nextSt,
            updatedEntry = updated,
            error = "Solicitação já foi processada.",
        }
    end

    local approved = (approve == true or approve == "true")
    if not approved then
        updated.aprovador_login = masterLogin or "Narrador"
        updated.status = "recusado"
        return { ok = true, newState = nextSt, updatedEntry = updated, error = nil }
    end

    if updated.campo_alvo ~= nil and updated.campo_alvo ~= "" then
        if safeNonNegInt(nextSt[updated.campo_alvo], 0) >= safeNonNegInt(updated.novo_valor, 1) then
            return {
                ok = false,
                newState = nextSt,
                updatedEntry = updated,
                error = "Característica já atingiu ou superou o nível solicitado.",
            }
        end
    end

    local xpTotal = safeNonNegInt(nextSt.xp_total, 0)
    local xpSpent = safeNonNegInt(nextSt.xp_gasto, 0)
    local avail = xpTotal - xpSpent
    local cost = safeNonNegInt(updated.custo_xp, 0)
    if cost > avail then
        return {
            ok = false,
            newState = nextSt,
            updatedEntry = updated,
            error = "Saldo de XP tornou-se insuficiente antes da aprovação.",
        }
    end

    updated.aprovador_login = masterLogin or "Narrador"
    updated.status = "aprovado"
    nextSt.xp_gasto = xpSpent + cost
    if updated.campo_alvo then
        nextSt[updated.campo_alvo] = safeNonNegInt(updated.novo_valor, 1)
    end
    return { ok = true, newState = nextSt, updatedEntry = updated, error = nil }
end

return Experience
