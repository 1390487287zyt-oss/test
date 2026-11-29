AddCSLuaFile("shared.lua")
include('shared.lua')

ENT.Model = {"models/gflvj/sf/sf_deichgraf_tank_turret.mdl"}
ENT.VJ_NPC_Class = {"CLASS_SF"}

ENT.Tank_Shell_SpawnPos = Vector(0,-45,120)
ENT.Tank_Shell_DynamicLightPos = Vector(0,-45,0)
ENT.Tank_Shell_MuzzleFlashPos = Vector(0,-45,120)
ENT.Tank_Shell_ParticlePos = Vector(0,-45,120)
ENT.Tank_AngleDiffuseNumber = 0
ENT.Tank_UseNegativeAngleDiffuseNumber = false
ENT.Tank_AngleDiffuseGeneralNumber = 2.5
ENT.Tank_UsesRightAngles = false
ENT.Tank_NotFacingTargetShootPos = 100


ENT.NextMainGunT = 0
ENT.MainGunCooldown = 1.2
ENT.MainGunDamage = 12
ENT.MainGunSound = "weapons/mortar/mortar_fire1.wav"
ENT.ReloadSound = "vehicles/tank_readyfire1.wav"
ENT.MissileSound = "weapons/rpg/rocketfire1.wav"

util.AddNetworkString("vj_sf_deichgrafe_tank_shooteffects")

function ENT:StartShootEffects()
	net.Start("vj_sf_deichgrafe_tank_shooteffects")
	net.WriteEntity(self)
	net.Broadcast()
end


-- =========================
-- ОСНОВНОЕ ОРУДИЕ
-- =========================
function ENT:FireGun()
	if CurTime() < (self.NextMainGunT or 0) then return end
	self.NextMainGunT = CurTime() + (self.MainGunCooldown or 1.2)

	local enemy = self:GetEnemy()
	if not IsValid(enemy) then return end

	local att = self:GetAttachment(1)
	if not att then return end

	local Bullet = {}
	Bullet.Num = 1
	Bullet.Spread = Vector(math.random(-12,12), math.random(-12,12), math.random(-12,12))
	Bullet.Damage = self.MainGunDamage or 12
	Bullet.Force = 8
	Bullet.AmmoType = "SMG1"
	Bullet.Tracer = 1
	Bullet.TracerName = "vj_underhell_heavytracer"
	Bullet.Src = att.Pos
	Bullet.Dir = (enemy:GetPos() + enemy:OBBCenter()) - att.Pos

	self:FireBullets(Bullet)

	self:EmitSound(self.MainGunSound, 105, 82)

	timer.Simple(0.35, function()
		if IsValid(self) then
			self:EmitSound(self.ReloadSound, 90, 95)
		end
	end)

	self:StartShootEffects()

	ParticleEffectAttach("vj_bms_turret_full", PATTACH_POINT_FOLLOW, self, 1)
	timer.Simple(0.25, function()
		if IsValid(self) then self:StopParticles() end
	end)
end


-- =========================
-- НАВЕСНЫЙ ЗАЛП 12 РАКЕТ
-- =========================
ENT.MissileShellEntity = "obj_vj_rocket"
ENT.MissileReloadTime = 10
ENT.MissileBarrageCount = 12
ENT.MissileBarrageDelay = 0.08
ENT.NextMissileT = 0

function ENT:GetMissileArtilleryVelocity(startPos, targetEnt)
	if not IsValid(targetEnt) then return nil end

	local targetPos = targetEnt:GetPos() + targetEnt:OBBCenter()

	local targetVel = vector_origin
	if targetEnt.GetVelocity then
		targetVel = targetEnt:GetVelocity()
	end

	local diffNow = targetPos - startPos
	local flatDist = Vector(diffNow.x, diffNow.y, 0):Length()

	local flightTime = math.Clamp(flatDist / 850, 1.1, 2.4)

	targetPos = targetPos + Vector(targetVel.x, targetVel.y, 0) * (flightTime * 0.35)
	targetPos = targetPos + Vector(math.random(-320, 320), math.random(-320, 320), 0)

	local diff = targetPos - startPos
	local gravity = 600

	local vel = Vector(
		diff.x / flightTime,
		diff.y / flightTime,
		(diff.z / flightTime) + (0.5 * gravity * flightTime)
	)

	return vel
end

function ENT:FireMissileBarrage()
	if CurTime() < self.NextMissileT then return end

	local enemy = self:GetEnemy()
	if not IsValid(enemy) then return end

	self.NextMissileT = CurTime() + self.MissileReloadTime

	self:EmitSound("weapons/rpg/rocketfire1.wav", 105, 85)

	for i = 1, self.MissileBarrageCount do
		timer.Simple((i - 1) * self.MissileBarrageDelay, function()
			if not IsValid(self) or not IsValid(enemy) then return end

			local shell = ents.Create(self.MissileShellEntity)
			if not IsValid(shell) then return end

			local side = (i % 2 == 0) and 1 or -1
			local row = math.floor((i - 1) / 4)

			local startPos = self:GetPos()
				+ self:GetForward() * (70 + row * 10)
				+ self:GetRight() * side * (70 + (i % 4) * 18)
				+ self:GetUp() * (115 + row * 8)

			shell:SetPos(startPos)
			shell:SetAngles(self:GetAngles())

			if shell.SetOwner then
				shell:SetOwner(self)
			end

			shell:Spawn()
			shell:Activate()
			shell:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)

			local phys = shell:GetPhysicsObject()
			if not IsValid(phys) then
				shell:Remove()
				return
			end

			local vel = self:GetMissileArtilleryVelocity(startPos, enemy)
			if not vel then
				shell:Remove()
				return
			end

			phys:Wake()
			phys:EnableGravity(true)
			phys:EnableDrag(false)
			phys:SetVelocity(vel)

			shell:SetAngles(vel:Angle())

			local ed = EffectData()
			ed:SetOrigin(startPos)
			util.Effect("MuzzleFlash", ed, true, true)
		end)
	end
end

function ENT:CustomAttack()
	if not IsValid(self:GetEnemy()) then return end
	if self.VJ_IsBeingControlled then return end
	if not self.Tank_FacingTarget then return end

	local dist = self:GetEnemy():GetPos():Distance(self:GetPos())
	if dist > 5000 or dist < 300 then return end

	if dist <= 3500 then
		self:FireGun()
	end

	self:FireMissileBarrage()
end

-- All functions and variables are located inside the base files. It can be found in the GitHub Repository: https://github.com/DrVrej/VJ-Base
