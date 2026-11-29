AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_Felade_Fire_pm.mdl"}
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

	-- Felagi-Snikskytter FIRE / термитный снайпер
	self.IsFelagiFireSniper = true

	self.FireSniperStabilityMax = 180
	self.FireSniperStability = self.FireSniperStabilityMax
	self.FireSniperStabilityBroken = false

	self.FireSniperCharging = false
	self.FireSniperShotReady = false
	self.FireSniperChargeEnd = 0
	self.FireSniperNextChargeT = CurTime() + math.Rand(5, 8)
	self.FireSniperNextChargePulseT = 0
	self.FireSniperRelocateUntil = 0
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
-- FELAGI-SNIKSKYTTER FIRE
-- Термитный снайпер: Incendiary Pierce, Thermite DoT,
-- Hunter's Brand и смена позиции после специального выстрела.
-- В отличие от ELE-версии НЕ использует cloak/decoy/chain shock.
-- =========================================================

local FIRE_MIN_RANGE = 700
local FIRE_MAX_RANGE = 5200
local FIRE_CHARGE_TIME = 1.5
local FIRE_DAMAGE_MULT = 1.50
local FIRE_STABILITY_MAX = 180
local FIRE_SPECIAL_COOLDOWN_MIN = 9
local FIRE_SPECIAL_COOLDOWN_MAX = 12
local FIRE_THERMITE_DURATION = 4.0
local FIRE_THERMITE_TICK = 0.8
local FIRE_THERMITE_DAMAGE = 4
local FIRE_BRAND_MULT = 1.20

local function FireSniperIsFriendly(sniper, ent)
	if not IsValid(ent) then return false end
	if ent == sniper then return true end

	if ent.VJ_NPC_Class and istable(ent.VJ_NPC_Class) then
		return table.HasValue(ent.VJ_NPC_Class, "CLASS_FB")
	end

	if ent:IsPlayer() and sniper.PlayerFriendly then
		return true
	end

	return false
end

local function FireSniperImpact(pos, scale)
	local fx = EffectData()
	fx:SetOrigin(pos)
	fx:SetScale(scale or 0.45)
	util.Effect("HelicopterMegaBomb", fx, true, true)
end

local function FireSniperMuzzleFX(sniper)
	if not IsValid(sniper) then return end

	local pos = sniper:GetShootPos()
	local wep = sniper:GetActiveWeapon()

	if IsValid(wep) then
		local att = wep:GetAttachment(1)
		if att and att.Pos then
			pos = att.Pos
		end
	end

	local fx = EffectData()
	fx:SetOrigin(pos)
	fx:SetScale(0.35)
	util.Effect("MuzzleEffect", fx, true, true)
end

local function FireSniperLaser(sniper, targetPos)
	if not IsValid(sniper) then return end

	local startPos = sniper:GetShootPos()
	local wep = sniper:GetActiveWeapon()

	if IsValid(wep) then
		local att = wep:GetAttachment(1)
		if att and att.Pos then
			startPos = att.Pos
		end
	end

	-- ToolTracer is intentionally only a warning/aiming cue.
	-- FIRE has no cloak, so the sniper remains readable while charging.
	local fx = EffectData()
	fx:SetStart(startPos)
	fx:SetOrigin(targetPos)
	fx:SetEntity(sniper)
	fx:SetScale(0.55)
	util.Effect("ToolTracer", fx, true, true)
end

function ENT:FireSniperHasClearShot(enemy)
	if not IsValid(enemy) then return false end

	local tr = util.TraceLine({
		start = self:GetShootPos(),
		endpos = enemy:WorldSpaceCenter(),
		filter = self,
		mask = MASK_SHOT
	})

	return (not tr.Hit) or tr.Entity == enemy
end

function ENT:FireSniperCanCharge()
	if self.FireSniperCharging or self.FireSniperShotReady then return false end
	if CurTime() < (self.FireSniperNextChargeT or 0) then return false end

	local enemy = self:GetEnemy()
	if not IsValid(enemy) then return false end

	local d = self:GetPos():Distance(enemy:GetPos())
	if d < FIRE_MIN_RANGE or d > FIRE_MAX_RANGE then return false end

	return self:FireSniperHasClearShot(enemy)
