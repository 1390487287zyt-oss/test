AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.Model = {"models/gflvj/sf/sf_jaguar_tank_turret.mdl"}
ENT.VJ_NPC_Class = {"CLASS_SF"}

ENT.StartHealth = 2000

-- Позиции выстрела
ENT.Tank_Shell_SpawnPos = Vector(30,45,105)
ENT.Tank_Shell_DynamicLightPos = Vector(30,45,105)
ENT.Tank_Shell_MuzzleFlashPos = Vector(30,45,105)
ENT.Tank_Shell_ParticlePos = Vector(30,45,105)
ENT.Tank_AngleDiffuseNumber = 0
ENT.Tank_UseNegativeAngleDiffuseNumber = false
ENT.Tank_AngleDiffuseGeneralNumber = 2.5
ENT.Tank_UsesRightAngles = false
ENT.Tank_NotFacingTargetShootPos = 100

-- =========================
-- НАСТРОЙКИ АТАКИ
-- =========================

ENT.Tank_Shell_Entity = "obj_vj_rocket" -- потом можешь заменить на свой energy shell
ENT.Tank_Shell_NextFireTime = 4

-- =========================
-- ПОРОГИ ФАЗ
-- =========================

ENT.ShieldHealthThreshold = 0.35
ENT.EnrageHealthThreshold = 0.30
ENT.DroneHealthThreshold = 0.60
ENT.BarrageHealthThreshold = 0.30

-- =========================
-- ЩИТ
-- =========================

ENT.ShieldDuration = 8
ENT.ShieldDamageReduction = 0.7

-- =========================
-- EMP
-- =========================

ENT.EMPDamage = 45
ENT.EMPRadius = 1000
ENT.EMPPushForce = 12000

-- =========================
-- БЕРСЕРК
-- =========================

ENT.EnrageFireRateMul = 0.55

-- =========================
-- ДРОНЫ
-- =========================

ENT.DroneSpawnCount = 2
ENT.DroneClasses = {
	"npc_vj_sf_scout_drone"
}

-- =========================
-- ЗАЛП
-- =========================

ENT.BarrageShotCount = 3
ENT.BarrageDelay = 0.12

-- =========================
-- ИНИЦИАЛИЗАЦИЯ
-- =========================

function ENT:CustomOnInitialize()
	self.NextArtilleryShot = 0
	self.SpawnTime = CurTime()

	self.ShieldEnabled = false
	self.ShieldUsed = false
	self.Enraged = false
	self.DronesSpawned = false
	self.BarrageEnabled = false

	self.MaxHPStored = IsValid(self.TankBody) and math.max(self.TankBody:Health(), 1) or math.max(self:Health(), 1)
end

-- =========================
-- УРОН ПО БАШНЕ -> В КОРПУС
-- =========================

function ENT:CustomOnTakeDamage_BeforeDamage(dmginfo, hitgroup)
	if IsValid(self.TankBody) then
		local dmg = DamageInfo()
		dmg:SetDamage(dmginfo:GetDamage())
		dmg:SetAttacker(IsValid(dmginfo:GetAttacker()) and dmginfo:GetAttacker() or self)
		dmg:SetInflictor(IsValid(dmginfo:GetInflictor()) and dmginfo:GetInflictor() or self)
		dmg:SetDamageType(dmginfo:GetDamageType())
		dmg:SetDamagePosition(dmginfo:GetDamagePosition())
		dmg:SetDamageForce(dmginfo:GetDamageForce())

		self.TankBody:TakeDamageInfo(dmg)

		dmginfo:SetDamage(0)
		return
	end

	if self.ShieldEnabled then
		dmginfo:ScaleDamage(1 - self.ShieldDamageReduction)

		local hitPos = dmginfo:GetDamagePosition()
		if hitPos == vector_origin then
			hitPos = self:WorldSpaceCenter()
		end

		local effectdata = EffectData()
		effectdata:SetOrigin(hitPos)
		effectdata:SetScale(1)
		util.Effect("cball_bounce", effectdata)

		if math.random(1, 3) == 1 then
			VJ_EmitSound(self, "weapons/physcannon/energy_bounce1.wav", 70, math.random(95, 110))
		end
	end
end

-- =========================
-- EMP
-- =========================

