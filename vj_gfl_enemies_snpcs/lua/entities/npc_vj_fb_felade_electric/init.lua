AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_Felade_Electric_slg_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
ENT.StartHealth = 220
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

    self:Give("weapon_vj_fb_smg")

    -- Felagi-Lade ELE: mobile electric shock trooper.
    self.IsFelagiLadeEle = true

    self.LadeEleStabilityMax = 150
    self.LadeEleStability = self.LadeEleStabilityMax
    self.LadeEleStabilityBroken = false
    self.LadeEleStabilityBreakUntil = 0

    -- Frontal Assault / mobility.
    self.LadeEleNextStrafeT = CurTime() + math.Rand(2.5, 4.5)
    self.LadeEleStrafeMinDist = 280
    self.LadeEleStrafeMaxDist = 1050

    -- Power Surge.
    self.LadeEleNextSurgeT = CurTime() + math.Rand(5.5, 8.0)
    self.LadeEleSurgeReadyUntil = 0
    self.LadeEleSurgeCooldownMin = 7
    self.LadeEleSurgeCooldownMax = 9
    self.LadeEleDirectShockDamage = 11
    self.LadeEleChainShockDamage = 7
    self.LadeEleChainRadius = 240
    self.LadeEleMaxChainTargets = 3

    -- Electric Shock status.
    self.LadeEleShockDuration = 2
    self.LadeEleShockVulnerability = 1.15
    self.LadeEleElectricResistance = 0.50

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

local function LadeEleHasClass(ent, className)
    if not IsValid(ent) then return false end
    local classes = ent.VJ_NPC_Class
    return istable(classes) and table.HasValue(classes, className)
end

local function LadeEleIsEnemy(attacker, ent)
    if not IsValid(ent) or ent == attacker then return false end
    if ent:IsPlayer() then
        return ent:Alive() and not attacker.PlayerFriendly
    end
    if ent:IsNPC() then
        return not LadeEleHasClass(ent, "CLASS_FB")
    end
    return false
end

local function LadeEleTeslaFX(ent, magnitude)
    if not IsValid(ent) then return end
    local ed = EffectData()
    ed:SetEntity(ent)
    ed:SetOrigin(ent:WorldSpaceCenter())
    ed:SetMagnitude(magnitude or 1)
    ed:SetScale(1)
    util.Effect("TeslaHitBoxes", ed, true, true)
end

local function LadeEleArcFX(startPos, endPos)
    local ed = EffectData()
    ed:SetStart(startPos)
    ed:SetOrigin(endPos)
    ed:SetScale(0.55)
    util.Effect("ToolTracer", ed, true, true)
end

function ENT:LadeEleBreakStability()
    if self.LadeEleStabilityBroken then return end
    self.LadeEleStability = 0
    self.LadeEleStabilityBroken = true
    self.LadeEleStabilityBreakUntil = CurTime() + 2.5
    LadeEleTeslaFX(self, 2)
    self:EmitSound("ambient/energy/zap3.wav", 76, 94, 0.65)
end

function ENT:LadeEleTryStrafe()
    if CurTime() < (self.LadeEleNextStrafeT or 0) then return end
    if not self:IsOnGround() then return end
    if self.IsBusy and self:IsBusy() then return end

    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return end

    local dist = self:GetPos():Distance(enemy:GetPos())
    if dist < (self.LadeEleStrafeMinDist or 280) or dist > (self.LadeEleStrafeMaxDist or 1050) then return end

    local side = math.random(0, 1) == 0 and -1 or 1
    local dir = self:GetRight() * side
    dir = (dir + self:GetForward() * math.Rand(-0.12, 0.12)):GetNormalized()

    local startPos = self:GetPos() + Vector(0, 0, 28)
    local tr = util.TraceHull({
        start = startPos,
        endpos = startPos + dir * 150,
        mins = Vector(-18, -18, 0),
        maxs = Vector(18, 18, 64),
        filter = self,
        mask = MASK_NPCSOLID
    })

    if tr.Hit then
        self.LadeEleNextStrafeT = CurTime() + 1.2
        return
    end

    self:SetVelocity(dir * 310 + Vector(0, 0, 45))
    self.LadeEleNextStrafeT = CurTime() + math.Rand(3.5, 5.5)
end

function ENT:LadeEleArmPowerSurge()
    if CurTime() < (self.LadeEleNextSurgeT or 0) then return end
    if (self.LadeEleSurgeReadyUntil or 0) > CurTime() then return end

    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return end
    if self:GetPos():Distance(enemy:GetPos()) > 1600 then return end

    self.LadeEleSurgeReadyUntil = CurTime() + 2.75
    self.LadeEleNextSurgeT = CurTime() + math.Rand(
        self.LadeEleSurgeCooldownMin or 7,
        self.LadeEleSurgeCooldownMax or 9
    )

    LadeEleTeslaFX(self, 1)
    self:EmitSound("ambient/energy/zap1.wav", 68, 112, 0.45)
