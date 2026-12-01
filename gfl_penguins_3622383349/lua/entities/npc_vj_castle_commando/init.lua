AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.Model = {"models/fear3/phasecomm.mdl"}
ENT.StartHealth = 1750
ENT.StartArmor = 1000

ENT.CustomSkin = 1
ENT.VJ_NPC_Class = {"CLASS_RUSSIAN_ULTRANATIONALIST","CLASS_CIS"}
ENT.BloodColor = "Red"

ENT.CallForHelpDistance = 10000
ENT.InvestigateSoundDistance = 18

ENT.CanFlinch = 1 -- 0 = Don't flinch | 1 = Flinch at any damage | 2 = Flinch only from certain damages
ENT.FlinchChance = 4 -- Chance of it flinching from 1 to x | 1 will make it always flinch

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

ENT.HasGrenadeAttack = true -- Should the SNPC have a grenade attack?
ENT.GrenadeAttackEntity = "npc_grenade_frag" -- Half Life 2 Grenade
ENT.ThrowGrenadeChance = math.random(0, 4)

ENT.CanBeMedic = true

ENT.CanHaveFlare = true
ENT.FlareDeployDist = 2000

ENT.FootStepSoundLevel = 60
ENT.IdleSoundLevel = 65
ENT.IdleDialogueSoundLevel = 65
ENT.IdleDialogueAnswerSoundLevel = 65
ENT.CombatIdleSoundLevel = 70
ENT.InvestigateSoundLevel = 70
ENT.LostEnemySoundLevel = 65
ENT.AlertSoundLevel = 70
ENT.WeaponReloadSoundLevel = 60
ENT.GrenadeAttackSoundLevel = 70
ENT.OnGrenadeSightSoundLevel = 70
ENT.OnDangerSightSoundLevel = 70
ENT.OnKilledEnemySoundLevel = 70
ENT.AllyDeathSoundLevel = 70
ENT.PainSoundLevel = 70
ENT.DeathSoundLevel = 70

ENT.CanDropCover = true

ENT.wep = "weapon_vj_ves"

ENT.HoverHeight         = 200           -- hover height above landing spot
ENT.NextFlareRetryTime = 0
ENT.FlareRetryDelay = 2 -- seconds between retries when no valid spot is found

local DefaultSoundTbl_MedicAfterHeal = {"items/smallmedkit1.wav"}
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Instead of using timer.Simple for a delayed RadioOff sound, we set NextRadioOffTime.
function ENT:OnPlayCreateSound(sdData, sdFile)
    if not ((VJ_HasValue(self.SoundTbl_Pain, sdFile) and not VJ_HasValue(self.SoundTbl_Hurt, sdFile))
        or VJ_HasValue(DefaultSoundTbl_MedicAfterHeal, sdFile)
        or VJ_HasValue(self.DefaultSoundTbl_MeleeAttack, sdFile)
        or VJ_HasValue(self.SoundTbl_NovaProspektIdle, sdFile)) then

        self:EmitSound(table.Random(self.SoundTbl_RadioOn), 90, math.random(85, 115))
        self.NextRadioOffTime = CurTime() + SoundDuration(sdFile)
    end
end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SoldierInit() end

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnInitialize()
    -- ...
    self.CurrentArmor = self.StartArmor or 0 -- Устанавливаем начальную броню
end

