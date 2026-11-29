AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_CommanderElite_DC_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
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

-- Giordre Elite BLUE: Field Marshal / command-network commander.
self.IsGiordreEliteBlue = true

-- Heavy elite Stability.
self.MarshalStabilityMax = 380
self.MarshalStability = self.MarshalStabilityMax
self.MarshalStabilityBroken = false
self.MarshalStabilityBreakUntil = 0

-- Command Network.
self.MarshalNetworkRadius = 1500
self.MarshalNetworkDamageMult = 1.10
self.MarshalNetworkSpeedMult = 1.15
self.MarshalNextNetworkT = CurTime() + 0.5

-- Tactical Reposition / close-range counter-order.
self.MarshalCounterRange = 500
self.MarshalCounterDuration = 4
self.MarshalCounterCooldown = 12
self.MarshalNextCounterT = CurTime() + 4

-- Chain of Command.
self.MarshalGiordreRadiusMult = 1.20

-- Emergency Reinforcement.
self.MarshalBerserkerCalled = false
self.MarshalBerserkerClass = "npc_vj_fb_berserker"
self.MarshalBerserkerHPTrigger = 0.25
self.MarshalNextBerserkerCheckT = CurTime() + 1.5

-- Retain Giordre's range profile.
self.MarshalCloseRange = 300
self.MarshalFarRange = 450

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
-- GIORDRE ELITE BLUE: FIELD MARSHAL
--
-- Command Network:
--   nearby CLASS_FB allies gain +10% outgoing damage
--   and +15% movement speed while inside the network.
--
-- Tactical Reposition:
--   if the enemy breaches 500 units, nearby FB allies get a
--   stronger temporary rush order.
--
-- Chain of Command:
--   ordinary Giordre commanders near the Marshal gain +20%
--   command radius while the Marshal remains operational.
--
-- Emergency Reinforcement:
--   once per life, at 25% HP, summons TWO Berserkers.
-- =========================================================

local MARSHAL_NETWORK_DAMAGE_MULT = 1.10
local MARSHAL_COUNTER_DAMAGE_MULT = 1.15
local MARSHAL_COUNTER_SPEED_MULT = 1.25

local function MarshalHasClass(ent, wanted)
    if not IsValid(ent) then return false end
    local classes = ent.VJ_NPC_Class
    return istable(classes) and table.HasValue(classes, wanted)
end

local function MarshalFX(ent, scale)
    if not IsValid(ent) then return end
    local ed = EffectData()
    ed:SetOrigin(ent:WorldSpaceCenter())
    ed:SetEntity(ent)
    ed:SetScale(scale or 0.35)
    util.Effect("cball_bounce", ed, true, true)
end

local function MarshalActive(ent)
    return IsValid(ent)
        and ent.IsGiordreEliteBlue
        and not ent.MarshalStabilityBroken
        and (ent.MarshalStability or 0) > 0
end

function ENT:MarshalRestoreAlly(ally)
    if not IsValid(ally) then return end

    if ally.MarshalNetworkCommander == self then
        if isnumber(ally.MarshalOldMovementSpeed) then
            ally.MovementSpeed = ally.MarshalOldMovementSpeed
        end
        if isnumber(ally.MarshalOldRunSpeed) then
            ally.RunSpeed = ally.MarshalOldRunSpeed
        end

        ally.MarshalOldMovementSpeed = nil
        ally.MarshalOldRunSpeed = nil
        ally.MarshalNetworkCommander = nil
        ally.MarshalNetworkUntil = 0
        ally.MarshalCounterUntil = 0
    end
end

function ENT:MarshalRestoreAllies()
    for _, ally in ipairs(ents.GetAll()) do
        if IsValid(ally) and ally.MarshalNetworkCommander == self then
            self:MarshalRestoreAlly(ally)
        end
    end
end

function ENT:MarshalRestoreGiordreRadius()
    for _, ally in ipairs(ents.GetAll()) do
        if IsValid(ally) and ally.MarshalChainCommander == self then
            if isnumber(ally.MarshalOldGiordreCommandRadius) then
                ally.GiordreCommandRadius = ally.MarshalOldGiordreCommandRadius
            end

            ally.MarshalOldGiordreCommandRadius = nil
            ally.MarshalChainCommander = nil
        end
    end
end

function ENT:MarshalBreakStability()
    if self.MarshalStabilityBroken then return end

    self.MarshalStability = 0
    self.MarshalStabilityBroken = true
    self.MarshalStabilityBreakUntil = CurTime() + 3

    local ed = EffectData()
    ed:SetOrigin(self:WorldSpaceCenter())
    ed:SetEntity(self)
    ed:SetScale(1.4)
    util.Effect("ManhackSparks", ed, true, true)

    self:EmitSound("ambient/energy/weld2.wav", 84, 92, 0.8)

    -- Command network collapses immediately.
    self:MarshalRestoreAllies()
    self:MarshalRestoreGiordreRadius()
end

