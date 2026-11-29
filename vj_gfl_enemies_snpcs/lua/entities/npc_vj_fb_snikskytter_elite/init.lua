AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_Felade_Electric_pm.mdl"}
ENT.StartHealth = 300
ENT.VJ_NPC_Class = {"CLASS_FB"}

-- ====== Sound File Paths ====== --
ENT.SoundTbl_Alert = {"npc/bandit2/enemy_1.ogg","npc/bandit2/enemy_2.ogg","npc/bandit2/enemy_3.ogg","npc/bandit2/enemy_4.ogg","npc/bandit2/enemy_5.ogg","npc/bandit2/enemy_6.ogg","npc/bandit2/enemy_7.ogg","npc/bandit2/enemy_8.ogg","npc/bandit2/enemy_9.ogg","npc/bandit2/enemy_10.ogg","npc/bandit2/enemy_11.ogg","npc/bandit2/enemy_12.ogg"}
ENT.SoundTbl_Death = {"npc/bandit2/death_1.ogg","npc/bandit2/death_2.ogg","npc/bandit2/death_3.ogg","npc/bandit2/death_4.ogg","npc/bandit2/death_5.ogg","npc/bandit2/death_6.ogg","npc/bandit2/death_7.ogg"}
ENT.SoundTbl_Pain = {"npc/bandit2/hit_1.ogg","npc/bandit2/hit_2.ogg","npc/bandit2/hit_3.ogg","npc/bandit2/hit_4.ogg","npc/bandit2/hit_5.ogg","npc/bandit2/hit_6.ogg","npc/bandit2/hit_7.ogg"}
ENT.SoundTbl_CombatIdle = {"npc/bandit2/attack_1.ogg","npc/bandit2/attack_2.ogg","npc/bandit2/attack_3.ogg","npc/bandit2/attack_4.ogg","npc/bandit2/attack_5.ogg","npc/bandit2/attack_6.ogg","npc/bandit2/attack_7.ogg","npc/bandit2/attack_8.ogg","npc/bandit2/attack_9.ogg","npc/bandit2/attack_10.ogg","npc/bandit2/attack_11.ogg","npc/bandit2/attack_12.ogg","npc/bandit2/attack_13.ogg","npc/bandit2/attack_14.ogg","npc/bandit2/attack_15.ogg","npc/bandit2/detour_1.ogg","npc/bandit2/detour_2.ogg","npc/bandit2/detour_3.ogg","npc/bandit2/detour_4.ogg","npc/bandit2/detour_5.ogg","npc/bandit2/detour_6.ogg","npc/bandit2/detour_7.ogg","npc/bandit2/detour_8.ogg","npc/bandit2/detour_9.ogg","npc/bandit2/detour_10.ogg"}
ENT.SoundTbl_OnGrenadeSight = {"npc/bandit2/grenade_1.ogg","npc/bandit2/grenade_2.ogg","npc/bandit2/grenade_3.ogg"} 
ENT.SoundTbl_OnKilledEnemy = {"npc/bandit2/backup_1.ogg","npc/bandit2/backup_2.ogg","npc/bandit2/backup_3.ogg","npc/bandit2/backup_4.ogg","npc/bandit2/backup_5.ogg","npc/bandit2/backup_6.ogg"}
ENT.SoundTbl_Idle = {"npc/bandit2/idle_1.ogg","npc/bandit2/idle_2.ogg","npc/bandit2/idle_3.ogg","npc/bandit2/idle_4.ogg","npc/bandit2/idle_5.ogg","npc/bandit2/idle_6.ogg","npc/bandit2/idle_7.ogg","npc/bandit2/idle_8.ogg","npc/bandit2/idle_9.ogg","npc/bandit2/idle_10.ogg","npc/bandit2/idle_11.ogg","npc/bandit2/idle_12.ogg","npc/bandit2/idle_13.ogg","npc/bandit2/idle_14.ogg","npc/bandit2/idle_15.ogg","npc/bandit2/idle_16.ogg","npc/bandit2/idle_17.ogg","npc/bandit2/idle_18.ogg","npc/bandit2/idle_19.ogg","npc/bandit2/idle_20.ogg","npc/bandit2/idle_21.ogg","npc/bandit2/idle_22.ogg","npc/bandit2/idle_23.ogg","npc/bandit2/idle_24.ogg","npc/bandit2/idle_25.ogg","npc/bandit2/idle_26.ogg","npc/bandit2/idle_27.ogg","npc/bandit2/idle_28.ogg","npc/bandit2/idle_29.ogg","npc/bandit2/idle_30.ogg","npc/bandit2/idle_31.ogg","npc/bandit2/idle_32.ogg"}
ENT.SoundTbl_OnPlayerSights = {"npc/bandit2/meet_general_start_1.ogg","npc/bandit2/meet_general_start_2.ogg","npc/bandit2/meet_general_start_3.ogg"}
ENT.SoundTbl_OnPlayerSight2 = {"npc/bandit2/meet_general_stop_1.ogg","npc/bandit2/meet_general_stop_2.ogg","npc/bandit2/meet_general_stop_3.ogg","npc/bandit2/meet_general_wait_1.ogg","npc/bandit2/meet_general_wait_2.ogg","npc/bandit2/meet_general_wait_3.ogg","npc/bandit2/meet_general_wait_4.ogg","npc/bandit2/meet_general_wait_5.ogg"}
ENT.SoundTbl_OnPlayerSight3 = {"npc/bandit2/meet_general_stop_1.ogg","npc/bandit2/meet_general_stop_2.ogg","npc/bandit2/meet_general_stop_3.ogg"}
ENT.SoundTbl_Help = {"npc/bandit2/help_1.ogg","npc/bandit2/help_2.ogg","npc/bandit2/help_3.ogg","npc/bandit2/help_4.ogg","npc/bandit2/help_5.ogg","npc/bandit2/help_6.ogg","npc/bandit2/help_7.ogg"}
ENT.SoundTbl_GrenadeAttack = {"npc/bandit2/grenade_ready_1.ogg","npc/bandit2/grenade_ready_2.ogg","npc/bandit2/grenade_ready_3.ogg","npc/bandit2/grenade_ready_4.ogg","stalkerv2/grenade_ready_5.ogg","npc/bandit2/grenade_ready_6.ogg","npc/bandit2/grenade_ready_7.ogg"}
ENT.SoundTbl_AllyDeath = {"npc/bandit2/tolls_1.ogg","npc/bandit2/tolls_2.ogg","npc/bandit2/tolls_3.ogg","npc/bandit2/tolls_4.ogg","npc/bandit2/tolls_5.ogg"}
ENT.SoundTbl_LostEnemy = {"npc/bandit2/search_1.ogg","npc/bandit2/search_2.ogg","npc/bandit2/search_3.ogg","npc/bandit2/search_4.ogg","npc/bandit2/search_5.ogg","npc/bandit2/search_6.ogg","npc/bandit2/search_7.ogg","npc/bandit2/search_8.ogg","npc/bandit2/search_9.ogg","npc/bandit2/search_10.ogg","npc/bandit2/search_11.ogg","npc/bandit2/search_12.ogg","npc/bandit2/search_13.ogg","npc/bandit2/search_14.ogg","npc/bandit2/search_15.ogg","npc/bandit2/search_16.ogg","npc/bandit2/search_17.ogg","npc/bandit2/search_18.ogg","npc/bandit2/wait_1.ogg","npc/bandit2/wait_2.ogg","npc/bandit2/wait_3.ogg","npc/bandit2/wait_4.ogg","npc/bandit2/wait_5.ogg"}
ENT.SoundTbl_Investigate = {"npc/bandit2/relax_1.ogg","npc/bandit2/relax_2.ogg","npc/bandit2/relax_3.ogg"}
ENT.SoundTbl_WeaponReload = {
"npc/bandit2/attack_7.ogg"}

