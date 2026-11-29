AddCSLuaFile("shared.lua")
include('shared.lua')

ENT.Model = {"models/gflvj/ksso/T-42TyphonN_chassis.mdl"}
ENT.StartHealth = 10000

ENT.VJ_NPC_Class = {"CLASS_KSSO"}

ENT.Tank_GunnerENT = "npc_vj_ksso_t42typhone_tankg"
ENT.Tank_CollisionBoundSize = 90
ENT.Tank_CollisionBoundUp = 100
ENT.Tank_AngleDiffuseNumber = 0

-- =========================
-- ОЗВУЧКА
-- =========================
ENT.HasIdleSounds = true
ENT.HasAlertSounds = true
ENT.HasCombatIdleSounds = true
ENT.HasPainSounds = true

ENT.SoundTbl_Alert = {
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/288.wav",
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/294.wav"
}

ENT.SoundTbl_CombatIdle = {
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/executing_an_order/v2/298.wav"
}

ENT.SoundTbl_Pain = {
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/burning/v2/291.wav"
}

ENT.SoundTbl_Death = {
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/burning/v2/289.wav"
}

ENT.SoundTbl_Spawn = {
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/288.wav",
	"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/executing_an_order/v2/298.wav"
}

ENT.MainSoundPitch = VJ.SET(95, 105)
ENT.MainSoundPitchStatic = true
ENT.GeneralSoundLevel = 95
ENT.IdleSoundLevel = 90
ENT.AlertSoundLevel = 100
ENT.CombatIdleSoundLevel = 95
ENT.PainSoundLevel = 100
ENT.DeathSoundLevel = 105

-- =========================
-- СКОРОСТЬ / ФАЗЫ
-- =========================
ENT.BossPhase = 1
ENT.NextBossThinkT = 0

ENT.Tank_DrivingSpeed_Phase = {
	[1] = 230,
	[2] = 270,
	[3] = 330,
	[4] = 280
}

ENT.Tank_TurningSpeed_Phase = {
	[1] = 2.4,
	[2] = 2.8,
	[3] = 3.3,
	[4] = 1.8
}

ENT.Tank_DrivingSpeed = 230
ENT.Tank_TurningSpeed = 2.4

-- =========================
-- ЩИТ
-- =========================
ENT.BossShieldActive = false
ENT.BossShieldDamageScale = 0.20
ENT.BossShieldDuration = 8
ENT.BossShieldCooldown = 24
ENT.NextBossShieldT = 0

-- =========================
-- ДЫМ
-- =========================
ENT.SmokeScreenUsed = false
ENT.SmokeScreenDuration = 8
ENT.SmokeScreenHealthThreshold = 0.40
ENT.SmokeScreenNoTargetTime = 8

-- =========================
-- ПОДДЕРЖКА
-- =========================
ENT.NextSupportCallT = 0
ENT.SupportCooldown = 28
ENT.SupportDroneCount = 3
ENT.SupportDroneClass = "npc_vj_sf_scout_drone"

util.AddNetworkString("vj_ksso_t42typhone_spawneffects")
util.AddNetworkString("vj_ksso_t42typhone_moveeffects")

function ENT:CustomOnInitialize()
	self:SetMaxHealth(self.StartHealth or 10000)

	self.BossPhase = 1
	self.Tank_DrivingSpeed = self.Tank_DrivingSpeed_Phase[1]
	self.Tank_TurningSpeed = self.Tank_TurningSpeed_Phase[1]

	timer.Simple(0.4, function()
		if IsValid(self) then
			self:PlaySpawnSound()
		end
	end)
end