function ENT:CustomOnTakeDamage_BeforeDamage(dmginfo, hitgroup)
    -- Защита от nil
    self.CurrentArmor = self.CurrentArmor or self.StartArmor or 0
    
    if self.CurrentArmor > 0 then
        local dmgPos = dmginfo:GetDamagePosition()

        -- Искры при попадании
        local effectdata = EffectData()
        effectdata:SetOrigin(dmgPos)
        effectdata:SetNormal(dmginfo:GetDamageForce():GetNormalized())
        effectdata:SetScale(1)
        util.Effect("cball_bounce", effectdata)

        -- Звук попадания по броне
        self:EmitSound("physics/metal/metal_solid_impact_bullet3.wav", 70, 100)

        -- Поглощение части урона
        local absorb = math.min(dmginfo:GetDamage(), 10)
        dmginfo:SubtractDamage(absorb)
        self.CurrentArmor = math.max(self.CurrentArmor - absorb, 0)

        -- 💥 Эффект разрушения брони, если броня только что закончилась
        if self.CurrentArmor <= 0 and not self.ArmorBrokenEffectPlayed then
            self.ArmorBrokenEffectPlayed = true

            -- Электрический взрыв
            local ed = EffectData()
            ed:SetOrigin(self:GetPos() + Vector(0, 0, 50))
            util.Effect("StunstickImpact", ed)

            self:EmitSound("npc/assassin/ball_zap1.wav", 75, 100)

            -- Электрические искры (TeslaHitBoxes), 6 раз с интервалом 0.2 сек
            timer.Create("vj_armor_elec_" .. self:EntIndex(), 0.2, 6, function()
                if IsValid(self) then
                    local fx = EffectData()
                    fx:SetOrigin(self:GetPos() + VectorRand() * 20 + Vector(0, 0, 50))
                    util.Effect("TeslaHitBoxes", fx)
                end
            end)
        end
    end
