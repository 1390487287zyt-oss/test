AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_CommanderElite_RT_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
ENT.StartHealth = 700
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

-- Giordre Elite RED: Warlord / breakthrough commander.
self.IsGiordreEliteRed = true

-- Heavy elite Stability.
self.WarlordStabilityMax = 380
self.WarlordStability = self.WarlordStabilityMax
self.WarlordStabilityBroken = false
self.WarlordStabilityBreakUntil = 0

-- War Cry.
self.WarlordWarCryRadius = 1500
self.WarlordWarCryDuration = 6
self.WarlordWarCryCooldown = 17
self.WarlordNextWarCryT = CurTime() + math.Rand(5, 8)

-- Blood for Blood.
self.WarlordRage = 0
self.WarlordRageMax = 5
self.WarlordRageDamagePerStack = 0.05
self.WarlordRageRadius = 1000

-- Final Offensive.
self.WarlordFinalOffensiveUsed = false
self.WarlordFinalOffensiveHP = 0.25

-- Reinforcement composition.
self.WarlordBerserkerClass = "npc_vj_fb_berserker"
self.WarlordAssaultClasses = {
    "npc_vj_fb_felade",
    "npc_vj_fb_pincer",
    "npc_vj_fb_felaste"
}

-- Classic Giordre range profile.
self.WarlordCloseRange = 300
self.WarlordFarRange = 450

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
-- GIORDRE ELITE RED: WARLORD
--
-- War Cry:
--   nearby CLASS_FB allies gain +25% movement speed and +20% damage
--   for 6 seconds, but also take +10% incoming damage.
--
-- Blood for Blood:
--   nearby allied Varjager deaths grant Rage stacks.
--   Each stack gives the Warlord +5% outgoing damage, max 5 stacks.
--
-- Berserk State:
--   when Stability breaks, Warlord loses the protection but gains
--   +20% movement speed and +20% outgoing damage.
--
-- Final Offensive:
--   once at <=25% HP, summons 1 Berserker + 2-3 assault Varjagers
--   and immediately triggers an empowered War Cry.
-- =========================================================

local WARCRY_DAMAGE_MULT = 1.20
local WARCRY_INCOMING_MULT = 1.10
local WARCRY_SPEED_MULT = 1.25

local FINAL_DAMAGE_MULT = 1.30
local FINAL_INCOMING_MULT = 1.15
local FINAL_SPEED_MULT = 1.35
local FINAL_DURATION = 7

local BERSERK_DAMAGE_MULT = 1.20
local BERSERK_SPEED_MULT = 1.20

local function WarlordHasClass(ent, wanted)
    if not IsValid(ent) then return false end
    local classes = ent.VJ_NPC_Class
    return istable(classes) and table.HasValue(classes, wanted)
end

local function WarlordActive(ent)
    return IsValid(ent) and ent.IsGiordreEliteRed
end

local function WarlordFX(ent, scale)
    if not IsValid(ent) then return end
    local ed = EffectData()
    ed:SetOrigin(ent:WorldSpaceCenter())
    ed:SetEntity(ent)
    ed:SetScale(scale or 0.35)
    util.Effect("cball_bounce", ed, true, true)
end

function ENT:WarlordRestoreAlly(ally)
    if not IsValid(ally) then return end
    if ally.WarlordCommander ~= self then return end

    if isnumber(ally.WarlordOldMovementSpeed) then
        ally.MovementSpeed = ally.WarlordOldMovementSpeed
    end

    if isnumber(ally.WarlordOldRunSpeed) then
        ally.RunSpeed = ally.WarlordOldRunSpeed
    end

    ally.WarlordOldMovementSpeed = nil
    ally.WarlordOldRunSpeed = nil
    ally.WarlordCommander = nil
    ally.WarlordBuffUntil = 0
    ally.WarlordFinalBuff = false
end

function ENT:WarlordRestoreAllies()
    for _, ally in ipairs(ents.GetAll()) do
        if IsValid(ally) and ally.WarlordCommander == self then
            self:WarlordRestoreAlly(ally)
        end
    end
