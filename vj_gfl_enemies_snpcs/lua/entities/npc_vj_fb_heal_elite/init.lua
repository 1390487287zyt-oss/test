AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_Heal_slg_pm.mdl"}
ENT.StartHealth = 320
ENT.VJ_NPC_Class = {"CLASS_FB"}

-- ====== Sound File Paths ====== --
ENT.SoundTbl_Alert = {
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_spotted.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_in_sight.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_aircraft_in_the_sector.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_armored_vehicles_spotted.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/the_enemy_received_reinforcements.wav"
}

ENT.SoundTbl_CombatIdle = {
"vj_killzone2/snpcs/helghast/sf_units_russian/agree.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/armored_support_needed.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/cover_me.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/go_go.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/goal_lost_start_searching.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/I_cant_do_this.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/I_m_joining_the_fight.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/Im_conducting_sniper_fire.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/need_air_support.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/need_sniper_cover.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/reinforcements_have_arrived.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/stay_back_Ill_take_care_of_it.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/suppressive_fire.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/take_cover.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/the_enemy_received_reinforcements.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/the_order_is_clear.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/we_have_losses.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/we_need_a_medic.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/we_need_reinforcements.wav"
}

ENT.SoundTbl_Suppressing = {
"vj_killzone2/snpcs/helghast/sf_units_russian/cover_me.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/Im_conducting_sniper_fire.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/need_air_support.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/need_sniper_cover.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/reinforcements_have_arrived.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/stay_back_Ill_take_care_of_it.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/suppressive_fire.wav"
}

ENT.SoundTbl_GrenadeAttack = {
"vj_killzone2/snpcs/helghast/sf_units_russian/I_throw_a_grenade.wav"
}

ENT.SoundTbl_GrenadeSight = {
"vj_killzone2/snpcs/helghast/sf_units_russian/careful_grenade.wav"
}

ENT.SoundTbl_DangerSight = {
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_aircraft_in_the_sector.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_armored_vehicles_spotted.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/take_cover.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/the_enemy_received_reinforcements.wav"
}

ENT.SoundTbl_WeaponReload = {
"vj_killzone2/snpcs/helghast/sf_units_russian/reload.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/reload_2.wav"
}

ENT.SoundTbl_KilledEnemy = {
"vj_killzone2/snpcs/helghast/sf_units_russian/target_destroyed.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_killed.wav"
}

ENT.SoundTbl_Pain = {
"vj_killzone2/snpcs/helghast/sf_units_russian/pain1.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/pain2.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/pain3.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/we_need_a_medic.wav"
}

ENT.SoundTbl_Death = {
"vj_killzone2/snpcs/helghast/sf_units_russian/die1.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/die2.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/die3.wav"
}

ENT.MainSoundPitch = VJ.SET(100, 100)
ENT.MainSoundPitchStatic = true


function ENT:Init()
	self:Give("weapon_vj_fb_gp")

	-- Felagi-Medisin: полевой врач / саппорт.
	self.IsFelagiMedisin = true
	self.MedisinStabilityMax = 170
	self.MedisinStability = self.MedisinStabilityMax
	self.MedisinStabilityBroken = false
	self.MedisinStabilityBreakUntil = 0
	self.MedisinNextHealT = CurTime() + math.Rand(1.5, 2.5)
	self.MedisinNextEmergencyT = CurTime() + math.Rand(5, 8)
	self.MedisinNextSelfHealT = CurTime() + 5
	self.MedisinHealRadius = 700
	self.MedisinHealAmount = 28
	self.MedisinHealCooldown = 2.8
	self.MedisinEmergencyRadius = 520
	self.MedisinEmergencyHeal = 70
	self.MedisinEmergencyCooldown = 14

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
-- FELAGI-MEDISIN: FIELD MEDIC AI
-- Wiki does not currently define active skills for this unit,
-- so the healing behavior below is a GMod adaptation of its medic role.
-- =========================================================

