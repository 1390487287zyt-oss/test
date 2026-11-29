AddCSLuaFile("shared.lua")
include('shared.lua')

ENT.Model = {"models/gflvj/ksso/T-42TyphonN_turret.mdl"}
ENT.VJ_NPC_Class = {"CLASS_KSSO"}

ENT.Tank_Shell_SpawnPos = Vector(200,0,136)
ENT.Tank_Shell_DynamicLightPos = Vector(200,0,0)
ENT.Tank_Shell_MuzzleFlashPos = Vector(200,0,136)
ENT.Tank_Shell_ParticlePos = Vector(200,0,136)
ENT.Tank_AngleDiffuseNumber = 0
ENT.Tank_UseNegativeAngleDiffuseNumber = false
ENT.Tank_AngleDiffuseGeneralNumber = 2.5
ENT.Tank_UsesRightAngles = false
ENT.Tank_NotFacingTargetShootPos = 100

-- =========================
-- TYPHON LEVIATHAN MK. II / БАШНЯ
-- =========================
ENT.BossPhase = 1
ENT.NextPhaseCheckT = 0

-- Рельсотрон
ENT.NextRailgunT = 0
ENT.RailgunCooldown_Phase = {
	[1] = 3.8,
	[2] = 3.2,
	[3] = 2.5,
	[4] = 1.8
}

ENT.RailgunDamage_Phase = {
	[1] = 80,
	[2] = 130,
	[3] = 180,
	[4] = 230
}

ENT.RailgunRange = 6000
ENT.RailgunSound = "weapons/physcannon/superphys_launch1.wav"
ENT.RailgunChargeSound = "ambient/energy/zap7.wav"

-- Ракеты
ENT.MissileShellEntity = "obj_vj_rocket"
ENT.NextMissileT = 0
ENT.MissileReload_Phase = {
	[1] = 14,
	[2] = 10,
	[3] = 7,
	[4] = 5
}

ENT.MissileCount_Phase = {
	[1] = 6,
	[2] = 12,
	[3] = 16,
	[4] = 24
}

ENT.MissileBarrageDelay = 0.08
ENT.MissileSound = "weapons/rpg/rocketfire1.wav"

util.AddNetworkString("vj_ksso_t42typhone_shooteffects")

function ENT:StartShootEffects()
	net.Start("vj_ksso_t42typhone_shooteffects")
	net.WriteEntity(self)
	net.Broadcast()
end

-- =========================
-- ПОИСК КОРПУСА / ФАЗА
-- =========================
function ENT:GetBossOwner()
	if IsValid(self.TankBody) then return self.TankBody end
	if IsValid(self:GetOwner()) then return self:GetOwner() end
	if IsValid(self:GetParent()) then return self:GetParent() end
	return self
end

function ENT:GetBossHealthFrac()
	local owner = self:GetBossOwner()

	if IsValid(owner) and owner.GetMaxHealth then
		local maxhp = owner:GetMaxHealth()
		if maxhp and maxhp > 0 then
			return owner:Health() / maxhp
		end
	end

	return 1
end

function ENT:CheckBossPhase()
	if CurTime() < (self.NextPhaseCheckT or 0) then return end
	self.NextPhaseCheckT = CurTime() + 0.25

	local frac = self:GetBossHealthFrac()

	if frac <= 0.15 then
		self.BossPhase = 4
	elseif frac <= 0.40 then
		self.BossPhase = 3
	elseif frac <= 0.70 then
		self.BossPhase = 2
	else
		self.BossPhase = 1
	end
end

