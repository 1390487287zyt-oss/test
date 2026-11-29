AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_Oljefat_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
ENT.StartHealth = 1200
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

    -- Oljefat is a large Varjager boss. Slightly enlarge the ported model.
    self:SetModelScale(1.18, 0)

    -- Keep the visible weapon from the source for now; scripted fire abilities
    -- are the boss' real offensive kit.
    self:Give("weapon_vj_fb_flamethrower")

    self.IsOljefat = true

    -- Boss durability / Stability Index 21 adaptation.
    self.OljefatStabilityMax = 520
    self.OljefatStability = self.OljefatStabilityMax
    self.OljefatStabilityBroken = false
    self.OljefatStabilityRecoverT = 0

    self.OljefatNextConeT = CurTime() + math.Rand(4, 6)
    self.OljefatNextTorrentT = CurTime() + math.Rand(7, 10)
    self.OljefatNextFlashpointT = CurTime() + math.Rand(3, 5)
    self.OljefatFrenzyUntil = 0
    self.OljefatNextFrenzyT = CurTime() + math.Rand(15, 20)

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
-- OLJEFAT: VARJAGER INCENDIARY BOSS
-- =========================================================

local function OljefatHasNPCClass(ent, wantedClass)
    if not IsValid(ent) then return false end
    local classes = ent.VJ_NPC_Class
    return istable(classes) and table.HasValue(classes, wantedClass)
end

local function OljefatIsEnemy(self, ent)
    if not IsValid(ent) or ent == self then return false end
    if ent:IsPlayer() then return ent:Alive() and not self.PlayerFriendly end
    if ent:IsNPC() then return not OljefatHasNPCClass(ent, "CLASS_FB") end
    return false
end

local function OljefatFireFX(pos, scale)
    local ed = EffectData()
    ed:SetOrigin(pos)
    ed:SetScale(scale or 1)
    util.Effect("HelicopterMegaBomb", ed, true, true)
end

local function OljefatBurnTarget(self, ent, damage, igniteTime)
    if not OljefatIsEnemy(self, ent) then return end

    local dmg = DamageInfo()
    dmg:SetAttacker(self)
    dmg:SetInflictor(self)
    dmg:SetDamage(damage)
    dmg:SetDamageType(DMG_BURN)
    dmg:SetDamagePosition(ent:WorldSpaceCenter())
    ent:TakeDamageInfo(dmg)

    if ent.Ignite then
        ent:Ignite(igniteTime or 3, 0)
    end
end

function ENT:OljefatBreakStability()
    if self.OljefatStabilityBroken then return end

    self.OljefatStability = 0
    self.OljefatStabilityBroken = true
    -- Canon restores Stability after two turns; in real time this is a 9 sec break window.
    self.OljefatStabilityRecoverT = CurTime() + 9

    self:EmitSound("ambient/fire/ignite.wav", 90, 90, 1)
end

function ENT:OljefatRecoverStability()
    if not self.OljefatStabilityBroken then return end
    if CurTime() < (self.OljefatStabilityRecoverT or 0) then return end

    self.OljefatStabilityBroken = false
    self.OljefatStability = self.OljefatStabilityMax or 520
    self:EmitSound("npc/roller/mine/rmine_blades_out2.wav", 82, 85, 0.7)
end

function ENT:OljefatEnterFrenzy()
    if CurTime() < (self.OljefatNextFrenzyT or 0) then return end

    self.OljefatFrenzyUntil = CurTime() + 6
    self.OljefatNextFrenzyT = CurTime() + math.Rand(18, 24)

    self:EmitSound("npc/antlion_guard/angry1.wav", 95, 82, 1)
    util.ScreenShake(self:GetPos(), 4, 5, 0.6, 550)

    -- Immediately make the two signature fire attacks available.
    self.OljefatNextConeT = math.min(self.OljefatNextConeT or CurTime(), CurTime() + 0.8)
    self.OljefatNextTorrentT = math.min(self.OljefatNextTorrentT or CurTime(), CurTime() + 1.5)
end

-- Thermal Sterilization: close cone of fire.
function ENT:OljefatTryCone()
    if CurTime() < (self.OljefatNextConeT or 0) then return end

    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return end
    if self:GetPos():Distance(enemy:GetPos()) > 470 then return end

    local forward = (enemy:WorldSpaceCenter() - self:WorldSpaceCenter()):GetNormalized()
    local frenzy = CurTime() < (self.OljefatFrenzyUntil or 0)

    self.OljefatNextConeT = CurTime() + (frenzy and math.Rand(4.5, 6) or math.Rand(7, 9))
    self:EmitSound("ambient/fire/mtov_flame2.wav", 95, math.random(88, 96), 1)

    for i = 1, 6 do
        local p = self:GetPos() + forward * (85 + i * 58) + Vector(0, 0, 35)
        timer.Simple((i - 1) * 0.055, function()
            if IsValid(self) then OljefatFireFX(p, 0.55) end
        end)
    end

    timer.Simple(0.28, function()
        if not IsValid(self) then return end

        for _, ent in ipairs(ents.FindInSphere(self:GetPos(), 500)) do
            if OljefatIsEnemy(self, ent) then
                local dir = (ent:WorldSpaceCenter() - self:WorldSpaceCenter()):GetNormalized()
                if forward:Dot(dir) >= 0.58 then
                    OljefatBurnTarget(self, ent, frenzy and 42 or 34, 4)
                end
            end
        end
    end)
