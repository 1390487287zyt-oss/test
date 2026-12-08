player_manager.AddValidModel( "Mini Ladd", 					"models/Player/Mini Ladd/Craig.mdl" )

list.Set( "PlayerOptionsModel",  "Mini Ladd", 					"models/Player/Mini Ladd/Craig.mdl" )

local NPC = {
	Name = "Mini Ladd",
	Class = "npc_citizen",
	Category = "VanossGaming crew",
	Model = "models/Player/Mini Ladd/Craig.mdl",
	KeyValues = { citizentype = CT_UNIQUE }
}
list.Set( "NPC", "npc_miniladdclutch", NPC )