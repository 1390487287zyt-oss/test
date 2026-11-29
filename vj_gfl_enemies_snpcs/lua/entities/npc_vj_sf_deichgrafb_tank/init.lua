AddCSLuaFile("shared.lua")
include('shared.lua')

ENT.Model = {"models/gflvj/sf/sf_deichgraf_tank_Chassis.mdl"}
ENT.StartHealth = 2500

ENT.VJ_NPC_Class = {"CLASS_SF"}

ENT.Tank_GunnerENT = "npc_vj_sf_deichgrafb_tankg"
ENT.Tank_CollisionBoundSize = 90
ENT.Tank_CollisionBoundUp = 100
ENT.Tank_AngleDiffuseNumber = 0

-- =========================
-- ФАЗЫ И СКОРОСТЬ ГУСЕНИЦ
-- =========================
ENT.BossPhase = 1

ENT.Tank_DrivingSpeed_Phase = { [1]=200, [2]=240, [3]=310, [4]=260 }
ENT.Tank_TurningSpeed_Phase = { [1]=2.5, [2]=2.8, [3]=3.3, [4]=1.7 }

ENT.Tank_DrivingSpeed = 200
ENT.Tank_TurningSpeed = 2.5

-- =========================
-- СИЛОВОЕ ПОЛЕ
-- =========================
ENT.HasBossShield = true
ENT.BossShieldActive = false
ENT.BossShieldEndT = 0
ENT.BossShieldDuration = 8
ENT.BossShieldDamageScale = 0.15
ENT.NextBossShieldT = 0
ENT.BossShieldCooldown = 22

-- =========================
-- ДРОНЫ
-- =========================
ENT.NextSupportCallT = 0

ENT.DroneSpawnCount = 2
ENT.DroneClasses = {
	"npc_vj_sf_scout_drone"
}
function ENT:CustomOnInitialize()
	self:SetMaxHealth(self.StartHealth or 2500)
end

function ENT:SetPhase(p)
	if self.BossPhase == p then return end
	self.BossPhase = p

	self.Tank_DrivingSpeed = self.Tank_DrivingSpeed_Phase[p]
	self.Tank_TurningSpeed = self.Tank_TurningSpeed_Phase[p]

	local ed = EffectData()
	ed:SetOrigin(self:GetPos() + self:GetUp()*80)
	util.Effect("Explosion", ed, true, true)

	if p == 4 then
		self:ActivateShield()
	end
end

function ENT:CheckPhase()
	local f = self:Health()/self:GetMaxHealth()
	if f <= 0.15 then self:SetPhase(4)
	elseif f <= 0.35 then self:SetPhase(3)
	elseif f <= 0.65 then self:SetPhase(2)
	else self:SetPhase(1) end
end

-- =========================
-- ЩИТ
-- =========================
function ENT:ActivateShield()
	if self.BossShieldActive then return end
	self.BossShieldActive = true
	self.BossShieldEndT = CurTime() + self.BossShieldDuration
end

function ENT:ShieldThink()
	if not self.BossShieldActive then return end

	if CurTime() >= self.BossShieldEndT then
		self.BossShieldActive = false
	end
end

function ENT:CustomOnTakeDamage_BeforeDamage(dmginfo)
	if self.BossShieldActive then
		dmginfo:ScaleDamage(self.BossShieldDamageScale)
	end
end

-- =========================
-- ДРОНЫ
-- =========================
function ENT:CallSupport()
	if self.BossPhase < 3 then return end
	if CurTime() < self.NextSupportCallT then return end
	self.NextSupportCallT = CurTime() + 25

	local enemy = self:GetEnemy()
	if not IsValid(enemy) then return end

	for i = 1, self.DroneSpawnCount do
		local class = self.DroneClasses[((i - 1) % #self.DroneClasses) + 1]
		local drone = ents.Create(class)
		if not IsValid(drone) then continue end

		local side = (i % 2 == 0) and 1 or -1

		local basePos = self:GetPos()
			+ self:GetRight() * side * 260
			+ self:GetForward() * -120
			+ Vector(0, 0, 500)

		local tr = util.TraceLine({
			start = basePos,
			endpos = basePos - Vector(0, 0, 3000),
			filter = self
		})

		local spawnPos = tr.Hit and (tr.HitPos + Vector(0, 0, 80)) or basePos

		drone:SetPos(spawnPos)
		drone:SetAngles(self:GetAngles())
		drone:Spawn()
		drone:Activate()

		if drone.SetEnemy then
			drone:SetEnemy(enemy)
		end

		if drone.SetVelocity then
			drone:SetVelocity(Vector(0, 0, -120))
		end
	end

	self:EmitSound("npc/scanner/scanner_nearmiss2.wav", 85, 120)
end

function ENT:CustomOnThink()
	self:CheckPhase()
	self:ShieldThink()
	self:CallSupport()
end