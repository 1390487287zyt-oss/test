AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_Hammer_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
ENT.StartHealth = 650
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

    -- Temporary melee weapon until the proper giant hammer is ported.
    self:Give("weapon_vj_fb_hammer")

    self.IsGFLOverfaller = true

    -- Heavy frontline bruiser. Stability is deliberately simpler than boss units.
    self.OverfallerStabilityMax = 300
    self.OverfallerStability = self.OverfallerStabilityMax
    self.OverfallerStabilityBroken = false
    self.OverfallerStabilityBreakUntil = 0

    self.OverfallerNextRush = CurTime() + math.Rand(4, 6)
    self.OverfallerNextHeavySwing = CurTime() + math.Rand(2.5, 4)
    self.OverfallerNextShove = 0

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
-- OVERFALLER: HEAVY MELEE BRUISER
-- =========================================================

local function OverfallerHasNPCClass(ent, wantedClass)
    if not IsValid(ent) then return false end
    local classes = ent.VJ_NPC_Class
    if not istable(classes) then return false end

    for _, className in ipairs(classes) do
        if className == wantedClass then return true end
    end

    return false
end

local function OverfallerIsEnemy(self, ent)
    if not IsValid(ent) or ent == self then return false end
    if ent:IsPlayer() then return ent:Alive() and not self.PlayerFriendly end
    if ent:IsNPC() then return not OverfallerHasNPCClass(ent, "CLASS_FB") end
    return false
end

function ENT:OverfallerBreakStability()
    if self.OverfallerStabilityBroken then return end

    self.OverfallerStability = 0
    self.OverfallerStabilityBroken = true
    self.OverfallerStabilityBreakUntil = CurTime() + 4

    self:EmitSound("physics/metal/metal_box_impact_hard3.wav", 85, 85, 0.8)
end

-- Short, crude forward burst: he is a lunk charging straight at the nearest target.
function ENT:OverfallerTryRush()
    if CurTime() < (self.OverfallerNextRush or 0) then return end

    local enemy = self:GetEnemy()
    if not IsValid(enemy) or not self:IsOnGround() then return end

    local dist = self:GetPos():Distance(enemy:GetPos())
    if dist < 260 or dist > 850 then return end

    local dir = enemy:GetPos() - self:GetPos()
    dir.z = 0
    if dir:LengthSqr() <= 1 then return end
    dir:Normalize()

    local startPos = self:GetPos() + Vector(0, 0, 30)
    local tr = util.TraceHull({
        start = startPos,
        endpos = startPos + dir * 150,
        mins = Vector(-22, -22, 0),
        maxs = Vector(22, 22, 70),
        filter = self,
        mask = MASK_NPCSOLID
    })

    self.OverfallerNextRush = CurTime() + math.Rand(6.5, 9)

    if tr.Hit then return end

    self:SetVelocity(dir * 390 + Vector(0, 0, 45))
    self:EmitSound("npc/antlion_guard/angry2.wav", 84, 92, 0.65)
end

-- Substitute for the giant hammer's overhead slam.
function ENT:OverfallerTryHeavySwing()
    if CurTime() < (self.OverfallerNextHeavySwing or 0) then return end

    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return end
    if self:GetPos():Distance(enemy:GetPos()) > 155 then return end

    self.OverfallerNextHeavySwing = CurTime() + math.Rand(4.5, 6.5)

    local selfRef = self
    timer.Simple(0.42, function()
        if not IsValid(selfRef) then return end

        util.ScreenShake(selfRef:GetPos(), 4, 6, 0.35, 260)
        selfRef:EmitSound("physics/concrete/concrete_break2.wav", 88, 82, 0.8)

        for _, ent in ipairs(ents.FindInSphere(selfRef:GetPos() + selfRef:GetForward() * 55, 145)) do
            if OverfallerIsEnemy(selfRef, ent) then
                local dmg = DamageInfo()
                dmg:SetAttacker(selfRef)
                dmg:SetInflictor(selfRef)
                dmg:SetDamage(48)
                dmg:SetDamageType(DMG_CLUB)
                dmg:SetDamagePosition(ent:WorldSpaceCenter())
                ent:TakeDamageInfo(dmg)

                local push = ent:GetPos() - selfRef:GetPos()
                push.z = 0
                if push:LengthSqr() > 1 then
                    push:Normalize()
                    if ent.SetVelocity then
                        ent:SetVelocity(push * 260 + Vector(0, 0, 95))
                    end
                end
            end
        end
    end)
end

function ENT:CustomOnThink_AIEnabled()
    -- Broken Stability returns after a short vulnerable window.
    if self.OverfallerStabilityBroken and CurTime() >= (self.OverfallerStabilityBreakUntil or 0) then
        self.OverfallerStabilityBroken = false
        self.OverfallerStability = self.OverfallerStabilityMax or 300
    end

    self:OverfallerTryRush()
    self:OverfallerTryHeavySwing()
end

if SERVER and not _G.GFL_OverfallerDamageHookInstalled then
    _G.GFL_OverfallerDamageHookInstalled = true

    hook.Add("EntityTakeDamage", "GFL_OverfallerHeavyMeleeSystem", function(target, dmginfo)
        if not IsValid(target) then return end

        local attacker = dmginfo:GetAttacker()
        if IsValid(attacker) and attacker:IsWeapon() and IsValid(attacker:GetOwner()) then
            attacker = attacker:GetOwner()
        end

        -- Overfaller's ordinary melee hits are heavy even while using the temporary knife.
        if IsValid(attacker) and attacker.IsGFLOverfaller and target ~= attacker then
            local inf = dmginfo:GetInflictor()
            if dmginfo:IsDamageType(DMG_SLASH) or dmginfo:IsDamageType(DMG_CLUB)
                or (IsValid(inf) and inf:IsWeapon()) then
                dmginfo:ScaleDamage(1.45)

                if CurTime() >= (attacker.OverfallerNextShove or 0) then
                    attacker.OverfallerNextShove = CurTime() + 1.2

                    local push = target:GetPos() - attacker:GetPos()
                    push.z = 0
                    if push:LengthSqr() > 1 and target.SetVelocity then
                        push:Normalize()
                        target:SetVelocity(push * 170 + Vector(0, 0, 45))
                    end
                end
            end
        end

        if not target.IsGFLOverfaller then return end

        local rawDamage = dmginfo:GetDamage()

        -- Wiki: 60% Stability damage reduction. Adapted as 60% incoming damage
        -- reduction while the Stability pool is active, consistent with this addon.
        if not target.OverfallerStabilityBroken then
            dmginfo:ScaleDamage(0.40)
            target.OverfallerStability = math.max(
                0,
                (target.OverfallerStability or 0) - rawDamage
            )

            if target.OverfallerStability <= 0 then
                target:OverfallerBreakStability()
            end
        end
    end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/