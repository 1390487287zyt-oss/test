player_manager.AddValidModel("JF Hydra", "models/sheepylord/girls_frontline_2/JF_Hydra_pm.mdl");
player_manager.AddValidHands("JF Hydra", "models/sheepylord/girls_frontline_2/JF_Hydra_arms.mdl" , 0, "000000")

local Category = "Girls' Frontline 2: Exilium"

local NPC = {
    Name = "JF Hydra (Friendly)",
    Class = "npc_citizen",
    Model = "models/sheepylord/girls_frontline_2/JF_Hydra.mdl",
    Health = "100",
    KeyValues = { citizentype = 4 },
    Weapons = { "weapon_smg1" },
    Category = Category
}

list.Set("NPC", "JF_Hydra_sheepylord_F", NPC)

local NPC = {
    Name = "JF Hydra (Enemy)",
    Class = "npc_combine_s",
    Model = "models/sheepylord/girls_frontline_2/JF_Hydra.mdl",
    Health = "100",
    Numgrenades = "4",
    Weapons = { "weapon_ar2" },
    Category = Category
}

list.Set("NPC", "JF_Hydra_sheepylord_E", NPC)