ENT.MainSoundPitch = VJ.SET(100, 100)
ENT.MainSoundPitchStatic = true


function ENT:Init()
	self:Give("weapon_vj_fb_rf")

	-- Elite Felagi-Snikskytter / электроснайпер
	self.IsFelagiEliteSniper = true

	self.EliteStabilityMax = 180
	self.EliteStability = self.EliteStabilityMax
	self.EliteStabilityBroken = false

	self.EliteCharging = false
	self.EliteShotReady = false
	self.EliteChargeEnd = 0
	self.EliteNextChargeT = CurTime() + math.Rand(5, 8)
	self.EliteChargeCooldown = 10

	self.EliteCloaked = false
	self.EliteRevealUntil = CurTime()
	self.EliteNextPulseT = 0
	self.EliteRelocateUntil = 0
    if GetConVar("vj_gfl_allyfb"):GetInt() > 0 then
		self.PlayerFriendly = true
		self.FollowPlayer = true
	else
		self.PlayerFriendly = false
		self.FollowPlayer = false
    end

	if GetConVar("vj_gfl_disabledeathainms"):GetInt() > 0 then
		self.HasDeathAnimation = false
	else
		self.HasDeathAnimation = true
	end
end

function ENT:OnInput(key, activator, caller, data)
	if key == "Impact" then
		VJ_EmitSound(self, "physics/body/body_medium_impact_soft"..math.random(1,7)..".wav", 75, 100)
	end