end
function ENT:CustomOnInitialize()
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

    self.SoundTbl_Idle = {
        "npc/combine_soldier/vo/gridsundown46.wav",
        "npc/combine_soldier/vo/noviscon.wav",
        "npc/combine_soldier/vo/ovewatchorders3ccstimboost.wav",
        "npc/combine_soldier/vo/reportallpositionsclear.wav",
        "npc/combine_soldier/vo/reportallradialsfree.wav",
        "npc/combine_soldier/vo/reportingclear.wav",
        "npc/combine_soldier/vo/sectorissecurenovison.wav",
        "npc/combine_soldier/vo/sightlineisclear.wav",
        "npc/combine_soldier/vo/stabilizationteamhassector.wav",
        "npc/combine_soldier/vo/stabilizationteamholding.wav",
        "npc/combine_soldier/vo/teamdeployedandscanning.wav",
        "npc/combine_soldier/vo/unitisclosing.wav",
        "npc/combine_soldier/vo/wehavenontaggedviromes.wav",
    }

    self.SoundTbl_IdleDialogue = self.SoundTbl_Idle

    self.SoundTbl_IdleDialogueAnswer = {
        "npc/combine_soldier/vo/copy.wav",
        "npc/combine_soldier/vo/copythat.wav",
    }

    self.SoundTbl_Investigate = {
        "npc/combine_soldier/vo/motioncheckallradials.wav",
        "npc/combine_soldier/vo/overwatchreportspossiblehostiles.wav",
        "npc/combine_soldier/vo/prepforcontact.wav",
        "npc/combine_soldier/vo/readycharges.wav",
        "npc/combine_soldier/vo/readyextractors.wav",
        "npc/combine_soldier/vo/readyweapons.wav",
        "npc/combine_soldier/vo/readyweaponshostilesinbound.wav",
        "npc/combine_soldier/vo/stayalert.wav",
        "npc/combine_soldier/vo/stayalertreportsightlines.wav",
        "npc/combine_soldier/vo/weaponsoffsafeprepforcontact.wav",
        "npc/combine_soldier/vo/confirmsectornotsterile.wav",
    }

    self.SoundTbl_CombatIdle = {
        "npc/combine_soldier/vo/thatsitwrapitup.wav",
        "npc/combine_soldier/vo/gosharp.wav",
        "npc/combine_soldier/vo/hardenthatposition.wav",
        "npc/combine_soldier/vo/gosharpgosharp.wav",
        "npc/combine_soldier/vo/targetmyradial.wav",
        "npc/combine_soldier/vo/goactiveintercept.wav",
        "npc/combine_soldier/vo/unitisinbound.wav",
        "npc/combine_soldier/vo/unitismovingin.wav",
        "npc/combine_soldier/vo/sweepingin.wav",
        "npc/combine_soldier/vo/executingfullresponse.wav",
        "npc/combine_soldier/vo/containmentproceeding.wav",
        "npc/combine_soldier/vo/callhotpoint.wav",
        "npc/combine_soldier/vo/callcontacttarget1.wav",
        "npc/combine_soldier/vo/prosecuting.wav",
    }

    self.SoundTbl_Alert = {
        "npc/combine_soldier/vo/contact.wav",
        "npc/combine_soldier/vo/viscon.wav",
        "npc/combine_soldier/vo/alert1.wav",
        "npc/combine_soldier/vo/contactconfirmprosecuting.wav",
        "npc/combine_soldier/vo/contactconfim.wav",
        "npc/combine_soldier/vo/outbreak.wav",
        "npc/combine_soldier/vo/fixsightlinesmovein.wav",
    }

    self.SoundTbl_WeaponReload = {
        "npc/combine_soldier/vo/cover.wav",
        "npc/combine_soldier/vo/coverme.wav",
    }

    self.SoundTbl_GrenadeAttack = {
        "npc/combine_soldier/vo/extractoraway.wav",
        "npc/combine_soldier/vo/extractorislive.wav",
    }

    self.SoundTbl_OnDangerSight = {
        "npc/combine_soldier/vo/ripcordripcord.wav",
        "npc/combine_soldier/vo/displace.wav",
        "npc/combine_soldier/vo/displace2.wav",
    }

    self.SoundTbl_OnGrenadeSight = {
        "npc/combine_soldier/vo/flaredown.wav",
        "npc/combine_soldier/vo/bouncerbouncer.wav",
    }

    self.SoundTbl_OnKilledEnemy = {
        "npc/combine_soldier/vo/targetcompromisedmovein.wav",
        "npc/combine_soldier/vo/targetblackout.wav",
        "npc/combine_soldier/vo/affirmativewegothimnow.wav",
        "npc/combine_soldier/vo/overwatchconfirmhvtcontained.wav",
        "npc/combine_soldier/vo/overwatchtargetcontained.wav",
        "npc/combine_soldier/vo/overwatchtarget1sterilized.wav",
        "npc/combine_soldier/vo/onecontained.wav",
        "npc/combine_soldier/vo/payback.wav",
    }

    self.SoundTbl_AllyDeath = {
        "npc/combine_soldier/vo/heavyresistance.wav",
        "npc/combine_soldier/vo/overwatchrequestreinforcement.wav",
        "npc/combine_soldier/vo/overwatchrequestreserveactivation.wav",
        "npc/combine_soldier/vo/overwatchrequestskyshield.wav",
        "npc/combine_soldier/vo/overwatchrequestwinder.wav",
        "npc/combine_soldier/vo/overwatchsectoroverrun.wav",
        "npc/combine_soldier/vo/onedutyvacated.wav",
        "npc/combine_soldier/vo/sectorisnotsecure.wav",
        "npc/combine_soldier/vo/onedown.wav",
    }

    self.SoundTbl_Hurt = {
        "npc/combine_soldier/vo/requestmedical.wav",
        "npc/combine_soldier/vo/requeststimdose.wav",
        "npc/combine_soldier/vo/coverhurt.wav",
    }

    self.SoundTbl_Pain = {
        "npc/combine_soldier/pain1.wav",
        "npc/combine_soldier/pain2.wav",
        "npc/combine_soldier/pain3.wav",
        "npc/combine_soldier/vo/requestmedical.wav",
        "npc/combine_soldier/vo/requeststimdose.wav",
        "npc/combine_soldier/vo/coverhurt.wav",
    }

    self.SoundTbl_LostEnemy = {
        "npc/combine_soldier/vo/skyshieldreportslostcontact.wav",
        "npc/combine_soldier/vo/lostcontact.wav",
    }

    self.SoundTbl_Death = {
        "npc/combine_soldier/die1.wav",
        "npc/combine_soldier/die2.wav",
        "npc/combine_soldier/die3.wav",
    }

    self.SoundTbl_RadioOn = {
        "npc/combine_soldier/episodic_vo/on1.wav",
        "npc/combine_soldier/episodic_vo/on2.wav",
    }

    self.SoundTbl_RadioOff = {
        "npc/combine_soldier/episodic_vo/off1.wav",
        "npc/combine_soldier/episodic_vo/off2.wav",
        "npc/combine_soldier/episodic_vo/off2.wav",
    }

    if math.random(1, 4) == 1 and self.CanBeMedic then
        self.IsMedicSNPC = true -- This SNPC is a medic
    end

    -- Instead of a timer.Simple(0, ...), set a NextWeaponCheckTime to run in Think.
    self.NextWeaponCheckTime = CurTime()

    self:SoldierInit()
