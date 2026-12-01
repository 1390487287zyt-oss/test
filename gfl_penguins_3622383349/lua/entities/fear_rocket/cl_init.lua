include('shared.lua')
killicon.Add( "fear_rocket", "hud/fear_rpg", Color( 255, 255, 255, 255 ) )
function ENT:Draw()
	self:DrawModel()
end