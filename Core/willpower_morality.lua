local MoralityVirtues = require("Data.morality_virtues")
local Archetypes = require("Data.archetypes_catalog")

local WM = {}

local function isTrue(v)
    return v == true or v == "true" or v == 1 or v == "1"
end

local function copyState(s)
    local o = {}
    for k, v in pairs(s or {}) do o[k] = v end
    return o
end

local function safeNum(val, default)
    local n = tonumber(val)
    if n == nil or n ~= n then return default end
    return n
end

function WM.spendWillpower(state, amount, opts)
    state = state or {}
    opts = opts or {}
    local cost = math.max(1, math.floor(safeNum(amount, 1)))
    local cur = math.floor(safeNum(state.fdv_temp, 0))
    local override = state.storytellerOverride or opts.storytellerOverride
    if cur < cost and not override then
        return { ok = false, newState = copyState(state), error = "Força de Vontade temporária insuficiente." }
    end
    local nextSt = copyState(state)
    nextSt.fdv_temp = math.max(0, cur - cost)
    return { ok = true, newState = nextSt, error = nil }
end

function WM.awakenNightly(state)
    state = state or {}
    local nextSt = copyState(state)
    if not state.isVampire then
        return { ok = true, newState = nextSt, hungerFrenzyRisk = false, warning = nil }
    end
    local cur = math.floor(safeNum(state.currentBlood, 0))
    if cur <= 0 then
        return {
            ok = false,
            newState = nextSt,
            hungerFrenzyRisk = true,
            warning = "Sem sangue ao despertar: personagem entra em Torpor por inanição!",
        }
    end
    nextSt.currentBlood = cur - 1
    nextSt.spentThisTurn = 0
    local selfControl = math.floor(safeNum(state.virtude2_val, 1))
    local threshold = math.max(2, 7 - selfControl)
    local hungry = nextSt.currentBlood <= threshold
    return {
        ok = true,
        newState = nextSt,
        hungerFrenzyRisk = hungry,
        warning = hungry and string.format("Fome intensa (%d pts restantes): risco de Frenesi diante de sangue!", nextSt.currentBlood) or nil,
    }
end

function WM.prepareFrenzyCheck(state, stimulusDiff)
    state = state or {}
    local baseDiff = math.floor(safeNum(stimulusDiff, 6))
    local v2 = math.max(0, math.floor(safeNum(state.virtude2_val, 1)))
    local notes = { "Acumule 5 sucessos em testes estendidos para conter a Besta totalmente." }
    local canAvoidWP = true

    if state.virtude2_tipo == "instinto" then
        table.insert(notes, "Instinto: controla e cavalga o Frenesi em vez de resistir passivamente (V20, p. 313).")
    end

    if state.cla_id == "brujah" then
        baseDiff = math.min(10, baseDiff + 2)
        canAvoidWP = false
        table.insert(notes, "Fraqueza Brujah: +2 na dificuldade (máx. 10) e proibido gastar FdV para evitar o Frenesi (V20, p. 49).")
    end

    return {
        pool = v2,
        difficulty = math.max(2, math.min(10, baseDiff)),
        canAvoidWithWillpower = canAvoidWP,
        notes = notes,
    }
end

function WM.prepareRotschreckCheck(state, stimulusDiff)
    state = state or {}
    local baseDiff = math.floor(safeNum(stimulusDiff, 6))
    local courage = math.max(0, math.floor(safeNum(state.virtude3_val, 1)))
    return {
        pool = courage,
        difficulty = math.max(2, math.min(10, baseDiff)),
    }
end