function ENT:MarshalNetworkThink()
    if not MarshalActive(self) then return end
    if CurTime() < (self.MarshalNextNetworkT or 0) then return end

    self.MarshalNextNetworkT = CurTime() + 0.45
    local radius = self.MarshalNetworkRadius or 1500
    local seen = {}

    for _, ally in ipairs(ents.FindInSphere(self:GetPos(), radius)) do
        if ally ~= self and ally:IsNPC() and MarshalHasClass(ally, "CLASS_FB") then
            seen[ally] = true

            if ally.MarshalNetworkCommander == nil then
                ally.MarshalNetworkCommander = self
                ally.MarshalOldMovementSpeed = ally.MovementSpeed
                ally.MarshalOldRunSpeed = ally.RunSpeed

                if isnumber(ally.MovementSpeed) and ally.MovementSpeed > 0 then
                    ally.MovementSpeed = ally.MovementSpeed * (self.MarshalNetworkSpeedMult or 1.15)
                end

                if isnumber(ally.RunSpeed) and ally.RunSpeed > 0 then
                    ally.RunSpeed = ally.RunSpeed * (self.MarshalNetworkSpeedMult or 1.15)
                end
            end

            if ally.MarshalNetworkCommander == self then
                ally.MarshalNetworkUntil = CurTime() + 0.8
            end
        end
    end

    -- Restore units that left the network.
    for _, ally in ipairs(ents.GetAll()) do
        if IsValid(ally) and ally.MarshalNetworkCommander == self and not seen[ally] then
            self:MarshalRestoreAlly(ally)
        end
    end
end

function ENT:MarshalChainOfCommandThink()
    if not MarshalActive(self) then return end

    local radius = self.MarshalNetworkRadius or 1500

    for _, ally in ipairs(ents.FindInSphere(self:GetPos(), radius)) do
        if ally ~= self and ally:IsNPC() and ally.IsGiordre then
            if ally.MarshalChainCommander == nil then
                ally.MarshalChainCommander = self
                ally.MarshalOldGiordreCommandRadius = ally.GiordreCommandRadius

                if isnumber(ally.GiordreCommandRadius) and ally.GiordreCommandRadius > 0 then
                    ally.GiordreCommandRadius =
                        ally.GiordreCommandRadius * (self.MarshalGiordreRadiusMult or 1.20)
                end
            end
        end
    end

    -- Restore ordinary Giordre commanders that left the command network.
    for _, ally in ipairs(ents.GetAll()) do
        if IsValid(ally) and ally.MarshalChainCommander == self then
            if self:GetPos():Distance(ally:GetPos()) > radius then
                if isnumber(ally.MarshalOldGiordreCommandRadius) then
                    ally.GiordreCommandRadius = ally.MarshalOldGiordreCommandRadius
                end
                ally.MarshalOldGiordreCommandRadius = nil
                ally.MarshalChainCommander = nil
            end
        end
    end
end

function ENT:MarshalCounterOrderThink()
    if not MarshalActive(self) then return end
    if CurTime() < (self.MarshalNextCounterT or 0) then return end

    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return end

    if self:GetPos():Distance(enemy:GetPos()) > (self.MarshalCounterRange or 500) then
        return
    end

    self.MarshalNextCounterT = CurTime() + (self.MarshalCounterCooldown or 12)
    local untilT = CurTime() + (self.MarshalCounterDuration or 4)

    for _, ally in ipairs(ents.FindInSphere(self:GetPos(), 900)) do
        if ally:IsNPC() and MarshalHasClass(ally, "CLASS_FB") then
            ally.MarshalCounterUntil = untilT

            -- If already inside the normal network, temporarily push speed higher.
            if ally.MarshalNetworkCommander == self then
                if isnumber(ally.MarshalOldMovementSpeed) and ally.MarshalOldMovementSpeed > 0 then
                    ally.MovementSpeed = ally.MarshalOldMovementSpeed * MARSHAL_COUNTER_SPEED_MULT
                end
                if isnumber(ally.MarshalOldRunSpeed) and ally.MarshalOldRunSpeed > 0 then
                    ally.RunSpeed = ally.MarshalOldRunSpeed * MARSHAL_COUNTER_SPEED_MULT
                end
            end

            MarshalFX(ally, 0.28)
        end
    end

    self:EmitSound("buttons/button24.wav", 80, 96, 0.7)
end

function ENT:MarshalMaintainCounter()
    for _, ally in ipairs(ents.GetAll()) do
        if IsValid(ally) and ally.MarshalNetworkCommander == self then
            local counterActive = CurTime() < (ally.MarshalCounterUntil or 0)

            if not counterActive then
                -- Return to normal network speed, not base speed.
                if isnumber(ally.MarshalOldMovementSpeed) and ally.MarshalOldMovementSpeed > 0 then
                    ally.MovementSpeed =
                        ally.MarshalOldMovementSpeed * (self.MarshalNetworkSpeedMult or 1.15)
                end

                if isnumber(ally.MarshalOldRunSpeed) and ally.MarshalOldRunSpeed > 0 then
                    ally.RunSpeed =
                        ally.MarshalOldRunSpeed * (self.MarshalNetworkSpeedMult or 1.15)
                end
            end
        end
    end
