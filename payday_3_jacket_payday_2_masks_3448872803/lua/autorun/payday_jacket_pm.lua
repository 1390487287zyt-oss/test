// Ported by Maygik

local modelName = "Jacket"
local modelPath = "hedyl/payday3/jacket"

list.Set( "PlayerOptionsModel", modelName, 	"models/" .. modelPath .. ".mdl" )
player_manager.AddValidModel( 	modelName, 	"models/" .. modelPath .. ".mdl" )
player_manager.AddValidHands( 	modelName, 	"models/" .. modelPath .. "_arms.mdl", 0, "00000000" )