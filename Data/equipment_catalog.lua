local EquipmentCatalog = {}

local function w(id, name, category, attr, hab, dif, dano, tipo, ammoMax, canBurst, notas, summary)
    return {
        id = id,
        name = name,
        category = category,
        attr = attr,
        hab = hab,
        dif = dif,
        dano = dano,
        tipo = tipo,
        ammoMax = ammoMax or 0,
        canBurst = (canBurst == true),
        notas = notas or "",
        summary = summary,
    }
end

EquipmentCatalog.WEAPON_ORDER = {
    -- Corpo a Corpo (V20, p. 280)
    "sap",
    "club",
    "brass_knuckles",
    "knife",
    "sword",
    "great_sword",
    "stake",
    "chainsaw",
    -- Armas à Distância (V20, p. 281)
    "revolver_light",
    "revolver_heavy",
    "pistol_light",
    "pistol_heavy",
    "smg_small",
    "smg_large",
    "rifle",
    "assault_rifle",
    "shotgun",
    "shotgun_semiauto",
    "crossbow",
}

EquipmentCatalog.WEAPONS = {
    sap              = w("sap",              "Porrete / Sap",                    "melee",  "attr_destreza", "hab_armas_brancas", 6, 1, "bashing", 0,  false, "Ocult. B",              "Força + 1 Contundente, ocultável no bolso (V20, p. 280)."),
    club             = w("club",             "Clava / Cassetete",                "melee",  "attr_destreza", "hab_armas_brancas", 6, 2, "bashing", 0,  false, "Ocult. S",              "Força + 2 Contundente, ocultável sob sobretudo (V20, p. 280)."),
    brass_knuckles   = w("brass_knuckles",   "Soco Inglês",                      "melee",  "attr_destreza", "hab_briga",         6, 0, "lethal",  0,  false, "Ocult. B (Briga Letal)","Usa Briga causando Força Letal em vez de Contundente (V20, p. 280)."),
    knife            = w("knife",            "Faca / Adaga",                     "melee",  "attr_destreza", "hab_armas_brancas", 6, 1, "lethal",  0,  false, "Ocult. J",              "Força + 1 Letal, ocultável na jaqueta (V20, p. 280)."),
    sword            = w("sword",            "Espada / Katana",                  "melee",  "attr_destreza", "hab_armas_brancas", 6, 2, "lethal",  0,  false, "Ocult. S",              "Força + 2 Letal (V20, p. 280)."),
    great_sword      = w("great_sword",      "Espada Grande / Machado",          "melee",  "attr_destreza", "hab_armas_brancas", 6, 3, "lethal",  0,  false, "2 Mãos • Ocult. N",     "Força + 3 Letal, exige duas mãos, não ocultável (V20, p. 280)."),
    stake            = w("stake",            "Estaca de Madeira",                "melee",  "attr_destreza", "hab_armas_brancas", 6, 1, "lethal",  0,  false, "Dif 9 Coração • Ocult. S","Força + 1 Letal; dif 9 e >=3 níveis pós-absorção paralisa vampiro (V20, p. 280)."),
    chainsaw         = w("chainsaw",         "Motosserra",                       "melee",  "attr_destreza", "hab_armas_brancas", 7, 5, "lethal",  0,  false, "2 Mãos • Dif 7",        "Força + 5 Letal, dificuldade base 7, ruidosa (V20, p. 280)."),

    revolver_light   = w("revolver_light",   "Revólver Leve (.38)",              "ranged", "attr_destreza", "hab_armas_fogo",    6, 4, "lethal",  6,  false, "Alc 12 • Cad 3 • 6",    "Dano 4, Alcance 12m, Cadência 3, Tambor 6, Ocult. B (V20, p. 281)."),
    revolver_heavy   = w("revolver_heavy",   "Revólver Pesado (.357 / .44)",     "ranged", "attr_destreza", "hab_armas_fogo",    6, 6, "lethal",  6,  false, "Alc 35 • Cad 2 • 6",    "Dano 6, Alcance 35m, Cadência 2, Tambor 6, Ocult. J (V20, p. 281)."),
    pistol_light     = w("pistol_light",     "Pistola Leve (9mm)",               "ranged", "attr_destreza", "hab_armas_fogo",    6, 4, "lethal",  18, false, "Alc 20 • Cad 4 • 17+1", "Dano 4, Alcance 20m, Cadência 4, Pente 17+1, Ocult. B (V20, p. 281)."),
    pistol_heavy     = w("pistol_heavy",     "Pistola Pesada (.45 / .50)",       "ranged", "attr_destreza", "hab_armas_fogo",    6, 5, "lethal",  8,  false, "Alc 30 • Cad 3 • 7+1",  "Dano 5, Alcance 30m, Cadência 3, Pente 7+1, Ocult. J (V20, p. 281)."),
    smg_small        = w("smg_small",        "Submetralhadora Pequena",          "ranged", "attr_destreza", "hab_armas_fogo",    6, 4, "lethal",  31, true,  "Alc 25 • Rajada • 30+1","Dano 4, Alcance 25m, Cadência 3, Pente 30+1, permite Rajada, Ocult. J (V20, p. 281)."),
    smg_large        = w("smg_large",        "Submetralhadora Grande (MP5/Uzi)", "ranged", "attr_destreza", "hab_armas_fogo",    6, 4, "lethal",  31, true,  "Alc 50 • Rajada • 30+1","Dano 4, Alcance 50m, Cadência 3, Pente 30+1, permite Rajada, Ocult. S (V20, p. 281)."),
    rifle            = w("rifle",            "Rifle de Caça / Sniper",           "ranged", "attr_destreza", "hab_armas_fogo",    6, 8, "lethal",  6,  false, "Alc 200 • Cad 1 • 5+1", "Dano 8, Alcance 200m, Cadência 1, Pente 5+1, Ocult. N (V20, p. 281)."),
    assault_rifle    = w("assault_rifle",    "Fuzil de Assalto (M16 / AK-47)",   "ranged", "attr_destreza", "hab_armas_fogo",    6, 7, "lethal",  31, true,  "Alc 150 • Rajada • 30+1","Dano 7, Alcance 150m, Cadência 3, Pente 30+1, permite Rajada, Ocult. N (V20, p. 281)."),
    shotgun          = w("shotgun",          "Espingarda Calibre 12",            "ranged", "attr_destreza", "hab_armas_fogo",    6, 8, "lethal",  6,  false, "Alc 20 • Cad 1 • 5+1",  "Dano 8, Alcance 20m, Cadência 1, Tubo 5+1, Ocult. S (V20, p. 281)."),
    shotgun_semiauto = w("shotgun_semiauto", "Espingarda Semi-Automática",       "ranged", "attr_destreza", "hab_armas_fogo",    6, 8, "lethal",  9,  false, "Alc 20 • Cad 3 • 8+1",  "Dano 8, Alcance 20m, Cadência 3, Tubo 8+1, Ocult. S (V20, p. 281)."),
    crossbow         = w("crossbow",         "Besta (Virote de Madeira)",        "ranged", "attr_destreza", "hab_armas_fogo",    6, 5, "lethal",  1,  false, "Alc 20 • Estaca Dif 9", "Dano 5 Letal contra vampiros; pode estacar coração dif 9, Pente 1 (V20, p. 281)."),
}

