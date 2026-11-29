AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_TargetMachineN2_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
ENT.StartHealth = 220
ENT.VJ_NPC_Class = {"CLASS_DESERTER"} -- NPCs with the same class with be allied to each other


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

    -- Former Varjager. Armed, but no longer part of CLASS_FB.
    self.IsGFLDeserter = true
    self.IsGFLDeserterElite = true
    self:Give("weapon_vj_fb_smg")

    -- Deserters are survival-oriented rather than frontline soldiers.
    self.DeserterNextPanicT = CurTime() + math.Rand(2.5, 4.0)
    self.DeserterPanicUntil = 0
    self.DeserterFleeRange = 600
    self.DeserterCorneredRange = 320

    -- By default he is not looking for a fight with players.
    self.PlayerFriendly = true
    self.FollowPlayer = false

    if GetConVar("vj_gfl_disabledeathainms"):GetInt() > 0 then
        self.HasDeathAnimation = false
    else
        self.HasDeathAnimation = true
    end
end

-- =========================================================
-- DESERTER: SURVIVOR / NON-FRONTLINE UNIT
-- =========================================================

local function DeserterResolveAttacker(dmginfo)
    local attacker = dmginfo:GetAttacker()

    if IsValid(attacker) and attacker:IsWeapon() and IsValid(attacker:GetOwner()) then
        attacker = attacker:GetOwner()
    end

    if not IsValid(attacker) then
        local inf = dmginfo:GetInflictor()
        if IsValid(inf) and inf:IsWeapon() and IsValid(inf:GetOwner()) then
            attacker = inf:GetOwner()
        end
    end

    return attacker
end

function ENT:DeserterTryPanic()
    if CurTime() < (self.DeserterNextPanicT or 0) then return end

    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return end

    local dist = self:GetPos():Distance(enemy:GetPos())
    if dist > (self.DeserterFleeRange or 700) then return end

    self.DeserterNextPanicT = CurTime() + math.Rand(3.5, 5.5)
    self.DeserterPanicUntil = CurTime() + 1.4

    -- If the threat is not already right on top of him, prioritize escape.
    if dist > (self.DeserterCorneredRange or 230) then
        local away = self:GetPos() - enemy:GetPos()
        away.z = 0

        if away:LengthSqr() > 1 then
            away:Normalize()

            local startPos = self:GetPos() + Vector(0, 0, 28)
            local tr = util.TraceHull({
                start = startPos,
                endpos = startPos + away * 150,
                mins = Vector(-18, -18, 0),
                maxs = Vector(18, 18, 64),
                filter = self,
                mask = MASK_NPCSOLID
            })

            if not tr.Hit and self:IsOnGround() then
                -- Small shove to break contact; actual locomotion remains VJ-controlled.
                self:SetVelocity(away * 260 + Vector(0, 0, 35))
            end
        end

        -- Safe, already-used VJ-compatible schedule from the other units.
        self:SetSchedule(SCHED_RUN_RANDOM)
    end

    if math.random(1, 3) == 1 then
        self:EmitSound(
            "npc/bandit2/tolls_3.ogg",
            78,
            math.random(96, 104),
            0.85
        )
    end
end

function ENT:CustomOnThink_AIEnabled()
    self:DeserterTryPanic()
end

if SERVER and not _G.GFL_DeserterDamageHookInstalled then
    _G.GFL_DeserterDamageHookInstalled = true

    hook.Add("EntityTakeDamage", "GFL_DeserterSurvivalSystem", function(target, dmginfo)
        if not IsValid(target) then return end

        -- A deserter is a poor combatant: his weapon is mainly for self-defence.
        local attacker = DeserterResolveAttacker(dmginfo)
        if IsValid(attacker) and attacker.IsGFLDeserter and target ~= attacker then
            dmginfo:ScaleDamage(0.72)
        end

        if not target.IsGFLDeserter then return end

        -- Being hit forces an immediate panic/escape attempt.
        target.DeserterNextPanicT = math.min(
            target.DeserterNextPanicT or CurTime(),
            CurTime() + 0.15
        )
    end)
end


if SERVER and not _G.GFL_DeserterEliteDamageHookInstalled then
    _G.GFL_DeserterEliteDamageHookInstalled = true

    hook.Add("EntityTakeDamage", "GFL_DeserterEliteCombatSystem", function(target, dmginfo)
        if not IsValid(target) then return end

        local attacker = dmginfo:GetAttacker()
        if IsValid(attacker) and attacker:IsWeapon() and IsValid(attacker:GetOwner()) then
            attacker = attacker:GetOwner()
        end

        -- The N2 "elite" is a veteran deserter: still weaker than a frontline
        -- Varjager, but noticeably more capable than the ordinary runaway.
        if IsValid(attacker) and attacker.IsGFLDeserterElite and target ~= attacker then
            -- Regular Deserter hook applies x0.72; this brings the elite to ~0.90 total.
            dmginfo:ScaleDamage(1.25)
        end
    end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/