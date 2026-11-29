AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_Felade_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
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

-- Felagi-Lade: common mobile rifleman.
self.IsFelagiLade = true

-- Wiki: Stability Index 6, 60% damage reduction while Stability is active.
self.LadeStabilityMax = 150
self.LadeStability = self.LadeStabilityMax
self.LadeStabilityBroken = false
self.LadeStabilityBreakUntil = 0

-- Agile Combat: frequent short lateral repositioning.
self.LadeNextStrafeT = CurTime() + math.Rand(2.5, 4.5)
self.LadeStrafeMinDist = 280
self.LadeStrafeMaxDist = 1050

-- Reckless Shot: occasional committed burst.
self.LadeNextRecklessT = CurTime() + math.Rand(5, 8)
self.LadeRecklessReadyUntil = 0
self.LadeRecklessCooldown = 8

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
-- FELAGI-LADE: AGILE RIFLEMAN
-- Canonical anchors: Reckless Shot I, Agile Combat,
-- Stability Index 6 / 60% reduction.
-- =========================================================

local LADE_RECKLESS_DAMAGE_MULT = 1.20

local function LadeFX(ent, scale)
    if not IsValid(ent) then return end
    local ed = EffectData()
    ed:SetOrigin(ent:WorldSpaceCenter())
    ed:SetEntity(ent)
    ed:SetScale(scale or 0.35)
    util.Effect("cball_bounce", ed, true, true)
end

function ENT:LadeBreakStability()
    if self.LadeStabilityBroken then return end

    self.LadeStability = 0
    self.LadeStabilityBroken = true
    self.LadeStabilityBreakUntil = CurTime() + 2.5

    local ed = EffectData()
    ed:SetOrigin(self:WorldSpaceCenter())
    ed:SetEntity(self)
    ed:SetScale(0.7)
    util.Effect("ManhackSparks", ed, true, true)

    self:EmitSound("ambient/energy/weld2.wav", 74, 102, 0.55)
end

function ENT:LadeTryStrafe()
    if CurTime() < (self.LadeNextStrafeT or 0) then return end
    if not self:IsOnGround() then return end
    if self.IsBusy and self:IsBusy() then return end

    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return end

    local dist = self:GetPos():Distance(enemy:GetPos())
    if dist < (self.LadeStrafeMinDist or 280) or dist > (self.LadeStrafeMaxDist or 1050) then return end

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
        self.LadeNextStrafeT = CurTime() + 1.2
        return
    end

    self:SetVelocity(dir * 310 + Vector(0, 0, 45))
    self.LadeNextStrafeT = CurTime() + math.Rand(3.5, 5.5)
end

function ENT:LadeArmRecklessShot()
    if CurTime() < (self.LadeNextRecklessT or 0) then return end
    if (self.LadeRecklessReadyUntil or 0) > CurTime() then return end

    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return end

    local dist = self:GetPos():Distance(enemy:GetPos())
    if dist > 1500 then return end

    -- The next hit during this short window becomes Reckless Shot.
    self.LadeRecklessReadyUntil = CurTime() + 2.5
    self.LadeNextRecklessT = CurTime() + (self.LadeRecklessCooldown or 8) + math.Rand(-1, 2)

    self:EmitSound("buttons/blip1.wav", 64, 112, 0.35)
end

function ENT:CustomOnThink_AIEnabled()
    self:LadeTryStrafe()
    self:LadeArmRecklessShot()
end

if SERVER and not _G.GFL_FelagiLadeDamageHookInstalled then
    _G.GFL_FelagiLadeDamageHookInstalled = true

    hook.Add("EntityTakeDamage", "GFL_FelagiLadeDamageSystem", function(target, dmginfo)
        if not IsValid(target) then return end

        -- Incoming Stability.
        if target.IsFelagiLade then
            local rawDamage = dmginfo:GetDamage()

            if target.LadeStabilityBroken then
                if CurTime() < (target.LadeStabilityBreakUntil or 0) then
                    dmginfo:ScaleDamage(1.15)
                end
            else
                -- 60% reduction = take 40% normal damage.
                dmginfo:ScaleDamage(0.40)

                target.LadeStability = math.max(
                    0,
                    (target.LadeStability or 0) - rawDamage
                )

                if target.LadeStability <= 0 then
                    target:LadeBreakStability()
                end
            end
        end

        -- Resolve shooter through weapon/inflictor owner.
        local attacker = dmginfo:GetAttacker()

        if IsValid(attacker) and attacker:IsWeapon() and IsValid(attacker:GetOwner()) then
            attacker = attacker:GetOwner()
        end

        if not IsValid(attacker) or not attacker.IsFelagiLade then
            local inf = dmginfo:GetInflictor()
            if IsValid(inf) and inf:IsWeapon() and IsValid(inf:GetOwner()) and inf:GetOwner().IsFelagiLade then
                attacker = inf:GetOwner()
            end
        end

        if not IsValid(attacker) or not attacker.IsFelagiLade then return end
        if target == attacker then return end
        if (attacker.LadeRecklessReadyUntil or 0) <= CurTime() then return end

        -- Wiki Reckless Shot I: 120% attack.
        dmginfo:ScaleDamage(LADE_RECKLESS_DAMAGE_MULT)
        attacker.LadeRecklessReadyUntil = 0

        LadeFX(target, 0.30)

        -- Successful reckless shot immediately encourages another reposition.
        attacker.LadeNextStrafeT = math.min(
            attacker.LadeNextStrafeT or CurTime(),
            CurTime() + 0.25
        )
    end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/