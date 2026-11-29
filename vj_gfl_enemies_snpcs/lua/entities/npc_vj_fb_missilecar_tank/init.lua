AddCSLuaFile("shared.lua")
include('shared.lua')

ENT.Model = {"models/gflvj/fb/fb_missilecar_tank_Chassis.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want
ENT.StartHealth = 2000

ENT.VJ_NPC_Class = {"CLASS_FB"}

-- =========================
-- ОЗВУЧКА ТАНКА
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

ENT.MainSoundPitch = VJ.SET(95, 105)
ENT.MainSoundPitchStatic = true
ENT.GeneralSoundLevel = 90
ENT.IdleSoundLevel = 90
ENT.AlertSoundLevel = 95
ENT.CombatIdleSoundLevel = 90
ENT.PainSoundLevel = 95
ENT.DeathSoundLevel = 100
ENT.Tank_GunnerENT = "npc_vj_fb_missilecar_tankg"
ENT.Tank_CollisionBoundSize = 90
ENT.Tank_CollisionBoundUp = 100
ENT.Tank_AngleDiffuseNumber = 0
util.AddNetworkString("vj_fb_missilecar_tank_spawneffects")
util.AddNetworkString("vj_fb_missilecar_tank_moveeffects")

-- =========================
-- РЕАЛЬНАЯ СКОРОСТЬ ТАНКА
-- =========================
ENT.Tank_DrivingSpeed = 180   -- было 100 → теперь быстрее
ENT.Tank_TurningSpeed = 2.5   -- поворот быстрее
-- =========================
-- ДЫМОВАЯ ЗАВЕСА ПРИ НИЗКОМ HP
-- =========================
ENT.SmokeScreenHealthThreshold = 0.35 -- 35% HP
ENT.SmokeScreenUsed = false
ENT.SmokeScreenDuration = 8
ENT.SmokeScreenPuffs = 24

function ENT:StartSpawnEffects()
	net.Start("vj_fb_missilecar_tank_spawneffects")
	net.WriteEntity(self)
	net.Broadcast()
end

function ENT:StartMoveEffects()
	net.Start("vj_fb_missilecar_tank_moveeffects")
	net.WriteEntity(self)
	net.Broadcast()
end

function ENT:GetNearDeathSparkPositions()
	local randpos = math.random(1,7)
	if randpos == 1 then return self.Spark1:SetLocalPos(self:GetPos() +self:GetForward()*100 +self:GetUp()*60) else
	if randpos == 2 then return self.Spark1:SetLocalPos(self:GetPos() +self:GetForward()*30 +self:GetUp()*60) end
	--if randpos == 3 then return self.Spark1:SetLocalPos(self.WhiteLight1:GetPos()) end 
	--if randpos == 4 then return self.Spark1:SetLocalPos(self.WhiteLight2:GetPos()) end
	if randpos == 5 then return self.Spark1:SetLocalPos(self:GetPos() +self:GetForward()*10 +self:GetUp()*60 +self:GetRight()*50) end
	if randpos == 6 then return self.Spark1:SetLocalPos(self:GetPos() +self:GetForward()*80 +self:GetUp()*60 +self:GetRight()*-50) end
	if randpos == 7 then return self.Spark1:SetLocalPos(self:GetPos() +self:GetForward()*-20 +self:GetUp()*60 +self:GetRight()*-30) end
	end
end
function ENT:DeploySmokeScreen()
	if self.SmokeScreenUsed then return end
	self.SmokeScreenUsed = true

	self:EmitSound("weapons/smokegrenade/sg_explode.wav", 95, 90)

	-- =========================
	-- ВРЕМЕННЫЙ NO TARGET
	-- =========================
	self.IsSmokeHidden = true
	self.VJ_NoTarget = true
	self:SetNoDraw(false)

	-- Сбрасываем агро NPC
	for _, npc in ipairs(ents.GetAll()) do
		if IsValid(npc) and npc:IsNPC() then
			if npc.GetEnemy and npc:GetEnemy() == self then
				npc:SetEnemy(nil)
			end
		end
	end

	timer.Simple(self.SmokeScreenNoTargetTime or 8, function()
		if not IsValid(self) then return end

		self.IsSmokeHidden = false
		self.VJ_NoTarget = false
	end)

	-- =========================
	-- ДЫМ
	-- =========================
	local base = self:GetPos() + Vector(0, 0, 15)

	for i = 1, 10 do
		timer.Simple(i * 0.12, function()
			if not IsValid(self) then return end

			local side = (i % 2 == 0) and 1 or -1

			local pos = base
				+ self:GetRight() * side * math.random(120, 260)
				+ self:GetForward() * math.random(-160, 220)
				+ Vector(0, 0, 20)

			local smoke = ents.Create("env_smokestack")
			if not IsValid(smoke) then return end

			smoke:SetPos(pos)
			smoke:SetKeyValue("InitialState", "1")
			smoke:SetKeyValue("BaseSpread", "120")
			smoke:SetKeyValue("SpreadSpeed", "45")
			smoke:SetKeyValue("Speed", "70")
			smoke:SetKeyValue("StartSize", "35")
			smoke:SetKeyValue("EndSize", "140")
			smoke:SetKeyValue("Rate", "55")
			smoke:SetKeyValue("JetLength", "120")
			smoke:SetKeyValue("Twist", "5")
			smoke:SetKeyValue("SmokeMaterial", "particle/particle_smokegrenade")
			smoke:SetKeyValue("rendercolor", "180 180 180")
			smoke:SetKeyValue("renderamt", "170")

			smoke:Spawn()
			smoke:Activate()

			smoke:Fire("TurnOn", "", 0)
			smoke:Fire("Kill", "", self.SmokeScreenDuration or 8)
		end)
	end
end

function ENT:CustomOnThink()
	if self.Dead then return end

	if not self.SmokeScreenUsed then
		local maxHP = self.StartHealth or 2500
		local hpFrac = self:Health() / maxHP

		if hpFrac <= (self.SmokeScreenHealthThreshold or 0.35) then
			self:DeploySmokeScreen()
		end
	end
end

function ENT:OnRemove()
	timer.Remove("armata_smokescreen_" .. self:EntIndex())
end
-- All functions and variables are located inside the base files. It can be found in the GitHub Repository: https://github.com/DrVrej/VJ-Base