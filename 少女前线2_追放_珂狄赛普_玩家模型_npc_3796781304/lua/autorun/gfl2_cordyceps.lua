--Add Playermodel
player_manager.AddValidModel( "#GFL2.Cordyceps.PM", "models/player/gfl2_cordyceps.mdl" )
player_manager.AddValidHands( "#GFL2.Cordyceps.PM", "models/arms/gfl2_cordyceps_arms.mdl", 0, "00000000" )

local Category = "Girls Frontline 2"
local SubCategory = "#GFL2.Category.Orlog"
local Information = "#GFL2.Cordyceps.Description"

local NPC =
{
	Name = "#GFL2.Cordyceps.NPC_F",
	Class = "npc_citizen",
	KeyValues = { citizentype = 4 },
	Model = "models/npc/gfl2_cordyceps_npc.mdl",
	Information = Information,
	Category = Category,
	SubCategory = SubCategory
}

list.Set( "NPC", "gfl2_cordyceps_friendly", NPC )

local NPC =
{
	Name = "#GFL2.Cordyceps.NPC_E",
	Class = "npc_citizen",
	KeyValues = { citizentype = 4, Hostile = 1 },
	Model = "models/npc/gfl2_cordyceps_npc.mdl",
	Information = Information,
	Category = Category,
	SubCategory = SubCategory
}

list.Set( "NPC", "gfl2_cordyceps_enemy", NPC )