-- =========================
-- РЕЛЬСОТРОН
-- =========================
function ENT:FireRailgun()
	if CurTime() < (self.NextRailgunT or 0) then return end

	local enemy = self:GetEnemy()
	if not IsValid(enemy) then return end

	local att = self:GetAttachment(1)
	if not att then return end

	local dist = enemy:GetPos():Distance(self:GetPos())
	if dist > (self.RailgunRange or 6000) then return end

	self.NextRailgunT = CurTime() + (self.RailgunCooldown_Phase[self.BossPhase] or 3.8)

	local startPos = att.Pos
	local targetPos = enemy:GetPos() + enemy:OBBCenter()
	local dir = (targetPos - startPos):GetNormalized()

	self:EmitSound(self.RailgunChargeSound or "ambient/energy/zap7.wav", 100, 90)

	timer.Simple(0.25, function()
		if not IsValid(self) then return end
		if not IsValid(enemy) then return end

		local att2 = self:GetAttachment(1)
		if not att2 then return end

		local startPos2 = att2.Pos
		local targetPos2 = enemy:GetPos() + enemy:OBBCenter()
		local dir2 = (targetPos2 - startPos2):GetNormalized()

		local tr = util.TraceLine({
			start = startPos2,
			endpos = startPos2 + dir2 * (self.RailgunRange or 6000),
			filter = self
		})

		local hitPos = tr.HitPos

		self:EmitSound("ambient/explosions/explode_4.wav", 110, 75)
		self:EmitSound("weapons/physcannon/superphys_launch1.wav", 105, 65)

		self:StartShootEffects()

		local ed = EffectData()
		ed:SetStart(startPos2)
		ed:SetOrigin(hitPos)
		ed:SetEntity(self)
		ed:SetAttachment(1)
		util.Effect("ToolTracer", ed, true, true)

		local ed2 = EffectData()
		ed2:SetOrigin(hitPos)
		ed2:SetScale(1.5)
		util.Effect("Explosion", ed2, true, true)



		if IsValid(tr.Entity) then
			local dmg = DamageInfo()
			dmg:SetDamage(self.RailgunDamage_Phase[self.BossPhase] or 180)
			dmg:SetAttacker(self)
			dmg:SetInflictor(self)
			dmg:SetDamageType(bit.bor(DMG_BLAST, DMG_SHOCK))
			dmg:SetDamagePosition(hitPos)
			dmg:SetDamageForce(dir2 * 50000)

			tr.Entity:TakeDamageInfo(dmg)
		end

		local muzzlelight = ents.Create("light_dynamic")
		if IsValid(muzzlelight) then
			muzzlelight:SetKeyValue("brightness", "8")
			muzzlelight:SetKeyValue("distance", "320")
			muzzlelight:Fire("Color", "80 220 255")
			muzzlelight:SetPos(startPos2)
			muzzlelight:SetLocalAngles(self:GetAngles())
			muzzlelight:Spawn()
			muzzlelight:Activate()
			muzzlelight:SetParent(self)
			muzzlelight:Fire("TurnOn", "", 0)
			muzzlelight:Fire("Kill", "", 0.09)
			self:DeleteOnRemove(muzzlelight)
		end

		ParticleEffectAttach("vj_bms_turret_full", PATTACH_POINT_FOLLOW, self, 1)
		timer.Simple(0.25, function()
			if IsValid(self) then self:StopParticles() end
		end)

		util.ScreenShake(self:GetPos(), 12, 90, 0.5, 1200)
	end)
end

-- =========================
-- НАВЕСНЫЕ РАКЕТЫ
-- =========================
function ENT:GetMissileArtilleryVelocity(startPos, targetEnt)
	if not IsValid(targetEnt) then return nil end

	local targetPos = targetEnt:GetPos() + targetEnt:OBBCenter()

	local targetVel = vector_origin
	if targetEnt.GetVelocity then
		targetVel = targetEnt:GetVelocity()
	end

	local diffNow = targetPos - startPos
	local flatDist = Vector(diffNow.x, diffNow.y, 0):Length()

	local flightTime = math.Clamp(flatDist / 900, 1.1, 2.4)

	targetPos = targetPos + Vector(targetVel.x, targetVel.y, 0) * (flightTime * 0.35)
	targetPos = targetPos + Vector(math.random(-320, 320), math.random(-320, 320), 0)

	local diff = targetPos - startPos
	local gravity = 600

	local vel = Vector(
		diff.x / flightTime,
		diff.y / flightTime,
		(diff.z / flightTime) + (0.5 * gravity * flightTime)
	)

	vel = vel + self:GetForward() * 100
	return vel
end

function ENT:FireMissileBarrage()
	if CurTime() < (self.NextMissileT or 0) then return end

	local enemy = self:GetEnemy()
	if not IsValid(enemy) then return end

	local count = self.MissileCount_Phase[self.BossPhase] or 8
	local reload = self.MissileReload_Phase[self.BossPhase] or 10

	self.NextMissileT = CurTime() + reload

	self:EmitSound(self.MissileSound, 105, 85)

	for i = 1, count do
		timer.Simple((i - 1) * (self.MissileBarrageDelay or 0.08), function()
			if not IsValid(self) or not IsValid(enemy) then return end

			local shell = ents.Create(self.MissileShellEntity or "obj_vj_rocket")
			if not IsValid(shell) then return end

			local side = (i % 2 == 0) and 1 or -1
			local row = math.floor((i - 1) / 4)

			local startPos = self:GetPos()
				+ self:GetForward() * (70 + row * 8)
				+ self:GetRight() * side * (90 + (i % 4) * 20)
				+ self:GetUp() * (120 + row * 8)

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

-- =========================
-- АТАКА
-- =========================
function ENT:CustomAttack()
	if not IsValid(self:GetEnemy()) then return end
	if self.VJ_IsBeingControlled then return end

	self:CheckBossPhase()

	local enemyDistance = self:GetEnemy():GetPos():Distance(self:GetPos())

	if self.Tank_FacingTarget and enemyDistance <= 6000 then
		self:FireRailgun()
	end

	if enemyDistance <= 5200 then
		self:FireMissileBarrage()
	end
end

-- All functions and variables are located inside the base files. It can be found in the GitHub Repository: https://github.com/DrVrej/VJ-Base