EquipmentCatalog.ARMOR_ORDER = {
    "none",
    "class_1",
    "class_2",
    "class_3",
    "class_4",
    "class_5",
}

EquipmentCatalog.ARMORS = {
    none    = { id = "none",    name = "Sem Armadura",                                 soak = 0, penalty = 0, summary = "0 Absorção, 0 Penalidade de Destreza (V20, p. 280)." },
    class_1 = { id = "class_1", name = "Classe 1 — Roupa Reforçada / Couro Pesado",    soak = 1, penalty = 0, summary = "+1 Absorção, 0 Penalidade de Destreza (V20, p. 280)." },
    class_2 = { id = "class_2", name = "Classe 2 — Colete Balístico Leve",             soak = 2, penalty = 1, summary = "+2 Absorção, -1 Penalidade em Destreza (V20, p. 280)." },
    class_3 = { id = "class_3", name = "Classe 3 — Colete Tático Kevlar",              soak = 3, penalty = 1, summary = "+3 Absorção, -1 Penalidade em Destreza (V20, p. 280)." },
    class_4 = { id = "class_4", name = "Classe 4 — Traje Militar Pesado / Flak",       soak = 4, penalty = 2, summary = "+4 Absorção, -2 Penalidade em Destreza (V20, p. 280)." },
    class_5 = { id = "class_5", name = "Classe 5 — Armadura Completa Tropa de Choque", soak = 5, penalty = 3, summary = "+5 Absorção, -3 Penalidade em Destreza (V20, p. 280)." },
}

return EquipmentCatalog
