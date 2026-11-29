AddCSLuaFile("shared.lua")
include('shared.lua')

ENT.Model = {"models/gflvj/ksso/t45coeus_turret.mdl"}
ENT.VJ_NPC_Class = {"CLASS_URNC"}

ENT.PlayerFriendly = true
ENT.FollowPlayer = false
ENT.DisableMakingSelfEnemyToNPCs = true

ENT.Tank_Shell_SpawnPos = Vector(160,0,128)
ENT.Tank_Shell_DynamicLightPos = Vector(160,0,0)
ENT.Tank_Shell_MuzzleFlashPos = Vector(160,0,128)
ENT.Tank_Shell_ParticlePos = Vector(160,0,128)
ENT.Tank_AngleDiffuseNumber = 0
ENT.Tank_UseNegativeAngleDiffuseNumber = false
ENT.Tank_AngleDiffuseGeneralNumber = 2.5
ENT.Tank_UsesRightAngles = false
ENT.Tank_NotFacingTargetShootPos = 100

-- ================================
-- НАСТРОЙКИ ПУЛЕМЁТА
-- ================================
ENT.MG_Attachment = 1
ENT.MG_Spread = Vector(0.02, 0.02, 0)
ENT.MG_Damage = 8
ENT.MG_Force = 5

-- ================================
-- НАСТРОЙКИ ДЕСАНТА
-- ================================
ENT.CanDeployTroops = true
ENT.HasDeployedTroops = false
ENT.TroopCount = 0
ENT.TroopDeployDelay = 0.25
ENT.TroopDeployDistance = 2000

-- Замени на реальные классы своих солдат
ENT.TroopClasses = {
	--"npc_vj_sf_guard",
	--"npc_vj_sf_jaeger",
	--"npc_vj_sf_ripper",
	--"npc_vj_sf_ripper_support",
	--"npc_vj_sf_striker",
	--"npc_vj_sf_vespid"
	--"npc_vj_sf_aegis_myrmidon"
}

-- Локальные точки высадки относительно техники
ENT.TroopExitPoints = {
	Vector(-25,  150, 20),
	Vector(-25, -150, 20),
	Vector(-70,  150, 20),
	Vector(-70, -150, 20),
	Vector(-115,  150, 20),
	Vector(-115, -150, 20)
}

util.AddNetworkString("vj_urnc_t45coeus_shooteffects")

function ENT:StartShootEffects()
	net.Start("vj_urnc_t45coeus_shooteffects")
	net.WriteEntity(self)
	net.Broadcast()
end

-- ================================
-- ВСПОМОГАТЕЛЬНОЕ
-- ================================
function ENT:GetEnemyTargetPos()
	local enemy = self:GetEnemy()
	if not IsValid(enemy) then return nil end
	return enemy:GetPos() + enemy:OBBCenter()
end

function ENT:GetTroopExitPos(index)
	local localPos = self.TroopExitPoints[index] or Vector(-140, 0, 20)
	local worldPos = self:LocalToWorld(localPos)

	local tr = util.TraceHull({
		start = worldPos + Vector(0, 0, 24),
		endpos = worldPos,
		mins = Vector(-16, -16, 0),
		maxs = Vector(16, 16, 72),
		filter = self
	})

	if tr.Hit then
		return tr.HitPos + tr.HitNormal * 8
	end

	return worldPos
end

function ENT:SetupTroop(npc)
	if not IsValid(npc) or not npc:IsNPC() then return end

	-- Союз между техникой и солдатом
	npc:AddEntityRelationship(self, D_LI, 99)
	self:AddEntityRelationship(npc, D_LI, 99)

	-- Передаём цель солдату
	local enemy = self:GetEnemy()
	if IsValid(enemy) then
		npc:SetEnemy(enemy)
		npc:UpdateEnemyMemory(enemy, enemy:GetPos())

		if npc.SetLastPosition then
			npc:SetLastPosition(enemy:GetPos())
		end
	end
end

function ENT:DeploySingleTroop(index)
	local class = self.TroopClasses[((index - 1) % #self.TroopClasses) + 1]
	local pos = self:GetTroopExitPos(index)

	local npc = ents.Create(class)
	if not IsValid(npc) then return end

	npc:SetPos(pos)
	npc:SetAngles(self:GetAngles())
	npc:Spawn()
	npc:Activate()

	self:SetupTroop(npc)

	-- Лёгкий толчок наружу от техники
	local pushDir = (npc:GetPos() - self:GetPos()):GetNormalized()
	if pushDir:Length() <= 0 then
		pushDir = self:GetForward() * -1
	end

	if npc.SetVelocity then
		npc:SetVelocity(pushDir * 120)
	end

	debugoverlay.Cross(pos, 8, 3, Color(0, 255, 0), true)
end

function ENT:DeployTroops()
	if not self.CanDeployTroops or self.HasDeployedTroops then return end
	self.HasDeployedTroops = true

	for i = 1, self.TroopCount do
		timer.Simple((i - 1) * self.TroopDeployDelay, function()
			if IsValid(self) then
				self:DeploySingleTroop(i)
			end
		end)
	end
end

-- ================================
-- ПУЛЕМЁТ
-- ================================
function ENT:FireGun()
	local enemy = self:GetEnemy()
	if not IsValid(enemy) then return end

	local att = self:GetAttachment(self.MG_Attachment)
	if not att then return end

	local targetPos = enemy:GetPos() + enemy:OBBCenter()

	local Bullet = {}
	Bullet.Num = 1
	Bullet.Spread = self.MG_Spread
	Bullet.Damage = self.MG_Damage
	Bullet.Force = self.MG_Force
	Bullet.AmmoType = "SMG1"
	Bullet.Tracer = 1
	Bullet.TracerName = "vj_underhell_heavytracer"
	Bullet.Src = att.Pos
	Bullet.Dir = (targetPos - att.Pos):GetNormalized()

	self:FireBullets(Bullet)
	VJ_EmitSound(self, "vj_underhell/snpc/pmc_sentry_gun/shoot1.wav", 90, self:VJ_DecideSoundPitch(100, 110))

	ParticleEffectAttach("vj_bms_turret_full", PATTACH_POINT_FOLLOW, self, self.MG_Attachment)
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
		muzzlelight:SetPos(att.Pos)
		muzzlelight:SetLocalAngles(self:GetAngles())
		muzzlelight:Spawn()
		muzzlelight:Activate()
		muzzlelight:SetParent(self)
		muzzlelight:Fire("TurnOn", "", 0)
		muzzlelight:Fire("Kill", "", 0.07)
		self:DeleteOnRemove(muzzlelight)
	end
end

-- ================================
-- ОСНОВНАЯ АТАКА
-- ================================
function ENT:CustomAttack()
	local enemy = self:GetEnemy()
	if not IsValid(enemy) or self.VJ_IsBeingControlled then return end

	local enemyDistance = enemy:GetPos():Distance(self:GetPos())

	-- Высадка десанта при сближении, но только один раз
	if enemyDistance <= self.TroopDeployDistance and not self.HasDeployedTroops then
		self:DeployTroops()
	end

	-- Техника продолжает огневую поддержку
	if self.Tank_FacingTarget and enemyDistance <= 3000 then
		self:FireGun()
	end
end