end

function ENT:FireSniperStartCharge()
	if not self:FireSniperCanCharge() then return end

	self.FireSniperCharging = true
	self.FireSniperShotReady = false
	self.FireSniperChargeEnd = CurTime() + FIRE_CHARGE_TIME

	-- Audible warning that a thermite round is being prepared.
	self:EmitSound("ambient/fire/gascan_ignite1.wav", 69, 108, 0.38)
end

function ENT:FireSniperUpdateCharge()
	if not self.FireSniperCharging then return end

	local enemy = self:GetEnemy()

	if not IsValid(enemy) or not self:FireSniperHasClearShot(enemy) then
		self.FireSniperCharging = false
		self.FireSniperShotReady = false
		self.FireSniperNextChargeT = CurTime() + math.Rand(3, 5)
		return
	end

	FireSniperLaser(self, enemy:EyePos())

	if CurTime() >= (self.FireSniperNextChargePulseT or 0) then
		self.FireSniperNextChargePulseT = CurTime() + 0.25
		FireSniperMuzzleFX(self)
	end

	if CurTime() >= (self.FireSniperChargeEnd or 0) then
		self.FireSniperCharging = false
		self.FireSniperShotReady = true
		self:EmitSound("ambient/fire/ignite.wav", 72, 105, 0.45)
	end
end

function ENT:FireSniperRelocate()
	if CurTime() < (self.FireSniperRelocateUntil or 0) then return end
	self.FireSniperRelocateUntil = CurTime() + math.Rand(4, 6)

	if self.SetSchedule then
		self:SetSchedule(SCHED_RUN_RANDOM)
	end
end

function ENT:FireSniperBreakStability()
	if self.FireSniperStabilityBroken then return end

	self.FireSniperStabilityBroken = true
	self.FireSniperStability = 0

	local fx = EffectData()
	fx:SetOrigin(self:WorldSpaceCenter())
	fx:SetEntity(self)
	fx:SetScale(1.0)
	util.Effect("ManhackSparks", fx, true, true)

	self:EmitSound("ambient/energy/weld2.wav", 78, 95, 0.65)
end

function ENT:FireSniperApplyThermite(target)
	if not IsValid(target) then return end
	if FireSniperIsFriendly(self, target) then return end

	local token = (target.GFL_FireSniperThermiteToken or 0) + 1
	target.GFL_FireSniperThermiteToken = token
	target.GFL_FireSniperThermiteUntil = CurTime() + FIRE_THERMITE_DURATION
	target.GFL_FireSniperThermiteAttacker = self

	if target.Ignite then
		target:Ignite(FIRE_THERMITE_DURATION, 0)
	end

	FireSniperImpact(target:WorldSpaceCenter(), 0.38)

	local ticks = math.floor(FIRE_THERMITE_DURATION / FIRE_THERMITE_TICK)

	for i = 1, ticks do
		timer.Simple(FIRE_THERMITE_TICK * i, function()
			if not IsValid(target) then return end
			if target.GFL_FireSniperThermiteToken ~= token then return end
			if CurTime() > (target.GFL_FireSniperThermiteUntil or 0) + 0.1 then return end

			local attacker = target.GFL_FireSniperThermiteAttacker
			if not IsValid(attacker) then return end
			if FireSniperIsFriendly(attacker, target) then return end

			local burn = DamageInfo()
			burn:SetDamage(FIRE_THERMITE_DAMAGE)
			burn:SetDamageType(DMG_BURN)
			burn:SetAttacker(attacker)
			burn:SetInflictor(attacker)
			burn:SetDamagePosition(target:WorldSpaceCenter())
			target:TakeDamageInfo(burn)

			if i == 1 or i == ticks then
				FireSniperImpact(target:WorldSpaceCenter(), 0.20)
			end
		end)
	end
