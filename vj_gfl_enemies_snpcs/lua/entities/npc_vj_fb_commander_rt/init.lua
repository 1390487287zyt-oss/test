AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_Commander_RT_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
ENT.StartHealth = 520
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

self:Give("weapon_vj_fb_hg")

-- Giordre RED: assault commander.
self.IsGiordreRed = true

-- RED is less defensive than standard Giordre.
self.GiordreRedStabilityMax = 220
self.GiordreRedStability = self.GiordreRedStabilityMax
self.GiordreRedStabilityBroken = false
self.GiordreRedStabilityBreakUntil = 0

-- Assault Order.
self.GiordreRedAssaultRadius = 1200
self.GiordreRedAssaultDuration = 6
self.GiordreRedAssaultCooldown = 18
self.GiordreRedNextAssaultT = CurTime() + math.Rand(5, 8)

-- Blood Momentum.
self.GiordreRedMomentum = 0
self.GiordreRedMomentumMax = 3

-- No Retreat / last push.
self.GiordreRedLastStandUsed = false
self.GiordreRedLastStandThreshold = 0.35

-- Retain Giordre's range profile.
self.GiordreRedCloseRange = 300
self.GiordreRedFarRange = 450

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
-- GIORDRE RED: ASSAULT COMMANDER
-- Short aggressive pushes instead of defensive protection.
--
-- Assault Order:
--   nearby CLASS_FB gain movement speed and outgoing damage.
--
-- Blood Momentum:
--   nearby enemy deaths shorten the next Assault Order cooldown.
--
-- No Retreat:
--   once per life, below 35% HP RED immediately triggers
--   an empowered assault.
--
-- Same-type Assault Orders do not stack.
-- =========================================================

local RED_DAMAGE_MULT = 1.10
local RED_LAST_DAMAGE_MULT = 1.15
local RED_SPEED_MULT = 1.25
local RED_LAST_SPEED_MULT = 1.30

local function RedHasClass(ent, wanted)
    if not IsValid(ent) then return false end
    local classes = ent.VJ_NPC_Class
    return istable(classes) and table.HasValue(classes, wanted)
end

local function RedCommanderActive(ent)
    return IsValid(ent)
        and ent.IsGiordreRed
        and not ent.GiordreRedStabilityBroken
        and (ent.GiordreRedStability or 0) > 0
end

local function RedFX(ent, scale)
    if not IsValid(ent) then return end
    local ed = EffectData()
    ed:SetOrigin(ent:WorldSpaceCenter())
    ed:SetEntity(ent)
    ed:SetScale(scale or 0.35)
    util.Effect("cball_bounce", ed, true, true)
end

function ENT:GiordreRedRestoreAssault()
    for _, ally in ipairs(ents.GetAll()) do
        if IsValid(ally) and ally.GiordreRedAssaultCommander == self then
            if isnumber(ally.GiordreRedOldMovementSpeed) then
                ally.MovementSpeed = ally.GiordreRedOldMovementSpeed
            end

            if isnumber(ally.GiordreRedOldRunSpeed) then
                ally.RunSpeed = ally.GiordreRedOldRunSpeed
            end

            ally.GiordreRedOldMovementSpeed = nil
            ally.GiordreRedOldRunSpeed = nil
            ally.GiordreRedAssaultCommander = nil
            ally.GiordreRedAssaultUntil = 0
            ally.GiordreRedAssaultLastStand = false
        end
    end
end

function ENT:GiordreRedBreakStability()
    if self.GiordreRedStabilityBroken then return end

    self.GiordreRedStability = 0
    self.GiordreRedStabilityBroken = true
    self.GiordreRedStabilityBreakUntil = CurTime() + 3

    local ed = EffectData()
    ed:SetOrigin(self:WorldSpaceCenter())
    ed:SetEntity(self)
    ed:SetScale(1.1)
    util.Effect("ManhackSparks", ed, true, true)

    self:EmitSound("ambient/energy/weld2.wav", 82, 96, 0.7)
    self:GiordreRedRestoreAssault()
end

function ENT:GiordreRedIssueAssault(isLastStand)
    if not RedCommanderActive(self) then return false end

    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return false end

    local radius = self.GiordreRedAssaultRadius or 1200
    if self:GetPos():Distance(enemy:GetPos()) > 1500 then return false end

    local duration = isLastStand and 7 or (self.GiordreRedAssaultDuration or 6)
    local speedMult = isLastStand and RED_LAST_SPEED_MULT or RED_SPEED_MULT

    local buffed = 0

    for _, ally in ipairs(ents.FindInSphere(self:GetPos(), radius)) do
        if ally:IsNPC() and RedHasClass(ally, "CLASS_FB") then
            -- Don't stack two RED orders onto the same NPC.
            if ally.GiordreRedAssaultCommander == nil then
                ally.GiordreRedAssaultCommander = self
                ally.GiordreRedAssaultUntil = CurTime() + duration
                ally.GiordreRedAssaultLastStand = isLastStand and true or false

                ally.GiordreRedOldMovementSpeed = ally.MovementSpeed
                ally.GiordreRedOldRunSpeed = ally.RunSpeed

                if isnumber(ally.MovementSpeed) and ally.MovementSpeed > 0 then
                    ally.MovementSpeed = ally.MovementSpeed * speedMult
                end

                if isnumber(ally.RunSpeed) and ally.RunSpeed > 0 then
                    ally.RunSpeed = ally.RunSpeed * speedMult
                end

                buffed = buffed + 1
                if buffed <= 6 then
                    RedFX(ally, isLastStand and 0.32 or 0.22)
                end
            end
        end
    end

    if isLastStand then
        self:EmitSound("buttons/button10.wav", 80, 92, 0.75)
    else
        self:EmitSound("buttons/button9.wav", 76, 104, 0.65)
    end

    return buffed > 0
