
AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

function ENT:Initialize()
	self:SetModel("models/weapons/fear/grenade.mdl")
	self:SetMaterial("models/weapons/fear/grenades/grenades3.vmt")

	self:PhysicsInit(SOLID_VPHYSICS)
	self:SetMoveType(MOVETYPE_VPHYSICS)
	self:SetSolid(SOLID_VPHYSICS)
	local phys = self:GetPhysicsObject()
	if (phys:IsValid()) then
		phys:AddGameFlag(FVPHYSICS_NO_IMPACT_DMG)
		phys:Wake()
	end

	self.timeleft = CurTime() + 3 
end

function ENT:SetExplodeDelay(flDelay)
	self.delayExplode = CurTime() +flDelay
end

function ENT:OnRemove()
	if self.sound then self.sound:Stop() end
end

function ENT:PhysicsCollide(data,phys)

	
	local impulse = -data.Speed * data.HitNormal * 5 + (data.OurOldVelocity * 1.2)
	phys:ApplyForceCenter(impulse)
	
	if data.Speed < 100 then
		self:StopParticles()
	end
end

function ENT:Think()
	if self.timeleft < CurTime() then
		self:Explode()	
	end
	if !self.delayExplode || CurTime() < self.delayExplode then return end
	self.delayExplode = nil
	self:Explode()
		local trace = {}

		trace.filter = Table
	local tr = util.TraceLine( trace )
	

			if tr.HitSky then
			self.Entity:Remove()
			return true
			end
	
				if tr.Hit then
					util.BlastDamage(self.Entity, self.Owner, tr.HitPos, 110, 150)
					local effectdata = EffectData()
					effectdata:SetOrigin(tr.HitPos)			// Where is hits
					effectdata:SetNormal(tr.HitNormal)		// Direction of particles
					effectdata:SetEntity(self.Entity)		// Who done it?
					effectdata:SetScale(1.8)			// Size of explosion
					effectdata:SetRadius(tr.MatType)		// What texture it hits
					effectdata:SetMagnitude(18)			// Length of explosion trails
	util.Effect("fear_50mp_exp", effectdata)
			util.Effect("fear_exp1", effectdata)
	util.Effect("fear_50mp_exp1", effectdata)
					util.ScreenShake(tr.HitPos, 10, 5, 1, 3000 )
					util.Decal("Scorch", tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal)

					self.Entity:Remove()	
					end
	

	self.flightvector = self.flightvector - (self.flightvector/150) + Vector(math.Rand(-0.3,0.3), math.Rand(-0.3,0.3),math.Rand(-0.1,0.1)) + Vector(0,0,-0.111)
	self.Entity:SetAngles(self.flightvector:Angle() + Angle(90,0,0))
	self.Entity:NextThink( CurTime() )
	return true
end

function ENT:Explode()
	local dmg = 275
	if IsValid(self:GetOwner()) then
		util.BlastDamage(self, self:GetOwner(), self:GetPos(), 250, dmg)
	end
	self:EmitSound("fear/GrenadeLauncher/GrenadeLauncher_explode_02.wav", 75, 100)
	
	local shake = ents.Create( "env_shake" )
		shake:SetOwner( self.entOwner )
		shake:SetPos( self:GetPos() )
		shake:SetKeyValue( "amplitude", "5" )
		shake:SetKeyValue( "radius", "1500" )
		shake:SetKeyValue( "duration", "2.5" )
		shake:SetKeyValue( "frequency", "255" )
		shake:SetKeyValue( "spawnflags", "4" )
		shake:Spawn()
		shake:Activate()
		shake:Fire( "StartShake", "", 0 )
	
	local spos = self:GetPos()
	local trs = util.TraceLine({start=spos + Vector(0,0,64), endpos=spos + Vector(0,0,-32), filter=self})
	util.Decal("Scorch", trs.HitPos + trs.HitNormal, trs.HitPos - trs.HitNormal)

	self:Remove()
end

function ENT:StartTouch( ent )
	if ( ent:IsValid() and ent:IsPlayer() || ent:IsNPC() ) then
 		self:Explode()
	end
end