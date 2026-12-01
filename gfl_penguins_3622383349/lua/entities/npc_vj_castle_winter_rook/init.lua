AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.Model = {"models/fear3/replica1.mdl"}
ENT.StartHealth = 1000
ENT.CustomBodyGroups = {}
ENT.CustomSkin = 1
ENT.VJ_NPC_Class = {"CLASS_RUSSIAN_ULTRANATIONALIST","CLASS_CIS"}
ENT.BloodColor = "Red"

ENT.CallForHelpDistance = 10000
ENT.InvestigateSoundDistance = 18

ENT.CanFlinch = 0 -- 0 = Don't flinch | 1 = Flinch at any damage | 2 = Flinch only from certain damages
ENT.FlinchChance = 4 -- Chance of it flinching from 1 to x | 1 will make it always flinch

ENT.FootStepTimeRun = 0.3
ENT.FootStepTimeWalk = 0.5
ENT.wep = "weapon_vj_laser_fear"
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

ENT.CanHaveTurret = true
ENT.TurretDeployDist = 2000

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

ENT.wep = "weapon_vj_laser_fear"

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

    self:Give(self.wep)
    if self.CustomBodyGroups then
        for groupID, value in pairs(self.CustomBodyGroups) do
            self:SetBodygroup(groupID, value)
        end
    end
	if self.CustomSkin then
        self:SetSkin(self.CustomSkin)
    end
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
    
    self.Armor = 300 -- Очки брони
    self.HasArmor = true
    if math.random(1, 4) == 1 and self.CanBeMedic then
        self.IsMedicSNPC = true -- This SNPC is a medic
    end
    local turretchance = 100 -- Example value
    if turretchance ~= 0 then
    if true then
        self.TurretProp = ents.Create("prop_physics")
        self.TurretProp:SetModel("models/combine_turrets/floor_turret.mdl")
        self.TurretProp:SetPos(self:GetAttachment(2).Pos - Vector(-10,-16,-10) - self:GetForward()*29)
        self.TurretProp:SetAngles(self:GetAngles() + Angle(30,-50,0))
        self.TurretProp:SetModelScale(0) -- УМЕНЬШАЕМ РАЗМЕР до 50%
        self.TurretProp:SetParent(self,2)
        self.TurretProp:Spawn()
        self.TurretProp:ResetSequence("carry_pose")
        self.TurretProp:AddEFlags(EFL_DONTBLOCKLOS)
        --if GetConVar("vj_Rycchcombines_soldier_showturret"):GetInt() < 1 then
        --    self.TurretProp:SetNoDraw(true)
        --end
    end
end
    -- Instead of a timer.Simple(0, ...), set a NextWeaponCheckTime to run in Think.
    self.NextWeaponCheckTime = CurTime()

    self:SoldierInit()
end
function ENT:CustomOnTakeDamage_BeforeDamage(dmginfo, hitgroup)
    if self.HasArmor and self.Armor > 0 then
        local dmg = dmginfo:GetDamage()

        -- Поглощаем до 70% урона бронёй
        local absorbed = math.min(dmg * 0.7, self.Armor)
        self.Armor = self.Armor - absorbed
        dmginfo:SetDamage(dmg - absorbed)

        -- Металлический звук
        self:EmitSound("physics/metal/metal_solid_impact_bullet1.wav", 70, 100)

        -- Металлические искры
        local effectdata = EffectData()
        effectdata:SetOrigin(dmginfo:GetDamagePosition())
        effectdata:SetNormal(dmginfo:GetDamageForce():GetNormalized())
        util.Effect("MetalSpark", effectdata)

        -- Броня сломана?
        if self.Armor <= 0 then
            self.HasArmor = false
            self:EmitSound("physics/metal/metal_box_break2.wav", 75, 100)

            -- Визуальный эффект поломки
            local ed = EffectData()
            ed:SetOrigin(self:GetPos() + self:OBBCenter())
            util.Effect("cball_explode", ed)
        end
    end
