AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.Model = {"models/fear2/atc_light.mdl"}
ENT.StartHealth = 2500
ENT.StartArmor = 1000

ENT.CustomBodyGroups = {
    [0] = 0, 
    [1] = 5, 
    [2] = 5, 
    [3] = 5, 
    [6] = 1,
    [7] = 2,    
    [8] = 0, 
    [9] = 2,
    [10] = 1,
    [12] = 0,
	[13] = 3,
    [14] = 0,
    [15] = 1,
    [16] = 2,
	[17] = 2,
}
ENT.CustomSkin = 1
ENT.VJ_NPC_Class = {"CLASS_RUSSIAN_ULTRANATIONALIST","CLASS_CIS"}
ENT.BloodColor = "Red"

ENT.CallForHelpDistance = 10000
ENT.InvestigateSoundDistance = 18

ENT.CanFlinch = 1
ENT.FlinchChance = 4

ENT.FootStepTimeRun = 0.3
ENT.FootStepTimeWalk = 0.5

ENT.HasItemDropsOnDeath = true
ENT.ItemDropsOnDeathChance = 2
ENT.ItemDropsOnDeath_EntityList = {
    "item_ammo_smg1_grenade",
    "item_battery",
    "item_healthvial",
    "weapon_frag",
}

ENT.Soldier_SniperSpread = 0.75
ENT.Soldier_WeaponSpread = 1.5

-- Отключаем гранаты и дальний бой полностью
ENT.HasGrenadeAttack = false
ENT.CanThrowGrenade = false
ENT.HasRangeAttack = false
ENT.HasRangeAttackAnimation = false

ENT.wep = "weapon_vj_fist" -- кулаки, чтобы не стрелял

-- МЕЛИ АТАКА
ENT.HasMeleeAttack = true
ENT.MeleeAttackDistance = 60
ENT.MeleeAttackDamageDistance = 70
ENT.TimeUntilMeleeAttackDamage = 0.5
ENT.MeleeAttackDamage = 75
ENT.MeleeAttackDamageType = DMG_CLUB
ENT.AnimTbl_MeleeAttack = {"vjseq_melee"}
ENT.SoundTbl_MeleeAttack = {
    "npc/combine_soldier/gear6.wav",
    "npc/combine_soldier/gear5.wav"
}
ENT.SoundTbl_MeleeAttackMiss = {
    "weapons/slam/throw.wav"
}
ENT.SoundTbl_MeleeAttackHit = {
    "physics/body/body_medium_impact_hard1.wav",
    "physics/body/body_medium_impact_hard2.wav"
}

local DefaultSoundTbl_MedicAfterHeal = {"items/smallmedkit1.wav"}

function ENT:OnPlayCreateSound(sdData, sdFile)
    if not ((VJ_HasValue(self.SoundTbl_Pain, sdFile) and not VJ_HasValue(self.SoundTbl_Hurt, sdFile))
        or VJ_HasValue(DefaultSoundTbl_MedicAfterHeal, sdFile)
        or VJ_HasValue(self.DefaultSoundTbl_MeleeAttack, sdFile)
        or VJ_HasValue(self.SoundTbl_NovaProspektIdle, sdFile)) then

        self:EmitSound(table.Random(self.SoundTbl_RadioOn), 90, math.random(85, 115))
        self.NextRadioOffTime = CurTime() + SoundDuration(sdFile)
    end
end

function ENT:SoldierInit() end

function ENT:CustomOnInitialize()
    self.CurrentArmor = self.StartArmor or 0

    if self.CustomBodyGroups then
        for groupID, value in pairs(self.CustomBodyGroups) do
            self:SetBodygroup(groupID, value)
        end
    end
    if self.CustomSkin then
        self:SetSkin(self.CustomSkin)
    end
    if not Nodegraph or not Nodegraph:Exists() then
        local VJNodegraph = vj_ai_nodegraph
        Nodegraph = VJNodegraph.New()
    end

    self:Give(self.wep)

    self.SoundTbl_FootStep = {
        "npc/combine_soldier/gear1.wav",
        "npc/combine_soldier/gear2.wav",
        "npc/combine_soldier/gear3.wav",
        "npc/combine_soldier/gear4.wav",
        "npc/combine_soldier/gear5.wav",
        "npc/combine_soldier/gear6.wav",
    }

    -- Отключаем любые попытки дальнего боя в процессе
    self.HasRangeAttack = false
    self.HasRangeAttackAnimation = false
    self.HasGrenadeAttack = false
    self.CanThrowGrenade = false
end

function ENT:SoldierThink() end

function ENT:CustomOnThink()
    self:SoldierThink()

    if self.NextRadioOffTime and CurTime() >= self.NextRadioOffTime then
        self:EmitSound(table.Random(self.SoundTbl_RadioOff), 70, math.random(85,115))
        self.NextRadioOffTime = nil
    end

    -- Защита от стрельбы (если что-то пытается её вызвать)
    self.NextRangeAttackTime = nil
end

function ENT:CustomOnPriorToKilled(dmginfo, hitgroup)
    -- Никаких дополнительных действий
end

function ENT:CustomOnTakeDamage_BeforeDamage(dmginfo, hitgroup)
    self.CurrentArmor = self.CurrentArmor or self.StartArmor or 0

    if self.CurrentArmor > 0 then
        local dmg = dmginfo:GetDamage()

        -- Эффект поглощения
        local dmgPos = dmginfo:GetDamagePosition()
        local effectdata = EffectData()
        effectdata:SetOrigin(dmgPos)
        effectdata:SetNormal(dmginfo:GetDamageForce():GetNormalized())
        effectdata:SetScale(1)
        util.Effect("cball_bounce", effectdata)

        self:EmitSound("physics/metal/metal_solid_impact_bullet3.wav", 70, 100)

        if self.CurrentArmor >= dmg then
            self.CurrentArmor = self.CurrentArmor - dmg
            dmginfo:SetDamage(0)
        else
            local leftover = dmg - self.CurrentArmor
            self.CurrentArmor = 0
            dmginfo:SetDamage(leftover)
        end

        if self.CurrentArmor <= 0 and not self.ArmorBrokenEffectPlayed then
            self.ArmorBrokenEffectPlayed = true

            local ed = EffectData()
            ed:SetOrigin(self:GetPos() + Vector(0, 0, 50))
            util.Effect("StunstickImpact", ed)
            self:EmitSound("npc/assassin/ball_zap1.wav", 75, 100)

            timer.Create("vj_armor_elec_" .. self:EntIndex(), 0.2, 6, function()
                if IsValid(self) then
                    local fx = EffectData()
                    fx:SetOrigin(self:GetPos() + VectorRand() * 20 + Vector(0, 0, 50))
                    util.Effect("TeslaHitBoxes", fx)
                end
            end)

            -- Запуск анимации ломания брони
            if self:LookupSequence("armor_break") != -1 then
                self:VJ_ACT_PLAYACTIVITY("armor_break", true, false, true)
            else
                self:VJ_ACT_PLAYACTIVITY(ACT_FLINCH_PHYSICS, true, false, true)
            end
        end
    end
end
