player_manager.AddValidModel("JF Surveying Team", "models/sheepylord/girls_frontline_2/JF_SurveyingTeam_pm.mdl");
player_manager.AddValidHands("JF Surveying Team", "models/sheepylord/girls_frontline_2/JF_SurveyingTeam_arms.mdl" , 0, "000000")

local Category = "Girls' Frontline 2: Exilium"

local NPC = {
    Name = "JF Surveying Team (Friendly)",
    Class = "npc_citizen",
    Model = "models/sheepylord/girls_frontline_2/JF_SurveyingTeam.mdl",
    Health = "100",
    KeyValues = { citizentype = 4 },
    Weapons = { "weapon_smg1" },
    Category = Category
}

list.Set("NPC", "JF_SurveyingTeam_sheepylord_F", NPC)

local NPC = {
    Name = "JF Surveying Team (Enemy)",
    Class = "npc_combine_s",
    Model = "models/sheepylord/girls_frontline_2/JF_SurveyingTeam.mdl",
    Health = "100",
    Numgrenades = "4",
    Weapons = { "weapon_ar2" },
    Category = Category
}

list.Set("NPC", "JF_SurveyingTeam_sheepylord_E", NPC)
