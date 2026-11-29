AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_Felade_Fire_sh_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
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

    -- Felagi-Lade FIRE: red-vest incendiary rifleman.
    self.IsFelagiLadeFire = true

    self.LadeFireStabilityMax = 150
    self.LadeFireStability = self.LadeFireStabilityMax
    self.LadeFireStabilityBroken = false
    self.LadeFireStabilityBreakUntil = 0

    self.LadeFireNextStrafeT = CurTime() + math.Rand(2.5, 4.5)
    self.LadeFireStrafeMinDist = 280
    self.LadeFireStrafeMaxDist = 1050

    self.LadeFireNextBurstT = CurTime() + math.Rand(5.5, 8.0)
    self.LadeFireBurstReadyUntil = 0
    self.LadeFireBurstCooldownMin = 7
    self.LadeFireBurstCooldownMax = 9

    self.LadeFireDirectBurnDamage = 9
    self.LadeFireIgniteTime = 3
    self.LadeFireSplashRadius = 145
    self.LadeFireSplashDamage = 5
    self.LadeFireSplashIgniteTime = 1.5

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

local function LadeFireHasClass(ent, className)
    if not IsValid(ent) then return false end
    local classes = ent.VJ_NPC_Class
    return istable(classes) and table.HasValue(classes, className)
end

local function LadeFireIsEnemy(attacker, ent)
    if not IsValid(ent) or ent == attacker then return false end
    if ent:IsPlayer() then
        return ent:Alive() and not attacker.PlayerFriendly
    end
    if ent:IsNPC() then
        return not LadeFireHasClass(ent, "CLASS_FB")
    end
    return false
end

local function LadeFireImpactFX(pos)
    local ed = EffectData()
    ed:SetOrigin(pos)
    ed:SetScale(0.35)
    util.Effect("HelicopterMegaBomb", ed, true, true)
end

function ENT:LadeFireBreakStability()
    if self.LadeFireStabilityBroken then return end

    self.LadeFireStability = 0
    self.LadeFireStabilityBroken = true
    self.LadeFireStabilityBreakUntil = CurTime() + 2.5

    local ed = EffectData()
    ed:SetOrigin(self:WorldSpaceCenter())
    ed:SetEntity(self)
    ed:SetScale(0.65)
    util.Effect("ManhackSparks", ed, true, true)

    self:EmitSound("ambient/energy/weld2.wav", 74, 102, 0.55)
end

function ENT:LadeFireTryStrafe()
    if CurTime() < (self.LadeFireNextStrafeT or 0) then return end
    if not self:IsOnGround() then return end
    if self.IsBusy and self:IsBusy() then return end

    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return end

    local dist = self:GetPos():Distance(enemy:GetPos())
    if dist < (self.LadeFireStrafeMinDist or 280) or dist > (self.LadeFireStrafeMaxDist or 1050) then return end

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
        self.LadeFireNextStrafeT = CurTime() + 1.2
        return
    end

    self:SetVelocity(dir * 310 + Vector(0, 0, 45))
    self.LadeFireNextStrafeT = CurTime() + math.Rand(3.5, 5.5)
end

function ENT:LadeFireArmBurst()
    if CurTime() < (self.LadeFireNextBurstT or 0) then return end
    if (self.LadeFireBurstReadyUntil or 0) > CurTime() then return end

    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return end

    local dist = self:GetPos():Distance(enemy:GetPos())
    if dist > 1500 then return end

    self.LadeFireBurstReadyUntil = CurTime() + 2.5
    self.LadeFireNextBurstT = CurTime() + math.Rand(
        self.LadeFireBurstCooldownMin or 7,
        self.LadeFireBurstCooldownMax or 9
    )

    self:EmitSound("ambient/fire/gascan_ignite1.wav", 66, 112, 0.28)
end

function ENT:LadeFireApplyBurst(primaryTarget)
    if not IsValid(primaryTarget) then return end

    local hitPos = primaryTarget:WorldSpaceCenter()

    local burn = DamageInfo()
    burn:SetDamage(self.LadeFireDirectBurnDamage or 9)
    burn:SetDamageType(DMG_BURN)
    burn:SetAttacker(self)
    burn:SetInflictor(self)
    burn:SetDamagePosition(hitPos)
    primaryTarget:TakeDamageInfo(burn)

    if primaryTarget.Ignite then
        primaryTarget:Ignite(self.LadeFireIgniteTime or 3, 0)
    end

    LadeFireImpactFX(hitPos)

    for _, ent in ipairs(ents.FindInSphere(hitPos, self.LadeFireSplashRadius or 145)) do
        if ent ~= primaryTarget and LadeFireIsEnemy(self, ent) then
            local dmg = DamageInfo()
            dmg:SetDamage(self.LadeFireSplashDamage or 5)
            dmg:SetDamageType(DMG_BURN)
            dmg:SetAttacker(self)
            dmg:SetInflictor(self)
            dmg:SetDamagePosition(ent:WorldSpaceCenter())
            ent:TakeDamageInfo(dmg)

            if ent.Ignite then
                ent:Ignite(self.LadeFireSplashIgniteTime or 1.5, 0)
            end
        end
    end

    self.LadeFireNextStrafeT = math.min(
        self.LadeFireNextStrafeT or CurTime(),
        CurTime() + 0.25
    )
end

function ENT:CustomOnThink_AIEnabled()
    self:LadeFireTryStrafe()
    self:LadeFireArmBurst()
end

if SERVER and not _G.GFL_FelagiLadeFireDamageHookInstalled then
    _G.GFL_FelagiLadeFireDamageHookInstalled = true

    hook.Add("EntityTakeDamage", "GFL_FelagiLadeFireDamageSystem", function(target, dmginfo)
        if not IsValid(target) then return end

        if target.IsFelagiLadeFire then
            if dmginfo:IsDamageType(DMG_BURN) or dmginfo:IsDamageType(DMG_SLOWBURN) then
                dmginfo:ScaleDamage(0.35)
            end

            local rawDamage = dmginfo:GetDamage()

            if target.LadeFireStabilityBroken then
                if CurTime() < (target.LadeFireStabilityBreakUntil or 0) then
                    dmginfo:ScaleDamage(1.15)
                end
            else
                dmginfo:ScaleDamage(0.40)

                target.LadeFireStability = math.max(
                    0,
                    (target.LadeFireStability or 0) - rawDamage
                )

                if target.LadeFireStability <= 0 then
                    target:LadeFireBreakStability()
                end
            end
        end

        local attacker = dmginfo:GetAttacker()

        if IsValid(attacker) and attacker:IsWeapon() and IsValid(attacker:GetOwner()) then
            attacker = attacker:GetOwner()
        end

        if not IsValid(attacker) or not attacker.IsFelagiLadeFire then
            local inf = dmginfo:GetInflictor()
            if IsValid(inf) and inf:IsWeapon() and IsValid(inf:GetOwner()) and inf:GetOwner().IsFelagiLadeFire then
                attacker = inf:GetOwner()
            end
        end

        if not IsValid(attacker) or not attacker.IsFelagiLadeFire then return end
        if target == attacker then return end
        if not LadeFireIsEnemy(attacker, target) then return end
        if (attacker.LadeFireBurstReadyUntil or 0) <= CurTime() then return end

        attacker.LadeFireBurstReadyUntil = 0
        attacker:LadeFireApplyBurst(target)
    end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/