player_manager.AddValidModel("FB CommanderElite DC", "models/sheepylord/girls_frontline_2/FB_CommanderElite_DC_pm.mdl");
player_manager.AddValidHands("FB CommanderElite DC", "models/sheepylord/girls_frontline_2/FB_CommanderElite_DC_arms.mdl" , 0, "000000")

local Category = "Girls' Frontline 2: Exilium"

local NPC = {
    Name = "FB CommanderElite DC (Friendly)",
    Class = "npc_citizen",
    Model = "models/sheepylord/girls_frontline_2/FB_CommanderElite_DC.mdl",
    Health = "100",
    KeyValues = { citizentype = 4 },
    Weapons = { "weapon_smg1" },
    Category = Category
}

list.Set("NPC", "FB_CommanderElite_DC_sheepylord_F", NPC)

local NPC = {
    Name = "FB CommanderElite DC (Enemy)",
    Class = "npc_combine_s",
    Model = "models/sheepylord/girls_frontline_2/FB_CommanderElite_DC.mdl",
    Health = "100",
    Numgrenades = "4",
    Weapons = { "weapon_ar2" },
    Category = Category
}

list.Set("NPC", "FB_CommanderElite_DC_sheepylord_E", NPC)
