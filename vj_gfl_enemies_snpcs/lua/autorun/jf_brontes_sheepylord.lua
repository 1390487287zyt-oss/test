player_manager.AddValidModel("JF Brontes", "models/sheepylord/girls_frontline_2/JF_Brontes_pm.mdl");
player_manager.AddValidHands("JF Brontes", "models/sheepylord/girls_frontline_2/JF_Brontes_arms.mdl" , 0, "000000")

local Category = "Girls' Frontline 2: Exilium"

local NPC = {
    Name = "JF Brontes (Friendly)",
    Class = "npc_citizen",
    Model = "models/sheepylord/girls_frontline_2/JF_Brontes.mdl",
    Health = "100",
    KeyValues = { citizentype = 4 },
    Weapons = { "weapon_smg1" },
    Category = Category
}

list.Set("NPC", "JF_Brontes_sheepylord_F", NPC)

local NPC = {
    Name = "JF Brontes (Enemy)",
    Class = "npc_combine_s",
    Model = "models/sheepylord/girls_frontline_2/JF_Brontes.mdl",
    Health = "100",
    Numgrenades = "4",
    Weapons = { "weapon_ar2" },
    Category = Category
}

list.Set("NPC", "JF_Brontes_sheepylord_E", NPC)