end

function ENT:OnWeaponChange(newWeapon, oldWeapon, invSwitch)
	if self:GetActiveWeapon():GetClass() == "weapon_vj_kz2_combatknife" then
		self:EmitSound("vj_killzone2/snpcs/helghast/Helghast_Shock_Trooper/takeoutknife_"..math.random(1,16)..".mp3", 100, 100, 100)
		VJ.STOPSOUND(self.CurrentSpeechSound)
		VJ.STOPSOUND(self.CurrentIdleSound)
	end
end



-- =========================================================
-- ELITE FELAGI-SNIKSKYTTER
-- Электроснайпер: cloak, charge shot, chain shock, decoy, stability
-- =========================================================

local ELITE_MIN_RANGE = 750
local ELITE_MAX_RANGE = 5200
local ELITE_CHARGE_TIME = 1.8
local ELITE_CLOAK_ALPHA = 105
local ELITE_DAMAGE_MULT = 1.75

local function EliteSpark(ent, scale)
	if not IsValid(ent) then return end
	local fx = EffectData()
	fx:SetOrigin(ent:WorldSpaceCenter())
	fx:SetEntity(ent)
	fx:SetScale(scale or 0.3)
	util.Effect("ManhackSparks", fx, true, true)
end

local function EliteLaser(sniper, targetPos)
	if not IsValid(sniper) then return end

	local startPos = sniper:GetShootPos()
	local wep = sniper:GetActiveWeapon()
	if IsValid(wep) then
		local att = wep:GetAttachment(1)
		if att and att.Pos then startPos = att.Pos end
	end

	local fx = EffectData()
	fx:SetStart(startPos)
	fx:SetOrigin(targetPos)
	fx:SetEntity(sniper)
	fx:SetScale(0.7)
	util.Effect("ToolTracer", fx, true, true)
end

function ENT:EliteSetCloak(state)
	state = state and true or false
	self.EliteCloaked = state

	self:SetRenderMode(RENDERMODE_TRANSALPHA)
	local wep = self:GetActiveWeapon()

	if state then
		self:SetMaterial("")
		self:SetColor(Color(255,255,255,ELITE_CLOAK_ALPHA))

		if IsValid(wep) then
			wep:SetRenderMode(RENDERMODE_TRANSALPHA)
			wep:SetMaterial("")
			wep:SetColor(Color(255,255,255,ELITE_CLOAK_ALPHA))
		end
	else
		self:SetMaterial("")
		self:SetColor(Color(255,255,255,255))

		if IsValid(wep) then
			wep:SetRenderMode(RENDERMODE_TRANSALPHA)
			wep:SetMaterial("")
			wep:SetColor(Color(255,255,255,255))
		end
	end
end

function ENT:EliteSetChargeVisibility(alpha)
	alpha = math.Clamp(alpha or 180, 0, 255)
	self:SetRenderMode(RENDERMODE_TRANSALPHA)
	self:SetMaterial("")
	self:SetColor(Color(255,255,255,alpha))

	local wep = self:GetActiveWeapon()
	if IsValid(wep) then
		wep:SetRenderMode(RENDERMODE_TRANSALPHA)
		wep:SetMaterial("")
		wep:SetColor(Color(255,255,255,alpha))
	end
end

function ENT:EliteReveal(seconds)
	self.EliteRevealUntil = CurTime() + (seconds or 3)
	self:EliteSetCloak(false)
end

function ENT:EliteHasClearShot(enemy)
	if not IsValid(enemy) then return false end
	local tr = util.TraceLine({
		start = self:GetShootPos(),
		endpos = enemy:WorldSpaceCenter(),
		filter = self,
		mask = MASK_SHOT
	})
	return (not tr.Hit) or tr.Entity == enemy
