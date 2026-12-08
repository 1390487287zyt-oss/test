player_manager.AddValidModel( "Moo", 					"models/player/MooSnuckel/Moo.mdl" )

list.Set( "PlayerOptionsModel",  "Moo", 					"models/player/MooSnuckel/Moo.mdl" )

local NPC = {
	Name = "Moo Snuckel",
	Class = "npc_citizen",
	Category = "VanossGaming crew",
	Model = "models/player/MooSnuckel/Moo.mdl",
	KeyValues = { citizentype = CT_UNIQUE }
}
list.Set( "NPC", "npc_moosnuckel", NPC )