end

-- Infernal Torrent: long rectangular lane that leaves burning ground.
function ENT:OljefatTryTorrent()
    if CurTime() < (self.OljefatNextTorrentT or 0) then return end

    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return end

    local dist = self:GetPos():Distance(enemy:GetPos())
    if dist < 260 or dist > 1150 then return end

    local dir = (enemy:GetPos() - self:GetPos())
    dir.z = 0
    if dir:LengthSqr() <= 1 then return end
    dir:Normalize()

    local frenzy = CurTime() < (self.OljefatFrenzyUntil or 0)
    self.OljefatNextTorrentT = CurTime() + (frenzy and math.Rand(6, 8) or math.Rand(10, 13))

    self:EmitSound("ambient/fire/gascan_ignite1.wav", 96, 82, 1)

    -- 5x3-style lane: three strips extending forward.
    for step = 1, 5 do
        for side = -1, 1 do
            local pos = self:GetPos() + dir * (120 + step * 115) + self:GetRight() * (side * 95)
            timer.Simple((step - 1) * 0.08, function()
                if not IsValid(self) then return end

                local fire = ents.Create("env_fire")
                if IsValid(fire) then
                    fire:SetPos(pos)
                    fire:SetKeyValue("health", "20")
                    fire:SetKeyValue("firesize", "70")
                    fire:SetKeyValue("fireattack", "2")
                    fire:SetKeyValue("damagescale", "0")
                    fire:SetKeyValue("spawnflags", "132")
                    fire:Spawn()
                    fire:Fire("StartFire", "", 0)
                    fire:Fire("Kill", "", 5.5)
                end
            end)
        end
    end

    -- Damage is timer-driven so gameplay does not depend on env_fire damage.
    for tick = 1, 8 do
        timer.Simple(0.45 + tick * 0.55, function()
            if not IsValid(self) then return end

            for step = 1, 5 do
                local center = self:GetPos() + dir * (120 + step * 115)
                for _, ent in ipairs(ents.FindInSphere(center, 155)) do
                    if OljefatIsEnemy(self, ent) then
                        OljefatBurnTarget(self, ent, frenzy and 11 or 8, 1.2)
                    end
                end
            end
        end)
    end
end

-- Flashpoint Overdrive: punish the farthest visible enemy.
function ENT:OljefatTryFlashpoint()
    if CurTime() < (self.OljefatNextFlashpointT or 0) then return end

    local farthest, farDist
    for _, ent in ipairs(ents.FindInSphere(self:GetPos(), 1800)) do
        if OljefatIsEnemy(self, ent) then
            local dist = self:GetPos():Distance(ent:GetPos())
            if dist >= 450 and (not farDist or dist > farDist) then
                local tr = util.TraceLine({
                    start = self:WorldSpaceCenter(),
                    endpos = ent:WorldSpaceCenter(),
                    filter = self,
                    mask = MASK_SHOT
                })

                if not tr.Hit or tr.Entity == ent then
                    farthest, farDist = ent, dist
                end
            end
        end
    end

    if not IsValid(farthest) then return end

    local frenzy = CurTime() < (self.OljefatFrenzyUntil or 0)
    self.OljefatNextFlashpointT = CurTime() + (frenzy and math.Rand(3.5, 5) or math.Rand(6, 8))

    local target = farthest
    local pos = target:WorldSpaceCenter()

    -- Short readable warning before the burn strike.
    local ed = EffectData()
    ed:SetOrigin(pos)
    ed:SetScale(0.8)
    util.Effect("ToolTracer", ed, true, true)

    timer.Simple(0.65, function()
        if not IsValid(self) or not IsValid(target) then return end
        OljefatFireFX(target:GetPos() + Vector(0, 0, 25), 0.8)
        OljefatBurnTarget(self, target, frenzy and 48 or 38, 4)
    end)
end

function ENT:CustomOnThink_AIEnabled()
    self:OljefatRecoverStability()

    if CurTime() >= (self.OljefatNextFrenzyT or 0) then
        self:OljefatEnterFrenzy()
    end

    self:OljefatTryCone()
    self:OljefatTryTorrent()
    self:OljefatTryFlashpoint()
end

if SERVER and not _G.GFL_OljefatDamageHookInstalled then
    _G.GFL_OljefatDamageHookInstalled = true

    hook.Add("EntityTakeDamage", "GFL_OljefatBossDamageSystem", function(target, dmginfo)
        if not IsValid(target) or not target.IsOljefat then return end

        -- Fireproof Paint: completely immune to burn damage.
        if dmginfo:IsDamageType(DMG_BURN) or dmginfo:IsDamageType(DMG_SLOWBURN) then
            dmginfo:SetDamage(0)
            return
        end

        local rawDamage = dmginfo:GetDamage()

        -- Canonical Fireproof Paint: while Stability remains, damage taken -80%.
        if not target.OljefatStabilityBroken and (target.OljefatStability or 0) > 0 then
            dmginfo:ScaleDamage(0.20)

            target.OljefatStability = math.max(
                0,
                (target.OljefatStability or 0) - rawDamage
            )

            if target.OljefatStability <= 0 then
                target:OljefatBreakStability()
            end
        end
    end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/