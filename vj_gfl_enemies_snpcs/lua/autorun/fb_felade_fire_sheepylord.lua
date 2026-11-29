player_manager.AddValidModel("FB Felade Fire", "models/sheepylord/girls_frontline_2/FB_Felade_Fire_pm.mdl");
player_manager.AddValidHands("FB Felade Fire", "models/sheepylord/girls_frontline_2/FB_Felade_Fire_arms.mdl" , 0, "000000")

local Category = "Girls' Frontline 2: Exilium"

local NPC = {
    Name = "FB Felade Fire (Friendly)",
    Class = "npc_citizen",
    Model = "models/sheepylord/girls_frontline_2/FB_Felade_Fire.mdl",
    Health = "100",
    KeyValues = { citizentype = 4 },
    Weapons = { "weapon_smg1" },
    Category = Category
}

list.Set("NPC", "FB_Felade_Fire_sheepylord_F", NPC)

local NPC = {
    Name = "FB Felade Fire (Enemy)",
    Class = "npc_combine_s",
    Model = "models/sheepylord/girls_frontline_2/FB_Felade_Fire.mdl",
    Health = "100",
    Numgrenades = "4",
    Weapons = { "weapon_ar2" },
    Category = Category
}

list.Set("NPC", "FB_Felade_Fire_sheepylord_E", NPC)
