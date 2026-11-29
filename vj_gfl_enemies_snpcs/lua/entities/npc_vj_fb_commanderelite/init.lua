AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_CommanderElite_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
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

-- Giordre: elite Varjager commander.
self.IsGiordre = true
self.IsGiordreElite = true

-- Stability Index 9 / 60% damage reduction.
self.GiordreStabilityMax = 380
self.GiordreStability = self.GiordreStabilityMax
self.GiordreStabilityBroken = false
self.GiordreStabilityBreakUntil = 0

-- Loud Command.
self.GiordreCommandRadius = 1450
self.GiordreNextCommandRefreshT = CurTime() + 0.5

-- Vigilant thresholds.
self.GiordreCloseRange = 300
self.GiordreFarRange = 450

-- Elite emergency bodyguard.
-- Summons ONE Berserker if enemies breach his position or HP becomes critical.
self.GiordreBerserkerCalled = false
self.GiordreBerserkerClass = "npc_vj_fb_berserker"
self.GiordreBerserkerTriggerRange = 330
self.GiordreBerserkerHPTrigger = 0.45
self.GiordreNextBerserkerCheckT = CurTime() + 1.5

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
local GIORDRE_COMMAND_DR = 0.65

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


function ENT:GiordreFindBerserkerSpawn()
    local origin = self:GetPos()

    -- Prefer spawning behind / to the side of the commander.
    local offsets = {
        -self:GetForward() * 120 + self:GetRight() * 85,
        -self:GetForward() * 120 - self:GetRight() * 85,
        self:GetRight() * 145,
        -self:GetRight() * 145,
        -self:GetForward() * 165
    }

    for _, offset in ipairs(offsets) do
        local candidate = origin + offset + Vector(0, 0, 8)

        local ground = util.TraceLine({
            start = candidate + Vector(0, 0, 72),
            endpos = candidate - Vector(0, 0, 100),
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

function ENT:GiordreCallBerserker()
    if self.GiordreBerserkerCalled then return false end

    local className = self.GiordreBerserkerClass or "npc_vj_fb_berserker"
    if not scripted_ents.GetStored(className) then
        -- Do not consume the one-time call if the Berserker entity is missing.
        self.GiordreNextBerserkerCheckT = CurTime() + 5
        return false
    end

    local spawnPos = self:GiordreFindBerserkerSpawn()
    if not spawnPos then
        self.GiordreNextBerserkerCheckT = CurTime() + 2
        return false
    end

    local berserker = ents.Create(className)
    if not IsValid(berserker) then
        self.GiordreNextBerserkerCheckT = CurTime() + 3
        return false
    end

    berserker:SetPos(spawnPos)
    berserker:SetAngles(Angle(0, self:GetAngles().y, 0))
    berserker:Spawn()
    berserker:Activate()

    self.GiordreBerserkerCalled = true
    self.GiordreSummonedBerserker = berserker

    -- Make the entrance readable without requiring a custom model/effect.
    local ed = EffectData()
    ed:SetOrigin(spawnPos + Vector(0, 0, 35))
    ed:SetScale(1.2)
    util.Effect("cball_explode", ed, true, true)

    self:EmitSound(
        "npc/combine_soldier/vo/overwatchrequestreinforcement.wav",
        90, 92, 1
    )

    -- If VJ already has a valid enemy, hand it to the bodyguard when possible.
    local enemy = self:GetEnemy()
    if IsValid(enemy) and berserker.SetEnemy then
        berserker:SetEnemy(enemy)
    end

    return true
end

function ENT:GiordreEliteCheckBerserker()
    if not self.IsGiordreElite then return end
    if self.GiordreBerserkerCalled then return end
    if CurTime() < (self.GiordreNextBerserkerCheckT or 0) then return end

    self.GiordreNextBerserkerCheckT = CurTime() + 0.45

    local maxHP = self:GetMaxHealth()
    if maxHP <= 0 then maxHP = 700 end

    -- Trigger 1: commander is badly wounded.
    if self:Health() <= maxHP * (self.GiordreBerserkerHPTrigger or 0.45) then
        self:GiordreCallBerserker()
        return
    end

    -- Trigger 2: his current enemy breaches the command position.
    local enemy = self:GetEnemy()
    if IsValid(enemy) and
       self:GetPos():Distance(enemy:GetPos()) <= (self.GiordreBerserkerTriggerRange or 330) then
        self:GiordreCallBerserker()
    end
end

function ENT:CustomOnThink_AIEnabled()
    self:GiordreRefreshCommand()
    self:GiordreEliteCheckBerserker()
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