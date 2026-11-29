player_manager.AddValidModel("FB Felade Fire SH", "models/sheepylord/girls_frontline_2/FB_Felade_Fire_sh_pm.mdl");
player_manager.AddValidHands("FB Felade Fire SH", "models/sheepylord/girls_frontline_2/FB_Felade_Fire_sh_arms.mdl" , 0, "000000")

local Category = "Girls' Frontline 2: Exilium"

local NPC = {
    Name = "FB Felade Fire SH (Friendly)",
    Class = "npc_citizen",
    Model = "models/sheepylord/girls_frontline_2/FB_Felade_Fire_sh.mdl",
    Health = "100",
    KeyValues = { citizentype = 4 },
    Weapons = { "weapon_smg1" },
    Category = Category
}

list.Set("NPC", "FB_Felade_Fire_sh_sheepylord_F", NPC)

local NPC = {
    Name = "FB Felade Fire SH (Enemy)",
    Class = "npc_combine_s",
    Model = "models/sheepylord/girls_frontline_2/FB_Felade_Fire_sh.mdl",
    Health = "100",
    Numgrenades = "4",
    Weapons = { "weapon_ar2" },
    Category = Category
}

list.Set("NPC", "FB_Felade_Fire_sh_sheepylord_E", NPC)
