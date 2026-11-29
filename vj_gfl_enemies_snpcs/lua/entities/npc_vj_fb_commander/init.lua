AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_Commander_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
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

-- Giordre: elite Varjager commander.
self.IsGiordre = true

-- Stability Index 9 / 60% damage reduction.
self.GiordreStabilityMax = 300
self.GiordreStability = self.GiordreStabilityMax
self.GiordreStabilityBroken = false
self.GiordreStabilityBreakUntil = 0

-- Loud Command.
self.GiordreCommandRadius = 1200
self.GiordreNextCommandRefreshT = CurTime() + 0.5

-- Vigilant thresholds.
self.GiordreCloseRange = 300
self.GiordreFarRange = 450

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
-- GIORDRE: ELITE COMMANDER
-- =========================================================

local GIORDRE_CAUTIOUS_SHOT_MULT = 1.10
local GIORDRE_COMMAND_DR = 0.70

local function GiordreHasNPCClass(ent, wantedClass)
    if not IsValid(ent) then return false end
    local classes = ent.VJ_NPC_Class
    if not istable(classes) then return false end
    return table.HasValue(classes, wantedClass)
end

local function GiordreFX(ent, scale)
    if not IsValid(ent) then return end
    local ed = EffectData()
    ed:SetOrigin(ent:WorldSpaceCenter())
    ed:SetEntity(ent)
    ed:SetScale(scale or 0.35)
    util.Effect("cball_bounce", ed, true, true)
end

function ENT:GiordreBreakStability()
    if self.GiordreStabilityBroken then return end

    self.GiordreStability = 0
    self.GiordreStabilityBroken = true
    self.GiordreStabilityBreakUntil = CurTime() + 3

    local ed = EffectData()
    ed:SetOrigin(self:WorldSpaceCenter())
    ed:SetEntity(self)
    ed:SetScale(1.1)
    util.Effect("ManhackSparks", ed, true, true)

    self:EmitSound("ambient/energy/weld2.wav", 82, 96, 0.7)
    self.GiordreNextCommandRefreshT = math.huge
end

function ENT:GiordreRefreshCommand()
    if self.GiordreStabilityBroken then return end
    if (self.GiordreStability or 0) <= 0 then return end
    if CurTime() < (self.GiordreNextCommandRefreshT or 0) then return end

    self.GiordreNextCommandRefreshT = CurTime() + 0.45

    local buffed = 0
    for _, ally in ipairs(ents.FindInSphere(self:GetPos(), self.GiordreCommandRadius or 1200)) do
        if ally ~= self and ally:IsNPC() and GiordreHasNPCClass(ally, "CLASS_FB") then
            ally.GiordreCommandUntil = CurTime() + 0.75
            ally.GiordreCommander = self

            buffed = buffed + 1
            if buffed <= 3 and math.random(1, 7) == 1 then
                GiordreFX(ally, 0.18)
            end
        end
    end
end

function ENT:CustomOnThink_AIEnabled()
    self:GiordreRefreshCommand()
end

if SERVER and not _G.GFL_GiordreDamageHookInstalled then
    _G.GFL_GiordreDamageHookInstalled = true

    hook.Add("EntityTakeDamage", "GFL_GiordreEliteCommanderDamageSystem", function(target, dmginfo)
        if not IsValid(target) then return end

        if (target.GiordreCommandUntil or 0) > CurTime() then
            local commander = target.GiordreCommander
            if IsValid(commander) and commander.IsGiordre and
               not commander.GiordreStabilityBroken and
               (commander.GiordreStability or 0) > 0 then
                dmginfo:ScaleDamage(GIORDRE_COMMAND_DR)
            end
        end

        if target.IsGiordre then
            local rawDamage = dmginfo:GetDamage()

            local attacker = dmginfo:GetAttacker()
            if IsValid(attacker) and attacker:IsWeapon() and IsValid(attacker:GetOwner()) then
                attacker = attacker:GetOwner()
            end

            if IsValid(attacker) and attacker ~= target then
                local dist = attacker:GetPos():Distance(target:GetPos())
                if dist >= (target.GiordreFarRange or 450) then
                    dmginfo:ScaleDamage(0.50)
                elseif dist <= (target.GiordreCloseRange or 300) then
                    dmginfo:ScaleDamage(1.50)
                end
            end

            if target.GiordreStabilityBroken then
                if CurTime() < (target.GiordreStabilityBreakUntil or 0) then
                    dmginfo:ScaleDamage(1.15)
                end
            else
                dmginfo:ScaleDamage(0.40)

                target.GiordreStability = math.max(
                    0,
                    (target.GiordreStability or 0) - rawDamage
                )

                if target.GiordreStability <= 0 then
                    target:GiordreBreakStability()
                end
            end
        end

        local attacker = dmginfo:GetAttacker()
        if IsValid(attacker) and attacker:IsWeapon() and IsValid(attacker:GetOwner()) then
            attacker = attacker:GetOwner()
        end

        if not IsValid(attacker) or not attacker.IsGiordre then
            local inf = dmginfo:GetInflictor()
            if IsValid(inf) and inf:IsWeapon() and IsValid(inf:GetOwner()) and inf:GetOwner().IsGiordre then
                attacker = inf:GetOwner()
            end
        end

        if IsValid(attacker) and attacker.IsGiordre and target ~= attacker then
            dmginfo:ScaleDamage(GIORDRE_CAUTIOUS_SHOT_MULT)
        end
    end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/