function ENT:DoEMPBurst()
	local pos = self:WorldSpaceCenter()

	VJ_EmitSound(self, "ambient/levels/labs/electric_explosion1.wav", 90, 110)
	VJ_EmitSound(self, "weapons/physcannon/energy_disintegrate4.wav", 85, 100)

	local effectdata = EffectData()
	effectdata:SetOrigin(pos)
	effectdata:SetScale(2)
	util.Effect("cball_explode", effectdata, true, true)

	for _, ent in ipairs(ents.FindInSphere(pos, self.EMPRadius)) do
		if IsValid(ent) and ent ~= self and ent ~= self.TankBody then
			local dir = (ent:WorldSpaceCenter() - pos):GetNormal()

			if ent:IsNPC() or ent:IsPlayer() or ent:IsNextBot() then
				local dmg = DamageInfo()
				dmg:SetDamage(self.EMPDamage)
				dmg:SetAttacker(IsValid(self.TankBody) and self.TankBody or self)
				dmg:SetInflictor(self)
				dmg:SetDamageType(bit.bor(DMG_SHOCK, DMG_BLAST))
				dmg:SetDamagePosition(ent:WorldSpaceCenter())
				ent:TakeDamageInfo(dmg)

				if ent.SetVelocity then
					ent:SetVelocity(dir * 300 + Vector(0, 0, 120))
				end
			end

			local phys = ent:GetPhysicsObject()
			if IsValid(phys) then
				phys:ApplyForceCenter(dir * self.EMPPushForce)
			end
		end
	end
end

-- =========================
-- ЩИТ
-- =========================

function ENT:ActivateShield()
	if self.ShieldEnabled then return end

	self.ShieldEnabled = true

	VJ_EmitSound(self, "items/suitchargeok1.wav", 85, 90)
	VJ_EmitSound(self, "ambient/energy/zap9.wav", 80, 110)

	ParticleEffectAttach("electrical_arc_01_system", PATTACH_ABSORIGIN_FOLLOW, self, 0)

	self:DoEMPBurst()

	timer.Simple(self.ShieldDuration, function()
		if IsValid(self) then
			self.ShieldEnabled = false
			self:StopParticles()
			VJ_EmitSound(self, "ambient/energy/weld2.wav", 75, 90)
		end
	end)
end

-- =========================
-- БЕРСЕРК
-- =========================

function ENT:ActivateEnrage()
	if self.Enraged then return end
	self.Enraged = true

	VJ_EmitSound(self, "npc/strider/striderx_alert2.wav", 85, 120)
	VJ_EmitSound(self, "ambient/energy/zap7.wav", 80, 115)

	local fx = EffectData()
	fx:SetOrigin(self:WorldSpaceCenter())
	fx:SetScale(1.5)
	util.Effect("StunstickImpact", fx, true, true)
end

-- =========================
-- ДРОНЫ
-- =========================