end

function ENT:GiordreRedAssaultThink()
    if not RedCommanderActive(self) then return end

    if CurTime() >= (self.GiordreRedNextAssaultT or 0) then
        if self:GiordreRedIssueAssault(false) then
            self.GiordreRedNextAssaultT =
                CurTime() + (self.GiordreRedAssaultCooldown or 18)
        end
    end
end

function ENT:GiordreRedLastStandThink()
    if self.GiordreRedLastStandUsed then return end
    if not RedCommanderActive(self) then return end

    local maxHP = self:GetMaxHealth()
    if maxHP <= 0 then return end

    if (self:Health() / maxHP) <= (self.GiordreRedLastStandThreshold or 0.35) then
        self.GiordreRedLastStandUsed = true

        if self:GiordreRedIssueAssault(true) then
            -- Long cooldown so the normal order does not immediately follow.
            self.GiordreRedNextAssaultT = CurTime() + 16
        end
    end
end

function ENT:GiordreRedMaintainAssault()
    for _, ally in ipairs(ents.FindInSphere(self:GetPos(), 1400)) do
        if IsValid(ally) and ally.GiordreRedAssaultCommander == self then
            local active =
                RedCommanderActive(self)
                and CurTime() < (ally.GiordreRedAssaultUntil or 0)

            if not active then
                if isnumber(ally.GiordreRedOldMovementSpeed) then
                    ally.MovementSpeed = ally.GiordreRedOldMovementSpeed
                end

                if isnumber(ally.GiordreRedOldRunSpeed) then
                    ally.RunSpeed = ally.GiordreRedOldRunSpeed
                end

                ally.GiordreRedOldMovementSpeed = nil
                ally.GiordreRedOldRunSpeed = nil
                ally.GiordreRedAssaultCommander = nil
                ally.GiordreRedAssaultUntil = 0
                ally.GiordreRedAssaultLastStand = false
            end
        end
    end
end

function ENT:CustomOnThink_AIEnabled()
    self:GiordreRedAssaultThink()
    self:GiordreRedLastStandThink()
    self:GiordreRedMaintainAssault()
end

function ENT:OnRemove()
    self:GiordreRedRestoreAssault()
end

if SERVER and not _G.GFL_GiordreRedHookInstalled then
    _G.GFL_GiordreRedHookInstalled = true

    hook.Add("EntityTakeDamage", "GFL_GiordreRedAssaultCommanderSystem",
    function(target, dmginfo)
        if not IsValid(target) then return end

        -- RED's own defensive profile.
        if target.IsGiordreRed then
            local raw = dmginfo:GetDamage()

            local attacker = dmginfo:GetAttacker()
            if IsValid(attacker) and attacker:IsWeapon() and IsValid(attacker:GetOwner()) then
                attacker = attacker:GetOwner()
            end

            if IsValid(attacker) and attacker ~= target then
                local dist = attacker:GetPos():Distance(target:GetPos())

                if dist >= (target.GiordreRedFarRange or 450) then
                    dmginfo:ScaleDamage(0.50)
                elseif dist <= (target.GiordreRedCloseRange or 300) then
                    dmginfo:ScaleDamage(1.50)
                end
            end

            if target.GiordreRedStabilityBroken then
                if CurTime() < (target.GiordreRedStabilityBreakUntil or 0) then
                    dmginfo:ScaleDamage(1.15)
                end
            else
                -- RED is less protected than standard Giordre.
                dmginfo:ScaleDamage(0.55)

                target.GiordreRedStability = math.max(
                    0,
                    (target.GiordreRedStability or 0) - raw
                )

                if target.GiordreRedStability <= 0 then
                    target:GiordreRedBreakStability()
                end
            end
        end

        -- Assault Order damage bonus.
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

        if IsValid(attacker) and attacker:IsNPC()
            and attacker.GiordreRedAssaultCommander
            and CurTime() < (attacker.GiordreRedAssaultUntil or 0) then

            local commander = attacker.GiordreRedAssaultCommander

            if RedCommanderActive(commander) then
                dmginfo:ScaleDamage(
                    attacker.GiordreRedAssaultLastStand
                    and RED_LAST_DAMAGE_MULT
                    or RED_DAMAGE_MULT
                )
            end
        end
    end)

    hook.Add("OnNPCKilled", "GFL_GiordreRedBloodMomentum",
    function(victim, attacker, inflictor)
        if not IsValid(victim) then return end

        -- Any active RED commander near the kill gains momentum.
        for _, commander in ipairs(ents.FindByClass("npc_vj_fb_giordre_red")) do
            if RedCommanderActive(commander) and
               commander:GetPos():Distance(victim:GetPos()) <= 1200 then

                commander.GiordreRedMomentum = math.min(
                    commander.GiordreRedMomentumMax or 3,
                    (commander.GiordreRedMomentum or 0) + 1
                )

                -- Each stack shortens the next assault by 1.5 sec.
                commander.GiordreRedNextAssaultT = math.max(
                    CurTime() + 2,
                    (commander.GiordreRedNextAssaultT or CurTime()) - 1.5
                )

                RedFX(commander, 0.16)
            end
        end
    end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/