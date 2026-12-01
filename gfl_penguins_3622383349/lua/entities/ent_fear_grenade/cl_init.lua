include('shared.lua')
killicon.Add( "ent_fear_grenade", "hud/fear_grenade", Color( 255, 255, 255, 255 ) )
/*---------------------------------------------------------
Draw
---------------------------------------------------------*/
function ENT:Draw()
	self.Entity:DrawModel()
end


/*---------------------------------------------------------
IsTranslucent
---------------------------------------------------------*/
function ENT:IsTranslucent()
	return true
end