function ENT:SpawnDrones()
	if self.DronesSpawned then return end
	self.DronesSpawned = true

	if not self.DroneClasses or #self.DroneClasses == 0 then
		print("[jaguarb Boss Tank] DroneClasses пустой!")
		return
	end

	for i = 1, self.DroneSpawnCount do
		local class = self.DroneClasses[((i - 1) % #self.DroneClasses) + 1]

		if not class or not isstring(class) then
			print("[jaguarb Boss Tank] Неверный класс дрона:", class)
			continue
		end

		local drone = ents.Create(class)
		if not IsValid(drone) then
			print("[jaguarb Boss Tank] Не удалось создать дрон:", class)
			continue
		end

		local offset = self:GetRight() * (i == 1 and 120 or -120) + self:GetForward() * -40 + Vector(0,0,25)

		drone:SetPos(self:GetPos() + offset)
		drone:SetAngles(self:GetAngles())
		drone:Spawn()
		drone:Activate()

		VJ_EmitSound(self, "npc/scanner/scanner_nearmiss2.wav", 80, 120)
	end
end

-- =========================
-- БАЛЛИСТИКА
-- =========================

function ENT:GetArtilleryVelocity(startPos, targetEnt)
	if not IsValid(targetEnt) then return nil end

	local targetPos = targetEnt:GetPos() + targetEnt:OBBCenter()

	local targetVel = vector_origin
	if targetEnt.GetVelocity then
		targetVel = targetEnt:GetVelocity()
	end

	local diffNow = targetPos - startPos
	local flatDist = Vector(diffNow.x, diffNow.y, 0):Length()

	local flightTime = math.Clamp(flatDist / 900, 1.1, 2.2)

	targetPos = targetPos + Vector(targetVel.x, targetVel.y, 0) * (flightTime * 0.45)

	local diff = targetPos - startPos
	local gravity = 600

	local vel = Vector(
		diff.x / flightTime,
		diff.y / flightTime,
		(diff.z / flightTime) + (0.5 * gravity * flightTime)
	)

	vel = vel + self:GetForward() * 120
	return vel
end

function ENT:DoMuzzleEffects()
	VJ_EmitSound(self, "weapons/physcannon/superphys_launch1.wav", 85, self:VJ_DecideSoundPitch(105, 115))
	VJ_EmitSound(self, "ambient/energy/zap1.wav", 80, self:VJ_DecideSoundPitch(110, 120))

	ParticleEffectAttach("electrical_arc_01_system", PATTACH_POINT_FOLLOW, self, 1)
	timer.Simple(0.15, function()
		if IsValid(self) then
			self:StopParticles()
		end
	end)

	local att = self:GetAttachment(1)
	if att then
		local muzzlelight = ents.Create("light_dynamic")
		if IsValid(muzzlelight) then
			muzzlelight:SetKeyValue("brightness", "5")
			muzzlelight:SetKeyValue("distance", "180")
			muzzlelight:Fire("Color", "80 220 255")
			muzzlelight:SetPos(att.Pos)
			muzzlelight:SetLocalAngles(self:GetAngles())
			muzzlelight:Spawn()
			muzzlelight:Activate()
			muzzlelight:SetParent(self)
			muzzlelight:Fire("TurnOn", "", 0)
			muzzlelight:Fire("Kill", "", 0.08)
			self:DeleteOnRemove(muzzlelight)
		end
	end
end

function ENT:FireShell(offset)
	if not IsValid(self:GetEnemy()) then return end

	local shellClass = self.Tank_Shell_Entity or "obj_vj_rocket"
	local shell = ents.Create(shellClass)
	if not IsValid(shell) then return end

	local att = self:GetAttachment(1)
	local startPos
	if att then
		startPos = att.Pos + self:GetRight() * offset
	else
		startPos = self:GetPos() + self:GetForward() * 60 + self:GetUp() * 110 + self:GetRight() * offset
	end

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

	local vel = self:GetArtilleryVelocity(startPos, self:GetEnemy())
	if not vel then
		shell:Remove()
		return
	end

	phys:Wake()
	phys:EnableGravity(true)
	phys:SetVelocity(vel)

	shell:SetAngles(vel:Angle())
	self:DoMuzzleEffects()
end

-- =========================
-- ЗАЛП
-- =========================

function ENT:FireBarrage()
	if not IsValid(self:GetEnemy()) then return end

	local offsets = {0, -18, 18}

	for i = 1, #offsets do
		timer.Simple((i - 1) * self.BarrageDelay, function()
			if IsValid(self) and IsValid(self:GetEnemy()) then
				self:FireShell(offsets[i])
			end
		end)
	end
end

-- =========================
-- ФАЗЫ
-- =========================

function ENT:CustomOnThink()
	if CurTime() < ((self.SpawnTime or 0) + 1) then return end

	local hp = IsValid(self.TankBody) and self.TankBody:Health() or self:Health()
	local maxHp = self.MaxHPStored or math.max(hp, 1)
	local frac = hp / maxHp

	-- Щит + EMP только один раз
	if frac <= self.ShieldHealthThreshold and not self.ShieldEnabled and not self.ShieldUsed then
		self.ShieldUsed = true
		self:ActivateShield()
	end

	-- Берсерк
	if frac <= self.EnrageHealthThreshold and not self.Enraged then
		self:ActivateEnrage()
	end

	-- Дроны
	if frac <= self.DroneHealthThreshold and not self.DronesSpawned then
		self:SpawnDrones()
	end

	-- Залп
	if frac <= self.BarrageHealthThreshold then
		self.BarrageEnabled = true
	end

	-- Если корпус умер, башня тоже
	if IsValid(self.TankBody) and self.TankBody:Health() <= 0 then
		self:TakeDamage(999999, self.TankBody, self.TankBody)
	end
end

-- =========================
-- АТАКА
-- =========================

function ENT:CustomAttack()
	if not IsValid(self:GetEnemy()) then return end
	if self.VJ_IsBeingControlled then return end
	if not self.Tank_FacingTarget then return end

	local dist = self:GetEnemy():GetPos():Distance(self:GetPos())
	if dist > 5000 or dist < 300 then return end

	local delay = self.Tank_Shell_NextFireTime
	if self.Enraged then
		delay = delay * self.EnrageFireRateMul
	end

	if CurTime() < (self.NextArtilleryShot or 0) then return end
	self.NextArtilleryShot = CurTime() + delay

	if self.BarrageEnabled then
		self:FireBarrage()
	else
		self:FireShell(0)
	end
end
-- All functions and variables are located inside the base files. It can be found in the GitHub Repository: https://github.com/DrVrej/VJ-Base
