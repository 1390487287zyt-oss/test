player_manager.AddValidModel( "Brian", 					"models/player/Terroriser/Brian.mdl" )

list.Set( "PlayerOptionsModel",  "Brian", 					"models/player/Terroriser/Brian.mdl" )

local NPC = {
	Name = "Terroriser",
	Class = "npc_citizen",
	Category = "VanossGaming crew",
	Model = "models/player/Terroriser/Brian.mdl",
	KeyValues = { citizentype = CT_UNIQUE }
}
list.Set( "NPC", "npc_terroriser", NPC )