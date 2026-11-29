AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_Felaste_Fire_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
ENT.StartHealth = 280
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

self:Give("weapon_vj_fb_hg")

-- Felagi-Kaste: метатель / штурмовой гранатомётчик
self.IsFelagiKaste = true
self.IsFelagiKasteFire = true

-- Red-vest incendiary variant:
-- 1 incendiary grenade in the center + 2 fragmentation grenades on the sides.
self.KasteFireDuration = 7
self.KasteFireRadius = 200
self.KasteExplosiveDamage = 34
self.KasteExplosiveRadius = 190
self.KasteFireBlastDamage = 18
self.KasteFireDirectBurn = 10

self.KasteStabilityMax = 180
self.KasteStability = self.KasteStabilityMax
self.KasteStabilityBroken = false
self.KasteStabilityBreakUntil = 0

self.KasteNextThrowT = CurTime() + math.Rand(4, 7)
self.KasteThrowCooldownMin = 8
self.KasteThrowCooldownMax = 12
self.KasteMinThrowDist = 320
self.KasteMaxThrowDist = 1350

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
-- FELAGI-KASTE ABILITIES
-- AoE метатель: предупреждение зоны -> веер гранат -> взрыв/огненная зона
-- =========================================================

local function KasteImpactEffect(pos, scale)
    local effect = EffectData()
    effect:SetOrigin(pos)
    effect:SetScale(scale or 1)
    util.Effect("cball_explode", effect, true, true)
end

local function KasteSparkEffect(ent, scale)
    if not IsValid(ent) then return end
    local effect = EffectData()
    effect:SetOrigin(ent:WorldSpaceCenter())
    effect:SetEntity(ent)
    effect:SetScale(scale or 0.4)
    util.Effect("ManhackSparks", effect, true, true)
end

function ENT:KasteBreakStability()
    if self.KasteStabilityBroken then return end
    self.KasteStability = 0
    self.KasteStabilityBroken = true
    self.KasteStabilityBreakUntil = CurTime() + 3
    KasteSparkEffect(self, 1.2)
    self:EmitSound("ambient/energy/weld2.wav", 80, 95, 0.7)
end

function ENT:KasteCanThrow()
    if CurTime() < (self.KasteNextThrowT or 0) then return false end
    if self.Dead then return false end
    if self.IsBusy and self:IsBusy() then return false end

    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return false end

    local dist = self:GetPos():Distance(enemy:GetPos())
    if dist < (self.KasteMinThrowDist or 320) then return false end
    if dist > (self.KasteMaxThrowDist or 1350) then return false end

    return true
end

function ENT:KasteMarkTarget(pos)
    local marker = ents.Create("env_sprite")
    if not IsValid(marker) then return end

    marker:SetPos(pos + Vector(0, 0, 5))
    marker:SetKeyValue("model", "sprites/redglow1.vmt")
    marker:SetKeyValue("scale", "0.22")
    marker:SetKeyValue("rendermode", "5")
    marker:SetKeyValue("renderamt", "190")
    marker:Spawn()
    marker:Activate()

    timer.Simple(0.9, function()
        if IsValid(marker) then marker:Remove() end
    end)
end

