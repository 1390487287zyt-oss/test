player_manager.AddValidModel( "Hotline Miami - The Son", "models/drm/hotline_miami/the_son/the_son.mdl" )
list.Set( "PlayerOptionsModel", "Hotline Miami - The Son", "models/drm/hotline_miami/the_son/the_son.mdl" )
player_manager.AddValidHands( "Hotline Miami - The Son", "models/drm/hotline_miami/the_son/the_son_c_hands.mdl", 0, "00000000" )

local Category = "Hotline Miami"

local NPC = 
{
    Name = "The Son - Friendly",
    Class = "npc_citizen",
	Model = "models/drm/hotline_miami/the_son/the_son_npc.mdl",
	Health = "250",
	KeyValues = { citizentype = 4 },
	Category = Category
}
list.Set( "NPC", "the_son_drm_friendly", NPC )

local NPC = 
{
    Name = "The Son - Hostile",
    Class = "npc_citizen",
	Model = "models/drm/hotline_miami/the_son/the_son_npc.mdl",
	Health = "250",
	KeyValues = { citizentype = 4, Hostile = 1 },
	Category = Category
}
list.Set( "NPC", "the_son_drm_hostile", NPC )