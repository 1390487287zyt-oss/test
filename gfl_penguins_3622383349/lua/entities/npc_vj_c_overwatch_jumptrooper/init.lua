AddCSLuaFile("shared.lua")
include("shared.lua")


ENT.Model = {"models/napalm_atc/slow.mdl"}
ENT.StartHealth = 1200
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
ENT.GrenadeAttackEntity = "npc_grenade_frag"--"obj_vj_extractor_z" -- The entity that the SNPC throws | Half Life 2 Grenade: "npc_grenade_frag"
ENT.ThrowGrenadeChance = math.random(0, 4) -- Chance that it will throw the grenade | Set to 1 to throw all the time

ENT.CanBeMedic = true

ENT.CanHaveTurret = false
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
ENT.vACT_StopAttacks = false

ENT.WeaponReload_FindCover = false -- Should it first find cover before reloading?
ENT.WeaponReloadAnimationFaceEnemy = false -- Should it face the enemy while playing the weapon reload animation?
ENT.ConstantlyFaceEnemy = false -- Should it face the enemy constantly?
ENT.ConstantlyFaceEnemy_IfVisible = false -- Should it only face the enemy if it's visible?
ENT.ConstantlyFaceEnemy_IfAttacking = true -- Should it face the enemy when attacking?

ENT.NextLeapTime = 0

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
------ Leap Attack Variables ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
ENT.HasLeapAttack = true -- Should the SNPC have a leap attack?
ENT.LeapAttackDamage = 15
ENT.LeapAttackDamageType = DMG_SLASH -- Type of Damage
	-- ====== Animation Variables ====== --
ENT.AnimTbl_LeapAttack = {ACT_SPECIAL_ATTACK1} -- Melee Attack Animations
ENT.LeapAttackAnimationDelay = 0 -- It will wait certain amount of time before playing the animation
ENT.LeapAttackAnimationFaceEnemy = 2 -- true = Face the enemy the entire time! | 2 = Face the enemy UNTIL it jumps! | false = Don't face the enemy AT ALL!
ENT.LeapAttackAnimationDecreaseLengthAmount = 0 -- This will decrease the time until starts chasing again. Use it to fix animation pauses until it chases the enemy.
	-- ====== Distance Variables ====== --
ENT.LeapDistance = 500 -- The distance of the leap, for example if it is set to 500, when the SNPC is 500 Unit away, it will jump
ENT.LeapToMeleeDistance = 200 -- How close does it have to be until it uses melee?
ENT.LeapAttackDamageDistance = 100 -- How far does the damage go?
ENT.LeapAttackAngleRadius = 60 -- What is the attack angle radius? | 100 = In front of the SNPC | 180 = All around the SNPC
	-- ====== Timer Variables ====== --
	-- To use event-based attacks, set this to false:
ENT.TimeUntilLeapAttackDamage = 0.2 -- How much time until it runs the leap damage code?
ENT.TimeUntilLeapAttackVelocity = 0.1 -- How much time until it runs the velocity code?
ENT.NextLeapAttackTime = 3 -- How much time until it can use a leap attack?
ENT.NextLeapAttackTime_DoRand = false -- False = Don't use random time | Number = Picks a random number between the regular timer and this timer
	-- To let the base automatically detect the attack duration, set this to false:
ENT.NextAnyAttackTime_Leap = false -- How much time until it can use any attack again? | Counted in Seconds
ENT.NextAnyAttackTime_Leap_DoRand = false -- False = Don't use random time | Number = Picks a random number between the regular timer and this timer
ENT.LeapAttackReps = 1 -- How many times does it run the leap attack code?
ENT.LeapAttackExtraTimers = nil -- Extra leap attack timers, EX: {1, 1.4} | it will run the damage code after the given amount of seconds
ENT.StopLeapAttackAfterFirstHit = true -- Should it stop the leap attack from running rest of timers when it hits an enemy?
	-- ====== Velocity Variables ====== --
