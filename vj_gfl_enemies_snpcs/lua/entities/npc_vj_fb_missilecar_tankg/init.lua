AddCSLuaFile("shared.lua")
include('shared.lua')

ENT.Model = {"models/gflvj/fb/fb_missilecar_tank_turret.mdl"}
ENT.VJ_NPC_Class = {"CLASS_FB"}

-- ====== Sound File Paths ====== --
ENT.SoundTbl_Alert = {
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/288.wav",
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/294.wav",
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/295.wav",
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/296.wav",
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/297.wav"
}

ENT.SoundTbl_CombatIdle = {
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/impossibility_to_execute_an_order/v2/302.wav",
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/executing_an_order/v2/298.wav",
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/executing_an_order/v2/299.wav",
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/executing_an_order/v2/300.wav",
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/executing_an_order/v2/301.wav"
}

ENT.SoundTbl_Suppressing = ENT.SoundTbl_CombatIdle

ENT.SoundTbl_DangerSight = {
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/288.wav",
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/294.wav",
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/295.wav",
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/296.wav",
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/297.wav"
}

ENT.SoundTbl_WeaponReload = {
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/292.wav",
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/293.wav"
}

ENT.SoundTbl_KilledEnemy = {
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/executing_an_order/v2/301.wav"
}

ENT.SoundTbl_Pain = {
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/burning/v2/291.wav"
}

ENT.SoundTbl_Death = {
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/burning/v2/289.wav",
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/burning/v2/290.wav",
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/burning/v2/291.wav"
}

ENT.MainSoundPitch = VJ.SET(100, 100)
ENT.MainSoundPitchStatic = true

ENT.Tank_Shell_SpawnPos = Vector(61,0,231)
ENT.Tank_Shell_DynamicLightPos = Vector(61,0,231)
ENT.Tank_Shell_MuzzleFlashPos = Vector(61,0,231)
ENT.Tank_Shell_ParticlePos = Vector(61,0,231)
ENT.Tank_AngleDiffuseNumber = 0
ENT.Tank_UseNegativeAngleDiffuseNumber = false
ENT.Tank_AngleDiffuseGeneralNumber = 2.5
ENT.Tank_UsesRightAngles = false
ENT.Tank_NotFacingTargetShootPos = 100

-- =========================
-- РСЗО
-- =========================
ENT.MissileShellEntity = "obj_vj_rocket"

ENT.RocketCount = 10
ENT.RocketDelay = 0.18
ENT.RocketReload = 10
ENT.RocketMinDistance = 450
ENT.RocketMaxDistance = 7000

ENT.RocketSpread = 320
ENT.RocketSpeedDivisor = 950
ENT.NextRocketBarrage = 0

ENT.RocketFireSound = "weapons/rpg/rocketfire1.wav"
ENT.RocketReloadSound = "vehicles/tank_readyfire1.wav"

util.AddNetworkString("vj_fb_missilecar_tank_shooteffects")

function ENT:StartShootEffects()
	net.Start("vj_fb_missilecar_tank_shooteffects")
	net.WriteEntity(self)
	net.Broadcast()
end

-- =========================
-- БАЛЛИСТИКА РАКЕТ
-- =========================
function ENT:GetRocketVelocity(startPos, targetPos)
	local diff = targetPos - startPos
	local flatDist = Vector(diff.x, diff.y, 0):Length()

	local flightTime = math.Clamp(flatDist / (self.RocketSpeedDivisor or 950), 1.1, 2.8)
	local gravity = 600

	local vel = Vector(
		diff.x / flightTime,
		diff.y / flightTime,
		(diff.z / flightTime) + (0.5 * gravity * flightTime)
	)

	return vel
end

-- =========================
-- ПОЗИЦИИ ШАХТ РСЗО
-- 10 ракет = 2 ряда по 5 шахт
-- =========================
function ENT:GetRocketLaunchPos(i)
	local index = i - 1

	-- 5 шахт в ширину
	local col = index % 5

	-- 2 ряда по высоте
	local row = math.floor(index / 5)

	-- центр пакета шахт
	local basePos =
		self:GetPos()
		+ self:GetForward() * 61
		+ self:GetUp() * 231

	-- смещение по ширине пакета
	local rightOffset = (col - 2) * 22

	-- верхний/нижний ряд шахт
	local upOffset = row * -22

	return basePos
		+ self:GetRight() * rightOffset
		+ self:GetUp() * upOffset
end

-- =========================
-- ЗАЛП РСЗО
-- =========================
function ENT:FireRocketBarrage()
	if CurTime() < (self.NextRocketBarrage or 0) then return end

	local enemy = self:GetEnemy()
	if not IsValid(enemy) then return end

	local dist = self:GetPos():Distance(enemy:GetPos())
	if dist < (self.RocketMinDistance or 450) then return end
	if dist > (self.RocketMaxDistance or 7000) then return end

	self.NextRocketBarrage = CurTime() + (self.RocketReload or 10)

	self:EmitSound(self.RocketFireSound, 105, 85)
	self:StartShootEffects()

	for i = 1, (self.RocketCount or 10) do
		timer.Simple((i - 1) * (self.RocketDelay or 0.18), function()
			if not IsValid(self) then return end
			if not IsValid(enemy) then return end

			local rocket = ents.Create(self.MissileShellEntity or "obj_vj_rocket")
			if not IsValid(rocket) then return end

			local startPos = self:GetRocketLaunchPos(i)

			local targetVel = vector_origin
			if enemy.GetVelocity then
				targetVel = enemy:GetVelocity()
			end

			local targetPos = enemy:GetPos()
				+ enemy:OBBCenter()
				+ Vector(targetVel.x, targetVel.y, 0) * 0.35
				+ Vector(
					math.random(-(self.RocketSpread or 320), self.RocketSpread or 320),
					math.random(-(self.RocketSpread or 320), self.RocketSpread or 320),
					0
				)

			local vel = self:GetRocketVelocity(startPos, targetPos)

			rocket:SetPos(startPos)
			rocket:SetAngles(vel:Angle())

			if rocket.SetOwner then
				rocket:SetOwner(self)
			end

			rocket:Spawn()
			rocket:Activate()
			rocket:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)

			local phys = rocket:GetPhysicsObject()
			if IsValid(phys) then
				phys:Wake()
				phys:EnableGravity(true)
				phys:EnableDrag(false)
				phys:SetVelocity(vel)
			else
				rocket:SetVelocity(vel)
			end

			local ed = EffectData()
			ed:SetOrigin(startPos)
			util.Effect("MuzzleFlash", ed, true, true)

			self:EmitSound(self.RocketFireSound, 100, math.random(88, 105))
		end)
	end

	timer.Simple((self.RocketCount or 10) * (self.RocketDelay or 0.18) + 0.4, function()
		if IsValid(self) then
			self:EmitSound(self.RocketReloadSound, 85, 95)
		end
	end)
end

-- =========================
-- АТАКА
-- =========================
function ENT:CustomAttack()
	if not IsValid(self:GetEnemy()) then return end
	if self.VJ_IsBeingControlled then return end

	local enemyDistance = self:GetEnemy():GetPos():Distance(self:GetPos())

	if self.Tank_FacingTarget and enemyDistance <= (self.RocketMaxDistance or 7000) then
		self:FireRocketBarrage()
	end
end


-- All functions and variables are located inside the base files. It can be found in the GitHub Repository: https://github.com/DrVrej/VJ-Base