function ENT:KasteCreateFireZone(pos)
    local owner = self
    local radius = self.KasteFireRadius or 185
    local duration = self.KasteFireDuration or 6
    local endT = CurTime() + duration

    -- Урон зоны работает независимо от того, успел ли env_fire визуально загореться.
    KasteImpactEffect(pos, 0.45)

    for i = 1, 6 do
        local fire = ents.Create("env_fire")
        if IsValid(fire) then
            local ang = math.rad((360 / 6) * i + math.random(-18, 18))
            local r = math.Rand(25, radius * 0.72)
            local p = pos + Vector(math.cos(ang) * r, math.sin(ang) * r, 3)

            fire:SetPos(p)
            fire:SetKeyValue("health", "12")
            fire:SetKeyValue("firesize", tostring(math.random(38, 58)))
            fire:SetKeyValue("fireattack", "1")
            fire:SetKeyValue("damagescale", "1.0")
            fire:SetKeyValue("spawnflags", "132")
            fire:Spawn()
            fire:Activate()
            fire:Fire("StartFire", "", 0)

            timer.Simple(duration, function()
                if IsValid(fire) then fire:Remove() end
            end)
        end
    end

    local timerName = "GFL_KasteFire_" .. self:EntIndex() .. "_" .. math.floor(CurTime() * 1000)
    timer.Create(timerName, 0.65, math.ceil(duration / 0.65), function()
        if CurTime() > endT then
            timer.Remove(timerName)
            return
        end

        for _, ent in ipairs(ents.FindInSphere(pos, radius)) do
            if IsValid(ent) and ent ~= owner and (ent:IsPlayer() or ent:IsNPC()) then
                local friendly = false
                if ent.VJ_NPC_Class and istable(ent.VJ_NPC_Class) then
                    friendly = table.HasValue(ent.VJ_NPC_Class, "CLASS_FB")
                end

                if not friendly then
                    local dmg = DamageInfo()
                    dmg:SetDamage(7)
                    dmg:SetDamageType(DMG_BURN)
                    dmg:SetAttacker(IsValid(owner) and owner or game.GetWorld())
                    dmg:SetInflictor(IsValid(owner) and owner or game.GetWorld())
                    ent:TakeDamageInfo(dmg)
                end
            end
        end
    end)
end

function ENT:KasteDamageAround(pos, radius, damage, damageType, inflictor)
    for _, ent in ipairs(ents.FindInSphere(pos, radius)) do
        if IsValid(ent) and ent ~= self then
            local friendly = false

            if ent.VJ_NPC_Class and istable(ent.VJ_NPC_Class) then
                friendly = table.HasValue(ent.VJ_NPC_Class, "CLASS_FB")
            end

            if not friendly and
               (ent:IsPlayer() or ent:IsNPC() or ent:GetClass() == "func_breakable") then

                local dmg = DamageInfo()
                dmg:SetDamage(damage)
                dmg:SetDamageType(damageType)
                dmg:SetAttacker(self)
                dmg:SetInflictor(IsValid(inflictor) and inflictor or self)
                dmg:SetDamagePosition(pos)
                ent:TakeDamageInfo(dmg)
            end
        end
    end
end

function ENT:KasteDetonateExplosive(grenade)
    if not IsValid(grenade) then return end

    local pos = grenade:GetPos()

    grenade:EmitSound("BaseExplosionEffect.Sound", 88, math.random(96, 104), 1)
    KasteImpactEffect(pos, 1.1)

    self:KasteDamageAround(
        pos,
        self.KasteExplosiveRadius or 190,
        self.KasteExplosiveDamage or 34,
        DMG_BLAST,
        grenade
    )

    util.ScreenShake(pos, 3.5, 7, 0.35, 260)
    grenade:Remove()
end

function ENT:KasteDetonateIncendiary(grenade)
    if not IsValid(grenade) then return end

    local pos = grenade:GetPos()

    grenade:EmitSound("ambient/fire/gascan_ignite1.wav", 88, math.random(94, 102), 1)
    KasteImpactEffect(pos, 0.75)

    self:KasteDamageAround(
        pos,
        150,
        self.KasteFireBlastDamage or 18,
        DMG_BLAST,
        grenade
    )

    self:KasteDamageAround(
        pos,
        155,
        self.KasteFireDirectBurn or 10,
        DMG_BURN,
        grenade
    )

    self:KasteCreateFireZone(pos)
    grenade:Remove()
end

function ENT:KasteDetonateGrenade(grenade, grenadeType)
    if grenadeType == "fire" then
        self:KasteDetonateIncendiary(grenade)
    else
        self:KasteDetonateExplosive(grenade)
    end
end

