
AddCSLuaFile()
DEFINE_BASECLASS( "base_gmodentity" )

ENT.Spawnable			= false
ENT.RenderGroup 		= RENDERGROUP_BOTH

--
-- Set up our data table
--
function ENT:SetupDataTables()

	self:NetworkVar( "Bool", 0, "On" );

end

--[[---------------------------------------------------------
   Name: Initialize
-----------------------------------------------------------]]
function ENT:Initialize()

	if ( SERVER ) then

		self:SetModel("models/hunter/blocks/cube025x025x025.mdl")
		self:PhysicsInit( SOLID_VPHYSICS )
		self:SetMoveType( MOVETYPE_VPHYSICS )
		self:SetSolid( SOLID_VPHYSICS )
		self:DrawShadow( false )
		
		local phys = self:GetPhysicsObject()
		
		if ( IsValid( phys ) ) then
			phys:EnableGravity(false)
			phys:EnableCollisions(false)
			phys:EnableDrag(false)
			phys:Wake()
		end

	end

	if ( CLIENT ) then

		self.PixVis = util.GetPixelVisibleHandle()

	end

end

--[[---------------------------------------------------------
   Name: OnTakeDamage
-----------------------------------------------------------]]
function ENT:OnTakeDamage( dmginfo )
end

--[[---------------------------------------------------------
   Name: Use
-----------------------------------------------------------]]
function ENT:Use( activator, caller )
end

function ENT:Switch( bOn )

	if ( bOn == self:GetOn() ) then return end

	self.on = bOn;

	if ( !bOn ) then

		SafeRemoveEntity( self.flashlight )
		self.flashlight = nil
		self:SetOn( false )
		return

	end

	self:SetOn( true )
	
	local c = Color( 255, 255, 255 )
	local b
	
	if GetConVar("Sanctum2DoubleBrightness") == nil then
		b = 3
	else
		if GetConVar("Sanctum2DoubleBrightness"):GetBool() then
			b = 6
		else
			b =3
		end
	end
	
	self.flashlight = ents.Create( "env_projectedtexture" )
	
	self.flashlight:SetParent( self.Entity )
	
	-- The local positions are the offsets from parent..
	self.flashlight:SetLocalPos( Vector( 0, 0, 0 ) )
	self.flashlight:SetLocalAngles( Angle(0, 0, 0) )
	
	-- Looks like only one flashlight can have shadows enabled!
	self.flashlight:SetKeyValue( "enableshadows", 1 )
	self.flashlight:SetKeyValue( "farz", 2048 )
	self.flashlight:SetKeyValue( "nearz", 0.1 )
	self.flashlight:SetKeyValue( "lightfov", 66 )
	self.flashlight:SetKeyValue( "lightcolor", Format( "%i %i %i 255", c.r * b, c.g * b, c.b * b ) )
	
	self.flashlight:Spawn()
	
	self.flashlight:Input( "SpotlightTexture", NULL, NULL, "effects/s_flashlight_01" )

end

--[[---------------------------------------------------------
   Name: Toggle
-----------------------------------------------------------]]
function ENT:Toggle()

	self:Switch( !self:GetOn() );

end

--[[---------------------------------------------------------
   Name: Draw
-----------------------------------------------------------]]
function ENT:Draw()
end

--[[---------------------------------------------------------
   Name: DrawTranslucent
   Desc: Draw translucent
-----------------------------------------------------------]]
function ENT:DrawTranslucent()
	
	BaseClass.DrawTranslucent( self )
	
	-- No glow if we're not switched on!
	if ( !self:GetOn() ) then return end
	
	local LightNrm = self:GetAngle():Forward()
	local ViewNormal = self:GetPos() - EyePos()
	local Distance = ViewNormal:Length()
	ViewNormal:Normalize()
	local ViewDot = ViewNormal:Dot( LightNrm * -1 )
	
	if ( ViewDot >= 0 ) then
	
		local Visibile = util.PixelVisible( pos, 1, self.PixVis )	
		
		if (!Visibile) then return end
		
		local size = math.Clamp( Distance * Visibile * ViewDot * 0.05, 4, 8 )
		Distance = math.Clamp( Distance, 32, 800 )
		local alpha = math.Clamp( math.sqrt( 1000 - Distance ) * ( ViewDot * Visibile * 10 )^2, 0, 255 )
		
		render.SetMaterial( Material("sprites/s_laser_dot") )
		render.DrawSprite( pos, size, size, Color(255, 255, 255, alpha), Visibile * ViewDot )
		
	end

end
