player_manager.AddValidModel( "Evan", 					"models/player/Vanoss/evanowl.mdl" )

list.Set( "PlayerOptionsModel",  "Evan", 					"models/player/Vanoss/evanowl.mdl" )

local NPC = {
	Name = "Vanoss",
	Class = "npc_citizen",
	Category = "VanossGaming crew",
	Model = "models/player/Vanoss/evanowl.mdl",
	KeyValues = { citizentype = CT_UNIQUE }
}
list.Set( "NPC", "npc_vanoss", NPC )