player_manager.AddValidModel("FB Commander RT", "models/sheepylord/girls_frontline_2/FB_Commander_RT_pm.mdl");
player_manager.AddValidHands("FB Commander RT", "models/sheepylord/girls_frontline_2/FB_Commander_RT_arms.mdl" , 0, "000000")

local Category = "Girls' Frontline 2: Exilium"

local NPC = {
    Name = "FB Commander RT (Friendly)",
    Class = "npc_citizen",
    Model = "models/sheepylord/girls_frontline_2/FB_Commander_RT.mdl",
    Health = "100",
    KeyValues = { citizentype = 4 },
    Weapons = { "weapon_smg1" },
    Category = Category
}

list.Set("NPC", "FB_Commander_RT_sheepylord_F", NPC)

local NPC = {
    Name = "FB Commander RT (Enemy)",
    Class = "npc_combine_s",
    Model = "models/sheepylord/girls_frontline_2/FB_Commander_RT.mdl",
    Health = "100",
    Numgrenades = "4",
    Weapons = { "weapon_ar2" },
    Category = Category
}

list.Set("NPC", "FB_Commander_RT_sheepylord_E", NPC)
