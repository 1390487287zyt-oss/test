AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_Pincer_slg_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
ENT.StartHealth = 320
ENT.VJ_NPC_Class = {"CLASS_FB"} -- NPCs with the same class with be allied to each other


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



ENT.MainSoundPitch = VJ.SET(100, 100) -- Can be a number or VJ.SET
ENT.MainSoundPitchStatic = true -- Should it decide a number on spawn and use it as the main pitch?

function ENT:Init()

self:Give("weapon_vj_fb_pincer")

-- Felagi-Hagle: агрессивный штурмовик с дробовиком.
self.IsFelagiHagle = true

self.HagleStabilityMax = 210
self.HagleStability = self.HagleStabilityMax
self.HagleStabilityBroken = false
self.HagleStabilityBreakUntil = 0

self.HagleNextRush = CurTime() + math.Rand(4, 7)
self.HagleRushCooldownMin = 7
self.HagleRushCooldownMax = 11
self.HagleCloseRange = 360
self.HagleRushMinDist = 380
self.HagleRushMaxDist = 1000
self.HagleNextConcussT = 0

    if GetConVar("vj_gfl_allyfb"):GetInt() > 0 then
	
	self.PlayerFriendly = true -- Makes the SNPC friendly to the player and HL2 Resistance
	self.FollowPlayer = true -- Should the SNPC follow the player when the player presses a certain key?
	
	else
	
	self.PlayerFriendly = false -- Makes the SNPC friendly to the player and HL2 Resistance
	self.FollowPlayer = false -- Should the SNPC follow the player when the player presses a certain key?
	
    end

	if GetConVar("vj_gfl_disabledeathainms"):GetInt() > 0 then	
			self.HasDeathAnimation = false
		else
			self.HasDeathAnimation = true
	end

end

-- To add rest of the SNPC and get full list of the function, you need to decompile VJ Base.


-- =========================================================
-- FELAGI-HAGLE: SHOTGUN BREACHER AI
-- =========================================================

local HAGLE_CLOSE_DAMAGE_MULT = 1.30
local HAGLE_CLOSE_RANGE = 360

local function HagleImpactEffect(ent, scale)
    if not IsValid(ent) then return end
    local effect = EffectData()
    effect:SetOrigin(ent:WorldSpaceCenter())
    effect:SetEntity(ent)
    effect:SetScale(scale or 0.5)
    util.Effect("cball_bounce", effect, true, true)
end

function ENT:HagleBreakStability()
    if self.HagleStabilityBroken then return end
    self.HagleStability = 0
    self.HagleStabilityBroken = true
    self.HagleStabilityBreakUntil = CurTime() + 3
    local effect = EffectData()
    effect:SetOrigin(self:WorldSpaceCenter())
    effect:SetEntity(self)
    effect:SetScale(1.0)
    util.Effect("ManhackSparks", effect, true, true)
    self:EmitSound("ambient/energy/weld2.wav", 82, 95, 0.7)
end

function ENT:HagleTryRush()
    if CurTime() < (self.HagleNextRush or 0) then return end
    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return end
    if not self:IsOnGround() then return end
    if self.IsBusy and self:IsBusy() then return end
    local dist = self:GetPos():Distance(enemy:GetPos())
    if dist < (self.HagleRushMinDist or 380) or dist > (self.HagleRushMaxDist or 1000) then return end
    local dir = enemy:GetPos() - self:GetPos()
    dir.z = 0
    if dir:LengthSqr() <= 1 then return end
    dir:Normalize()
    local startPos = self:GetPos() + Vector(0, 0, 28)
    local tr = util.TraceHull({start=startPos,endpos=startPos+dir*210,mins=Vector(-18,-18,0),maxs=Vector(18,18,64),filter=self,mask=MASK_NPCSOLID})
    if tr.Hit then self.HagleNextRush = CurTime() + 2 return end
    self:SetVelocity(dir * 500 + Vector(0,0,70))
    HagleImpactEffect(self,0.35)
    self:EmitSound("npc/fast_zombie/leap1.wav",72,115,0.35)
    self.HagleNextRush = CurTime() + math.Rand(self.HagleRushCooldownMin or 7,self.HagleRushCooldownMax or 11)
end

function ENT:CustomOnThink_AIEnabled()
    self:HagleTryRush()
end

if SERVER and not _G.GFL_FelagiHagleDamageHookInstalled then
    _G.GFL_FelagiHagleDamageHookInstalled = true
    hook.Add("EntityTakeDamage", "GFL_FelagiHagleDamageSystem", function(target, dmginfo)
        if not IsValid(target) then return end
        if target.IsFelagiHagle then
            local rawDamage = dmginfo:GetDamage()
            if target.HagleStabilityBroken then
                if CurTime() < (target.HagleStabilityBreakUntil or 0) then dmginfo:ScaleDamage(1.20) end
            else
                dmginfo:ScaleDamage(0.40)
                target.HagleStability = math.max(0,(target.HagleStability or 0)-rawDamage)
                if target.HagleStability <= 0 then target:HagleBreakStability() end
            end
        end
        local attacker = dmginfo:GetAttacker()
        if IsValid(attacker) and attacker:IsWeapon() and IsValid(attacker:GetOwner()) then attacker=attacker:GetOwner() end
        if not IsValid(attacker) or not attacker.IsFelagiHagle then
            local inf=dmginfo:GetInflictor()
            if IsValid(inf) and inf:IsWeapon() and IsValid(inf:GetOwner()) and inf:GetOwner().IsFelagiHagle then attacker=inf:GetOwner() end
        end
        if not IsValid(attacker) or not attacker.IsFelagiHagle or target==attacker then return end
        if attacker:GetPos():Distance(target:GetPos()) > HAGLE_CLOSE_RANGE then return end
        dmginfo:ScaleDamage(HAGLE_CLOSE_DAMAGE_MULT)
        if CurTime() >= (attacker.HagleNextConcussT or 0) then
            attacker.HagleNextConcussT = CurTime() + 0.65
            local push=target:GetPos()-attacker:GetPos(); push.z=0
            if push:LengthSqr()>1 then
                push:Normalize()
                if target:IsPlayer() then target:SetVelocity(push*250+Vector(0,0,85)) elseif target:IsNPC() then target:SetVelocity(push*170+Vector(0,0,45)) end
            end
            HagleImpactEffect(target,0.45)
        end
    end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/