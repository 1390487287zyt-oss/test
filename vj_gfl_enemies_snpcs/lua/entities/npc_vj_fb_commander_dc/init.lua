AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_Commander_DC_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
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

-- Giordre BLUE: tactical fire-control commander.
self.IsGiordreBlue = true

-- BLUE is an offensive commander rather than a defensive aura unit.
self.GiordreBlueStabilityMax = 250
self.GiordreBlueStability = self.GiordreBlueStabilityMax
self.GiordreBlueStabilityBroken = false
self.GiordreBlueStabilityBreakUntil = 0

-- Priority Target.
self.GiordreBluePriorityRadius = 1600
self.GiordreBluePriorityDuration = 6
self.GiordreBluePriorityCooldown = 12
self.GiordreBlueNextPriorityT = CurTime() + math.Rand(3, 5)

-- Rally Order.
self.GiordreBlueRallyRadius = 1000
self.GiordreBlueRallyDuration = 5
self.GiordreBlueRallyCooldown = 18
self.GiordreBlueNextRallyT = CurTime() + math.Rand(7, 10)

-- Retains Giordre's range vulnerability profile.
self.GiordreBlueCloseRange = 300
self.GiordreBlueFarRange = 450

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
-- GIORDRE BLUE: TACTICAL COMMANDER
-- Priority Target = offensive focus fire.
-- Rally Order = temporary movement boost when an ally is badly wounded.
-- Breaking Stability collapses his active orders.
-- =========================================================

local BLUE_ALLY_DAMAGE_MULT = 1.15
local BLUE_SELF_DAMAGE_MULT = 1.20
local BLUE_RALLY_SPEED_MULT = 1.20
local BLUE_LOW_HP_THRESHOLD = 0.35

local function BlueHasClass(ent, wanted)
    if not IsValid(ent) then return false end
    local classes = ent.VJ_NPC_Class
    return istable(classes) and table.HasValue(classes, wanted)
end

local function BlueFX(ent, scale)
    if not IsValid(ent) then return end
    local ed = EffectData()
    ed:SetOrigin(ent:WorldSpaceCenter())
    ed:SetEntity(ent)
    ed:SetScale(scale or 0.35)
    util.Effect("cball_bounce", ed, true, true)
end

local function BlueCommanderActive(ent)
    return IsValid(ent) and ent.IsGiordreBlue
        and not ent.GiordreBlueStabilityBroken
        and (ent.GiordreBlueStability or 0) > 0
end

function ENT:GiordreBlueCancelPriority()
    local target = self.GiordreBluePriorityTarget
    if IsValid(target) and target.GiordreBluePriorityCommander == self then
        target.GiordreBluePriorityCommander = nil
        target.GiordreBluePriorityUntil = 0
    end
    self.GiordreBluePriorityTarget = nil
    self.GiordreBluePriorityUntil = 0
end

function ENT:GiordreBlueRestoreRally()
    for _, ally in ipairs(ents.GetAll()) do
        if IsValid(ally) and ally.GiordreBlueRallyCommander == self then
            if isnumber(ally.GiordreBlueOldMovementSpeed) then
                ally.MovementSpeed = ally.GiordreBlueOldMovementSpeed
            end
            if isnumber(ally.GiordreBlueOldRunSpeed) then
                ally.RunSpeed = ally.GiordreBlueOldRunSpeed
            end
            ally.GiordreBlueOldMovementSpeed = nil
            ally.GiordreBlueOldRunSpeed = nil
            ally.GiordreBlueRallyCommander = nil
            ally.GiordreBlueRallyUntil = 0
        end
    end
end

function ENT:GiordreBlueBreakStability()
    if self.GiordreBlueStabilityBroken then return end

    self.GiordreBlueStability = 0
    self.GiordreBlueStabilityBroken = true
    self.GiordreBlueStabilityBreakUntil = CurTime() + 3

    local ed = EffectData()
    ed:SetOrigin(self:WorldSpaceCenter())
    ed:SetEntity(self)
    ed:SetScale(1.1)
    util.Effect("ManhackSparks", ed, true, true)

    self:EmitSound("ambient/energy/weld2.wav", 82, 96, 0.7)
    self:GiordreBlueCancelPriority()
    self:GiordreBlueRestoreRally()
end

function ENT:GiordreBluePriorityThink()
    if not BlueCommanderActive(self) then return end

    if IsValid(self.GiordreBluePriorityTarget) then
        if CurTime() < (self.GiordreBluePriorityUntil or 0) then return end
        self:GiordreBlueCancelPriority()
    end

    if CurTime() < (self.GiordreBlueNextPriorityT or 0) then return end

    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return end
    if self:GetPos():Distance(enemy:GetPos()) > (self.GiordreBluePriorityRadius or 1600) then return end

    self.GiordreBlueNextPriorityT = CurTime() + (self.GiordreBluePriorityCooldown or 12)
    self.GiordreBluePriorityTarget = enemy
    self.GiordreBluePriorityUntil = CurTime() + (self.GiordreBluePriorityDuration or 6)

    enemy.GiordreBluePriorityCommander = self
    enemy.GiordreBluePriorityUntil = self.GiordreBluePriorityUntil

    BlueFX(enemy, 0.55)
    self:EmitSound("buttons/button17.wav", 72, 112, 0.55)
end