ENT.LeapAttackVelocityForward = 2000 -- How much forward force should it apply?
ENT.LeapAttackVelocityUp = 200 -- How much upward force should it apply?
ENT.LeapAttackVelocityRight = 0 -- How much right force should it apply?
	-- ====== Control Variables ====== --
ENT.DisableLeapAttackAnimation = false -- if true, it will disable the animation code
ENT.DisableDefaultLeapAttackDamageCode = false -- Disables the default leap attack damage code
ENT.CanCrouchOnWeaponAttack = false -- Can it crouch while shooting?

ENT.Appearance = {
	Color = Color(255,255, 255),
	Bodygroups = {1, 1},
	Skin = 0,
}
ENT.IsCarrier = true
ENT.DisableBackBreak = true
---------------------------------------------------------------------------------------------------------------------------------------------

	-- Melee Attack ---------------------------------------------------------------------------------------------------------------------------------------------
ENT.HasMeleeAttack = true -- Should the SNPC have a melee attack?
ENT.AnimTbl_MeleeAttack = {"Melee_1", "Melee_2"}
ENT.TimeUntilMeleeAttackDamage = 0.6
ENT.NextAnyAttackTime_Melee = 1.2
ENT.StopMeleeAttackAfterFirstHit = true -- Should it stop the melee attack from running rest of timers when it hits an enemy?

ENT.HasPoseParameterLooking = false -- Does it look at its enemy using poseparameters?
ENT.DropWeaponOnDeath = true -- Should it drop its weapon on death?
ENT.HasItemDropsOnDeath = true -- Should it drop items on death?
ENT.ItemDropsOnDeathChance = 3 -- If set to 1, it will always drop it
ENT.ThingsToDrop = {}
ENT.GrenadeWeps = {}
ENT.NoChaseAfterCertainRange = true -- Should the SNPC not be able to chase when it's between number x and y?
ENT.NoChaseAfterCertainRange_FarDistance = "UseRangeDistance" -- How far until it can chase again? | "UseRangeDistance" = Use the number provided by the range attack instead
ENT.NoChaseAfterCertainRange_CloseDistance = 300 -- How near until it can chase again? | "UseRangeDistance" = Use the number provided by the range attack instead
ENT.RangeToMeleeDistance = 300 -- How close does it have to be until it uses melee?
ENT.NoChaseAfterCertainRange_Type = "Regular" -- "Regular" = Default behavior | "OnlyRange" = Only does it if it's able to range attack
ENT.HasLeapAttack = true -- Should the SNPC have a leap attack?
ENT.AnimTbl_LeapAttack = {ACT_JUMP} -- Melee Attack Animations
ENT.LeapDistance = 1000 -- The distance of the leap, for example if it is set to 500, when the SNPC is 500 Unit away, it will jump
ENT.LeapAttackVelocityForward = 200 -- How much forward force should it apply?
ENT.LeapAttackVelocityUp = 500 -- How much upward force should it apply?
ENT.LeapToMeleeDistance = 600 -- How close does it have to be until it uses melee?
ENT.NextLeapAttackTime = 2.5 -- How much time until it can use a leap attack?
ENT.HasRangeAttack = true -- Should the SNPC have a range attack?
ENT.AnimTbl_MeleeAttack = {ACT_MELEE_ATTACK1}

ENT.JetProp1 = nil
ENT.JetProp2 = nil
ENT.JetProp3 = nil
ENT.AllowMovementJumping = true 
ENT.MaxJumpLegalDistance = VJ_Set(2500, 2500)
	-- ====== Sound File Paths ====== --
ENT.wep = "weapon_vj_ar2_m"
ENT.WeaponSpread = 2
ENT.MAX_LEAP_DROP = 500

