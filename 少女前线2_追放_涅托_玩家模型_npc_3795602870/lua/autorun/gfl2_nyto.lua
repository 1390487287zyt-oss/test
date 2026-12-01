--Add Playermodel
player_manager.AddValidModel( "#GFL2.Nyto.PM", "models/player/gfl2_nyto.mdl" )
player_manager.AddValidHands( "#GFL2.Nyto.PM", "models/arms/gfl2_nyto_arms.mdl", 0, "00000000" )

local Category = "Girls Frontline 2"
local SubCategory = "#GFL2.Category.Paradeus"
local Information = "#GFL2.Nyto.Description"

local NPC =
{
	Name = "#GFL2.Nyto.NPC_F",
	Class = "npc_citizen",
	KeyValues = { citizentype = 4 },
	Model = "models/npc/gfl2_nyto_npc.mdl",
	Information = Information,
	Category = Category,
	SubCategory = SubCategory
}

list.Set( "NPC", "gfl2_nyto_friendly", NPC )

local NPC =
{
	Name = "#GFL2.Nyto.NPC_E",
	Class = "npc_citizen",
	KeyValues = { citizentype = 4, Hostile = 1 },
	Model = "models/npc/gfl2_nyto_npc.mdl",
	Information = Information,
	Category = Category,
	SubCategory = SubCategory
}

list.Set( "NPC", "gfl2_nyto_enemy", NPC )
