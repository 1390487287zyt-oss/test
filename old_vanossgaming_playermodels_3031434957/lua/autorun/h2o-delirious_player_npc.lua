player_manager.AddValidModel( "Delirious", 					"models/player/H2O/Delirious.mdl" )

list.Set( "PlayerOptionsModel",  "Delirious", 					"models/player/H2O/Delirious.mdl" )

local NPC = {
	Name = "H2O Delirious",
	Class = "npc_citizen",
	Category = "VanossGaming crew",
	Model = "models/player/H2O/Delirious.mdl",
	KeyValues = { citizentype = CT_UNIQUE }
}
list.Set( "NPC", "npc_h2odelirious", NPC )