end

function ENT:CustomOnThink_AIEnabled()
	if self.FireSniperCharging then
		self:FireSniperUpdateCharge()
	elseif self:FireSniperCanCharge() then
		self:FireSniperStartCharge()
	end
end

function ENT:OnDamaged(dmginfo, hitgroup, status)
	if status ~= "PostDamage" then return end

	-- Heavy hits interrupt the thermite charge and force a reposition.
	if dmginfo:GetDamage() >= 40 then
		self.FireSniperCharging = false
		self.FireSniperShotReady = false
		self.FireSniperNextChargeT = CurTime() + math.Rand(3.5, 5)

		timer.Simple(0, function()
			if IsValid(self) then
				self:FireSniperRelocate()
			end
		end)
	end
end

if SERVER and not _G.GFL_FelagiFireSniperHookInstalled then
	_G.GFL_FelagiFireSniperHookInstalled = true

	hook.Add("EntityTakeDamage", "GFL_FelagiFireSniperSystem", function(target, dmginfo)
		if not IsValid(target) then return end

		-- Stability + strong, but not absolute, fire resistance.
		if target.IsFelagiFireSniper then
			if dmginfo:IsDamageType(DMG_BURN) or dmginfo:IsDamageType(DMG_SLOWBURN) then
				dmginfo:ScaleDamage(0.35)
			end

			if not target.FireSniperStabilityBroken then
				local raw = dmginfo:GetDamage()
				dmginfo:ScaleDamage(0.72)

				target.FireSniperStability = math.max(
					0,
					(target.FireSniperStability or FIRE_STABILITY_MAX) - raw
				)

				if target.FireSniperStability <= 0 then
					target:FireSniperBreakStability()
				end
			end
		end

		local attacker = dmginfo:GetAttacker()

		if IsValid(attacker) and attacker:IsWeapon() and IsValid(attacker:GetOwner()) then
			attacker = attacker:GetOwner()
		end

		if not IsValid(attacker) or not attacker.IsFelagiFireSniper then
			local inf = dmginfo:GetInflictor()

			if IsValid(inf) and inf:IsWeapon() and
				IsValid(inf:GetOwner()) and inf:GetOwner().IsFelagiFireSniper then
				attacker = inf:GetOwner()
			end
		end

		if not IsValid(attacker) or not attacker.IsFelagiFireSniper then return end
		if target == attacker or FireSniperIsFriendly(attacker, target) then return end

		-- Hunter's Brand: while thermite is active, ordinary rifle hits hurt 20% more.
		-- Do not amplify the thermite's own burn ticks.
		local inflictor = dmginfo:GetInflictor()
		local isSelfThermiteTick = (inflictor == attacker) and
			(dmginfo:IsDamageType(DMG_BURN) or dmginfo:IsDamageType(DMG_SLOWBURN))

		if not isSelfThermiteTick and CurTime() < (target.GFL_FireSniperThermiteUntil or 0) then
			dmginfo:ScaleDamage(FIRE_BRAND_MULT)
		end

		if not attacker.FireSniperShotReady then return end

		local dist = attacker:GetPos():Distance(target:GetPos())
		if dist < FIRE_MIN_RANGE then return end

		-- Consume Incendiary Pierce only on a real valid hit.
		attacker.FireSniperShotReady = false
		attacker.FireSniperNextChargeT =
			CurTime() + math.Rand(FIRE_SPECIAL_COOLDOWN_MIN, FIRE_SPECIAL_COOLDOWN_MAX)

		dmginfo:ScaleDamage(FIRE_DAMAGE_MULT)
		dmginfo:SetDamageType(bit.bor(dmginfo:GetDamageType(), DMG_BURN))

		attacker:FireSniperApplyThermite(target)
		attacker:EmitSound("ambient/fire/mtov_flame2.wav", 78, 103, 0.65)

		timer.Simple(0, function()
			if IsValid(attacker) then
				attacker:FireSniperRelocate()
			end
		end)
	end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/