function ENT:PlaySpawnSound()
	if not self.SoundTbl_Spawn then return end

	local snd = self.SoundTbl_Spawn[math.random(#self.SoundTbl_Spawn)]
	VJ_EmitSound(self, snd, 100, self:VJ_DecideSoundPitch(95, 105))
end

function ENT:StartSpawnEffects()
	net.Start("vj_ksso_t42typhone_spawneffects")
	net.WriteEntity(self)
	net.Broadcast()
end

function ENT:StartMoveEffects()
	net.Start("vj_ksso_t42typhone_moveeffects")
	net.WriteEntity(self)
	net.Broadcast()
end

function ENT:GetNearDeathSparkPositions()
	local randpos = math.random(1,7)
	if randpos == 1 then return self.Spark1:SetLocalPos(self:GetPos() + self:GetForward()*100 + self:GetUp()*60) else
	if randpos == 2 then return self.Spark1:SetLocalPos(self:GetPos() + self:GetForward()*30 + self:GetUp()*60) end
	if randpos == 5 then return self.Spark1:SetLocalPos(self:GetPos() + self:GetForward()*10 + self:GetUp()*60 + self:GetRight()*50) end
	if randpos == 6 then return self.Spark1:SetLocalPos(self:GetPos() + self:GetForward()*80 + self:GetUp()*60 + self:GetRight()*-50) end
	if randpos == 7 then return self.Spark1:SetLocalPos(self:GetPos() + self:GetForward()*-20 + self:GetUp()*60 + self:GetRight()*-30) end
	end
end

-- =========================
-- ФАЗЫ
-- =========================
function ENT:SetBossPhase(phase)
	if self.BossPhase == phase then return end

	self.BossPhase = phase
	self.Tank_DrivingSpeed = self.Tank_DrivingSpeed_Phase[phase] or self.Tank_DrivingSpeed
	self.Tank_TurningSpeed = self.Tank_TurningSpeed_Phase[phase] or self.Tank_TurningSpeed

	local ed = EffectData()
	ed:SetOrigin(self:GetPos() + self:GetUp() * 90)
	util.Effect("Explosion", ed, true, true)

	util.ScreenShake(self:GetPos(), 10, 80, 1, 1400)

	if phase == 2 then
		self:EmitSound("vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/294.wav", 100, 100)

	elseif phase == 3 then
		self:EmitSound("vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/executing_an_order/v2/298.wav", 100, 100)
		self:CallSupport()

	elseif phase == 4 then
		self:EmitSound("vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/burning/v2/291.wav", 105, 95)
		self:ActivateBossShield()
	end
end

function ENT:CheckBossPhase()
	local hpFrac = self:Health() / self:GetMaxHealth()

	if hpFrac <= 0.15 then
		self:SetBossPhase(4)
	elseif hpFrac <= 0.40 then
		self:SetBossPhase(3)
	elseif hpFrac <= 0.70 then
		self:SetBossPhase(2)
	else
		self:SetBossPhase(1)
	end
end

-- =========================
-- ЩИТ
-- =========================
function ENT:ActivateBossShield()
	if self.BossShieldActive then return end
	if CurTime() < (self.NextBossShieldT or 0) then return end

	self.BossShieldActive = true
	self.NextBossShieldT = CurTime() + self.BossShieldCooldown

	self:EmitSound("items/suitchargeok1.wav", 100, 70)

	local ed = EffectData()
	ed:SetOrigin(self:GetPos() + self:GetUp() * 80)
	util.Effect("cball_explode", ed, true, true)

	timer.Simple(self.BossShieldDuration, function()
		if IsValid(self) then
			self.BossShieldActive = false
			self:EmitSound("items/suitchargeno1.wav", 90, 85)
		end
	end)
end

function ENT:BossShieldThink()
	if self.BossPhase < 4 then return end

	if not self.BossShieldActive and CurTime() >= (self.NextBossShieldT or 0) then
		self:ActivateBossShield()
	end

	if self.BossShieldActive then
		local ed = EffectData()
		ed:SetOrigin(self:GetPos() + self:GetUp() * 90 + VectorRand() * 80)
		util.Effect("AR2Impact", ed, true, true)
	end
end

function ENT:CustomOnTakeDamage_BeforeDamage(dmginfo, hitgroup)
	if self.BossShieldActive then
		dmginfo:ScaleDamage(self.BossShieldDamageScale or 0.20)

		local ed = EffectData()
		ed:SetOrigin(dmginfo:GetDamagePosition())
		util.Effect("cball_bounce", ed, true, true)

		if math.random(1, 3) == 1 then
			self:EmitSound("weapons/physcannon/energy_bounce1.wav", 85, 120)
		end
	end
end

-- =========================
-- ДЫМОВАЯ ЗАВЕСА
-- =========================
function ENT:DeploySmokeScreen()
	if self.SmokeScreenUsed then return end
	self.SmokeScreenUsed = true

	self:EmitSound("weapons/smokegrenade/sg_explode.wav", 100, 85)

	self.VJ_NoTarget = true

	for _, npc in ipairs(ents.GetAll()) do
		if IsValid(npc) and npc:IsNPC() and npc.GetEnemy and npc:GetEnemy() == self then
			npc:SetEnemy(nil)
		end
	end

	timer.Simple(self.SmokeScreenNoTargetTime or 8, function()
		if IsValid(self) then
			self.VJ_NoTarget = false
		end
	end)

	local base = self:GetPos() + Vector(0,0,45)

	for i = 1, 12 do
		timer.Simple(i * 0.1, function()
			if not IsValid(self) then return end

			local side = (i % 2 == 0) and 1 or -1
			local pos = base
				+ self:GetRight() * side * math.random(160, 320)
				+ self:GetForward() * math.random(-220, 260)
				+ Vector(0,0,20)

			local smoke = ents.Create("env_smokestack")
			if not IsValid(smoke) then return end

			smoke:SetPos(pos)
			smoke:SetKeyValue("InitialState", "1")
			smoke:SetKeyValue("BaseSpread", "140")
			smoke:SetKeyValue("SpreadSpeed", "55")
			smoke:SetKeyValue("Speed", "80")
			smoke:SetKeyValue("StartSize", "45")
			smoke:SetKeyValue("EndSize", "180")
			smoke:SetKeyValue("Rate", "65")
			smoke:SetKeyValue("JetLength", "140")
			smoke:SetKeyValue("Twist", "8")
			smoke:SetKeyValue("SmokeMaterial", "particle/particle_smokegrenade")
			smoke:SetKeyValue("rendercolor", "170 170 170")
			smoke:SetKeyValue("renderamt", "180")
			smoke:Spawn()
			smoke:Activate()
			smoke:Fire("TurnOn", "", 0)
			smoke:Fire("Kill", "", self.SmokeScreenDuration or 8)
		end)
	end
end

-- =========================
-- ПОДДЕРЖКА
-- =========================
function ENT:CallSupport()
	if CurTime() < (self.NextSupportCallT or 0) then return end
	self.NextSupportCallT = CurTime() + (self.SupportCooldown or 28)

	local enemy = self:GetEnemy()
	if not IsValid(enemy) then return end

	self:EmitSound("vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/executing_an_order/v2/298.wav", 100, 100)

	for i = 1, (self.SupportDroneCount or 3) do
		local drone = ents.Create(self.SupportDroneClass or "npc_vj_sf_scout_drone")
		if IsValid(drone) then
			local side = (i % 2 == 0) and 1 or -1

			local basePos = self:GetPos()
				+ self:GetRight() * side * math.random(220, 420)
				+ self:GetForward() * math.random(-260, 260)
				+ Vector(0,0,500)

			local tr = util.TraceLine({
				start = basePos,
				endpos = basePos - Vector(0,0,3000),
				filter = self
			})

			local spawnPos = tr.Hit and (tr.HitPos + Vector(0,0,90)) or basePos

			drone:SetPos(spawnPos)
			drone:SetAngles(self:GetAngles())
			drone:Spawn()
			drone:Activate()

			if drone.SetEnemy then
				drone:SetEnemy(enemy)
			end
		end
	end
end

-- =========================
-- THINK
-- =========================
function ENT:CustomOnThink()
	if self.Dead then return end
	if CurTime() < (self.NextBossThinkT or 0) then return end
	self.NextBossThinkT = CurTime() + 0.1

	self:CheckBossPhase()
	self:BossShieldThink()

	local hpFrac = self:Health() / self:GetMaxHealth()

	if hpFrac <= (self.SmokeScreenHealthThreshold or 0.40) then
		self:DeploySmokeScreen()
	end

	if self.BossPhase >= 3 then
		self:CallSupport()
	end
end
-- All functions and variables are located inside the base files. It can be found in the GitHub Repository: https://github.com/DrVrej/VJ-Base