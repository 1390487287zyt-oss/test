AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"

ENT.PrintName = "SF Energy Shell"
ENT.Author = "BUTTHE4D"
ENT.Contact = ""
ENT.Purpose = ""
ENT.Instructions = ""

ENT.Spawnable = false
ENT.AdminSpawnable = false

ENT.Model = "models/Combine_Helicopter/helicopter_bomb01.mdl"

ENT.DirectDamage = 90
ENT.RadiusDamage = 180
ENT.BlastRadius = 220

function ENT:Initialize()
	self:SetModel(self.Model)
	self:SetNoDraw(true)

	self:PhysicsInitSphere(6, "metal_bouncy")
	self:SetMoveType(MOVETYPE_VPHYSICS)
	self:SetSolid(SOLID_VPHYSICS)

	local phys = self:GetPhysicsObject()
	if IsValid(phys) then
		phys:Wake()
		phys:EnableDrag(false)
		phys:EnableGravity(true)
		phys:SetMass(12)
	end

	self.SpawnTime = CurTime()


	-- След
	util.SpriteTrail(
		self,
		0,
		Color(80, 220, 255, 180),
		false,
		18,
		2,
		0.35,
		1 / (18 + 2) * 0.5,
		"trails/laser"
	)

	self:EmitSound("ambient/energy/zap1.wav", 65, 120)
end

function ENT:Think()
	if not IsValid(self) then return end

	local phys = self:GetPhysicsObject()
	if IsValid(phys) then
		local vel = phys:GetVelocity()
		if vel:Length() > 10 then
			self:SetAngles(vel:Angle())
		end
	end

	-- Защита от вечного существования
	if CurTime() > self.SpawnTime + 10 then
		self:Explode()
		return
	end

	self:NextThink(CurTime())
	return true
end

function ENT:PhysicsCollide(data, physobj)
	self:Explode(data.HitPos, data.HitNormal, data.HitEntity)
end

function ENT:OnTakeDamage(dmginfo)
	self:Explode()
end

function ENT:Explode(hitPos, hitNormal, hitEnt)
	if self.Exploded then return end
	self.Exploded = true

	local pos = hitPos or self:GetPos()

	-- Звук
	sound.Play("ambient/levels/labs/electric_explosion1.wav", pos, 90, 115)
	sound.Play("weapons/physcannon/energy_disintegrate4.wav", pos, 85, 100)

	-- Визуал
	local effectdata = EffectData()
	effectdata:SetOrigin(pos)
	effectdata:SetScale(1.5)
	util.Effect("cball_explode", effectdata, true, true)

	local effectdata2 = EffectData()
	effectdata2:SetOrigin(pos)
	effectdata2:SetNormal(hitNormal or Vector(0,0,1))
	effectdata2:SetMagnitude(2)
	effectdata2:SetScale(1)
	effectdata2:SetRadius(16)
	util.Effect("StunstickImpact", effectdata2, true, true)

	-- Доп. световой импульс
	local boomlight = ents.Create("light_dynamic")
	if IsValid(boomlight) then
		boomlight:SetKeyValue("brightness", "6")
		boomlight:SetKeyValue("distance", "260")
		boomlight:Fire("Color", "80 220 255")
		boomlight:SetPos(pos)
		boomlight:Spawn()
		boomlight:Activate()
		boomlight:Fire("TurnOn", "", 0)
		boomlight:Fire("Kill", "", 0.12)
	end

	-- Урон по области
	util.BlastDamage(self, self:GetOwner() or self, pos, self.BlastRadius, self.RadiusDamage)

	-- Прямой урон при попадании
	if IsValid(hitEnt) then
		local dmg = DamageInfo()
		dmg:SetDamage(self.DirectDamage)
		dmg:SetAttacker(IsValid(self:GetOwner()) and self:GetOwner() or self)
		dmg:SetInflictor(self)
		dmg:SetDamageType(bit.bor(DMG_ENERGYBEAM, DMG_BLAST))
		dmg:SetDamagePosition(pos)
		hitEnt:TakeDamageInfo(dmg)
	end

	-- Небольшой импульс
	for _, ent in ipairs(ents.FindInSphere(pos, self.BlastRadius)) do
		if IsValid(ent) then
			local phys = ent:GetPhysicsObject()
			if IsValid(phys) then
				local dir = (ent:GetPos() - pos):GetNormal()
				phys:ApplyForceCenter(dir * 8000)
			end
		end
	end

	self:Remove()
end

function ENT:OnRemove()
	if IsValid(self.Core) then self.Core:Remove() end
	if IsValid(self.Glow) then self.Glow:Remove() end
end

-- All functions and variables are located inside the base files. It can be found in the GitHub Repository: https://github.com/DrVrej/VJ-Base