ENT.DefaultSoundTbl_MedicAfterHeal = {"items/smallmedkit1.wav"}
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnPlayCreateSound(sdData, sdFile)

	if !( (VJ_HasValue(self.SoundTbl_Pain, sdFile) && !VJ_HasValue(self.SoundTbl_Hurt, sdFile)) or VJ_HasValue(DefaultSoundTbl_MedicAfterHeal, sdFile) or VJ_HasValue(self.DefaultSoundTbl_MeleeAttack, sdFile) or VJ_HasValue(self.SoundTbl_NovaProspektIdle, sdFile)  ) then

        self:EmitSound(table.Random(self.SoundTbl_RadioOn),90,math.random(85, 115))
        timer.Simple(SoundDuration(sdFile), function() if IsValid(self) && sdData:IsPlaying() then self:EmitSound(table.Random(self.SoundTbl_RadioOff),70,math.random(85, 115)) end end)
    
    end

end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--function ENT:SoldierInit() end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnInitialize()

    -- Define the list of possible weapons
    local weaponChoices = {
        "weapon_vj_ar2_m",
        "weapon_vj_skirmish_shotty",
        "weapon_vj_ar_carbine"
    }

    -- Pick one randomly
    self.wep = weaponChoices[math.random(#weaponChoices)]

    -- Give the selected weapon to the NPC
    self:Give(self.wep)

    -- if !self.IsBeingDroppedByDropship then
    --     timer.Simple(0, function() if IsValid(self) then self:Give( table.Random( ZippyCombines_NPC_Weapons[self:GetClass()] ) ) end end)
    -- end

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

    if math.random(1, 4) == 1 && self.CanBeMedic then
        self.IsMedicSNPC = true -- Is this SNPC a medic? Does it heal other friendly friendly SNPCs, and players(If friendly)
    end

    timer.Simple(0, function()
        local wep = self:GetActiveWeapon()
        if IsValid(wep) && wep:GetClass() == "weapon_vj_ar2" && self:GetModel() != "models/combine_super_soldier.mdl" then
            self.CanUseSecondaryOnWeaponAttack = false
        end
    end)

    self.PackProp1 = ents.Create("prop_dynamic")
    self.PackProp1:SetModel("models/Items/AR2_Grenade.mdl")
    self.PackProp1:SetPos(self:GetPos() + self:OBBCenter() - (self:GetForward()*8+self:GetRight()*5+self:GetUp()*-15))
    self.PackProp1:SetAngles(self:GetAngles() + Angle(-90,0,0))
    self.PackProp1:SetParent(self,2)
    self.PackProp1:SetModelScale( self:GetModelScale() * 3, 0 )
    self.PackProp1:SetMaterial("models/props_combine/metal_combinebridge001")
    self.PackProp1:Spawn()
    self.PackProp1:AddEFlags(EFL_DONTBLOCKLOS)

    self.PackProp2 = ents.Create("prop_dynamic")
    self.PackProp2:SetModel("models/Items/AR2_Grenade.mdl")
    self.PackProp2:SetPos(self:GetPos() + self:OBBCenter() - (self:GetForward()*8+self:GetRight()*-5+self:GetUp()*-15))
    self.PackProp2:SetAngles(self:GetAngles() + Angle(-90,0,0))
    self.PackProp2:SetParent(self,2)
    self.PackProp2:SetModelScale( self:GetModelScale() * 3, 0 )
    self.PackProp2:SetMaterial("models/props_combine/metal_combinebridge001")
    self.PackProp2:Spawn()
    self.PackProp2:AddEFlags(EFL_DONTBLOCKLOS)

    self.PackProp3 = ents.Create("prop_dynamic")
    self.PackProp3:SetModel("models/props_combine/headcrabcannister01a.mdl")
    self.PackProp3:SetPos(self:GetPos() + self:OBBCenter() - (self:GetForward()*8+self:GetUp()*-15))
    self.PackProp3:SetAngles(self:GetAngles() + Angle(-90,0,0))
    self.PackProp3:SetParent(self,2)
    self.PackProp3:SetModelScale( self:GetModelScale() * .23, 0 )
    self.PackProp3:Spawn()
    self.PackProp3:AddEFlags(EFL_DONTBLOCKLOS)

    self.JetProp1 = self.PackProp1
    self.JetProp2 = self.PackProp2
    self.JetProp3 = self.PackProp3

    --self:SoldierInit()
end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--function ENT:SoldierThink() end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
ENT.wasFlying = false
ENT.resetFlyAnimTime = 0
function ENT:CustomOnThink()
    --self:SoldierThink()
    local wep = self:GetActiveWeapon()
    local curTime = CurTime()
    if IsValid(wep) then
      if self.WeaponSpread != self.Soldier_WeaponSpread && wep:GetClass() != "weapon_vj_combine_sniper_rifle_z" then
          self.WeaponSpread = self.Soldier_WeaponSpread
          --print("normal spread")
      end
    end

    if self.NextLeapTime <= curTime then
        timer.Simple( 1, function()
            if IsValid(self) then 
                --self:VJ_ACT_PLAYACTIVITY("jump_holding_jump"--[["jump_holding_glide"]], false, 2, false)
                local moveCheck = VJ_PICK(self:VJ_CheckAllFourSides(700, true, "1111"))
                if moveCheck then
                    if self:IsGroundCloseEnough(moveCheck) then
                        self:CustomLeapAttackVelocityCode(moveCheck) 
                        self.resetFlyAnimTime = CurTime() + 0.5
                    end
                end
            end
        end) 
        self.NextLeapTime = curTime + math.random( 2, 10 )
    end

    if self.resetFlyAnimTime < CurTime() then
        if self:IsOnGround() == false and self.wasFlying == false then
            self.resetFlyAnimTime = CurTime() + 1
            self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,0.5,true) --self:SetSequence("jump_holding_jump")
            self.wasFlying = true
        elseif self:IsOnGround() and self.wasFlying == true then
            self.resetFlyAnimTime = CurTime() + 2
            self:VJ_ACT_PLAYACTIVITY("jump_holding_land",true,0.5,true) --self:SetSequence("jump_holding_land")
            self:StopSound( "weapons/flaregun/burn.wav" )
            self.wasFlying = false
        end
    end

    if !self:GetEnemy() then self:StopSound( "weapons/flaregun/burn.wav" ) end
end

function ENT:IsGroundCloseEnough(pos)
    -- trace 300 units above ↓ to 300 units below target
    local traceStart = pos
    local traceEnd   = pos - Vector(0, 0, 300)

    local tr = util.TraceLine({
      start   = traceStart,
      endpos  = traceEnd,
      filter  = {self},      -- ignore yourself
      mask    = MASK_SOLID,   -- hit all world brushes, props, displacements, etc.
    })

    if not tr.Hit then return false end
    local drop = traceStart.z - tr.HitPos.z
    return drop <= self.MAX_LEAP_DROP
end

function ENT:CustomOnRemove()
    self:StopSound( "weapons/flaregun/burn.wav" )
end

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomLeapAttackVelocityCode(pos)
	local ene = self:GetEnemy()
    local moveCheck = pos --VJ_PICK(self:VJ_CheckAllFourSides(700, true, "1111"))
	if !IsValid(ene) then return end
	self:SetGroundEntity(NULL)
    self:EmitSound("weapons/flaregun/burn.wav",90,math.random(85, 115))
	--if self.LeapAttackAnimationFaceEnemy == true then self:FaceCertainEntity(ene, true) end
	self.LeapAttackHasJumped = true
    self:AddJetTrail()
    if moveCheck then
	    self:SetLocalVelocity(((moveCheck) - (self:GetPos() + self:OBBCenter())):GetNormal()*math.random(200, 500) + self:GetForward()*self.LeapAttackVelocityForward + self:GetUp()*self.LeapAttackVelocityUp + self:GetRight()*self.LeapAttackVelocityRight)
    end
end

function ENT:AddJetTrail()
    local sprite1 = ents.Create( "env_sprite" )
	sprite1:SetKeyValue( "rendercolor","206 187 168" )
	sprite1:SetKeyValue( "GlowProxySize","2.0" )
	sprite1:SetKeyValue( "HDRColorScale","1.0" )
	sprite1:SetKeyValue( "renderfx","14" )
	sprite1:SetKeyValue( "rendermode","3" )
	sprite1:SetKeyValue( "renderamt","240" )
	sprite1:SetKeyValue( "disablereceiveshadows","0" )
	sprite1:SetKeyValue( "mindxlevel","0" )
	sprite1:SetKeyValue( "maxdxlevel","0" )
	sprite1:SetKeyValue( "framerate","10.0" )
	sprite1:SetKeyValue( "model","sprites/blueflare1.spr" )
	sprite1:SetKeyValue( "spawnflags","0" )
	sprite1:SetKeyValue( "scale","0.80" )
	sprite1:SetPos( self:GetPos() + self:OBBCenter() - (self:GetForward()*9+self:GetRight()*5+self:GetUp()*9) )
    sprite1:SetParent(self,2)
	sprite1:Spawn()

	local sprite2 = ents.Create( "env_sprite" )
	sprite2:SetKeyValue( "rendercolor","206 187 168" )
	sprite2:SetKeyValue( "GlowProxySize","2.0" )
	sprite2:SetKeyValue( "HDRColorScale","1.0" )
	sprite2:SetKeyValue( "renderfx","14" )
	sprite2:SetKeyValue( "rendermode","3" )
	sprite2:SetKeyValue( "renderamt","240" )
	sprite2:SetKeyValue( "disablereceiveshadows","0" )
	sprite2:SetKeyValue( "mindxlevel","0" )
	sprite2:SetKeyValue( "maxdxlevel","0" )
	sprite2:SetKeyValue( "framerate","10.0" )
	sprite2:SetKeyValue( "model","sprites/blueflare1.spr" )
	sprite2:SetKeyValue( "spawnflags","0" )
	sprite2:SetKeyValue( "scale","0.80" )
	sprite2:SetPos( self:GetPos() + self:OBBCenter() - (self:GetForward()*11+self:GetRight()*-5+self:GetUp()*9))
    sprite2:SetParent(self,2)
	sprite2:Spawn()

    util.SpriteTrail(sprite1, 0, Color(206, 187, 168, 150), false, 20, 50, 0.5, 5 / ((2 + 10) * 0.5), "trails/smoke.vmt")
    util.SpriteTrail(sprite2, 0, Color(206, 187, 168, 150), false, 20, 50, 0.5, 5 / ((2 + 10) * 0.5), "trails/smoke.vmt")

    timer.Simple( 1, function() 
        if IsValid(self) then
            sprite1:Remove() 
            sprite2:Remove()  
        end
    end) 
end
---------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--function ENT:Controller_IntMsg(ply, controlEnt)
--
--	ply:ChatPrint("ALT (walk key): Deploy (if available)")
--
--end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:IsNearDropshipDropPoint()

    for _,dropship in pairs(ents.FindByClass("npc_vj_dropship_z")) do
        if dropship.DropshipDropPoint && dropship.DropshipDropPoint:Distance(self:GetPos()) < 450 then
            return true
        end
    end

end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--function ENT:CustomOnThink_AIEnabled()
--
--
--end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--function ENT:CustomOnPriorToKilled(dmginfo, hitgroup)
--
--end
--
--function ENT:CustomOnDeath_BeforeCorpseSpawned(dmginfo, hitgroup) 
--
--end



function ENT:CustomOnDeath_AfterCorpseSpawned(dmginfo, hitgroup, corpseEnt) 
    self:StopSound( "weapons/flaregun/burn.wav" )
    self.JetProp1:SetMoveParent( self.Corpse )
    self.JetProp2:SetMoveParent( self.Corpse )
    self.JetProp3:SetMoveParent( self.Corpse )
end

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetUpGibesOnDeath(dmginfo,hitgroup)
    self:StopSound( "weapons/flaregun/burn.wav" )
     
end
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------