end

function ENT:LadeEleMarkShock(target)
    if not IsValid(target) then return end
    target.GFL_ElectricShockUntil = math.max(
        target.GFL_ElectricShockUntil or 0,
        CurTime() + (self.LadeEleShockDuration or 2)
    )
    target.GFL_ElectricShockMult = self.LadeEleShockVulnerability or 1.15
end

function ENT:LadeEleDealShock(target, damage)
    if not IsValid(target) then return end

    local pos = target:WorldSpaceCenter()
    local dmg = DamageInfo()
    dmg:SetDamage(damage)
    dmg:SetDamageType(DMG_SHOCK)
    dmg:SetAttacker(self)
    dmg:SetInflictor(self)
    dmg:SetDamagePosition(pos)
    target:TakeDamageInfo(dmg)

    self:LadeEleMarkShock(target)
    LadeEleTeslaFX(target, 1)
    target:EmitSound("ambient/energy/zap" .. math.random(1, 3) .. ".wav", 66, math.random(96, 108), 0.38)
end

function ENT:LadeEleApplyPowerSurge(primaryTarget)
    if not IsValid(primaryTarget) or not LadeEleIsEnemy(self, primaryTarget) then return end

    local hitPos = primaryTarget:WorldSpaceCenter()
    self:LadeEleDealShock(primaryTarget, self.LadeEleDirectShockDamage or 11)

    local candidates = {}
    for _, ent in ipairs(ents.FindInSphere(hitPos, self.LadeEleChainRadius or 240)) do
        if ent ~= primaryTarget and LadeEleIsEnemy(self, ent) then
            candidates[#candidates + 1] = ent
        end
    end

    table.sort(candidates, function(x, y)
        return x:GetPos():DistToSqr(hitPos) < y:GetPos():DistToSqr(hitPos)
    end)

    local previousPos = hitPos
    local count = math.min(#candidates, self.LadeEleMaxChainTargets or 3)
    for i = 1, count do
        local ent = candidates[i]
        local nextPos = ent:WorldSpaceCenter()
        LadeEleArcFX(previousPos, nextPos)
        self:LadeEleDealShock(ent, self.LadeEleChainShockDamage or 7)
        previousPos = nextPos
    end

    self.LadeEleNextStrafeT = math.min(self.LadeEleNextStrafeT or CurTime(), CurTime() + 0.25)
end

function ENT:CustomOnThink_AIEnabled()
    self:LadeEleTryStrafe()
    self:LadeEleArmPowerSurge()
end

if SERVER and not _G.GFL_FelagiLadeEleDamageHookInstalled then
    _G.GFL_FelagiLadeEleDamageHookInstalled = true

    hook.Add("EntityTakeDamage", "GFL_FelagiLadeEleDamageSystem", function(target, dmginfo)
        if not IsValid(target) then return end

        -- Electric Shock: all electrical attacks can exploit the status.
        if dmginfo:IsDamageType(DMG_SHOCK) and CurTime() < (target.GFL_ElectricShockUntil or 0) then
            dmginfo:ScaleDamage(target.GFL_ElectricShockMult or 1.15)
        end

        if target.IsFelagiLadeEle then
            if dmginfo:IsDamageType(DMG_SHOCK) then
                dmginfo:ScaleDamage(target.LadeEleElectricResistance or 0.50)
            end

            local rawDamage = dmginfo:GetDamage()

            if target.LadeEleStabilityBroken then
                if CurTime() < (target.LadeEleStabilityBreakUntil or 0) then
                    dmginfo:ScaleDamage(1.15)
                end
            else
                dmginfo:ScaleDamage(0.40)
                target.LadeEleStability = math.max(0, (target.LadeEleStability or 0) - rawDamage)

                if target.LadeEleStability <= 0 then
                    target:LadeEleBreakStability()
                end
            end
        end

        local attacker = dmginfo:GetAttacker()
        if IsValid(attacker) and attacker:IsWeapon() and IsValid(attacker:GetOwner()) then
            attacker = attacker:GetOwner()
        end

        if not IsValid(attacker) or not attacker.IsFelagiLadeEle then
            local inf = dmginfo:GetInflictor()
            if IsValid(inf) and inf:IsWeapon() and IsValid(inf:GetOwner()) and inf:GetOwner().IsFelagiLadeEle then
                attacker = inf:GetOwner()
            end
        end

        if not IsValid(attacker) or not attacker.IsFelagiLadeEle then return end
        if target == attacker or not LadeEleIsEnemy(attacker, target) then return end
        if (attacker.LadeEleSurgeReadyUntil or 0) <= CurTime() then return end

        local inflictor = dmginfo:GetInflictor()
        if not IsValid(inflictor) or not inflictor:IsWeapon() then return end

        attacker.LadeEleSurgeReadyUntil = 0
        attacker:LadeEleApplyPowerSurge(target)
    end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/