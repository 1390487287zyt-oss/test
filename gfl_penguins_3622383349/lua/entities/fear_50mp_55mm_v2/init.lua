AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()   

self.flightvector = self:GetUp() * ((290*52.5)/66)
self.timeleft = CurTime() + 10
self.Owner = self:GetOwner()
self:SetModel("models/comrade/weapons/fear/w_miniguno.mdl")
	self:SetMoveCollide(COLLISION_GROUP_PROJECTILE)
	self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)
	self:PhysicsInit(SOLID_VPHYSICS)
	self:SetMoveType(MOVETYPE_VPHYSICS)
	self:SetSolid(SOLID_CUSTOM)

Glow = ents.Create("env_sprite")
Glow:SetKeyValue("rendercolor","0 0 0")
Glow:SetKeyValue("scale","0.3")
Glow:SetPos(self:GetPos()-(self:GetUp()*15))

Glow:SetParent(self)
Glow:Spawn()
Glow:Activate()
	self:SetRenderMode(RENDERMODE_TRANSALPHA)
Shine = ents.Create("env_sprite")
Shine:SetPos(self:GetPos()-(self:GetUp()*15))
Shine:SetKeyValue("renderfx", "0")
Shine:SetKeyValue("rendermode", "5")
Shine:SetKeyValue("renderamt", "255")
Shine:SetKeyValue("rendercolor", "0 0 0")
Shine:SetKeyValue("framerate12", "20")

Shine:SetKeyValue("scale", "0.4")
Shine:SetKeyValue("GlowProxySize", "1")
Shine:SetParent(self)
Shine:Spawn()
Shine:Activate()
	self:SetRenderMode(RENDERMODE_TRANSALPHA)

end   
function ENT:SetExplodeDelay(flDelay)
	self.delayExplode = CurTime() +flDelay
end
function ENT:OnRemove()
	if self.sound then self.sound:Stop() end
	self:Remove()
end

 function ENT:Think()
	

		if self.timeleft < CurTime() then
		self:Remove()				
		end

		local trace = {}

		trace.filter = Table
	local tr = util.TraceLine( trace )
	
	
	Table	={} 			//Table name is table name
	Table[1]	=self.Owner 		//The person holding the gat
	Table[2]	=self 		//The cap

	local trace = {}
		trace.start = self:GetPos()
		trace.endpos = self:GetPos() + self.flightvector
		trace.filter = Table
	local tr = util.TraceLine( trace )
	

			if tr.HitSky then
			self:Remove()

			end
	

					if tr.Hit then
				--	util.BlastDamage(self, self.Owner, tr.HitPos, 110, 150)
				util.BlastDamage(self.Entity, self:OwnerCheck(), tr.HitPos, 110, 150)
					local effectdata = EffectData()
					effectdata:SetOrigin(tr.HitPos)			// Where is hits
					effectdata:SetNormal(tr.HitNormal)		// Direction of particles
					effectdata:SetEntity(self)		// Who done it?
					effectdata:SetScale(1.8)			// Size of explosion
					effectdata:SetRadius(tr.MatType)		// What texture it hits
					effectdata:SetMagnitude(18)			// Length of explosion trails
	util.Effect("fear_50mp_exp", effectdata)
	util.Effect("fear_50mp_exp1", effectdata)
			util.Effect("fear_exp1", effectdata)
					util.ScreenShake(tr.HitPos, 10, 5, 1, 3000 )
					util.Decal("Scorch", tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal)
					end
	self:SetPos(self:GetPos() + self.flightvector)
	self.flightvector = self.flightvector - (self.flightvector/150) + Vector(math.Rand(-0.3,0.3), math.Rand(-0.3,0.3),math.Rand(-0.1,0.1)) + Vector(0,0,-0.111)
	self:SetAngles(self.flightvector:Angle() + Angle(90,0,0))
	self:NextThink( CurTime() )
	return true
end
 function ENT:OwnerCheck()
	if IsValid(self.Owner) then
		return (self.Owner)
	else
		return (self.Entity)
	end
end
 function ENT:Explode()

	local spos = self:GetPos()
	local trs = util.TraceLine({start=spos + Vector(0,0,64), endpos=spos + Vector(0,0,-32), filter=self})
	util.Decal("Scorch", trs.HitPos + trs.HitNormal, trs.HitPos - trs.HitNormal)

	self:Remove()
end

function ENT:StartTouch( ent )
	if ( ent:IsValid() and ent:IsPlayer() || ent:IsNPC() ||ent:IsWorld()) then
 		self:Explode()
	end
end
