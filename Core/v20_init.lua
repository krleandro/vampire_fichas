V20 = V20 or {
    Traits                 = require("Data.attributes_abilities"),
    Generations            = require("Data.generations"),
    Clans                  = require("Data.clans"),
    ArchetypesCatalog      = require("Data.archetypes_catalog"),
    MoralityCatalog        = require("Data.morality_virtues"),
    DisciplinesCatalog     = require("Data.disciplines_catalog"),
    BackgroundsCatalog     = require("Data.backgrounds_catalog"),
    MeritsFlawsCatalog     = require("Data.merits_flaws_catalog"),
    BloodMagicCatalog      = require("Data.blood_magic_catalog"),
    CombatManeuversCatalog = require("Data.combat_maneuvers_catalog"),
    EquipmentCatalog       = require("Data.equipment_catalog"),

    Dice               = require("Core.dice"),
    Blood              = require("Core.generation_blood"),
    Health             = require("Core.health"),
    WillpowerMorality  = require("Core.willpower_morality"),
    DisciplinesEngine  = require("Core.disciplines_engine"),
    BackgroundsEngine  = require("Core.backgrounds_engine"),
    Creation           = require("Core.creation"),
    Experience         = require("Core.experience"),
    ClanWeaknesses     = require("Core.clan_weaknesses"),
    BloodMagicEngine   = require("Core.blood_magic_engine"),
    CombatManeuvers    = require("Core.combat_maneuvers"),
    SocialBonds        = require("Core.social_bonds"),
    CoterieTracker     = require("Core.coterie_tracker"),
    VersionUpdater     = require("Core.version_updater"),
}

V20.ArchetypesCatalog      = V20.ArchetypesCatalog or require("Data.archetypes_catalog")
V20.EquipmentCatalog       = V20.EquipmentCatalog or require("Data.equipment_catalog")
V20.ClanWeaknesses         = V20.ClanWeaknesses or require("Core.clan_weaknesses")
V20.BloodMagicCatalog      = V20.BloodMagicCatalog or require("Data.blood_magic_catalog")
V20.BloodMagicEngine       = V20.BloodMagicEngine or require("Core.blood_magic_engine")
V20.CombatManeuversCatalog = V20.CombatManeuversCatalog or require("Data.combat_maneuvers_catalog")
V20.CombatManeuvers        = V20.CombatManeuvers or require("Core.combat_maneuvers")
V20.SocialBonds            = V20.SocialBonds or require("Core.social_bonds")
V20.CoterieTracker         = V20.CoterieTracker or require("Core.coterie_tracker")
V20.VersionUpdater         = V20.VersionUpdater or require("Core.version_updater")

return V20
