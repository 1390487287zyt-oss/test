ENT.Type 			= "anim"
ENT.Base 			= "base_anim"
ENT.PrintName		= "fearRocket"
ENT.Author			= ""

local lightflare = Material( "effects/led_glow" ) --"" )

ENT.PrintName 		= "Mine"
--ENT.SvThinkDelay 	= 0
ENT.RMdl 			= "models/weapons/fear/w_mine.mdl"
ENT.RMat 			= "" 
ENT.RShadows 		= false
ENT.Phx 			= SOLID_VPHYSICS
ENT.PhxSProp 		= "Metal"
ENT.PhxSSize 		= nil
ENT.PhxGrav			= false
ENT.PhxDrag			= false
ENT.PhxMass			= 5
ENT.PhxElastic		= 3200
ENT.FxTracer 		= ""
ENT.SndImpact 		= "BaseExplosionEffect.Sound" --"scifis.seraph.fire1"
ENT.LifeTime		= -1
ENT.KillSilentDelay = 0.1
ENT.OnWater			= PROJECTILE_RULE_IGNORE


ENT.DieTick 		= 0
ENT.Decay = 400



function ENT:SubThink()
	
	if ( SERVER ) then
		local frac = self.DieTime - CurTime()
		local mul = self.LifeTime - frac
		local step = ( frac / 16 ) * frac

		if ( self.DieTick < CurTime() ) then
			self:EmitSound( "", 60, 100 + 30 * mul, 0.5, CHAN_STATIC )

			self.DieTick = CurTime() + step
		end

		if ( self.DieTime <= CurTime() ) && ( !self:GetXPloding() ) then
			self:XPlode()
		end
	end

end

function ENT:PhysicsCollide( data, phys )
	
	if ( data.Speed > 72 ) then 
		self:EmitSound( "Grenade.ImpactHard" )
	end
	
	if ( IsValid( data.Entity ) ) && ( !data.Entity:IsWorld() ) then
		data.PhysObject:SetVelocity( data.PhysObject:GetVelocity() * 0.4 )
	end
	
	if ( self.LauncherMode ) && ( !self:GetXPloding() ) then
		self:XPlode()
	end
	
end

function ENT:XPlode()

	if ( self:GetXPloding() ) then return end
	
	self:SetXPloding( true )


	
end