end

function ENT:EliteCanCharge()
	if self.EliteCharging or self.EliteShotReady then return false end
	if CurTime() < (self.EliteNextChargeT or 0) then return false end

	local enemy = self:GetEnemy()
	if not IsValid(enemy) then return false end

	local d = self:GetPos():Distance(enemy:GetPos())
	if d < ELITE_MIN_RANGE or d > ELITE_MAX_RANGE then return false end

	return self:EliteHasClearShot(enemy)
end

function ENT:EliteStartCharge()
	if not self:EliteCanCharge() then return end

	self.EliteCharging = true
	self.EliteShotReady = false
	self.EliteChargeEnd = CurTime() + ELITE_CHARGE_TIME

	-- Во время заряда становится заметнее: силуэт хорошо читается, но остаётся полупрозрачным.
	self.EliteCloaked = true
	self:EliteSetChargeVisibility(145)
	self:EmitSound("ambient/energy/force_field_loop1.wav", 66, 125, 0.25)
end

function ENT:EliteUpdateCharge()
	if not self.EliteCharging then return end

	local enemy = self:GetEnemy()
	if not IsValid(enemy) or not self:EliteHasClearShot(enemy) then
		self.EliteCharging = false
		self.EliteShotReady = false
		self.EliteNextChargeT = CurTime() + math.Rand(3,5)
		return
	end

	EliteLaser(self, enemy:EyePos())

	if CurTime() >= (self.EliteNextPulseT or 0) then
		self.EliteNextPulseT = CurTime() + 0.22
		EliteSpark(self, 0.18)
	end

	if CurTime() >= (self.EliteChargeEnd or 0) then
		self.EliteCharging = false
		self.EliteShotReady = true
		self:EliteReveal(2.6)
		self:EmitSound("ambient/energy/zap1.wav", 76, 115, 0.7)
	end
end

function ENT:EliteCreateDecoy()
	if not IsValid(self) then return end

	local decoy = ents.Create("prop_dynamic")
	if not IsValid(decoy) then return end

	decoy:SetModel(self:GetModel())
	decoy:SetPos(self:GetPos())
	decoy:SetAngles(self:GetAngles())
	decoy:SetRenderMode(RENDERMODE_TRANSALPHA)
	decoy:SetColor(Color(110,180,255,105))
	decoy:SetMaterial("models/effects/vol_light001")
	decoy:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
	decoy:Spawn()
	decoy:Activate()

	EliteSpark(decoy, 0.5)

	timer.Simple(2.5, function()
		if not IsValid(decoy) then return end
		EliteSpark(decoy, 0.9)
		decoy:EmitSound("ambient/energy/zap3.wav", 70, 120, 0.5)
		decoy:Remove()
	end)
end

function ENT:EliteRelocate()
	if CurTime() < (self.EliteRelocateUntil or 0) then return end
	self.EliteRelocateUntil = CurTime() + math.Rand(4,6)

	self:EliteCreateDecoy()
	self:EliteSetCloak(true)

	if self.SetSchedule then
		self:SetSchedule(SCHED_RUN_RANDOM)
	end
end

function ENT:EliteStabilityBreak()
	if self.EliteStabilityBroken then return end
	self.EliteStabilityBroken = true
	self.EliteStability = 0

	EliteSpark(self, 1.8)
	self:EmitSound("ambient/energy/weld2.wav", 85, 90, 1)

	-- Аварийная EMP-вспышка: небольшой урон + замедление игроков рядом.
	for _, ent in ipairs(ents.FindInSphere(self:GetPos(), 260)) do
		if ent ~= self and IsValid(ent) and (ent:IsPlayer() or ent:IsNPC()) then
			local dmg = DamageInfo()
			dmg:SetDamage(8)
			dmg:SetDamageType(DMG_SHOCK)
			dmg:SetAttacker(self)
			dmg:SetInflictor(self)
			ent:TakeDamageInfo(dmg)

			if ent:IsPlayer() then
				local oldWalk = ent:GetWalkSpeed()
				local oldRun = ent:GetRunSpeed()
				ent:SetWalkSpeed(math.max(80, oldWalk * 0.55))
				ent:SetRunSpeed(math.max(120, oldRun * 0.55))

				timer.Simple(1.8, function()
					if IsValid(ent) then
						ent:SetWalkSpeed(oldWalk)
						ent:SetRunSpeed(oldRun)
					end
				end)
			end
		end
	end
