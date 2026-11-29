player_manager.AddValidModel("FB Felade Electric slg", "models/sheepylord/girls_frontline_2/FB_Felade_Electric_slg_pm.mdl");
player_manager.AddValidHands("FB Felade Electric slg", "models/sheepylord/girls_frontline_2/FB_Felade_Electric_slg_arms.mdl" , 0, "000000")

local Category = "Girls' Frontline 2: Exilium"

local NPC = {
    Name = "FB Felade Electric slg (Friendly)",
    Class = "npc_citizen",
    Model = "models/sheepylord/girls_frontline_2/FB_Felade_Electric_slg.mdl",
    Health = "100",
    KeyValues = { citizentype = 4 },
    Weapons = { "weapon_smg1" },
    Category = Category
}

list.Set("NPC", "FB_Felade_Electric_slg_sheepylord_F", NPC)

local NPC = {
    Name = "FB Felade Electric slg (Enemy)",
    Class = "npc_combine_s",
    Model = "models/sheepylord/girls_frontline_2/FB_Felade_Electric_slg.mdl",
    Health = "100",
    Numgrenades = "4",
    Weapons = { "weapon_ar2" },
    Category = Category
}

list.Set("NPC", "FB_Felade_Electric_slg_sheepylord_E", NPC)
