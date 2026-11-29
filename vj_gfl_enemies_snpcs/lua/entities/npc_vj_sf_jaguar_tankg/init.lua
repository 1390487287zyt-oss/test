AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.Model = {"models/gflvj/sf/sf_jaguar_tank_turret.mdl"}
ENT.VJ_NPC_Class = {"CLASS_SF"}

-- Позиции выстрела
ENT.Tank_Shell_SpawnPos = Vector(15,45,105)
ENT.Tank_Shell_DynamicLightPos = Vector(15,45,105)
ENT.Tank_Shell_MuzzleFlashPos = Vector(15,45,105)
ENT.Tank_Shell_ParticlePos = Vector(15,45,105)

ENT.Tank_AngleDiffuseNumber = 0
ENT.Tank_UseNegativeAngleDiffuseNumber = false
ENT.Tank_AngleDiffuseGeneralNumber = 2.5
ENT.Tank_UsesRightAngles = false
ENT.Tank_NotFacingTargetShootPos = 100

-- Включаем shell-атаку VJ Base
ENT.Tank_HasShellAttack = true
ENT.Tank_Shell_Entity = "obj_vj_rocket" -- Если будет плохо работать, лучше сделать свой shell entity
ENT.Tank_Shell_Damage = 80
ENT.Tank_Shell_RadiusDamage = 150
ENT.Tank_Shell_Speed = 1 -- не так важен, мы вручную задаём velocity
ENT.Tank_Shell_TimeUntilFire = 1
ENT.Tank_Shell_NextFireTime = 4
ENT.Tank_Shell_FireMin = 200
ENT.Tank_Shell_FireMax = 5000

util.AddNetworkString("vj_sf_jaguar_tank_shooteffects")

function ENT:StartShootEffects()
	net.Start("vj_sf_jaguar_tank_shooteffects")
	net.WriteEntity(self)
	net.Broadcast()
end

-- Эффекты выстрела
function ENT:Tank_OnFireShell(status, shell)
	if status == "BeforeFire" then
		self:StartShootEffects()
		VJ_EmitSound(self, "vj_underhell/snpc/pmc_sentry_gun/shoot1.wav", 90, self:VJ_DecideSoundPitch(100, 110))

		ParticleEffectAttach("vj_bms_turret_full", PATTACH_POINT_FOLLOW, self, 1)
		timer.Simple(0.3, function()
			if IsValid(self) then
				self:StopParticles()
			end
		end)

		local muzzlelight = ents.Create("light_dynamic")
		if IsValid(muzzlelight) then
			muzzlelight:SetKeyValue("brightness", "4")
			muzzlelight:SetKeyValue("distance", "120")
			muzzlelight:Fire("Color", "255 150 60")
			muzzlelight:SetPos(self:GetAttachment(1).Pos)
			muzzlelight:SetLocalAngles(self:GetAngles())
			muzzlelight:Spawn()
			muzzlelight:Activate()
			muzzlelight:SetParent(self)
			muzzlelight:Fire("TurnOn", "", 0)
			muzzlelight:Fire("Kill", "", 0.07)
			self:DeleteOnRemove(muzzlelight)
		end
	end

	-- Здесь задаём снаряду навесную траекторию
	if status == "OnSpawn" then
		if not IsValid(shell) then return true end

		local enemy = self:GetEnemy()
		if not IsValid(enemy) then return true end

		local phys = shell:GetPhysicsObject()
		if not IsValid(phys) then return true end

		local startPos = shell:GetPos()
		local endPos = enemy:GetPos() + enemy:OBBCenter()

		-- Можно чуть-чуть предугадывать движение цели
		if enemy.GetVelocity then
			endPos = endPos + enemy:GetVelocity() * 0.35
		end

		local diff = endPos - startPos
		local flat = Vector(diff.x, diff.y, 0)
		local flatDist = flat:Length()

		-- Гравитация Source для phys-объектов обычно около 600
		local gravity = 600

		-- Чем больше time, тем выше дуга
		local time = math.Clamp(flatDist / 700, 1.2, 3.2)

		local vel = Vector(
			diff.x / time,
			diff.y / time,
			(diff.z / time) + (0.5 * gravity * time)
		)

		phys:Wake()
		phys:EnableGravity(true)
		phys:SetVelocity(vel)

		shell:SetAngles(vel:Angle())

		-- Возвращаем true, чтобы базовая прямолинейная velocity не перезаписала нашу
		return true
	end
end

-- Если хочешь оставить ручную атаку, то лучше запускать shell, а не FireBullets
function ENT:CustomAttack()
	if IsValid(self:GetEnemy()) && !self.VJ_IsBeingControlled then
		local enemyDistance = self:GetEnemy():GetPos():Distance(self:GetPos())
		if self.Tank_FacingTarget && enemyDistance <= 5000 && enemyDistance >= 200 then
			if CurTime() > (self.NextArtilleryShot or 0) then
				self.NextArtilleryShot = CurTime() + 4
				self:Tank_FireShell()
			end
		end
	end
end
-- All functions and variables are located inside the base files. It can be found in the GitHub Repository: https://github.com/DrVrej/VJ-Base
