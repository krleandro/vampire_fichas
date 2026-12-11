local SocialBonds = require("Core.social_bonds")

-- 1. Passo máximo do Laço de Sangue: 2 goles p/ Tremere (V20, p. 69), 3 goles p/ demais clãs e mortais (V20, p. 287)
assert(SocialBonds.getMaxBondStep("tremere") == 2, "Tremere forma laço completo com 2 goles")
assert(SocialBonds.getMaxBondStep("toreador") == 3, "Não-Tremere forma laço completo com 3 goles")
assert(SocialBonds.getMaxBondStep("mortal") == 3, "Mortal/Carniçal forma laço completo com 3 goles")
assert(SocialBonds.getMaxBondStep(nil) == 3)

-- 2. Progressão 1/3 -> 2/3 -> 3/3 e bloqueio de segundo Laço Completo concorrente (V20, p. 287)
local stRuby = {
    nome = "[TESTE_E2E] Elena Toreador",
    cla_id = "toreador",
    fdv_perm = 7,
    laco1_regente = "[TESTE_E2E] Lote Ruby #04",
    laco1_goles = 0,
    laco2_regente = "[TESTE_E2E] Dom Lorenzo",
    laco2_goles = 0,
}

local d1 = SocialBonds.recordDrink(stRuby, 1)
assert(d1.ok == true and d1.step == 1 and d1.fullBond == false)
assert(stRuby.laco1_goles == 0, "recordDrink não deve mutar estado original")
assert(d1.newState.laco1_goles == 1 and d1.newState.laco1_status:find("1/3") ~= nil)

local d2 = SocialBonds.recordDrink(d1.newState, 1)
assert(d2.ok == true and d2.step == 2 and d2.fullBond == false)
assert(d2.newState.laco1_status:find("2/3") ~= nil)

-- Enquanto o Laço #1 ainda é parcial (2/3), ainda pode ingerir 1º gole de outra fonte
local dOtherPartial = SocialBonds.recordDrink(d2.newState, 2)
assert(dOtherPartial.ok == true and dOtherPartial.step == 1 and dOtherPartial.newState.laco2_goles == 1)

-- Ao atingir 3/3 no Laço #1, forma Laço Completo
local d3 = SocialBonds.recordDrink(dOtherPartial.newState, 1)
assert(d3.ok == true and d3.step == 3 and d3.fullBond == true)
assert(d3.newState.laco1_status:find("3/3") ~= nil)

-- Uma vez em Laço Completo (3/3) com Fonte #1, ingerir sangue da Fonte #2 é bloqueado (V20, p. 287)
local dBlockedByFull = SocialBonds.recordDrink(d3.newState, 2)
assert(dBlockedByFull.ok == false and dBlockedByFull.blocked == true)
assert(dBlockedByFull.error:find("Laço") ~= nil and dBlockedByFull.newState.laco2_goles == 1)

-- 3. Tremere atinge Laço Completo no 2º gole e espelha campos legados tremere_laco_goles
local stTrem = {
    nome = "[TESTE_E2E] Viktor Tremere",
    cla_id = "tremere",
    fdv_perm = 6,
    laco1_regente = "[TESTE_E2E] Regente Strauss",
    laco1_goles = 1,
}
local dt2 = SocialBonds.recordDrink(stTrem, 1)
assert(dt2.ok == true and dt2.step == 2 and dt2.fullBond == true)
assert(dt2.newState.laco1_status:find("2/2") ~= nil)
assert(dt2.newState.tremere_laco_goles == 2)

-- 4. Qualidade Invinculável (Unbondable, V20 p. 494) bloqueia qualquer gole sem storytellerOverride
local stUnbond = {
    nome = "[TESTE_E2E] Jack Invinculavel",
    cla_id = "brujah",
    unbondable = true,
    laco1_regente = "[TESTE_E2E] Lote Ruby #09",
    laco1_goles = 0,
}
local dUnb = SocialBonds.recordDrink(stUnbond, 1)
assert(dUnb.ok == false and dUnb.blocked == true and dUnb.newState.laco1_goles == 0)
assert(dUnb.error:find("Invinculável") ~= nil)

local dUnbOverride = SocialBonds.recordDrink(stUnbond, 1, { storytellerOverride = true })
assert(dUnbOverride.ok == true and dUnbOverride.step == 1)

-- 5. Decaimento natural de Laço de Sangue: 12 - FdV Permanente meses sem provar (V20, p. 288)
local dec1 = SocialBonds.decayBond(d3.newState, 1)
assert(dec1.ok == true and dec1.step == 2 and dec1.monthsPerDecay == 5, "12 - FdV 7 = 5 meses p/ decair 1 nível")
assert(dec1.newState.laco1_goles == 2)

-- Após decair de 3/3 para 2/3, um novo gole na Fonte #2 volta a funcionar
local dAfterDecay = SocialBonds.recordDrink(dec1.newState, 2)
assert(dAfterDecay.ok == true and dAfterDecay.step == 2)

-- 6. Registro de Favores / Prestation (Boons: Trivial, Menor, Maior, Sangue, Vida — V20 pp. 300-301)
local stBoons = {
    nome = "[TESTE_E2E] Marcus Ventrue",
    favor1_tipo = "maior",  favor1_direcao = "devo",   favor1_alvo = "[TESTE_E2E] Harpia Maeve",  favor1_status = "aberto",
    favor2_tipo = "menor",  favor2_direcao = "deveme", favor2_alvo = "[TESTE_E2E] Kemal",         favor2_status = "aberto",
    favor3_tipo = "vida",   favor3_direcao = "deveme", favor3_alvo = "[TESTE_E2E] Gloria",        favor3_status = "quitado",
    favor4_tipo = "menor",  favor4_direcao = "devo",   favor4_alvo = "",                          favor4_status = "aberto",
}
local bSum = SocialBonds.summarizeBoons(stBoons)
assert(bSum.owedOpen == 1, "Apenas favor1 tem alvo preenchido e está em aberto como 'devo'")
assert(bSum.receivableOpen == 1, "Apenas favor2 está em aberto como 'deveme' (favor3 já quitado)")
assert(bSum.settledCount == 1)
assert(type(bSum.summaryText) == "string" and bSum.summaryText:find("1") ~= nil)

local settled = SocialBonds.toggleBoonSettled(stBoons, 1)
assert(settled.ok == true and settled.newState.favor1_status == "quitado")
assert(type(settled.announcement) == "string" and settled.announcement:find("Maior") ~= nil)
local reopened = SocialBonds.toggleBoonSettled(settled.newState, 1)
assert(reopened.ok == true and reopened.newState.favor1_status == "aberto")
