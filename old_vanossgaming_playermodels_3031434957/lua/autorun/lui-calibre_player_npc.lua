player_manager.AddValidModel( "Lui Calibre", 					"models/player/Lui/lui calibre.mdl" )

list.Set( "PlayerOptionsModel",  "Lui Calibre", 					"models/player/Lui/Lui calibre.mdl" )

local NPC = {
	Name = "Lui Calibre",
	Class = "npc_citizen",
	Category = "VanossGaming crew",
	Model = "models/player/Lui/lui calibre.mdl",
	KeyValues = { citizentype = CT_UNIQUE }
}
list.Set( "NPC", "npc_luicalibre", NPC )