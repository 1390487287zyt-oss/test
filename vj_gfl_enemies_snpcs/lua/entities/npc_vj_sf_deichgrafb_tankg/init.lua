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


-- Фазы (берём по HP корпуса)
ENT.BossPhase = 1
ENT.NextPhaseCheckT = 0

-- КД
ENT.NextMainGunT = 0
ENT.NextMissileT = 0

ENT.MainGunCooldown = { [1]=1.4, [2]=1.0, [3]=0.65, [4]=0.45 }
ENT.MissileCooldown = { [2]=8, [3]=5, [4]=3.2 }

ENT.MainGunDamage = { [1]=12, [2]=16, [3]=20, [4]=24 }

ENT.MainGunSound = "weapons/mortar/mortar_fire1.wav"
ENT.ReloadSound = "vehicles/tank_readyfire1.wav"
ENT.MissileSound = "weapons/rpg/rocketfire1.wav"

util.AddNetworkString("vj_sf_deichgrafb_tank_shooteffects")

function ENT:StartShootEffects()
	net.Start("vj_sf_deichgrafb_tank_shooteffects")
	net.WriteEntity(self)
	net.Broadcast()
end

-- Владелец/родитель = шасси
function ENT:GetBossOwner()
	if IsValid(self:GetOwner()) then return self:GetOwner() end
	if IsValid(self:GetParent()) then return self:GetParent() end
	return self
end

function ENT:GetBossHealthFrac()
	local o = self:GetBossOwner()
	if IsValid(o) and o.GetMaxHealth then
		local m = o:GetMaxHealth()
		if m > 0 then return o:Health() / m end
	end
	return 1
end

function ENT:CheckPhase()
	if CurTime() < self.NextPhaseCheckT then return end
	self.NextPhaseCheckT = CurTime() + 0.25

	local f = self:GetBossHealthFrac()
	if f <= 0.15 then self.BossPhase = 4
	elseif f <= 0.35 then self.BossPhase = 3
	elseif f <= 0.65 then self.BossPhase = 2
	else self.BossPhase = 1 end
end

-- =========================
-- ОСНОВНОЕ ОРУДИЕ
-- =========================
function ENT:FireGun()
	if CurTime() < self.NextMainGunT then return end
	self.NextMainGunT = CurTime() + (self.MainGunCooldown[self.BossPhase] or 1.2)

	local enemy = self:GetEnemy()
	if not IsValid(enemy) then return end

	local att = self:GetAttachment(1)
	if not att then return end

	local Bullet = {}
	Bullet.Num = 1
	Bullet.Spread = Vector(math.random(-12,12), math.random(-12,12), math.random(-12,12))
	Bullet.Damage = self.MainGunDamage[self.BossPhase] or 12
	Bullet.Force = 8
	Bullet.AmmoType = "SMG1"
	Bullet.Tracer = 1
	Bullet.TracerName = "vj_underhell_heavytracer"
	Bullet.Src = att.Pos
	Bullet.Dir = (enemy:GetPos()+enemy:OBBCenter())-att.Pos

	self:FireBullets(Bullet)

	self:EmitSound(self.MainGunSound, 105, 82)
	timer.Simple(0.35, function()
		if IsValid(self) then self:EmitSound(self.ReloadSound, 90, 95) end
	end)

	self:StartShootEffects()

	ParticleEffectAttach("vj_bms_turret_full", PATTACH_POINT_FOLLOW, self, 1)
	timer.Simple(0.25, function() if IsValid(self) then self:StopParticles() end end)
end


-- =========================
-- РАКЕТНЫЙ ЗАЛП КАК У JAGUAR / НАВЕСОМ
-- =========================
ENT.MissileShellEntity = "obj_vj_rocket"
ENT.MissileBarrageDelay = 0.12

function ENT:GetMissileArtilleryVelocity(startPos, targetEnt)
	if not IsValid(targetEnt) then return nil end

	local targetPos = targetEnt:GetPos() + targetEnt:OBBCenter()

	local targetVel = vector_origin
	if targetEnt.GetVelocity then
		targetVel = targetEnt:GetVelocity()
	end

	local diffNow = targetPos - startPos
	local flatDist = Vector(diffNow.x, diffNow.y, 0):Length()

	local flightTime = math.Clamp(flatDist / 900, 1.1, 2.2)

	targetPos = targetPos + Vector(targetVel.x, targetVel.y, 0) * (flightTime * 0.35)

	-- Разброс по площади, чтобы залп не бил в одну точку
	targetPos = targetPos + Vector(math.random(-220, 220), math.random(-220, 220), 0)

	local diff = targetPos - startPos
	local gravity = 600

	local vel = Vector(
		diff.x / flightTime,
		diff.y / flightTime,
		(diff.z / flightTime) + (0.5 * gravity * flightTime)
	)

	return vel
end

function ENT:FireMissiles()
	if self.BossPhase < 2 then return end
	if CurTime() < self.NextMissileT then return end

	local enemy = self:GetEnemy()
	if not IsValid(enemy) then return end

	self.NextMissileT = CurTime() + (self.MissileCooldown[self.BossPhase] or 6)

	local count = 4
	if self.BossPhase == 3 then count = 6 end
	if self.BossPhase == 4 then count = 8 end

	self:EmitSound("weapons/rpg/rocketfire1.wav", 105, 85)

	for i = 1, count do
		timer.Simple((i - 1) * (self.MissileBarrageDelay or 0.12), function()
			if not IsValid(self) or not IsValid(enemy) then return end

			local shell = ents.Create(self.MissileShellEntity or "obj_vj_rocket")
			if not IsValid(shell) then return end

			local side = (i % 2 == 0) and 1 or -1

			local startPos = self:GetPos()
				+ self:GetForward() * 90
				+ self:GetRight() * side * 95
				+ self:GetUp() * 120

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
	if not IsValid(self:GetEnemy()) or self.VJ_IsBeingControlled then return end
	self:CheckPhase()

	local d = self:GetEnemy():GetPos():Distance(self:GetPos())
	if self.Tank_FacingTarget and d <= 3500 then
		self:FireGun()
	end
	if d <= 4500 then
		self:FireMissiles()
	end
end

-- All functions and variables are located inside the base files. It can be found in the GitHub Repository: https://github.com/DrVrej/VJ-Base