end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SoldierThink() end

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnThink()
    self:SoldierThink()

    local wep = self:GetActiveWeapon()
    local enemy = self:GetEnemy()

    -- Process delayed RadioOff sound
    if self.NextRadioOffTime and CurTime() >= self.NextRadioOffTime then
        self:EmitSound(table.Random(self.SoundTbl_RadioOff), 70, math.random(85,115))
        self.NextRadioOffTime = nil
    end

    -- Check if flare deployment delay is finished
    if self.FlareDeployFinishTime and CurTime() >= self.FlareDeployFinishTime then
        if IsValid(self) then
            local landing = self.PendingLandingSpot
            self.PendingLandingSpot = nil -- consume the slot
            if not landing then
                self.DeployingFlare = false
                self.FlareDeployFinishTime = nil
                return -- no valid spot found, cancel deployment
            end

            local flare = ents.Create("obj_vj_flareround")
            if IsValid(wep) and wep.GetAttachment then
                local att = wep:GetAttachment(1)
                if att then
                    flare:SetPos(att.Pos)
                    flare:SetAngles(att.Ang + Angle(-10, 0, 0))
                else
                    flare:SetPos(self:GetPos())
                    flare:SetAngles(self:GetAngles())
                end
            else
                flare:SetPos(self:GetPos())
                flare:SetAngles(self:GetAngles())
            end
            flare:Spawn()
            flare.VJ_NPC_Class = self.VJ_NPC_Class

            local evt = ents.Create("dropship_event")
            if IsValid(evt) then
                evt:SetPos(self:GetPos())
                evt.LandingSpot = landing
                evt:Spawn()
            end

            local phys = flare:GetPhysicsObject()
            if IsValid(phys) then
                phys:Wake()
                phys:SetVelocity(Vector(0, 0, 700))
                phys:EnableGravity(false)

                timer.Simple(10, function()
                    if IsValid(phys) then
                        phys:EnableGravity(true)
                        flare:SetGravity(0.30)
                    end
                end)

                timer.Simple(10, function()
                    if IsValid(flare) then
                        flare:Remove()
                    end
                end)
            end

            self.DeployingFlare = false
            self.FlareDeployFinishTime = nil
        end
    end
end

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
local flaredistfromself = 65

function ENT:CanDeployFlare()
    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return end

    local dist = enemy:GetPos():Distance(self:GetPos())
    if self:Visible(enemy) and dist > flaredistfromself+35 and dist < self.FlareDeployDist then
        local tr = util.TraceHull({
            start = self:GetPos(),
            endpos = self:GetPos() + self:GetForward()*(flaredistfromself+35),
            filter = self,
            mins = self:OBBMins(),
            maxs = self:OBBMaxs(),
        })
        if not tr.Hit then
            return true
        end
    end
end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Controller_IntMsg(ply, controlEnt)
    ply:ChatPrint("ALT (walk key): Deploy Flare (if available)")
end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DeployFlare()
    if self.DeployingFlare then return end
    if not self.PendingLandingSpot then return end -- safety

    self.DeployingFlare = true

    local timeuntildeploy = 1
    self:VJ_ACT_PLAYACTIVITY("shootflare", true, timeuntildeploy, true)

    self.FlareDeployFinishTime = CurTime() + timeuntildeploy
end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnThink_AIEnabled()
    if not self.CanDropCover then return end
    if not IsValid(self:GetEnemy()) then return end
    if not self:CanDeployFlare() then return end
    if not self:IsOutside() then return end -- <== NEW: must be outdoors

    if CurTime() < (self.NextFlareRetryTime or 0) then return end

    local landing = self:PickLandingSpot()
    if not landing then
        self.NextFlareRetryTime = CurTime() + self.FlareRetryDelay
        return
    end

    self.PendingLandingSpot = landing
    self:DeployFlare()
    self.CanDropCover = false