local function MedisinHasClass(ent, wantedClass)
    if not IsValid(ent) or not istable(ent.VJ_NPC_Class) then return false end
    return table.HasValue(ent.VJ_NPC_Class, wantedClass)
end

local function MedisinHealEffect(medic, target, strong)
    if not IsValid(medic) or not IsValid(target) then return end
    local effect = EffectData()
    effect:SetOrigin(target:WorldSpaceCenter())
    effect:SetEntity(target)
    effect:SetScale(strong and 1.0 or 0.55)
    util.Effect("cball_bounce", effect, true, true)
    medic:EmitSound(strong and "items/smallmedkit1.wav" or "items/medshot4.wav", strong and 78 or 68, strong and 94 or 105, strong and 0.9 or 0.55)
end

function ENT:MedisinBreakStability()
    if self.MedisinStabilityBroken then return end
    self.MedisinStability = 0
    self.MedisinStabilityBroken = true
    self.MedisinStabilityBreakUntil = CurTime() + 3
    local effect = EffectData()
    effect:SetOrigin(self:WorldSpaceCenter())
    effect:SetEntity(self)
    effect:SetScale(0.8)
    util.Effect("ManhackSparks", effect, true, true)
    self:EmitSound("ambient/energy/weld2.wav", 78, 96, 0.65)
end

function ENT:MedisinFindWounded(radius, emergencyOnly)
    local best, bestFrac = nil, 1.01
    for _, ally in ipairs(ents.FindInSphere(self:GetPos(), radius)) do
        if ally ~= self and ally:IsNPC() and MedisinHasClass(ally, "CLASS_FB") then
            local maxHP = ally:GetMaxHealth()
            if maxHP and maxHP > 0 and ally:Health() > 0 and ally:Health() < maxHP then
                local frac = ally:Health() / maxHP
                if (not emergencyOnly or frac <= 0.35) and frac < bestFrac then
                    best, bestFrac = ally, frac
                end
            end
        end
    end
    return best
end

function ENT:MedisinHealTarget(target, amount, strong)
    if not IsValid(target) or target:Health() <= 0 then return false end
    local maxHP = target:GetMaxHealth()
    if not maxHP or maxHP <= 0 then return false end
    local oldHP = target:Health()
    local newHP = math.min(maxHP, oldHP + amount)
    if newHP <= oldHP then return false end
    target:SetHealth(newHP)
    MedisinHealEffect(self, target, strong)
    return true
end

function ENT:MedisinTryEmergencyHeal()
    if CurTime() < (self.MedisinNextEmergencyT or 0) then return false end
    local target = self:MedisinFindWounded(self.MedisinEmergencyRadius or 520, true)
    if not IsValid(target) then return false end
    if self:MedisinHealTarget(target, self.MedisinEmergencyHeal or 70, true) then
        target.MedisinProtectionUntil = CurTime() + 5
        self.MedisinNextEmergencyT = CurTime() + (self.MedisinEmergencyCooldown or 14)
        self.MedisinNextHealT = CurTime() + 1.5
        return true
    end
    return false
end

function ENT:MedisinTryHeal()
    if CurTime() < (self.MedisinNextHealT or 0) then return false end
    local target = self:MedisinFindWounded(self.MedisinHealRadius or 700, false)
    if not IsValid(target) then
        self.MedisinNextHealT = CurTime() + 1.2
        return false
    end
    if self:MedisinHealTarget(target, self.MedisinHealAmount or 28, false) then
        self.MedisinNextHealT = CurTime() + (self.MedisinHealCooldown or 2.8)
        return true
    end
    return false
end

function ENT:MedisinTrySelfHeal()
    if CurTime() < (self.MedisinNextSelfHealT or 0) then return end
    if self:Health() <= 0 then return end
    local maxHP = self:GetMaxHealth()
    if not maxHP or maxHP <= 0 or self:Health() > maxHP * 0.50 then return end
    self:SetHealth(math.min(maxHP, self:Health() + 30))
    self.MedisinNextSelfHealT = CurTime() + 8
    MedisinHealEffect(self, self, false)