end

function ENT:MarshalFindBerserkerSpawn(index)
    local origin = self:GetPos()

    local offsets = {
        -self:GetForward() * 135 + self:GetRight() * 110,
        -self:GetForward() * 135 - self:GetRight() * 110,
        self:GetRight() * 160,
        -self:GetRight() * 160,
        -self:GetForward() * 185
    }

    -- Rotate starting preference for the second Berserker.
    local shift = (index or 1) - 1

    for i = 1, #offsets do
        local offset = offsets[((i + shift - 1) % #offsets) + 1]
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

function ENT:MarshalCallReinforcements()
    if self.MarshalBerserkerCalled then return false end

    local className = self.MarshalBerserkerClass or "npc_vj_fb_berserker"
    if not scripted_ents.GetStored(className) then
        self.MarshalNextBerserkerCheckT = CurTime() + 5
        return false
    end

    local spawned = 0
    local enemy = self:GetEnemy()

    for i = 1, 2 do
        local pos = self:MarshalFindBerserkerSpawn(i)

        if pos then
            local berserker = ents.Create(className)

            if IsValid(berserker) then
                berserker:SetPos(pos)
                berserker:SetAngles(Angle(0, self:GetAngles().y, 0))
                berserker:Spawn()
                berserker:Activate()

                if IsValid(enemy) and berserker.SetEnemy then
                    berserker:SetEnemy(enemy)
                end

                local ed = EffectData()
                ed:SetOrigin(pos + Vector(0, 0, 35))
                ed:SetScale(1.2)
                util.Effect("cball_explode", ed, true, true)

                spawned = spawned + 1
            end
        end
    end

    if spawned > 0 then
        self.MarshalBerserkerCalled = true

        self:EmitSound(
            "npc/combine_soldier/vo/overwatchrequestreinforcement.wav",
            92, 88, 1
        )

        return true
    end

    self.MarshalNextBerserkerCheckT = CurTime() + 2
    return false
end

function ENT:MarshalReinforcementThink()
    if self.MarshalBerserkerCalled then return end
    if CurTime() < (self.MarshalNextBerserkerCheckT or 0) then return end

    self.MarshalNextBerserkerCheckT = CurTime() + 0.45

    local maxHP = self:GetMaxHealth()
    if maxHP <= 0 then maxHP = 700 end

    if self:Health() <= maxHP * (self.MarshalBerserkerHPTrigger or 0.25) then
        self:MarshalCallReinforcements()
    end
end

function ENT:CustomOnThink_AIEnabled()
    self:MarshalNetworkThink()
    self:MarshalChainOfCommandThink()
    self:MarshalCounterOrderThink()
    self:MarshalMaintainCounter()
    self:MarshalReinforcementThink()
end

function ENT:OnRemove()
    self:MarshalRestoreAllies()
    self:MarshalRestoreGiordreRadius()
end

if SERVER and not _G.GFL_GiordreEliteBlueHookInstalled then
    _G.GFL_GiordreEliteBlueHookInstalled = true

    hook.Add("EntityTakeDamage", "GFL_GiordreEliteBlueFieldMarshalSystem",
    function(target, dmginfo)
        if not IsValid(target) then return end

        -- Marshal's own Stability + classic Giordre range profile.
        if target.IsGiordreEliteBlue then
            local rawDamage = dmginfo:GetDamage()

            local source = dmginfo:GetAttacker()
            if IsValid(source) and source:IsWeapon() and IsValid(source:GetOwner()) then
                source = source:GetOwner()
            end

            if IsValid(source) and source ~= target then
                local dist = source:GetPos():Distance(target:GetPos())

                if dist >= (target.MarshalFarRange or 450) then
                    dmginfo:ScaleDamage(0.50)
                elseif dist <= (target.MarshalCloseRange or 300) then
                    dmginfo:ScaleDamage(1.50)
                end
            end

            if target.MarshalStabilityBroken then
                if CurTime() < (target.MarshalStabilityBreakUntil or 0) then
                    dmginfo:ScaleDamage(1.15)
                end
            else
                -- Same elite protection philosophy as the old version.
                dmginfo:ScaleDamage(0.40)

                target.MarshalStability = math.max(
                    0,
                    (target.MarshalStability or 0) - rawDamage
                )

                if target.MarshalStability <= 0 then
                    target:MarshalBreakStability()
                end
            end
        end

        -- Resolve attacker for Command Network damage bonuses.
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

        if not IsValid(attacker) or not attacker:IsNPC() then return end

        local marshal = attacker.MarshalNetworkCommander
        if not MarshalActive(marshal) then return end
        if CurTime() >= (attacker.MarshalNetworkUntil or 0) then return end

        if CurTime() < (attacker.MarshalCounterUntil or 0) then
            dmginfo:ScaleDamage(MARSHAL_COUNTER_DAMAGE_MULT)
        else
            dmginfo:ScaleDamage(MARSHAL_NETWORK_DAMAGE_MULT)
        end
    end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/