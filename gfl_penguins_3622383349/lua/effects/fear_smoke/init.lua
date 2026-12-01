function EFFECT:Init(data)
	self.WeaponEnt = data:GetEntity()
	if !self.WeaponEnt or !IsValid(self.WeaponEnt) then return end
	self.Attachment = data:GetAttachment()
	self.Origin = data:GetOrigin()
	self.Position = self:GetTracerShootPos(self.Origin, self.WeaponEnt, self.Attachment)
	self.Forward = data:GetNormal()
	
	self.Size = data:GetScale()
	
	local WeaponOwner = self.WeaponEnt:GetOwner()
	if !WeaponOwner or !IsValid(WeaponOwner) then return end
	local AddVel = WeaponOwner:GetVelocity()
	
	if !cvars.Bool("doom3_smokeeffect") then return end
	
	local emitter = ParticleEmitter(self.Position)

	for i = 0, 4 do
		local smokecol = math.random(20, 60)
		local particle = emitter:Add( "particle/particle_smokegrenade", self.Position )
		particle:SetVelocity( 50 * self.Forward + 2*self.Size * VectorRand() + AddVel )
		particle:SetAirResistance( 300 )
		particle:SetGravity( Vector(0, 0, math.Rand(80, 150) ) )
		particle:SetDieTime( math.Rand( 1, 1.5 ) )
		particle:SetStartAlpha( math.Rand( 230, 255 ) )
		particle:SetEndAlpha( 0 )
		particle:SetStartSize( math.Rand( .5, 2 ) )
		particle:SetEndSize( math.Rand( self.Size, self.Size +8 ) )
		particle:SetRoll( math.Rand(-180, 180) )
		particle:SetRollDelta( math.Rand( -3, 3 ) )
		particle:SetColor( smokecol, smokecol, smokecol )
	end

	emitter:Finish()
	
	self:SetRenderBoundsWS(self.Position, self.Origin)
end

function EFFECT:Think()	
	return false
end

function EFFECT:Render()
end