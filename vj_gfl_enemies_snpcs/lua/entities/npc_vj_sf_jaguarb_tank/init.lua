AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.Model = {"models/gflvj/sf/sf_jaguar_tank_chassis.mdl"}
ENT.StartHealth = 2000

ENT.VJ_NPC_Class = {"CLASS_SF"}

ENT.Tank_GunnerENT = "npc_vj_sf_jaguarb_tankg"
ENT.Tank_CollisionBoundSize = 90
ENT.Tank_CollisionBoundUp = 100
ENT.Tank_AngleDiffuseNumber = 0

-- =========================
-- РЕАЛЬНАЯ СКОРОСТЬ ТАНКА
-- =========================
ENT.Tank_DrivingSpeed = 200   -- было 100 → теперь быстрее
ENT.Tank_TurningSpeed = 2.5   -- поворот быстрее

util.AddNetworkString("vj_sf_jaguarb_tank_spawneffects")
util.AddNetworkString("vj_sf_jaguarb_tank_moveeffects")

function ENT:StartSpawnEffects()
	net.Start("vj_sf_jaguarb_tank_spawneffects")
	net.WriteEntity(self)
	net.Broadcast()
end

function ENT:StartMoveEffects()
	net.Start("vj_sf_jaguarb_tank_moveeffects")
	net.WriteEntity(self)
	net.Broadcast()
end

function ENT:GetNearDeathSparkPositions()
	local randpos = math.random(1, 7)
	if randpos == 1 then
		return self.Spark1:SetLocalPos(self:GetPos() + self:GetForward() * 100 + self:GetUp() * 60)
	elseif randpos == 2 then
		return self.Spark1:SetLocalPos(self:GetPos() + self:GetForward() * 30 + self:GetUp() * 60)
	elseif randpos == 5 then
		return self.Spark1:SetLocalPos(self:GetPos() + self:GetForward() * 10 + self:GetUp() * 60 + self:GetRight() * 50)
	elseif randpos == 6 then
		return self.Spark1:SetLocalPos(self:GetPos() + self:GetForward() * 80 + self:GetUp() * 60 + self:GetRight() * -50)
	elseif randpos == 7 then
		return self.Spark1:SetLocalPos(self:GetPos() + self:GetForward() * -20 + self:GetUp() * 60 + self:GetRight() * -30)
	end
end

-- =====================================
-- ИНИЦИАЛИЗАЦИЯ
-- =====================================

function ENT:CustomOnInitialize()
	self.TurretLinked = false
	self.LinkedTurret = nil
	self.NextTurretLinkCheck = 0
	self.SpawnTime = CurTime()
end

-- =====================================
-- ПОИСК / ПРИВЯЗКА БАШНИ
-- =====================================

function ENT:LinkTurretToBody()
	for _, ent in ipairs(ents.FindInSphere(self:GetPos(), 300)) do
		if IsValid(ent) and ent ~= self and ent:GetClass() == self.Tank_GunnerENT then
			ent.TankBody = self
			ent.LinkedToBody = true
			ent.MaxHPStored = math.max(self:Health(), 1)
			ent:SetHealth(math.max(self:Health(), 1))

			self.LinkedTurret = ent
			self.TurretLinked = true
			return ent
		end
	end
	return nil
end

-- =====================================
-- THINK
-- =====================================

function ENT:CustomOnThink()
	-- Пытаемся найти и привязать башню после спавна
	if (not IsValid(self.LinkedTurret)) and CurTime() >= (self.NextTurretLinkCheck or 0) then
		self.NextTurretLinkCheck = CurTime() + 0.5
		self:LinkTurretToBody()
	end

	-- Если башня есть, постоянно поддерживаем ссылку и HP
	if IsValid(self.LinkedTurret) then
		self.LinkedTurret.TankBody = self
		self.LinkedTurret.LinkedToBody = true

		-- Башня должна знать максимум HP корпуса
		self.LinkedTurret.MaxHPStored = math.max(self.StartHealth or self:Health(), 1)

		-- Синхронизируем текущее HP, чтобы не было странностей у VJ
		self.LinkedTurret:SetHealth(math.max(self:Health(), 1))
	end
end

-- =====================================
-- СМЕРТЬ / УДАЛЕНИЕ
-- =====================================

function ENT:CustomOnKilled(dmginfo, hitgroup)
	if IsValid(self.LinkedTurret) then
		self.LinkedTurret.TankBody = nil
		self.LinkedTurret:TakeDamage(999999, self, self)
	end
end

function ENT:CustomOnRemove()
	if IsValid(self.LinkedTurret) then
		self.LinkedTurret.TankBody = nil
		self.LinkedTurret:TakeDamage(999999, self, self)
	end
end