end

function ENT:CustomOnThink_AIEnabled()
	local enemy = self:GetEnemy()

	if not IsValid(enemy) then
		if CurTime() > (self.EliteRevealUntil or 0) then
			self:EliteSetCloak(true)
		end
		return
	end

	local d = self:GetPos():Distance(enemy:GetPos())

	if self.EliteCharging then
		self.EliteCloaked = true
		self:EliteSetChargeVisibility(145)
	elseif d > 550 and CurTime() > (self.EliteRevealUntil or 0) and not self.EliteShotReady then
		self:EliteSetCloak(true)
	else
		self:EliteSetCloak(false)
	end

	-- VJ/оружие иногда восстанавливает рендер-параметры.
	-- Пока cloak активен, принудительно синхронизируем NPC и винтовку.
	if self.EliteCloaked and not self.EliteCharging then
		self:EliteSetCloak(true)
	end

	if self.EliteCharging then
		self:EliteUpdateCharge()
	elseif self:EliteCanCharge() then
		self:EliteStartCharge()
	end
end

function ENT:OnDamaged(dmginfo, hitgroup, status)
	if status ~= "PostDamage" then return end

	self:EliteReveal(3.5)

	-- Сильное попадание сбивает заряд и заставляет элитника менять позицию.
	if dmginfo:GetDamage() >= 40 then
		self.EliteCharging = false
		self.EliteShotReady = false
		self.EliteNextChargeT = CurTime() + math.Rand(3.5,5)

		timer.Simple(0, function()
			if IsValid(self) then self:EliteRelocate() end
		end)
	end
end

if SERVER and not _G.GFL_FelagiEliteSniperHookInstalled then
	_G.GFL_FelagiEliteSniperHookInstalled = true

	hook.Add("EntityTakeDamage", "GFL_FelagiEliteSniperSystem", function(target, dmginfo)
		if not IsValid(target) then return end

		-- Stability самого элитного снайпера.
		if target.IsFelagiEliteSniper and not target.EliteStabilityBroken then
			local raw = dmginfo:GetDamage()
			dmginfo:ScaleDamage(0.72)
			target.EliteStability = math.max(0, (target.EliteStability or 0) - raw)

			if target.EliteStability <= 0 then
				target:EliteStabilityBreak()
			end
		end

		local attacker = dmginfo:GetAttacker()
		if not IsValid(attacker) or not attacker.IsFelagiEliteSniper then return end

		-- Обычные попадания больше не сбрасывают маскировку.
		-- Раскрываем элитника только когда действительно сработал заряженный выстрел.
		if not attacker.EliteShotReady then return end

		attacker:EliteReveal(2.8)

		local dist = attacker:GetPos():Distance(target:GetPos())
		if dist < ELITE_MIN_RANGE then return end

		attacker.EliteShotReady = false
		attacker.EliteNextChargeT =
			CurTime() + (attacker.EliteChargeCooldown or 10) + math.Rand(-1,2)

		dmginfo:ScaleDamage(ELITE_DAMAGE_MULT)
		dmginfo:SetDamageType(bit.bor(dmginfo:GetDamageType(), DMG_SHOCK))

		-- Цепной электрический разряд максимум по двум дополнительным целям.
		local chained = 0
		for _, victim in ipairs(ents.FindInSphere(target:GetPos(), 250)) do
			if chained >= 2 then break end

			if victim ~= target and victim ~= attacker and IsValid(victim)
			and (victim:IsPlayer() or victim:IsNPC())
			and not (victim.VJ_NPC_Class and table.HasValue(victim.VJ_NPC_Class, "CLASS_FB")) then
				local shock = DamageInfo()
				shock:SetDamage(18)
				shock:SetDamageType(DMG_SHOCK)
				shock:SetAttacker(attacker)
				shock:SetInflictor(attacker)
				victim:TakeDamageInfo(shock)

				EliteSpark(victim, 0.45)
				chained = chained + 1
			end
		end

		EliteSpark(target, 0.75)
		attacker:EmitSound("ambient/energy/zap5.wav", 82, 100, 0.8)

		timer.Simple(0, function()
			if IsValid(attacker) then attacker:EliteRelocate() end
		end)
	end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/