end

function ENT:WarlordApplyWarCry(isFinal)
    if not WarlordActive(self) then return false end

    local radius = self.WarlordWarCryRadius or 1500
    local duration = isFinal and FINAL_DURATION or (self.WarlordWarCryDuration or 6)
    local speedMult = isFinal and FINAL_SPEED_MULT or WARCRY_SPEED_MULT
    local untilT = CurTime() + duration
    local buffed = 0

    for _, ally in ipairs(ents.FindInSphere(self:GetPos(), radius)) do
        if ally:IsNPC() and WarlordHasClass(ally, "CLASS_FB") then
            -- No stacking from several RED Warlords.
            if ally.WarlordCommander == nil or ally.WarlordCommander == self then
                if ally.WarlordCommander == nil then
                    ally.WarlordOldMovementSpeed = ally.MovementSpeed
                    ally.WarlordOldRunSpeed = ally.RunSpeed
                end

                ally.WarlordCommander = self
                ally.WarlordBuffUntil = untilT
                ally.WarlordFinalBuff = isFinal and true or false

                if isnumber(ally.WarlordOldMovementSpeed) and ally.WarlordOldMovementSpeed > 0 then
                    ally.MovementSpeed = ally.WarlordOldMovementSpeed * speedMult
                end

                if isnumber(ally.WarlordOldRunSpeed) and ally.WarlordOldRunSpeed > 0 then
                    ally.RunSpeed = ally.WarlordOldRunSpeed * speedMult
                end

                buffed = buffed + 1
                if buffed <= 7 then
                    WarlordFX(ally, isFinal and 0.35 or 0.23)
                end
            end
        end
    end

    if buffed > 0 then
        self:EmitSound(
            isFinal and "npc/combine_soldier/vo/overwatchrequestreinforcement.wav"
                    or "npc/combine_soldier/vo/engaging.wav",
            isFinal and 92 or 84,
            isFinal and 90 or 102,
            1
        )
        return true
    end

    return false
end

function ENT:WarlordWarCryThink()
    if CurTime() < (self.WarlordNextWarCryT or 0) then return end
    if not IsValid(self:GetEnemy()) then return end

    if self:WarlordApplyWarCry(false) then
        self.WarlordNextWarCryT =
            CurTime() + (self.WarlordWarCryCooldown or 17)
    else
        self.WarlordNextWarCryT = CurTime() + 2
    end
end

function ENT:WarlordMaintainBuffs()
    for _, ally in ipairs(ents.FindInSphere(self:GetPos(), 1800)) do
        if IsValid(ally) and ally.WarlordCommander == self then
            if CurTime() >= (ally.WarlordBuffUntil or 0) then
                self:WarlordRestoreAlly(ally)
            end
        end
    end
end

function ENT:WarlordBreakStability()
    if self.WarlordStabilityBroken then return end

    self.WarlordStability = 0
    self.WarlordStabilityBroken = true
    self.WarlordStabilityBreakUntil = CurTime() + 3

    -- Enter Berserk State instead of becoming passive after Stability loss.
    if self.WarlordOldMovementSpeed == nil then
        self.WarlordOldMovementSpeed = self.MovementSpeed
        self.WarlordOldRunSpeed = self.RunSpeed

        if isnumber(self.MovementSpeed) and self.MovementSpeed > 0 then
            self.MovementSpeed = self.MovementSpeed * BERSERK_SPEED_MULT
        end

        if isnumber(self.RunSpeed) and self.RunSpeed > 0 then
            self.RunSpeed = self.RunSpeed * BERSERK_SPEED_MULT
        end
    end

    local ed = EffectData()
    ed:SetOrigin(self:WorldSpaceCenter())
    ed:SetEntity(self)
    ed:SetScale(1.5)
    util.Effect("ManhackSparks", ed, true, true)

    self:EmitSound("ambient/energy/weld2.wav", 86, 88, 0.9)
