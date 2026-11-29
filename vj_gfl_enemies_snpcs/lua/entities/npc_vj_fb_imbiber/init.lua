AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_Imbiber_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
ENT.StartHealth = 420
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

self:Give("weapon_vj_urnc_rpt-83")

-- Urokrake / Imbiber: heavy weapons operator.
-- In this GMod version the stationary weapon is represented by a carried LMG.
self.IsUrokrake = true

-- Stability system.
self.UrokrakeStabilityMax = 260
self.UrokrakeStability = self.UrokrakeStabilityMax
self.UrokrakeStabilityBroken = false
self.UrokrakeStabilityBreakUntil = 0

-- "Fire position": the carried LMG temporarily behaves like a deployed gun.
self.UrokrakeBraced = false
self.UrokrakeBraceUntil = 0
self.UrokrakeNextBraceT = CurTime() + math.Rand(4, 7)
self.UrokrakeBraceCooldown = 10

-- Suppression from repeated braced hits.
self.UrokrakeSuppressionStacks = 0
self.UrokrakeSuppressionExpireT = 0
self.UrokrakeNextPushT = 0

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
-- UROKRAKE: MOBILE HEAVY GUNNER
-- GMod adaptation: instead of creating a stationary turret,
-- the RPT-83 enters a temporary braced fire-position mode.
-- =========================================================

local URO_BRACE_MIN_DIST = 420
local URO_BRACE_MAX_DIST = 1800
local URO_BRACED_DAMAGE_MULT = 1.20

local function UroFX(ent, scale)
    if not IsValid(ent) then return end

    local ed = EffectData()
    ed:SetOrigin(ent:WorldSpaceCenter())
    ed:SetEntity(ent)
    ed:SetScale(scale or 0.4)
    util.Effect("cball_bounce", ed, true, true)
end

function ENT:UrokrakeBreakStability()
    if self.UrokrakeStabilityBroken then return end

    self.UrokrakeStability = 0
    self.UrokrakeStabilityBroken = true
    self.UrokrakeStabilityBreakUntil = CurTime() + 3.5

    local ed = EffectData()
    ed:SetOrigin(self:WorldSpaceCenter())
    ed:SetEntity(self)
    ed:SetScale(1)
    util.Effect("ManhackSparks", ed, true, true)

    self:EmitSound("ambient/energy/weld2.wav", 80, 94, 0.65)

    -- Stability break immediately forces him out of the fire position.
    self.UrokrakeBraced = false
    self.UrokrakeBraceUntil = 0
    self.UrokrakeNextBraceT = CurTime() + 4
    self.UrokrakeSuppressionStacks = 0
end

function ENT:UrokrakeCanBrace()
    if self.UrokrakeBraced then return false end
    if CurTime() < (self.UrokrakeNextBraceT or 0) then return false end
    if not self:IsOnGround() then return false end
    if self.IsBusy and self:IsBusy() then return false end

    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return false end

    local dist = self:GetPos():Distance(enemy:GetPos())
    if dist < URO_BRACE_MIN_DIST or dist > URO_BRACE_MAX_DIST then return false end

    local tr = util.TraceLine({
        start = self:GetShootPos(),
        endpos = enemy:WorldSpaceCenter(),
        filter = self,
        mask = MASK_SHOT
    })

    if tr.Hit and tr.Entity ~= enemy then return false end

    return true
end

function ENT:UrokrakeStartBrace()
    if not self:UrokrakeCanBrace() then return end

    self.UrokrakeBraced = true
    self.UrokrakeBraceUntil = CurTime() + math.Rand(4.5, 6.5)
    self.UrokrakeNextBraceT =
        self.UrokrakeBraceUntil + (self.UrokrakeBraceCooldown or 10)

    self.UrokrakeSuppressionStacks = 0
    self.UrokrakeSuppressionExpireT = self.UrokrakeBraceUntil

    self:EmitSound("weapons/ar2/ar2_reload_push.wav", 72, 85, 0.65)
    UroFX(self, 0.35)
end

