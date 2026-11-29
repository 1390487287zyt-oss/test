AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_Guard_pm.mdl"}
ENT.StartHealth = 120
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

	-- Felagi-Snikskytter: дальнобойный охотник.
	self.IsFelagiSniper = true

	-- Таймеры маскировки / точного выстрела.
	self.FelagiNextPrecisionT = CurTime() + math.Rand(5, 8)
	self.FelagiPrecisionCharging = false
	self.FelagiPrecisionReady = false
	self.FelagiPrecisionChargeEnd = 0
	self.FelagiPrecisionCooldown = 9

	self.FelagiLastCombatRevealT = CurTime()
	self.FelagiCloaked = false
	self.FelagiRelocateUntil = 0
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
-- FELAGI-SNIKSKYTTER: SNIPER HUNTER AI
-- =========================================================

local FELAGI_CLOAK_ALPHA = 120
local FELAGI_FULL_ALPHA = 255
local FELAGI_MIN_PRECISION_DIST = 700
local FELAGI_MAX_PRECISION_DIST = 5000
local FELAGI_CHARGE_TIME = 1.20
local FELAGI_PRECISION_DAMAGE_MULT = 1.65

local function FelagiSniperEffectLine(sniper, targetPos)
	if not IsValid(sniper) then return end

	local startPos = sniper:GetShootPos()
	local wep = sniper:GetActiveWeapon()

	if IsValid(wep) then
		local att = wep:GetAttachment(1)
		if att and att.Pos then
			startPos = att.Pos
		end
	end

	local effect = EffectData()
	effect:SetStart(startPos)
	effect:SetOrigin(targetPos)
	effect:SetEntity(sniper)
	effect:SetScale(0.5)

	-- Короткие повторяющиеся импульсы выглядят как предупреждающий луч.
	util.Effect("ToolTracer", effect, true, true)
end

function ENT:FelagiSetCloak(state)
	-- Обычный Felagi больше не использует оптическую маскировку.
	self.FelagiCloaked = false
	self:SetRenderMode(RENDERMODE_NORMAL)
	self:SetMaterial("")
	self:SetColor(Color(255,255,255,255))

	local wep = self:GetActiveWeapon()
	if IsValid(wep) then
		wep:SetRenderMode(RENDERMODE_NORMAL)
		wep:SetMaterial("")
		wep:SetColor(Color(255,255,255,255))
	end
end

function ENT:FelagiSetChargeVisibility(alpha)
	-- Во время сведения обычный снайпер также остаётся полностью видимым.
	self:SetRenderMode(RENDERMODE_NORMAL)
	self:SetMaterial("")
	self:SetColor(Color(255,255,255,255))

	local wep = self:GetActiveWeapon()
	if IsValid(wep) then
		wep:SetRenderMode(RENDERMODE_NORMAL)
		wep:SetMaterial("")
		wep:SetColor(Color(255,255,255,255))
	end
end

function ENT:FelagiReveal(seconds)
	self.FelagiLastCombatRevealT = CurTime() + (seconds or 3.5)

	if self.FelagiCloaked then
		self:FelagiSetCloak(false)
	end
end

function ENT:FelagiCanChargePrecision()
	if self.FelagiPrecisionCharging or self.FelagiPrecisionReady then return false end
	if CurTime() < (self.FelagiNextPrecisionT or 0) then return false end

	local enemy = self:GetEnemy()
	if not IsValid(enemy) then return false end

	local dist = self:GetPos():Distance(enemy:GetPos())
	if dist < FELAGI_MIN_PRECISION_DIST or dist > FELAGI_MAX_PRECISION_DIST then
		return false
	end

	-- Должен реально видеть цель перед началом "сведения".
	local tr = util.TraceLine({
		start = self:GetShootPos(),
		endpos = enemy:WorldSpaceCenter(),
		filter = self,
		mask = MASK_SHOT
	})

	if tr.Hit and tr.Entity ~= enemy then return false end

	return true
end

function ENT:FelagiStartPrecisionCharge()
	if not self:FelagiCanChargePrecision() then return end

	self.FelagiPrecisionCharging = true
	self.FelagiPrecisionReady = false
	self.FelagiPrecisionChargeEnd = CurTime() + FELAGI_CHARGE_TIME

	-- Во время сведения остаётся в маскировке:
	-- игрок видит направление лазера, но должен сам найти силуэт.
	if self:GetPos():Distance(self:GetEnemy():GetPos()) >= FELAGI_MIN_PRECISION_DIST then
		self.FelagiCloaked = true
		self:FelagiSetChargeVisibility(180)
	end
