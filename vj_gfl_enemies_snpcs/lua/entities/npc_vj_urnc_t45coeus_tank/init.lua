AddCSLuaFile("shared.lua")
include('shared.lua')

ENT.Model = {"models/gflvj/ksso/t45coeus_chassis.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want
ENT.StartHealth = 2000

ENT.VJ_NPC_Class = {"CLASS_URNC"}

function ENT:CustomOnInitialize()
	self.PlayerFriendly = true
	self.FollowPlayer = true
	self.FollowPlayerCloseDistance = 350
	self.DisableMakingSelfEnemyToNPCs = true

	self.HasIdleSounds = true
	self.HasAlertSounds = true
	self.HasCombatIdleSounds = true
	self.HasPainSounds = true

	timer.Simple(0.2, function()
		if not IsValid(self) then return end

		for _, ent in ipairs(ents.FindInSphere(self:GetPos(), 250)) do
			if IsValid(ent) and ent:GetClass() == self.Tank_GunnerENT then
				ent.PlayerFriendly = true
				ent.VJ_NPC_Class = self.VJ_NPC_Class
				ent:SetOwner(self)
				ent.TankBody = self

				-- НЕ включай FollowPlayer у башни
				ent.FollowPlayer = false
				ent.DisableMakingSelfEnemyToNPCs = true
			end
		end
	end)
end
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
ENT.SoundTbl_SoundTrack = {"vj_killzone2/music/backuptheme.wav"}

ENT.MainSoundPitch = VJ.SET(95, 105)
ENT.MainSoundPitchStatic = true
ENT.HasSoundTrack = true -- Does the SNPC have a sound track?

ENT.GeneralSoundLevel = 90
ENT.IdleSoundLevel = 90
ENT.AlertSoundLevel = 95
ENT.CombatIdleSoundLevel = 90
ENT.PainSoundLevel = 95
ENT.DeathSoundLevel = 100
ENT.Tank_GunnerENT = "npc_vj_urnc_t45coeus_tankg"
ENT.Tank_CollisionBoundSize = 90
ENT.Tank_CollisionBoundUp = 100
ENT.Tank_AngleDiffuseNumber = 0
util.AddNetworkString("vj_urnc_t45coeus_spawneffects")
util.AddNetworkString("vj_urnc_t45coeus_moveeffects")
-- =========================
-- РЕАЛЬНАЯ СКОРОСТЬ ТАНКА
-- =========================
ENT.Tank_DrivingSpeed = 300   -- было 100 → теперь быстрее
ENT.Tank_TurningSpeed = 2.5   -- поворот быстрее

function ENT:StartSpawnEffects()
	net.Start("vj_urnc_t45coeus_spawneffects")
	net.WriteEntity(self)
	net.Broadcast()
end

function ENT:StartMoveEffects()
	net.Start("vj_urnc_t45coeus_moveeffects")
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
function ENT:CustomOnInitialize()
	self.PlayerFriendly = true
	self.FollowPlayer = true
	self.FollowPlayerCloseDistance = 350
	self.DisableMakingSelfEnemyToNPCs = true

	timer.Simple(0.2, function()
		if not IsValid(self) then return end

		for _, ent in ipairs(ents.FindInSphere(self:GetPos(), 250)) do
			if IsValid(ent) and ent:GetClass() == self.Tank_GunnerENT then
				ent.PlayerFriendly = true
				ent.VJ_NPC_Class = self.VJ_NPC_Class
				ent:SetOwner(self)
				ent:SetParent(self)

				-- если база использует TankBody
				ent.TankBody = self
			end
		end
	end)
end

-- All functions and variables are located inside the base files. It can be found in the GitHub Repository: https://github.com/DrVrej/VJ-Base