end


function ENT:MedisinElitePulse()
	if CurTime() < (self.MedisinNextPulseT or 0) then return false end

	local healed = 0
	for _, ally in ipairs(ents.FindInSphere(self:GetPos(), self.MedisinPulseRadius or 620)) do
		if ally ~= self and ally:IsNPC() and MedisinHasClass(ally, "CLASS_FB") then
			local maxHP = ally:GetMaxHealth()
			if maxHP and maxHP > 0 and ally:Health() > 0 and ally:Health() < maxHP then
				local oldHP = ally:Health()
				ally:SetHealth(math.min(maxHP, oldHP + (self.MedisinPulseHeal or 24)))
				ally.MedisinProtectionUntil = CurTime() + 4
				MedisinHealEffect(self, ally, true)
				healed = healed + 1
			end
		end
	end

	if healed > 0 then
		self.MedisinNextPulseT = CurTime() + (self.MedisinPulseCooldown or 16)
		self:EmitSound("items/medshot4.wav", 80, 90, 0.9)
		return true
	end

	self.MedisinNextPulseT = CurTime() + 3
	return false
end

function ENT:MedisinEliteTryRevive()
	if CurTime() < (self.MedisinNextReviveT or 0) then return false end

	-- Safe GMod adaptation: instead of resurrecting a deleted NPC entity,
	-- reinforce the most critical living ally as a "combat stabilization".
	local target = self:MedisinFindWounded(self.MedisinReviveRadius or 500, true)
	if not IsValid(target) then
		self.MedisinNextReviveT = CurTime() + 4
		return false
	end

	local maxHP = target:GetMaxHealth()
	if not maxHP or maxHP <= 0 then return false end

	target:SetHealth(math.min(maxHP, target:Health() + 120))
	target.MedisinProtectionUntil = CurTime() + 7
	target.MedisinCombatStimUntil = CurTime() + 7

	MedisinHealEffect(self, target, true)
	self:EmitSound("ambient/energy/whiteflash.wav", 82, 105, 0.7)

	self.MedisinNextReviveT = CurTime() + (self.MedisinReviveCooldown or 26)
	return true
end

function ENT:CustomOnThink_AIEnabled()
	-- Elite priority: stabilize a critical ally, then emergency heal,
	-- then squad pulse, then normal healing.
	if not self:MedisinEliteTryRevive() then
		if not self:MedisinTryEmergencyHeal() then
			if not self:MedisinElitePulse() then
				self:MedisinTryHeal()
			end
		end
	end

	self:MedisinTrySelfHeal()
end

function ENT:OnDamaged(dmginfo, hitgroup, status)
    if status ~= "PostDamage" then return end
    self.MedisinNextHealT = math.max(self.MedisinNextHealT or 0, CurTime() + 0.65)
end

if SERVER and not _G.GFL_FelagiMedisinDamageHookInstalled then
    _G.GFL_FelagiMedisinDamageHookInstalled = true
    hook.Add("EntityTakeDamage", "GFL_FelagiMedisinSupportSystem", function(target, dmginfo)
        if not IsValid(target) then return end
        if (target.MedisinProtectionUntil or 0) > CurTime() then
            dmginfo:ScaleDamage(0.80)
        end
        if not target.IsFelagiMedisin then return end
        local rawDamage = dmginfo:GetDamage()
        if target.MedisinStabilityBroken then
            if CurTime() < (target.MedisinStabilityBreakUntil or 0) then dmginfo:ScaleDamage(1.20) end
            return
        end
        dmginfo:ScaleDamage(0.40)
        target.MedisinStability = math.max(0, (target.MedisinStability or 0) - rawDamage)
        if target.MedisinStability <= 0 then target:MedisinBreakStability() end
    end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/