AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_FeiBangZYElite_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
ENT.StartHealth = 800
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

-- Angriper: элитный штурмовик / командир
self.IsAngriperElite = true

-- Отдельная "стабильность": пока она не сломана, входящий урон снижается.
self.AngriperStabilityMax = 400
self.AngriperStability = self.AngriperStabilityMax
self.AngriperStabilityBroken = false
self.AngriperStabilityBreakUntil = 0

-- Таймеры способностей
self.AngriperNextDash = CurTime() + math.Rand(4, 7)
self.AngriperNextCommandPulse = CurTime() + math.Rand(12, 18)

-- Вторая фаза
self.AngriperLastStand = false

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
-- ANGRIPER ELITE ABILITIES
-- =========================================================

local function AngriperHasNPCClass(ent, wantedClass)
    if not IsValid(ent) then return false end

    local classes = ent.VJ_NPC_Class
    if not istable(classes) then return false end

    for _, className in ipairs(classes) do
        if className == wantedClass then
            return true
        end
    end

    return false
end

local function AngriperImpactEffect(ent, scale)
    if not IsValid(ent) then return end

    local effect = EffectData()
    effect:SetOrigin(ent:WorldSpaceCenter())
    effect:SetEntity(ent)
    effect:SetScale(scale or 1)
    util.Effect("ManhackSparks", effect, true, true)
end

function ENT:AngriperBreakStability()
    if self.AngriperStabilityBroken then return end

    self.AngriperStability = 0
    self.AngriperStabilityBroken = true
    self.AngriperStabilityBreakUntil = CurTime() + 3

    AngriperImpactEffect(self, 2)

    self:EmitSound(
        "ambient/energy/weld2.wav",
        85,
        math.random(90, 100),
        1
    )
end

function ENT:AngriperTryDash()
    if CurTime() < (self.AngriperNextDash or 0) then return end

    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return end
    if not self:IsOnGround() then return end

    local dist = self:GetPos():Distance(enemy:GetPos())
    if dist < 180 or dist > 1100 then return end

    local side = math.random(0, 1) == 0 and -1 or 1
    local dashDir = self:GetRight() * side
    dashDir = (dashDir + self:GetForward() * math.Rand(-0.2, 0.15)):GetNormalized()

    local startPos = self:GetPos() + Vector(0, 0, 28)
    local tr = util.TraceHull({
        start = startPos,
        endpos = startPos + dashDir * 180,
        mins = Vector(-18, -18, 0),
        maxs = Vector(18, 18, 64),
        filter = self,
        mask = MASK_NPCSOLID
    })

    if tr.Hit then
        self.AngriperNextDash = CurTime() + 2
        return
    end

    self:SetVelocity(dashDir * 420 + Vector(0, 0, 95))
    AngriperImpactEffect(self, 0.7)

    local minDelay = self.AngriperLastStand and 3.5 or 6.5
    local maxDelay = self.AngriperLastStand and 5.5 or 9.5
    self.AngriperNextDash = CurTime() + math.Rand(minDelay, maxDelay)
end

function ENT:AngriperCommandPulse()
    if CurTime() < (self.AngriperNextCommandPulse or 0) then return end

    local buffed = 0

    for _, ally in ipairs(ents.FindInSphere(self:GetPos(), 850)) do
        if ally ~= self and ally:IsNPC() and AngriperHasNPCClass(ally, "CLASS_FB") then
            ally.AngriperBuffUntil = CurTime() + 10
            buffed = buffed + 1

            if buffed <= 8 then
                AngriperImpactEffect(ally, 0.35)
            end
        end
    end

    if buffed > 0 then
        self:EmitSound(
            "buttons/combine_button7.wav",
            80,
            math.random(95, 105),
            0.9
        )
    end

    local cooldown = self.AngriperLastStand and math.Rand(17, 22) or math.Rand(27, 34)
    self.AngriperNextCommandPulse = CurTime() + cooldown
end

function ENT:AngriperCheckLastStand()
    if self.AngriperLastStand then return end
    if self:Health() > self:GetMaxHealth() * 0.30 then return end

    self.AngriperLastStand = true

    if not self.AngriperStabilityBroken then
        self:AngriperBreakStability()
    end

    -- Не используем GetRunSpeed/SetRunSpeed: у VJ Human Base этих методов нет.
    -- Агрессивность второй фазы усиливается через более частые рывки
    -- и более частый командирский импульс.

    self.AngriperNextDash = math.min(self.AngriperNextDash or CurTime(), CurTime() + 1.5)
    self.AngriperNextCommandPulse = math.min(self.AngriperNextCommandPulse or CurTime(), CurTime() + 4)

    self:EmitSound(
        "npc/combine_soldier/vo/overwatchrequestreinforcement.wav",
        88,
        100,
        1
    )
end

function ENT:CustomOnThink_AIEnabled()
    self:AngriperCheckLastStand()
    self:AngriperTryDash()
    self:AngriperCommandPulse()
end

if SERVER and not _G.GFL_AngriperDamageHookInstalled then
    _G.GFL_AngriperDamageHookInstalled = true

    hook.Add("EntityTakeDamage", "GFL_Angriper_EliteDamageSystem", function(target, dmginfo)
        if not IsValid(target) then return end

        -- Командирский бафф союзников: -15% входящего урона.
        if (target.AngriperBuffUntil or 0) > CurTime() then
            dmginfo:ScaleDamage(0.85)
        end

        -- +15% исходящего урона у усиленного союзника.
        local attacker = dmginfo:GetAttacker()
        if IsValid(attacker) and (attacker.AngriperBuffUntil or 0) > CurTime() then
            dmginfo:ScaleDamage(1.15)
        end

        if not target.IsAngriperElite then return end

        local rawDamage = dmginfo:GetDamage()

        -- После слома стабильности 3 секунды повышенной уязвимости.
        if target.AngriperStabilityBroken then
            if CurTime() < (target.AngriperStabilityBreakUntil or 0) then
                dmginfo:ScaleDamage(1.25)
            end

            return
        end

        -- Активная стабильность: 40% снижения входящего урона.
        dmginfo:ScaleDamage(0.60)

        target.AngriperStability = math.max(
            0,
            (target.AngriperStability or 0) - rawDamage
        )

        if target.AngriperStability <= 0 then
            target:AngriperBreakStability()
        elseif rawDamage >= 18 and math.random(1, 3) == 1 then
            AngriperImpactEffect(target, 0.25)
        end
    end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/