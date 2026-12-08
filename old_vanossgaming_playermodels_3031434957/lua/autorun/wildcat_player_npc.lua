player_manager.AddValidModel( "Wildcat", 					"models/player/wildcat/Tyler.mdl" )

list.Set( "PlayerOptionsModel",  "Wildcat", 					"models/player/wildcat/Tyler.mdl" )

local NPC = {
	Name = "I AM WILDCAT",
	Class = "npc_citizen",
	Category = "VanossGaming crew",
	Model = "models/player/wildcat/Tyler.mdl",
	KeyValues = { citizentype = CT_UNIQUE }
}
list.Set( "NPC", "npc_wildcat", NPC )