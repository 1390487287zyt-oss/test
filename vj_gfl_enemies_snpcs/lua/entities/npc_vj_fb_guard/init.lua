AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_Guard_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
ENT.StartHealth = 260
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

    self:Give("weapon_vj_urnc_rpm2rocketlauncher")

    -- FB Grenader: противотанковый специалист Varjagers.
    self.IsFBGrenader = true

    -- Опасен оружием, а не огромным запасом здоровья.
    self.FBGrenaderStabilityMax = 170
    self.FBGrenaderStability = self.FBGrenaderStabilityMax
    self.FBGrenaderStabilityBroken = false
    self.FBGrenaderStabilityBreakUntil = 0

    -- Держит дистанцию и не любит ближний бой.
    self.FBGrenaderMinSafeRange = 430
    self.FBGrenaderNextRetreatT = CurTime() + math.Rand(2.5, 4.0)

    -- Метка цели после попадания ракетой.
    self.FBGrenaderMarkedTarget = nil
    self.FBGrenaderMarkedUntil = 0

    -- Визуальный backblast ограничен кулдауном, чтобы эффект не спамился.
    self.FBGrenaderNextBackblastT = 0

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

-- =========================================================
-- FB GRENADER: ANTI-ARMOR SPECIALIST
-- =========================================================

function ENT:FBGrenaderBreakStability()
    if self.FBGrenaderStabilityBroken then return end

    self.FBGrenaderStability = 0
    self.FBGrenaderStabilityBroken = true
    self.FBGrenaderStabilityBreakUntil = CurTime() + 3.5

    self:EmitSound("ambient/energy/weld2.wav", 76, 100, 0.55)
end

function ENT:FBGrenaderTryRetreat()
    if CurTime() < (self.FBGrenaderNextRetreatT or 0) then return end

    local enemy = self:GetEnemy()
    if not IsValid(enemy) or not self:IsOnGround() then return end

    local dist = self:GetPos():Distance(enemy:GetPos())
    if dist > (self.FBGrenaderMinSafeRange or 430) then return end

    local away = self:GetPos() - enemy:GetPos()
    away.z = 0
    if away:LengthSqr() <= 1 then return end
    away:Normalize()

    -- Уходим не строго назад, а немного вбок.
    local side = math.random(0, 1) == 0 and -1 or 1
    local dir = (away + self:GetRight() * side * 0.40):GetNormalized()

    local startPos = self:GetPos() + Vector(0, 0, 28)
    local tr = util.TraceHull({
        start = startPos,
        endpos = startPos + dir * 160,
        mins = Vector(-18, -18, 0),
        maxs = Vector(18, 18, 64),
        filter = self,
        mask = MASK_NPCSOLID
    })

    self.FBGrenaderNextRetreatT = CurTime() + math.Rand(3.2, 5.0)

    if tr.Hit then return end

    self:SetVelocity(dir * 300 + Vector(0, 0, 45))
    self:SetSchedule(SCHED_RUN_RANDOM)
end

function ENT:FBGrenaderBackblast()
    if CurTime() < (self.FBGrenaderNextBackblastT or 0) then return end
    self.FBGrenaderNextBackblastT = CurTime() + 0.8

    local pos = self:GetPos() - self:GetForward() * 42 + Vector(0, 0, 50)

    local effect = EffectData()
    effect:SetOrigin(pos)
    effect:SetNormal(-self:GetForward())
    effect:SetScale(0.6)
    util.Effect("ThumperDust", effect, true, true)
end

function ENT:CustomOnThink_AIEnabled()

    if self.FBGrenaderStabilityBroken and
       CurTime() >= (self.FBGrenaderStabilityBreakUntil or 0) then

        self.FBGrenaderStabilityBroken = false
        self.FBGrenaderStability = self.FBGrenaderStabilityMax or 170
    end

    self:FBGrenaderTryRetreat()

    if (self.FBGrenaderMarkedUntil or 0) <= CurTime() then
        self.FBGrenaderMarkedTarget = nil
    end
end

if SERVER and not _G.GFL_FBGrenaderDamageHookInstalled then
    _G.GFL_FBGrenaderDamageHookInstalled = true

    hook.Add("EntityTakeDamage", "GFL_FBGrenaderDamageSystem", function(target, dmginfo)
        if not IsValid(target) then return end

        local attacker = dmginfo:GetAttacker()
        local inflictor = dmginfo:GetInflictor()

        -- Некоторые SWEP'ы указывают владельца через weapon/inflictor.
        if IsValid(attacker) and attacker:IsWeapon() and IsValid(attacker:GetOwner()) then
            attacker = attacker:GetOwner()
        end

        if (not IsValid(attacker) or not attacker.IsFBGrenader) and
           IsValid(inflictor) and inflictor:IsWeapon() and
           IsValid(inflictor:GetOwner()) and inflictor:GetOwner().IsFBGrenader then

            attacker = inflictor:GetOwner()
        end

        -- Ракетное попадание Grenader.
        if IsValid(attacker) and attacker.IsFBGrenader and target ~= attacker and
           (dmginfo:IsDamageType(DMG_BLAST) or dmginfo:IsDamageType(DMG_BLAST_SURFACE)) then

            attacker:FBGrenaderBackblast()

            local alreadyMarked =
                attacker.FBGrenaderMarkedTarget == target and
                (attacker.FBGrenaderMarkedUntil or 0) > CurTime()

            -- Первый взрыв только ставит метку.
            -- Следующие попадания в течение 4.5 сек получают небольшой бонус.
            if alreadyMarked then
                if target:IsPlayer() then
                    dmginfo:ScaleDamage(1.05)
                else
                    dmginfo:ScaleDamage(1.15)
                end
            end

            attacker.FBGrenaderMarkedTarget = target
            attacker.FBGrenaderMarkedUntil = CurTime() + 4.5
        end

        if not target.IsFBGrenader then return end

        local rawDamage = dmginfo:GetDamage()

        -- Stability: 60% снижения входящего урона.
        if not target.FBGrenaderStabilityBroken then
            dmginfo:ScaleDamage(0.40)

            target.FBGrenaderStability = math.max(
                0,
                (target.FBGrenaderStability or 0) - rawDamage
            )

            if target.FBGrenaderStability <= 0 then
                target:FBGrenaderBreakStability()
            end
        end
    end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/