end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SoldierThink() end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnThink()
     local wep = self:GetActiveWeapon()
    self:SoldierThink()

    local wep = self:GetActiveWeapon()
    local enemy = self:GetEnemy() 

    if IsValid(wep) then
        if self.WeaponSpread ~= self.Soldier_SniperSpread and wep:GetClass() == "weapon_vj_combine_sniper_rifle_z" then
            self.WeaponSpread = self.Soldier_SniperSpread
        elseif self.WeaponSpread ~= self.Soldier_WeaponSpread and wep:GetClass() ~= "weapon_vj_combine_sniper_rifle_z" then
            self.WeaponSpread = self.Soldier_WeaponSpread
        end
    end

    if IsValid(enemy) and self:Visible(enemy) and !IsValid(self.TurretProp)  and self.CanDropCover == true and not self.DeployingTurret then
        self:DeployCover()
        self.CanDropCover = false
    end

    -- Look for a medic
    if self.TakingCoverT < CurTime() and self:Health() < self:GetMaxHealth() then
        for k,v in pairs( ents.FindInSphere(self:GetPos(), 1000) ) do
            if v:GetClass() == "npc_vj_overwatch_medic" and self:GetPos():Distance(v:GetPos()) > 310 then
                self:SetLastPosition(v:GetPos() + v:GetForward()*math.random(-60,60) + v:GetRight()*math.random(-60,60))
                if self:GetWeaponState() == VJ_WEP_STATE_RELOADING then self:SetWeaponState() end
                self.TakingCoverT = CurTime() + 2
                canAttack = false
                self:VJ_TASK_GOTO_LASTPOS("TASK_RUN_PATH", function(x)
                    x:EngTask("TASK_FACE_ENEMY", 0)
                    x.CanShootWhenMoving = true
                    x.ConstantlyFaceEnemy = true
                end)
            end 
        end
    end

    -- Check our NextWeaponCheckTime (from our deferred 0 sec timer)
    if self.NextWeaponCheckTime and CurTime() >= self.NextWeaponCheckTime then
        local wep = self:GetActiveWeapon()
        if IsValid(wep) and wep:GetClass() == "weapon_vj_ar2" and self:GetModel() ~= "models/combine_super_soldier.mdl" then
            self.CanUseSecondaryOnWeaponAttack = false
        end
        self.NextWeaponCheckTime = nil
    end

    -- Process delayed RadioOff sound
    if self.NextRadioOffTime and CurTime() >= self.NextRadioOffTime then
        self:EmitSound(table.Random(self.SoundTbl_RadioOff), 70, math.random(85,115))
        self.NextRadioOffTime = nil
    end

    -- Process Cover deployment timers
    if self.NextManhackGrabTime and CurTime() >= self.NextManhackGrabTime then
        if IsValid(self) then
            self.manhackprop = ents.Create("prop_dynamic")
            self.manhackprop:SetModel("models/manhack.mdl")
            self.manhackprop:SetParent(self, 4)
            self.manhackprop:SetAngles(self:GetAngles())
            self.manhackprop:SetPos(self:GetAttachment(4).Pos)
            self.manhackprop:Spawn()
            self:SetBodygroup(1,0)
        end
        self.NextManhackGrabTime = nil
    end

    if self.NextManhackDeployTime and CurTime() >= self.NextManhackDeployTime then
        if IsValid(self) then
            if IsValid(self.manhackprop) then self.manhackprop:Remove() end
            self.DeployingManhack = false

            local manhack = ents.Create("cover_deployer")
            manhack.shieldDeployAngleYaw = self:GetAimVector():Angle().yaw
            manhack:SetPos(self:GetPos() + Vector(0,0,90))
            manhack:SetAngles(self:GetAngles())
            manhack:SetKeyValue("spawnflags", tostring(bit.bor(256,65536,262144)))
            manhack:Spawn()
            local shieldDeployerPhys = manhack.phys
            manhack:Activate()
            if manhack:GetPhysicsObject():IsValid() then 
                shieldDeployerPhys:SetVelocityInstantaneous(self:GetAimVector() * 20)
            end
        end
        self.NextManhackDeployTime = nil
    end

end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
local turretdistfromself = 65

function ENT:CanDeployTurret()
    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return end

    local dist = enemy:GetPos():Distance(self:GetPos())
    if self:Visible(enemy) and dist > turretdistfromself+35 and dist < self.TurretDeployDist then
        local tr = util.TraceHull({
            start = self:GetPos(),
            endpos = self:GetPos() + self:GetForward()*(turretdistfromself+35),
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
    ply:ChatPrint("ALT (walk key): Deploy Turret (if available)")
end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DeployTurret()
    if self.DeployingTurret then return end
    self.DeployingTurret = true

    local timeuntildeploy = 1
    self:VJ_ACT_PLAYACTIVITY("turret_drop", true, timeuntildeploy, true)

    if IsValid(self.TurretProp) then
        self.TurretProp:Remove()
    end

    self.TurretProp = ents.Create("prop_dynamic")
    self.TurretProp:SetModel("models/combine_turrets/floor_turret.mdl")
    self.TurretProp:SetPos(self:GetPos())
    self.TurretProp:SetAngles(self:GetAngles())
    self.TurretProp:SetParent(self, 5)
    self.TurretProp:Spawn()
    self.TurretProp:AddEFlags(EFL_DONTBLOCKLOS)
    --if GetConVar("vj_Rycchcombines_soldier_showturret"):GetInt() < 1 then
    --    self.TurretProp:SetNoDraw(true)
    --end

    -- Set the finish time for turret deployment (instead of using timer.Simple)
    self.TurretDeployFinishTime = CurTime() + timeuntildeploy
end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnThink_AIEnabled()
    if IsValid(self.TurretProp) then
        if self.VJ_IsBeingControlled then
            if self.VJ_TheController:KeyDown(IN_WALK) then
                self:DeployTurret()
            end
        else
            if IsValid(self:GetEnemy()) and self:CanDeployTurret() and not self:IsNearDropshipDropPoint() then
                self:DeployTurret()
            end
        end
    end

    -- Check if turret deployment delay is finished
    if self.TurretDeployFinishTime and CurTime() >= self.TurretDeployFinishTime then
         if IsValid(self) then
             if IsValid(self.TurretProp) then self.TurretProp:Remove() end
             local turret = ents.Create("npc_vj_c_combine_turret")
             turret:SetPos(self:GetPos() + self:GetForward() * turretdistfromself)
             turret:SetAngles(self:GetAngles())
             turret:Spawn()
             turret.VJ_NPC_Class = self.VJ_NPC_Class
             self.DeployingTurret = false
             self.TurretDeployFinishTime = nil
         end
    end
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
    if not IsValid(self.TurretProp) then return end

    -- Get the attachment info
    local att = self:GetAttachment(5)
    if not att then return end

    -- Create the physics prop
    local mdl = self.TurretProp:GetModel()
    local p = ents.Create("prop_physics")
    if not IsValid(p) then return end

    p:SetModel(mdl)
    p:SetPos(self.TurretProp:GetPos())
    p:SetAngles(self.TurretProp:GetAngles())        -- att.Ang is an Angle
    p:Spawn()

    -- Wake its physics
    local phys = p:GetPhysicsObject()
    if IsValid(phys) then
        phys:Wake()
    end

    p:SetCollisionGroup(COLLISION_GROUP_WEAPON)
end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetUpGibesOnDeath(dmginfo, hitgroup)
    -- Gib code here if needed.
end