function WM.prepareDegenerationCheck(state)
    state = state or {}
    local v1 = math.max(0, math.floor(safeNum(state.virtude1_val, 1)))
    local vName = (state.virtude1_tipo == "conviccao") and "Convicção" or "Consciência"
    local curMor = math.max(1, math.min(10, math.floor(safeNum(state.moralidade_val, 7))))
    local sinLvl = math.max(1, math.min(10, math.floor(safeNum(state.pecado_nivel_consulta, curMor))))
    local sinText = MoralityVirtues.getSinForLevel(state.moralidade_tipo or "humanidade", sinLvl)
    return {
        pool = v1,
        difficulty = 8,
        virtueUsed = vName,
        sinLevel = sinLvl,
        sinText = sinText,
    }
end

function WM.applyDaytimeCap(pool, state)
    local p = math.floor(safeNum(pool, 0))
    state = state or {}
    if not isTrue(state.isVampire) or not isTrue(state.cena_diurna) then
        return { cappedPool = p, wasCapped = false, note = nil }
    end
    if isTrue(state.lightSleeper) or isTrue(state.tem_sono_leve) or isTrue(state.ritual_frescor_tarde) then
        return { cappedPool = p, wasCapped = false, note = nil }
    end
    local morality = math.max(1, math.min(10, math.floor(safeNum(state.moralidade_val, 7))))
    if p > morality then
        return {
            cappedPool = morality,
            wasCapped = true,
            note = string.format("☀️ Cena Diurna: parada limitada de %d para %d dado(s) pela Moralidade (V20, p. 303).", p, morality),
        }
    end
    return { cappedPool = p, wasCapped = false, note = nil }
end

function WM.prepareDaytimeAwakeningCheck(state, crisisDiff)
    state = state or {}
    local morality = math.max(1, math.min(10, math.floor(safeNum(state.moralidade_val, 7))))
    if isTrue(state.lightSleeper) or isTrue(state.tem_sono_leve) or isTrue(state.ritual_frescor_tarde) then
        return {
            instantAwake = true,
            pool = morality,
            difficulty = 0,
            notes = { "Despertar diurno imediato sem teste (Sono Leve / Despertar com o Frescor da Tarde; V20, pp. 233, 480)." },
        }
    end
    local baseDiff = math.floor(safeNum(crisisDiff, 8))
    local notes = {}
    if isTrue(state.deepSleeper) or isTrue(state.tem_sono_pesado) then
        baseDiff = baseDiff + 2
        table.insert(notes, "Defeito Sono Pesado: +2 na dificuldade para despertar durante o dia (V20, p. 480).")
    end
    return {
        instantAwake = false,
        pool = morality,
        difficulty = math.max(3, math.min(10, baseDiff)),
        notes = notes,
    }
end

function WM.describeDaytimeAwakeDuration(successes)
    local s = math.floor(safeNum(successes, 0))
    if s <= 0 then
        return "Continua adormecido (0 turnos; falha crítica impede despertar até o anoitecer — V20, p. 303)."
    end
    if s >= 5 then
        return "Desperto e ativo pela cena inteira (5+ sucessos — V20, p. 303)."
    end
    return string.format("Desperto por %d turno(s) de ação (V20, p. 303).", s)
end

function WM.recoverWillpowerByNature(state)
    state = state or {}
    local cur = math.max(0, math.floor(safeNum(state.fdv_temp, 0)))
    local perm = math.max(1, math.floor(safeNum(state.fdv_perm, 5)))
    if cur >= perm then
        return {
            ok = false,
            newState = copyState(state),
            error = "Força de Vontade temporária já está no limite permanente.",
        }
    end
    local arch = Archetypes.resolve(state.natureza or "")
    local aName = arch and arch.name or ((type(state.natureza) == "string" and state.natureza:match("%S")) and state.natureza or "Natureza")
    local aRegain = arch and arch.regainSummary or "Condição do Arquétipo de Natureza cumprida em cena (V20, p. 267)."
    local nextSt = copyState(state)
    nextSt.fdv_temp = math.min(perm, cur + 1)
    return {
        ok = true,
        newState = nextSt,
        archetypeName = aName,
        regainSummary = aRegain,
        error = nil,
    }
end

WM.getAuraModifier = MoralityVirtues.getAuraModifier

return WM