end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DeployCover()
    if self.DeployingManhack then return end
    self.DeployingManhack = true

    local manhack_grab_time = 0.33
    local manhack_deploy_time = 1.25

    self:VJ_ACT_PLAYACTIVITY("grenDrop", true, manhack_deploy_time, false)

    self.NextManhackGrabTime = CurTime() + manhack_grab_time
    self.NextManhackDeployTime = CurTime() + manhack_deploy_time
end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:IsNearDropshipDropPoint()
    for _, dropship in pairs(ents.FindByClass("npc_vj_dropship_z")) do
        if dropship.DropshipDropPoint and dropship.DropshipDropPoint:Distance(self:GetPos()) < 450 then
            return true
        end
    end
end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnPriorToKilled(dmginfo, hitgroup)

    if not SERVER then return end
    if not IsValid(self.FlareProp) then return end

    -- Get the attachment info
    local att = self:GetAttachment(5)
    if not att then return end

    -- Create the physics prop
    local mdl = self.FlareProp:GetModel()
    local p = ents.Create("prop_physics")
    if not IsValid(p) then return end

    p:SetModel(mdl)
    p:SetPos(self.FlareProp:GetPos())
    p:SetAngles(self.FlareProp:GetAngles())        -- att.Ang is an Angle
    p:Spawn()

    -- Wake its physics
    local phys = p:GetPhysicsObject()
    if IsValid(phys) then
        phys:Wake()
    end

    p:SetCollisionGroup(COLLISION_GROUP_WEAPON)
end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PickLandingSpot()
    local maxDistance = 1000
    local minClearance = 120
    local hoverHeight = self.HoverHeight or 200
    local origin = self:GetPos()
    local validSpots = {}

    -- Require the nodegraph to be loaded
    if not Nodegraph or not Nodegraph:Exists() then
        return nil
    end

    for _, node in ipairs(Nodegraph.Data.Nodes) do
        if node.type ~= Nodegraph.NODE_TYPE_GROUND then continue end
        if origin:DistToSqr(node.pos) > maxDistance * maxDistance then continue end

        local pos = node.pos
        local elevated = pos + Vector(0, 0, hoverHeight)

        -- 1. Trace hull: must be clear for the dropship to hover above it
        local hull = util.TraceHull({
            start  = elevated,
            endpos = pos,
            mins   = Vector(-minClearance, -minClearance, 0),
            maxs   = Vector(minClearance, minClearance, hoverHeight),
            mask   = MASK_SOLID
        })
        if hull.Hit then continue end

        -- 2. Sky check: make sure there's open space above
        local sky = util.TraceLine({
            start  = elevated,
            endpos = elevated + Vector(0, 0, 1000),
            mask   = MASK_VISIBLE_AND_NPCS
        })
        if sky.Hit then continue end

        -- 3. Ground check: ensure it’s actually ground (no air nodes)
        local down = util.TraceLine({
            start  = pos + Vector(0, 0, 32),
            endpos = pos - Vector(0, 0, 64),
            mask   = MASK_SOLID
        })
        if not down.Hit then continue end

        table.insert(validSpots, pos)
    end

    if #validSpots > 0 then
        return table.Random(validSpots)
    else
        print("[PickLandingSpot] No valid nodegraph landing spots found")
        return nil
    end
end

---------------------------------------------------------------------------------------------------------------
function ENT:IsOutside()
    local startPos = self:GetPos() + Vector(0, 0, 10)
    local endPos   = startPos + Vector(0, 0, 1000)

    local tr = util.TraceLine({
        start = startPos,
        endpos = endPos,
        filter = self,
        mask = MASK_VISIBLE_AND_NPCS
    })

    return not tr.Hit
end

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetUpGibesOnDeath(dmginfo, hitgroup)
    -- Gib code here if needed.
end

----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