function ENT:KasteThrowMolotov()
    if not self:KasteCanThrow() then return false end

    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return false end

    local targetPos = enemy:GetPos() + enemy:GetVelocity() * 0.30
    self:KasteMarkTarget(targetPos)

    self.KasteNextThrowT = CurTime() + math.Rand(
        self.KasteThrowCooldownMin or 8,
        self.KasteThrowCooldownMax or 12
    )

    if self.SoundTbl_GrenadeAttack then
        self:PlaySoundSystem("GrenadeAttack")
    end

    timer.Simple(0.55, function()
        if not IsValid(self) then return end
        local currentEnemy = self:GetEnemy()
        if not IsValid(currentEnemy) then return end

        local baseStart = self:GetPos() + self:GetUp() * 58 + self:GetForward() * 18
        local baseAim = currentEnemy:GetPos() + currentEnemy:GetVelocity() * 0.28

        -- Red-vest pattern:
        -- left fragmentation + center incendiary + right fragmentation.
        local spreadOffsets = {
            self:GetRight() * -95,
            Vector(0, 0, 0),
            self:GetRight() * 95
        }

        local grenadeTypes = {
            "explosive",
            "fire",
            "explosive"
        }

        for i = 1, 3 do
            timer.Simple((i - 1) * 0.10, function()
                if not IsValid(self) then return end

                local startPos = baseStart + self:GetRight() * ((i - 2) * 5)
                local aimPos = baseAim + spreadOffsets[i]

                local grenade = ents.Create("prop_physics")
                if not IsValid(grenade) then return end

                -- Стандартная модель HL2, не требует стороннего контента.
                grenade:SetModel("models/Weapons/w_grenade.mdl")
                grenade:SetPos(startPos)
                grenade:SetAngles(AngleRand())
                grenade:SetOwner(self)
                grenade:Spawn()
                grenade:Activate()

                if grenadeTypes[i] == "fire" then
                    grenade:SetColor(Color(255, 105, 45))

                    local glow = ents.Create("env_sprite")
                    if IsValid(glow) then
                        glow:SetPos(grenade:GetPos())
                        glow:SetParent(grenade)
                        glow:SetKeyValue("model", "sprites/orangeflare1.vmt")
                        glow:SetKeyValue("scale", "0.10")
                        glow:SetKeyValue("rendermode", "5")
                        glow:SetKeyValue("renderamt", "190")
                        glow:Spawn()
                        glow:Activate()
                    end
                end

                local travelTime = 1.0
                local phys = grenade:GetPhysicsObject()
                if IsValid(phys) then
                    local delta = aimPos - startPos
                    local flatDelta = Vector(delta.x, delta.y, 0)
                    local dist2D = flatDelta:Length()

                    local horizontalSpeed = math.Clamp(930 + dist2D * 0.14, 930, 1180)
                    travelTime = math.Clamp(dist2D / horizontalSpeed, 0.48, 1.70)

                    local vel = delta / travelTime
                    vel.z = vel.z + 0.5 * 600 * travelTime + 65
                    vel.x = vel.x * 1.10
                    vel.y = vel.y * 1.10

                    phys:SetVelocity(vel)
                    phys:AddAngleVelocity(VectorRand() * 420)
                end

                grenade:EmitSound("WeaponFrag.Throw", 72, 105 + i * 2, 0.8)

                local fuse = math.Clamp(travelTime + 0.10, 0.62, 1.90)
                timer.Simple(fuse, function()
                    if IsValid(self) and IsValid(grenade) then
                        self:KasteDetonateGrenade(grenade, grenadeTypes[i])
                    elseif IsValid(grenade) then
                        local pos = grenade:GetPos()
                        KasteImpactEffect(pos, 0.8)
                        grenade:Remove()
                    end
                end)
            end)
        end
    end)

    return true
end

function ENT:CustomOnThink_AIEnabled()
    if self:KasteCanThrow() then
        self:KasteThrowMolotov()
    end
end

if SERVER and not _G.GFL_FelagiKasteDamageHookInstalled then
    _G.GFL_FelagiKasteDamageHookInstalled = true

    hook.Add("EntityTakeDamage", "GFL_FelagiKasteStability", function(target, dmginfo)
        if not IsValid(target) or not target.IsFelagiKaste then return end

        local rawDamage = dmginfo:GetDamage()

        if target.KasteStabilityBroken then
            if CurTime() < (target.KasteStabilityBreakUntil or 0) then
                dmginfo:ScaleDamage(1.20)
            end
            return
        end

        dmginfo:ScaleDamage(0.40)

        target.KasteStability = math.max(
            0,
            (target.KasteStability or 0) - rawDamage
        )

        if target.KasteStability <= 0 then
            target:KasteBreakStability()
        end
    end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/