function ENT:GiordreBlueRallyThink()
    if not BlueCommanderActive(self) then return end
    if CurTime() < (self.GiordreBlueNextRallyT or 0) then return end

    local radius = self.GiordreBlueRallyRadius or 1000
    local wounded = false

    for _, ally in ipairs(ents.FindInSphere(self:GetPos(), radius)) do
        if ally ~= self and ally:IsNPC() and BlueHasClass(ally, "CLASS_FB") then
            local maxHP = ally:GetMaxHealth()
            if maxHP > 0 and ally:Health() / maxHP <= BLUE_LOW_HP_THRESHOLD then
                wounded = true
                break
            end
        end
    end

    if not wounded then return end

    self.GiordreBlueNextRallyT = CurTime() + (self.GiordreBlueRallyCooldown or 18)
    local untilT = CurTime() + (self.GiordreBlueRallyDuration or 5)
    local shown = 0

    for _, ally in ipairs(ents.FindInSphere(self:GetPos(), radius)) do
        if ally:IsNPC() and BlueHasClass(ally, "CLASS_FB") then
            -- Don't multiply repeatedly if several commanders overlap.
            if ally.GiordreBlueRallyCommander == nil then
                ally.GiordreBlueRallyCommander = self
                ally.GiordreBlueRallyUntil = untilT
                ally.GiordreBlueOldMovementSpeed = ally.MovementSpeed
                ally.GiordreBlueOldRunSpeed = ally.RunSpeed

                if isnumber(ally.MovementSpeed) and ally.MovementSpeed > 0 then
                    ally.MovementSpeed = ally.MovementSpeed * BLUE_RALLY_SPEED_MULT
                end
                if isnumber(ally.RunSpeed) and ally.RunSpeed > 0 then
                    ally.RunSpeed = ally.RunSpeed * BLUE_RALLY_SPEED_MULT
                end

                shown = shown + 1
                if shown <= 5 then BlueFX(ally, 0.20) end
            end
        end
    end

    self:EmitSound("buttons/button24.wav", 74, 105, 0.55)
end

function ENT:GiordreBlueMaintainRally()
    for _, ally in ipairs(ents.FindInSphere(self:GetPos(), 1300)) do
        if IsValid(ally) and ally.GiordreBlueRallyCommander == self then
            if not BlueCommanderActive(self) or CurTime() >= (ally.GiordreBlueRallyUntil or 0) then
                if isnumber(ally.GiordreBlueOldMovementSpeed) then
                    ally.MovementSpeed = ally.GiordreBlueOldMovementSpeed
                end
                if isnumber(ally.GiordreBlueOldRunSpeed) then
                    ally.RunSpeed = ally.GiordreBlueOldRunSpeed
                end
                ally.GiordreBlueOldMovementSpeed = nil
                ally.GiordreBlueOldRunSpeed = nil
                ally.GiordreBlueRallyCommander = nil
                ally.GiordreBlueRallyUntil = 0
            end
        end
    end
end

function ENT:CustomOnThink_AIEnabled()
    self:GiordreBluePriorityThink()
    self:GiordreBlueRallyThink()
    self:GiordreBlueMaintainRally()
end

function ENT:OnRemove()
    self:GiordreBlueCancelPriority()
    self:GiordreBlueRestoreRally()
end

if SERVER and not _G.GFL_GiordreBlueDamageHookInstalled then
    _G.GFL_GiordreBlueDamageHookInstalled = true

    hook.Add("EntityTakeDamage", "GFL_GiordreBlueTacticalCommanderSystem", function(target, dmginfo)
        if not IsValid(target) then return end

        -- BLUE's own Stability.
        if target.IsGiordreBlue then
            local rawDamage = dmginfo:GetDamage()
            local source = dmginfo:GetAttacker()

            if IsValid(source) and source:IsWeapon() and IsValid(source:GetOwner()) then
                source = source:GetOwner()
            end

            if IsValid(source) and source ~= target then
                local dist = source:GetPos():Distance(target:GetPos())
                if dist >= (target.GiordreBlueFarRange or 450) then
                    dmginfo:ScaleDamage(0.50)
                elseif dist <= (target.GiordreBlueCloseRange or 300) then
                    dmginfo:ScaleDamage(1.50)
                end
            end

            if target.GiordreBlueStabilityBroken then
                if CurTime() < (target.GiordreBlueStabilityBreakUntil or 0) then
                    dmginfo:ScaleDamage(1.15)
                end
            else
                -- 50% incoming damage while Stability remains.
                dmginfo:ScaleDamage(0.50)
                target.GiordreBlueStability = math.max(
                    0,
                    (target.GiordreBlueStability or 0) - rawDamage
                )

                if target.GiordreBlueStability <= 0 then
                    target:GiordreBlueBreakStability()
                end
            end
        end

        -- Priority Target bonus.
        local commander = target.GiordreBluePriorityCommander
        if not BlueCommanderActive(commander) then return end
        if CurTime() >= (target.GiordreBluePriorityUntil or 0) then return end
        if commander.GiordreBluePriorityTarget ~= target then return end

        local attacker = dmginfo:GetAttacker()
        if IsValid(attacker) and attacker:IsWeapon() and IsValid(attacker:GetOwner()) then
            attacker = attacker:GetOwner()
        end

        if not IsValid(attacker) or (not attacker:IsNPC() and attacker ~= commander) then
            local inf = dmginfo:GetInflictor()
            if IsValid(inf) and inf:IsWeapon() and IsValid(inf:GetOwner()) then
                attacker = inf:GetOwner()
            end
        end

        if attacker == commander then
            dmginfo:ScaleDamage(BLUE_SELF_DAMAGE_MULT)
        elseif IsValid(attacker) and attacker:IsNPC()
            and BlueHasClass(attacker, "CLASS_FB")
            and attacker:GetPos():Distance(commander:GetPos()) <= (commander.GiordreBluePriorityRadius or 1600) then
            dmginfo:ScaleDamage(BLUE_ALLY_DAMAGE_MULT)
        end
    end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/