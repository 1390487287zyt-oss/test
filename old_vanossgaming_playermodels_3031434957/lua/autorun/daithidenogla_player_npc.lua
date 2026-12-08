player_manager.AddValidModel( "Nogla", 					"models/player/DaithiDeNogla/Nogla.mdl" )

list.Set( "PlayerOptionsModel",  "Nogla", 					"models/player/DaithiDeNogla/Nogla.mdl" )

local NPC = {
	Name = "Daithi de Nogla",
	Class = "npc_citizen",
	Category = "VanossGaming crew",
	Model = "models/player/DaithiDeNogla/Nogla.mdl",
	KeyValues = { citizentype = CT_UNIQUE }
}
list.Set( "NPC", "npc_daithidenogla", NPC )