end

function ENT:WarlordFindSpawn(index)
    local origin = self:GetPos()

    local offsets = {
        -self:GetForward() * 135 + self:GetRight() * 110,
        -self:GetForward() * 135 - self:GetRight() * 110,
        self:GetRight() * 165,
        -self:GetRight() * 165,
        -self:GetForward() * 190,
        self:GetForward() * 150 + self:GetRight() * 110,
        self:GetForward() * 150 - self:GetRight() * 110
    }

    local shift = (index or 1) - 1

    for i = 1, #offsets do
        local offset = offsets[((i + shift - 1) % #offsets) + 1]
        local candidate = origin + offset + Vector(0, 0, 8)

        local ground = util.TraceLine({
            start = candidate + Vector(0, 0, 72),
            endpos = candidate - Vector(0, 0, 110),
            filter = self,
            mask = MASK_NPCSOLID
        })

        if ground.Hit then
            candidate = ground.HitPos + Vector(0, 0, 6)
        end

        local hull = util.TraceHull({
            start = candidate + Vector(0, 0, 4),
            endpos = candidate + Vector(0, 0, 4),
            mins = Vector(-24, -24, 0),
            maxs = Vector(24, 24, 78),
            filter = self,
            mask = MASK_NPCSOLID
        })

        if not hull.Hit then
            return candidate
        end
    end

    return nil
end

function ENT:WarlordSpawnReinforcement(className, index)
    if not className or not scripted_ents.GetStored(className) then return nil end

    local pos = self:WarlordFindSpawn(index)
    if not pos then return nil end

    local npc = ents.Create(className)
    if not IsValid(npc) then return nil end

    npc:SetPos(pos)
    npc:SetAngles(Angle(0, self:GetAngles().y, 0))
    npc:Spawn()
    npc:Activate()

    local enemy = self:GetEnemy()
    if IsValid(enemy) and npc.SetEnemy then
        npc:SetEnemy(enemy)
    end

    local ed = EffectData()
    ed:SetOrigin(pos + Vector(0, 0, 35))
    ed:SetScale(1.15)
    util.Effect("cball_explode", ed, true, true)

    return npc
end

function ENT:WarlordFinalOffensive()
    if self.WarlordFinalOffensiveUsed then return end
    self.WarlordFinalOffensiveUsed = true

    local spawned = 0

    if IsValid(self:WarlordSpawnReinforcement(
        self.WarlordBerserkerClass or "npc_vj_fb_berserker", 1
    )) then
        spawned = spawned + 1
    end

    local pool = self.WarlordAssaultClasses or {}
    local desired = math.random(2, 3)

    for i = 1, desired do
        local className = #pool > 0 and pool[math.random(1, #pool)] or nil
        if IsValid(self:WarlordSpawnReinforcement(className, i + 1)) then
            spawned = spawned + 1
        end
    end

    -- Final Offensive fires even if some configured NPC classes are missing.
    self:WarlordApplyWarCry(true)
    self.WarlordNextWarCryT = CurTime() + 20

    self:EmitSound(
        "npc/combine_soldier/vo/overwatchrequestreinforcement.wav",
        95, 86, 1
    )
end

function ENT:WarlordFinalThink()
    if self.WarlordFinalOffensiveUsed then return end

    local maxHP = self:GetMaxHealth()
    if maxHP <= 0 then maxHP = 700 end

    if self:Health() <= maxHP * (self.WarlordFinalOffensiveHP or 0.25) then
        self:WarlordFinalOffensive()
    end
end

function ENT:CustomOnThink_AIEnabled()
    self:WarlordWarCryThink()
    self:WarlordMaintainBuffs()
    self:WarlordFinalThink()
end

function ENT:OnRemove()
    self:WarlordRestoreAllies()
end

if SERVER and not _G.GFL_GiordreEliteRedHookInstalled then
    _G.GFL_GiordreEliteRedHookInstalled = true

    hook.Add("EntityTakeDamage", "GFL_GiordreEliteRedWarlordDamageSystem",
    function(target, dmginfo)
        if not IsValid(target) then return end

        -- -------------------------------------------------
        -- Warlord's own Stability + range profile.
        -- -------------------------------------------------
        if target.IsGiordreEliteRed then
            local rawDamage = dmginfo:GetDamage()

            local source = dmginfo:GetAttacker()
            if IsValid(source) and source:IsWeapon() and IsValid(source:GetOwner()) then
                source = source:GetOwner()
            end

            if IsValid(source) and source ~= target then
                local dist = source:GetPos():Distance(target:GetPos())

                if dist >= (target.WarlordFarRange or 450) then
                    dmginfo:ScaleDamage(0.50)
                elseif dist <= (target.WarlordCloseRange or 300) then
                    dmginfo:ScaleDamage(1.50)
                end
            end

            if not target.WarlordStabilityBroken then
                -- 60% reduction while Stability is active.
                dmginfo:ScaleDamage(0.40)

                target.WarlordStability = math.max(
                    0,
                    (target.WarlordStability or 0) - rawDamage
                )

                if target.WarlordStability <= 0 then
                    target:WarlordBreakStability()
                end
            end
        end

        -- -------------------------------------------------
        -- War Cry risk/reward: buffed allies deal more AND take more.
        -- -------------------------------------------------
        if target.WarlordCommander and
           CurTime() < (target.WarlordBuffUntil or 0) then

            local commander = target.WarlordCommander

            if WarlordActive(commander) then
                dmginfo:ScaleDamage(
                    target.WarlordFinalBuff
                    and FINAL_INCOMING_MULT
                    or WARCRY_INCOMING_MULT
                )
            end
        end

        -- -------------------------------------------------
        -- Outgoing attacker resolution.
        -- -------------------------------------------------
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

        if not IsValid(attacker) then return end

        -- War Cry damage.
        if attacker.WarlordCommander and
           CurTime() < (attacker.WarlordBuffUntil or 0) then

            local commander = attacker.WarlordCommander

            if WarlordActive(commander) then
                dmginfo:ScaleDamage(
                    attacker.WarlordFinalBuff
                    and FINAL_DAMAGE_MULT
                    or WARCRY_DAMAGE_MULT
                )
            end
        end

        -- Warlord Rage stacks and Berserk State.
        if attacker.IsGiordreEliteRed then
            local stacks = math.Clamp(
                attacker.WarlordRage or 0,
                0,
                attacker.WarlordRageMax or 5
            )

            if stacks > 0 then
                dmginfo:ScaleDamage(
                    1 + stacks * (attacker.WarlordRageDamagePerStack or 0.05)
                )
            end

            if attacker.WarlordStabilityBroken then
                dmginfo:ScaleDamage(BERSERK_DAMAGE_MULT)
            end
        end
    end)

    hook.Add("OnNPCKilled", "GFL_GiordreEliteRedBloodForBlood",
    function(victim, attacker, inflictor)
        if not IsValid(victim) then return end

        -- Only allied Varjager deaths feed Rage.
        if not WarlordHasClass(victim, "CLASS_FB") then return end

        for _, warlord in ipairs(ents.FindByClass("npc_vj_fb_commanderelite_rt")) do
            if WarlordActive(warlord)
            and victim ~= warlord
            and warlord:GetPos():Distance(victim:GetPos()) <= (warlord.WarlordRageRadius or 1000) then

                warlord.WarlordRage = math.min(
                    warlord.WarlordRageMax or 5,
                    (warlord.WarlordRage or 0) + 1
                )

                WarlordFX(warlord, 0.20 + warlord.WarlordRage * 0.03)

                -- Bloodshed also slightly accelerates the next War Cry.
                warlord.WarlordNextWarCryT = math.max(
                    CurTime() + 2,
                    (warlord.WarlordNextWarCryT or CurTime()) - 1
                )
            end
        end
    end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/