end

function ENT:FelagiUpdatePrecisionCharge()
	if not self.FelagiPrecisionCharging then return end

	local enemy = self:GetEnemy()
	if not IsValid(enemy) then
		self.FelagiPrecisionCharging = false
		self.FelagiNextPrecisionT = CurTime() + 3
		return
	end

	local eye = enemy:EyePos()
	FelagiSniperEffectLine(self, eye)

	local tr = util.TraceLine({
		start = self:GetShootPos(),
		endpos = eye,
		filter = self,
		mask = MASK_SHOT
	})

	-- Если игрок успел уйти за твёрдое укрытие, точный выстрел срывается.
	if tr.Hit and tr.Entity ~= enemy then
		self.FelagiPrecisionCharging = false
		self.FelagiPrecisionReady = false
		self.FelagiNextPrecisionT = CurTime() + math.Rand(3, 5)
		return
	end

	if CurTime() >= (self.FelagiPrecisionChargeEnd or 0) then
		self.FelagiPrecisionCharging = false
		self.FelagiPrecisionReady = true

		-- В момент полного сведения снайпер раскрывается перед выстрелом.
		self:FelagiReveal(2.5)

		-- Небольшое звуковое предупреждение о полном сведении.
		self:EmitSound("buttons/blip1.wav", 72, 92, 0.55)
	end
end

function ENT:FelagiTryRelocate()
	if CurTime() < (self.FelagiRelocateUntil or 0) then return end

	self.FelagiRelocateUntil = CurTime() + math.Rand(4, 6)

	-- Стандартное Source AI-расписание: NPC ненадолго меняет позицию.
	-- Если карта тесная, VJ Base сам вернёт его в обычное боевое поведение.
	if self.SetSchedule then
		self:SetSchedule(SCHED_RUN_RANDOM)
	end
end

function ENT:CustomOnThink_AIEnabled()
	local enemy = self:GetEnemy()

	if not IsValid(enemy) then
		if CurTime() > (self.FelagiLastCombatRevealT or 0) then
			self:FelagiSetCloak(true)
		end
		return
	end

	local dist = self:GetPos():Distance(enemy:GetPos())

	-- Маскировка: на дальней дистанции, если несколько секунд не был раскрыт.
	self:FelagiSetCloak(false)

	if self.FelagiPrecisionCharging then
		self:FelagiUpdatePrecisionCharge()
	elseif self:FelagiCanChargePrecision() then
		self:FelagiStartPrecisionCharge()
	end
end

function ENT:OnDamaged(dmginfo, hitgroup, status)
	if status == "PostDamage" then
		self:FelagiReveal(4.0)

		-- Попадание во время сведения сбивает точный выстрел.
		if self.FelagiPrecisionCharging then
			self.FelagiPrecisionCharging = false
			self.FelagiPrecisionReady = false
			self.FelagiNextPrecisionT = CurTime() + math.Rand(4, 6)
		end
	end
end

-- Усиление следующего попадания после полного сведения.
-- Это не вмешивается во внутреннюю систему стрельбы VJ Base/оружия,
-- поэтому остаётся совместимым с твоим SVP-79.
if SERVER and not _G.GFL_FelagiSniperDamageHookInstalled then
	_G.GFL_FelagiSniperDamageHookInstalled = true

	hook.Add("EntityTakeDamage", "GFL_FelagiSniperPrecisionDamage", function(target, dmginfo)
		local attacker = dmginfo:GetAttacker()
		if not IsValid(attacker) or not attacker.IsFelagiSniper then return end

		attacker:FelagiReveal(2.5)

		if not attacker.FelagiPrecisionReady then return end

		local dist = attacker:GetPos():Distance(target:GetPos())

		-- "Long-Range Sniper": бонус только на дальней дистанции.
		if dist >= FELAGI_MIN_PRECISION_DIST then
			dmginfo:ScaleDamage(FELAGI_PRECISION_DAMAGE_MULT)

			attacker.FelagiPrecisionReady = false
			attacker.FelagiNextPrecisionT =
				CurTime() + (attacker.FelagiPrecisionCooldown or 9) + math.Rand(-1.5, 2.0)

			attacker:EmitSound(
				"weapons/sniper/sniper_fire.wav",
				78,
				math.random(96, 102),
				0.35
			)

			timer.Simple(0, function()
				if IsValid(attacker) then
					attacker:FelagiTryRelocate()
				end
			end)
		end
	end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/