function ENT:UrokrakeUpdateBrace()
    if not self.UrokrakeBraced then return end

    local enemy = self:GetEnemy()

    if not IsValid(enemy) or CurTime() >= (self.UrokrakeBraceUntil or 0) then
        self.UrokrakeBraced = false
        self.UrokrakeSuppressionStacks = 0
        return
    end

    local dist = self:GetPos():Distance(enemy:GetPos())
    if dist < 250 or dist > 2100 then
        self.UrokrakeBraced = false
        self.UrokrakeSuppressionStacks = 0
        self.UrokrakeNextBraceT = CurTime() + 4
        return
    end

    local tr = util.TraceLine({
        start = self:GetShootPos(),
        endpos = enemy:WorldSpaceCenter(),
        filter = self,
        mask = MASK_SHOT
    })

    if tr.Hit and tr.Entity ~= enemy then
        self.UrokrakeBraced = false
        self.UrokrakeSuppressionStacks = 0
        self.UrokrakeNextBraceT = CurTime() + 3
        return
    end

    -- Clear stale suppression if the gunner stops landing hits.
    if CurTime() > (self.UrokrakeSuppressionExpireT or 0) then
        self.UrokrakeSuppressionStacks = 0
    end
end

function ENT:CustomOnThink_AIEnabled()
    if self.UrokrakeBraced then
        self:UrokrakeUpdateBrace()
    elseif self:UrokrakeCanBrace() then
        self:UrokrakeStartBrace()
    end
end

if SERVER and not _G.GFL_UrokrakeDamageHookInstalled then
    _G.GFL_UrokrakeDamageHookInstalled = true

    hook.Add("EntityTakeDamage", "GFL_UrokrakeHeavyGunnerDamageSystem", function(target, dmginfo)
        if not IsValid(target) then return end

        -- Incoming Stability.
        if target.IsUrokrake then
            local rawDamage = dmginfo:GetDamage()

            if target.UrokrakeStabilityBroken then
                if CurTime() < (target.UrokrakeStabilityBreakUntil or 0) then
                    dmginfo:ScaleDamage(1.20)
                end
            else
                -- 60% reduction while Stability is active.
                dmginfo:ScaleDamage(0.40)

                target.UrokrakeStability = math.max(
                    0,
                    (target.UrokrakeStability or 0) - rawDamage
                )

                if target.UrokrakeStability <= 0 then
                    target:UrokrakeBreakStability()
                end
            end
        end

        -- Resolve the actual NPC shooter through the weapon/inflictor owner.
        local attacker = dmginfo:GetAttacker()

        if IsValid(attacker) and attacker:IsWeapon() and IsValid(attacker:GetOwner()) then
            attacker = attacker:GetOwner()
        end

        if not IsValid(attacker) or not attacker.IsUrokrake then
            local inf = dmginfo:GetInflictor()
            if IsValid(inf) and inf:IsWeapon() and IsValid(inf:GetOwner()) and inf:GetOwner().IsUrokrake then
                attacker = inf:GetOwner()
            end
        end

        if not IsValid(attacker) or not attacker.IsUrokrake then return end
        if target == attacker then return end
        if not attacker.UrokrakeBraced then return end

        -- The temporary fire position substitutes for the original stationary gun.
        dmginfo:ScaleDamage(URO_BRACED_DAMAGE_MULT)

        attacker.UrokrakeSuppressionStacks =
            math.min(5, (attacker.UrokrakeSuppressionStacks or 0) + 1)
        attacker.UrokrakeSuppressionExpireT = CurTime() + 1.1

        -- Every four confirmed hits, apply a small suppressive shove.
        -- Rate-limited so an automatic weapon cannot launch the target.
        if (attacker.UrokrakeSuppressionStacks or 0) >= 4 and
           CurTime() >= (attacker.UrokrakeNextPushT or 0) then

            attacker.UrokrakeNextPushT = CurTime() + 1.4
            attacker.UrokrakeSuppressionStacks = 0

            local dir = target:GetPos() - attacker:GetPos()
            dir.z = 0

            if dir:LengthSqr() > 1 then
                dir:Normalize()

                if target:IsPlayer() then
                    target:SetVelocity(dir * 95 + Vector(0, 0, 18))
                elseif target:IsNPC() then
                    target:SetVelocity(dir * 65 + Vector(0, 0, 10))
                end
            end

            UroFX(target, 0.25)
        end
    end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/