player_manager.AddValidModel( "Biker HM", "models/player/kodua/biker/biker2.mdl" )
player_manager.AddValidHands( "Biker HM", "models/player/kodua/biker/biker2_Arms.mdl", 0, "0" )

local Category = "Hotline Miami"
local NPC = {    Name = "Biker HM", 
                Class = "npc_citizen", 
                Model = "models/player/kodua/biker/biker2.mdl",                 
Health = "250",                 KeyValues = { citizentype = 4 },                 
Category = Category }  list.Set( "NPC", "Biker_NPC", NPC ) 