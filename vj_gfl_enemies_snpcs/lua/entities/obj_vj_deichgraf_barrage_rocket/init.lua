AddCSLuaFile("shared.lua")
include("shared.lua")

function ENT:Initialize()
	self:SetModel("models/weapons/w_missile_closed.mdl")

	self:PhysicsInit(SOLID_VPHYSICS)
	self:SetMoveType(MOVETYPE_VPHYSICS)
	self:SetSolid(SOLID_VPHYSICS)
	self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)

	self.Exploded = false

	local phys = self:GetPhysicsObject()
	if IsValid(phys) then
		phys:Wake()
		phys:SetMass(8)
		phys:EnableDrag(false)
	end

	timer.Simple(8, function()
		if IsValid(self) then
			self:Explode()
		end
	end)
end

function ENT:Think()
	local phys = self:GetPhysicsObject()
	if IsValid(phys) then
		local vel = phys:GetVelocity()
		if vel:Length() > 10 then
			self:SetAngles(vel:Angle())
		end
	end

	self:NextThink(CurTime())
	return true
end

function ENT:PhysicsCollide(data, phys)
	self:Explode()
end

function ENT:Explode()
	if self.Exploded then return end
	self.Exploded = true

	local pos = self:GetPos()

	local ed = EffectData()
	ed:SetOrigin(pos)
	util.Effect("Explosion", ed, true, true)

	self:EmitSound("BaseExplosionEffect.Sound", 95, 100)
	util.BlastDamage(self, self:GetOwner() or self, pos, 260, 110)

	SafeRemoveEntity(self)
end
-- All functions and variables are located inside the base files. It can be found in the GitHub Repository: https://github.com/DrVrej/VJ-Base