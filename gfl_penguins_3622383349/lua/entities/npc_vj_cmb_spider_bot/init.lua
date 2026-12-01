AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2024 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/combine_terminator/spidertank.mdl" -- Leave empty if using more than one model
ENT.StartHealth = 3000
ENT.MoveType = MOVETYPE_STEP
ENT.HullType = HULL_LARGE
ENT.HasDeathRagdoll = false
ENT.DeathCorpseModel = {"models/combine_terminator/spidertank.mdl"}
ENT.VJ_NPC_Class = {"CLASS_RUSSIAN_ULTRANATIONALIST";"CLASS_CIS"; "CLASS_COMBINE"; "CLASS_GIRLS_FRONTLINE_Paradeus"}
ENT.VJ_IsHugeMonster = false
ENT.FootStepTimeRun = 0.305 -- Next foot step sound when it is running
ENT.FootStepTimeWalk = 0.305 -- Next foot step sound when it is walking
ENT.SightAngle = 90 -- The sight angle | Example: 180 would make the it see all around it | Measured in degrees and then converted to radians
ENT.TurningSpeed = 10 -- How fast it can turn
ENT.PoseParameterLooking_TurningSpeed = 10
ENT.HasPoseParameterLooking = true
ENT.CanTurnWhileStationary = true
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.ConstantlyFaceEnemy = true
ENT.ConstantlyFaceEnemy_IfAttacking = true -- Should it face the enemy when attacking?
ENT.ConstantlyFaceEnemy_Postures = "Standing" -- "Both" = Moving or standing | "Moving" = Only when moving | "Standing" = Only when standing
ENT.ConstantlyFaceEnemyDistance = ENT.SightDistance -- How close does it have to be until it starts to face the enemy?
ENT.NoChaseAfterCertainRange = false
ENT.Bleeds = true

ENT.HasMeleeAttack = true -- Should the SNPC have a melee attack?
ENT.AnimTbl_MeleeAttack = {ACT_MELEE_ATTACK1} -- Melee Attack Animations
ENT.MeleeAttackDistance = 200 -- How close does it have to be until it attacks?
ENT.MeleeAttackDamageDistance = 175 -- How far the damage goes
ENT.MeleeDistanceB = 45 -- Sometimes 45 is a good number but Sometimes needs a change
ENT.MeleeAttackDamage = math.random(150,200)
ENT.MeleeAttackDamageType = DMG_RADIATION -- Type of Damage
ENT.HasMeleeAttackSounds = true -- If set to false, it wont play the melee attack sound
ENT.TimeUntilMeleeAttackDamage = 0.825
ENT.PushProps = true -- True = Pushes props (The ones in the code only!)
ENT.AttackProps = true -- True = Destroys props (The ones in the code only!)
ENT.CustomBlood_Particle = {"blood_advisor_pierce_spray_b"}
ENT.AnimationPlaybackRate = 1 -- Controls the playback rate of all the animations
ENT.AnimTbl_CallForHelp = {”vjseq_idleangrytoshoot”} -- Call For Help Animations
ENT.CallForHelpDistance = 5500

ENT.HasMeleeAttackKnockBack = true -- If true, it will cause a knockback to its enemy
ENT.MeleeAttackKnockBack_Forward1 = 400 -- How far it will push you forward | First in math.random
ENT.MeleeAttackKnockBack_Forward2 = 500 -- How far it will push you forward | Second in math.random
ENT.MeleeAttackKnockBack_Up1 = 300 -- How far it will push you up | First in math.random
ENT.MeleeAttackKnockBack_Up2 = 300 -- How far it will push you up | Second in math.random

ENT.HasRangeAttack = true -- Should the SNPC have a range attack?
ENT.AnimTbl_RangeAttack = "vjges_gesture_shoot_fast" -- Range Attack Animations
ENT.DisableDefaultRangeAttackCode = true 
ENT.RangeDistance = 6500 -- This is how far away it can shoot
ENT.RangeUseAttachmentForPos = false -- Should the projectile spawn on a attachment?
ENT.RangeUseAttachmentForPosID = "muzzle" -- The attachment used on the range attack if RangeUseAttachmentForPos is set to true
ENT.RangeToMeleeDistance = 325 -- How close does it have to be until it uses melee?
ENT.RangeAttackAnimationStopMovement = false 
ENT.TimeUntilRangeAttackProjectileRelease = 0.15
ENT.RangeAttackAnimationFaceEnemy = true
ENT.DisableRangeAttackAnimation = false
ENT.NextRangeAttackTime = 0.150
ENT.RangeAttackAnimationDelay = 0
ENT.RangeAttackReps = 1
ENT.RangeAttackExtraTimers = false

ENT.HasWorldShakeOnMove = true
ENT.WorldShakeOnMoveAmplitude = 3 -- How much the screen will shake | From 1 to 16, 1 = really low 16 = really high
ENT.WorldShakeOnMoveRadius = 450 -- How far the screen shake goes, in world units
ENT.WorldShakeOnMoveDuration = 0.3 -- How long the screen shake will last, in seconds
ENT.WorldShakeOnMoveFrequency = 100 -- Just leave it to 100
ENT.HasWorldShakeOnMove = true -- Should the world shake when it's moving?
ENT.NextWorldShakeOnRun = 0.10 -- How much time until the world shakes while it's running
ENT.NextWorldShakeOnWalk = 0.20
ENT.HasExtraMeleeAttackSounds = false -- Set to true to use the extra melee attack sounds
ENT.UsesCustomRangeAttackCode = true

	-- ====== Flinching Code ====== --
ENT.CanFlinch = 1 -- 0 = No Flinch | 1 = Flinches at any damage | 2 = Flinches only from certain damages
ENT.FlinchingChance = 1 -- chance of it flinching from 1 to x | 1 will make it always flinch
ENT.AnimTbl_Flinch = {"flinch"}
ENT.FlinchAnimationDecreaseLengthAmount = math.random(0,0.025)
ENT.NextFlinchTime = 3

ENT.Immune_AcidPoisonRadiation = true -- Immune to Acid, Poison and Radiation
ENT.Immune_Bullet = false -- Immune to bullet type damages
ENT.Immune_Blast = false -- Immune to explosive-type damages
ENT.Immune_Dissolve = true -- Immune to dissolving | Example: Combine Ball
ENT.Immune_Electricity = false -- Immune to electrical-type damages | Example: shock or laser
ENT.Immune_Fire = true -- Immune to fire-type damages
ENT.Immune_Melee = true -- Immune to melee-type damage | Example: Crowbar, slash damages
ENT.Immune_Physics = true -- Immune to physics impacts, won't take damage from props
ENT.Immune_Sonic = true -- Immune to sonic-type damages
ENT.ImmuneDamagesTable = {} -- Makes the SNPC immune to specific type of damages | Takes DMG_ enumerations

	-- ====== Sound File Paths ====== --
-- Leave blank if you don't want any sounds to play
ENT.SoundTbl_FootStep = {"npc/ministrider/ministrider_footstep1.wav","npc/ministrider/ministrider_footstep2.wav","npc/ministrider/ministrider_footstep3.wav","npc/ministrider/ministrider_footstep4.wav","npc/ministrider/ministrider_footstep5.wav"}
ENT.SoundTbl_RangeAttack = {"superheavy/attack.wav"}
ENT.SoundTbl_Pain = {"npc/combine_gunship/gunship_pain.wav","snpc/synth/super_synth/pain1.wav","snpc/synth/super_synth/pain2.wav","snpc/synth/super_synth/pain1.wav","snpc/synth/super_synth/pain2.wav","npc/strider/striderx_pain2.wav","npc/strider/striderx_pain5.wav","npc/strider/striderx_pain7.wav","npc/strider/striderx_pain8.wav","superheavy/hurt1.wav","superheavy/hurt2.wav","superheavy/hurt3.wav"}
ENT.SoundTbl_Death = {"npc/combine_gunship/gunship_explode2.wav","npc/ministrider/hunter_die2.wav","npc/ministrider/hunter_die3.wav","superheavy/die.wav","snpc/synth/super_synth/cs_pissed01.wav","snpc/synth/super_synth/cs_die.wav","npc/waste_scanner/grenade_fire.wav"}
//ENT.SoundTbl_BeforeRangeAttack = {"npc/attack_helicopter/aheli_charge_up.wav"}
ENT.SoundTbl_Breath = {"npc/scanner/cbot_fly_loop.wav","npc/scanner/scanner_combat_loop1.wav","npc/combine_gunship/gunship_engine_loop3.wav"}
ENT.SoundTbl_Idle = {"npc/combine_gunship/ping_patrol.wav","npc/combine_gunship/ping_search.wav","npc/combine_gunship/gunship_ping_search.wav","npc/combine_gunship/gunship_moan.wav","npc/scanner/scanner_scan1.wav","npc/scanner/scanner_scan2.wav","npc/scanner/scanner_scan4.wav","npc/scanner/scanner_scan5.wav","npc/scanner/scanner_blip1.wav","npc/scanner/cbot_servochatter.wav","npc/scanner/scanner_talk1.wav","npc/scanner/scanner_talk2.wav"}
ENT.SoundTbl_Alert = {"npc/scanner/scanner_alert1.wav","npc/scanner/cbot_servoscared.wav","npc/combine_gunship/see_enemy.wav","npc/strider/striderx_alert2.wav","npc/strider/striderx_alert4.wav","npc/strider/striderx_alert5.wav","npc/strider/striderx_alert6.wav","npc/strider/creak1.wav","npc/strider/creak2.wav","npc/strider/creak3.wav","npc/strider/creak4.wav","snpc/synth/super_synth/cs_idle01.wav","snpc/synth/super_synth/cs_idle02.wav","snpc/synth/super_synth/cs_idle03.wav","snpc/synth/super_synth/cs_distant01.wav","snpc/synth/super_synth/cs_distant02.wav","npc/scanner/combat_scan5.wav"}
ENT.SoundTbl_CombatIdle = {"npc/strider/striderx_alert2.wav","npc/strider/striderx_alert4.wav","npc/strider/striderx_alert5.wav","npc/strider/striderx_alert6.wav","npc/strider/creak1.wav","npc/strider/creak2.wav","npc/strider/creak3.wav","npc/strider/creak4.wav","snpc/synth/super_synth/cs_idle01.wav","snpc/synth/super_synth/cs_idle02.wav","snpc/synth/super_synth/cs_idle03.wav","snpc/synth/super_synth/cs_distant01.wav","snpc/synth/super_synth/cs_distant02.wav"}
ENT.SoundTbl_MeleeAttack = {"npc/antlion_guard/shove1.wav"}
//ENT.SoundTbl_RangeAttack = {"weapons/irifle/irifle_fire2.wav"}
ENT.SoundTbl_CallForHelp = {"npc/scanner/scanner_siren2.wav","npc/ministrider/hunter_foundenemy1.wav","npc/ministrider/hunter_foundenemy2.wav","npc/ministrider/hunter_foundenemy3.wav","npc/scanner/scanner_siren2.wav"}
ENT.SoundTbl_Investigate = {"npc/ministrider/hunter_scan1.wav","npc/ministrider/hunter_scan2.wav","npc/ministrider/hunter_scan3.wav","npc/ministrider/hunter_scan4.wav",}
ENT.SoundTbl_LostEnemy = {"npc/ministrider/hunter_scan1.wav","npc/ministrider/hunter_scan2.wav","npc/ministrider/hunter_scan3.wav","npc/ministrider/hunter_scan4.wav",}
ENT.SoundTbl_OnKilledEnemy = {"npc/ministrider/hunter_laugh1.wav","npc/ministrider/hunter_laugh2.wav","npc/ministrider/hunter_laugh3.wav","npc/ministrider/hunter_laugh4.wav","npc/ministrider/hunter_laugh5.wav",}
ENT.SoundTbl_AllyDeath = {"npc/ministrider/hunter_defendstrider1.wav","npc/ministrider/hunter_defendstrider2.wav","npc/ministrider/hunter_defendstrider3.wav",}
ENT.SoundTbl_MeleeAttackExtra = {"npc/zombie/claw_strike1.wav","npc/zombie/claw_strike2.wav","npc/zombie/claw_strike3.wav"}
ENT.SoundTbl_MeleeAttackMiss = {"npc/zombie/claw_miss1.wav","npc/zombie/claw_miss2.wav"}
ENT.SoundTbl_MeleeAttack= {"npc/zombie/claw_strike1.wav","npc/zombie/claw_strike2.wav","npc/zombie/claw_strike3.wav"}
ENT.SoundTbl_BeforeMeleeAttack = {"npc/ministrider/hunter_prestrike1.wav"}
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnInitialize()
if GetConVarNumber("vj_cmb_ss_has_death_animations") == 1 then 
self.HasDeathAnimation = true
end
end

function ENT:CustomOnMeleeAttack_AfterChecks(hitEnt, isProp) 
    if IsValid(hitEnt) && !isProp then self:EmitSound("npc/ministrider/ministrider_skewer1.wav",80,math.random(85, 115)) end
end 

function ENT:CustomOnResetEnemy()
self:VJ_ACT_PLAYACTIVITY("vjseq_shoottoidleangry", false, false, false, 0, {vTbl_SequenceInterruptible=false})
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomRangeAttackCode()
    if not IsValid(self) then
        return
    end
    local enemy = self:GetEnemy()
    if not IsValid(enemy) then
        return
    end

    local attachmentIDs = {
        self:LookupAttachment("Barrel_R"),
        self:LookupAttachment("Barrel_L")
    }

    for _, attachmentID in ipairs(attachmentIDs) do
        if attachmentID == 0 then
            print("Attachment not found")
            return
        end

        local function FireFromAttachment(attachmentID)
            local attachment = self:GetAttachment(attachmentID)
            if not attachment then
                print("Failed to get attachment position")
                return
            end
            -- local attachmentPos = (self:GetPos() + self:GetUp()*70 + self:GetForward()*60) + self:GetRight()*(attachmentID == 1 and 60 or -60)
            local attachmentPos = attachment.Pos
            local forwardOffset = attachment.Ang:Forward() * 32
            local newParticlePos = attachmentPos + forwardOffset

            local muzzleLight = ents.Create("light_dynamic")
            if IsValid(muzzleLight) then
                muzzleLight:SetKeyValue("brightness", 3)
                muzzleLight:SetKeyValue("distance", 300)
                muzzleLight:SetLocalAngles(self:GetAngles())
                muzzleLight:SetPos(newParticlePos)
                muzzleLight:Fire("Color", "255 219 120")
                muzzleLight:Spawn()
                muzzleLight:Activate()
                muzzleLight:Fire("TurnOn", "", 0)
                muzzleLight:Fire("Kill", "", 0.1)
                self:DeleteOnRemove(muzzleLight)
            end

            local enemyPos = enemy:GetPos() + enemy:OBBCenter()
            local SynthRifleBul = {
                Num = math.random(12, 12),
                Src = attachmentPos,
                Dir = (enemyPos - attachmentPos):GetNormalized(),
                Spread = Vector(math.Rand(-0.3, 0.3), math.Rand(-0.3, 0.3), 0),
                Tracer = 1,
                TracerName = "Tracer",
                Force = math.random(1, 3),
                Damage = math.random(75, 100),
                AmmoType = "Ar2",
                Callback = function(attacker, tr, dmginfo)
                    dmginfo:SetDamageType(DMG_BULLET)
                end
            }
            ParticleEffect("hunter_muzzle_flash", newParticlePos, attachment.Ang, self)
            VJ_EmitSound(self, {"vj_weapons/hl2_ar2/ar2_single1.wav", "vj_weapons/hl2_ar2/ar2_single2.wav", "vj_weapons/hl2_ar2/ar2_single3.wav"}, 100, self:VJ_DecideSoundPitch(100, 100))
            self:FireBullets(SynthRifleBul)
        end

        FireFromAttachment(attachmentID)
    end
end

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnThink_AIEnabled()
self:BreakDownDoor()
self:VeryLowHealthEffects()
self:SNPCAvoidPlyCrosshair()
self:FollowSNPCs()
end

function ENT:FollowSNPCs()
    if self.IsGuard or self.Flinching or self.Alerted then return end
    if self.SNPCFollowCooldown and self.SNPCFollowCooldown > CurTime() then return end
    if not self.CurrentFollowTarget or not IsValid(self.CurrentFollowTarget) then
        self.CurrentFollowTarget = nil
    end
    local snpcClasses = {
        "npc_vj_synth_light_scarab",
        "npc_vj_synth_medium_scarab",
        "npc_vj_synth_heavy_scarab",
        "npc_strider"
    }
    if self.CurrentFollowTarget and IsValid(self.CurrentFollowTarget) then
        local distToTarget = self:GetPos():Distance(self.CurrentFollowTarget:GetPos())
        if distToTarget <= 1500 then
            self:SetTarget(self.CurrentFollowTarget)
            local movetype = (distToTarget < 1000 and "TASK_WALK_PATH") or "TASK_RUN_PATH"
            self:VJ_TASK_GOTO_TARGET(movetype, function() end)
            self.SNPCFollowCooldown = CurTime() + math.random(3, 7)
            return
        else
            self.CurrentFollowTarget = nil
        end
    end
    for _, class in ipairs(snpcClasses) do
        local entities = ents.FindByClass(class)
        for _, entity in ipairs(entities) do
            local distToEntity = self:GetPos():Distance(entity:GetPos())
            if not IsValid(self:GetEnemy()) and distToEntity > math.random(225, 425) then
                self.CurrentFollowTarget = entity
                self:SetTarget(entity)
                local movetype = (distToEntity < 1000 and "TASK_WALK_PATH") or "TASK_RUN_PATH"
                self:VJ_TASK_GOTO_TARGET(movetype, function() end)
                self.SNPCFollowCooldown = CurTime() + math.random(3, 7)
                return
            end
        end
    end
end


ENT.IsAvoidingCrosshair = false 
ENT.CanAvoidCrosshair = true 
function ENT:SNPCAvoidPlyCrosshair()
    if self.IsAvoidingCrosshair or
       self.MovementType == VJ_MOVETYPE_STATIONARY or 
       self.Medic_Status or 
       self.Flinching or 
       self:GetState() == VJ_STATE_ONLY_ANIMATION or 
       GetConVarNumber("ai_ignoreplayers") == 1 or 
       self.IsGuard or
       not self.CanAvoidCrosshair or 
       self:IsBusy() or
       (self.NextAvoidCheck and self.NextAvoidCheck > CurTime()) then
        return
    end

    for _, ply in ipairs(player.GetAll()) do
        if ply:Alive() then
            local trace = ply:GetEyeTrace()
            if trace.Entity == self then
                local moveCheck = VJ_PICK(self:VJ_CheckAllFourSides(math.random(-655, 725), true, "0111"))

                    self:SetLastPosition(moveCheck) 


                self:VJ_TASK_GOTO_LASTPOS("TASK_RUN_PATH", function(x)
                    x:EngTask("TASK_FACE_ENEMY", 0) 
                    x.HasRangeAttack = true 
                    x.ConstantlyFaceEnemy = true 
                    x.HasMeleeAttack = true 
                    x.IsAvoidingCrosshair = true 
                    x.NoChaseAfterCertainRange = true
                end)

                self.NextAvoidCheck = CurTime() + math.random(3.5, 8.5) 
                print("IM MOVING") 
            else
                print("Can't because something")
                break
            end
        end
    end
    self.IsAvoidingCrosshair = false
end


ENT.VeryLowHealth = false
ENT.LastEffectTime = 0
ENT.EffectCooldown = math.random(1,2) 
function ENT:VeryLowHealthEffects()
    if not IsValid(self) then return end
    if self:Health() <= 0 then return false end
    local health = self:Health()
    local maxHealth = self:GetMaxHealth()
    if health <= maxHealth * 0.3 then
        self.VeryLowHealth = true
        local currentTime = CurTime()

        if currentTime - self.LastEffectTime >= self.EffectCooldown then
            if math.random(0, 15) == 1 then
                local offsetVector = Vector(0, 0, 50) -- Adjust this value to move the particles up higher
                
                local effectOrigin = self:GetPos() + offsetVector
                
                local ExpluseSound = VJ_PICK({
                    "phx/epicmetal_hard3.wav",
                    "phx/epicmetal_hard6.wav",
                    "phx/epicmetal_hard4.wav"
                })
                VJ_EmitSound(self, ExpluseSound, 85, 100)
                
                local effectData = EffectData()
                effectData:SetOrigin(effectOrigin)
                ParticleEffect("blood_advisor_pierce_spray", effectOrigin, Angle(0, 0, 0), self)
                ParticleEffect("env_spark", effectOrigin, Angle(0, 0, 0), self)
                ParticleEffect("blood_advisor_pierce_spray", effectOrigin, Angle(0, 0, 0), self)
                local attachmentID_R = self:LookupAttachment("Barrel_R")
                local attachmentID_L = self:LookupAttachment("Barrel_L")
                
                if attachmentID_R ~= 0 then
                    ParticleEffectAttach("blood_advisor_pierce_spray", PATTACH_POINT_FOLLOW, self, attachmentID_R)
                else
                    print("Attachment 'Barrel_R' not found")
                end
                
                if attachmentID_L ~= 0 then
                    ParticleEffectAttach("blood_advisor_pierce_spray", PATTACH_POINT_FOLLOW, self, attachmentID_L)
                else
                    print("Attachment 'Barrel_L' not found")
                end

                self.LastEffectTime = currentTime 
            end
        end
    else
        self.VeryLowHealth = false
    end
end


ENT.NextZomBreakDoorT = 0 
function ENT:BreakDownDoor()
    if not IsValid(self) or self.Flinching then
        return
    end

    if VJ_AnimationExists(self, ACT_MELEE_ATTACK1) and CurTime() > self.NextZomBreakDoorT then
        if not IsValid(self.BreakDoor) then
            for _, v in pairs(ents.FindInSphere(self:GetPos(), 70)) do
                if v:GetClass() == "func_door_rotating" and v:Visible(self) then
                    self.BreakDoor = v
                    break
                elseif v:GetClass() == "prop_door_rotating" and v:Visible(self) then 
                    local anim = string.lower(v:GetSequenceName(v:GetSequence()))
                    if string.find(anim, "idle") or string.find(anim, "open") then
                        self.BreakDoor = v
                        break
                    end
                end
            end
        else
            if self.PlayingAttackAnimation or not self.BreakDoor:Visible(self) then
                self.BreakDoor = NULL
                return
            end

            if self:GetActivity() ~= ACT_MELEE_ATTACK1 then
                local ang = self:GetAngles()
                self:SetAngles(Angle(ang.x, (self.BreakDoor:GetPos() - self:GetPos()):Angle().y, ang.z))
                self:VJ_ACT_PLAYACTIVITY("ACT_MELEE_ATTACK1", true, false, false)
                VJ_EmitSound(self, self.SoundTbl_CombatIdle, 70, 100)
            end

            local door = self.BreakDoor
            local DoorBustSound = VJ_PICK({"wrhf/doorbust1", "wrhf/doorbust2"})
            self.NextZomBreakDoorT = CurTime() + math.random(5, 15)

            if IsValid(self.BreakDoor) and door:GetClass() == "prop_door_rotating" then
                VJ_CreateSound(self, self.SoundTbl_BeforeMeleeAttack, self.BeforeMeleeAttackSoundLevel, self:VJ_DecideSoundPitch(self.BeforeMeleeAttackSoundPitch.a, self.BeforeMeleeAttackSoundPitch.b))
                VJ_EmitSound(self, DoorBustSound .. ".wav", 75, 100)
                VJ_EmitSound(self, self.SoundTbl_CombatIdle, 70, 100)
                door:EmitSound("physics/wood/wood_furniture_break" .. math.random(1, 4) .. ".wav", 70, 100)
                ParticleEffect("env_spark", door:GetPos(), self:GetAngles(), self)
                ParticleEffect("door_pound_core", door:GetPos(), self:GetAngles(), self)
                ParticleEffect("door_explosion_smoke", door:GetPos(), self:GetAngles(), self)
                ParticleEffect("door_explosion_chunks", door:GetPos(), self:GetAngles(), self)  
                ParticleEffect("advisor_plat_break", door:GetPos(), self:GetAngles(), self)
                door:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
                door:SetSolid(SOLID_NONE)

                -- Create a new prop to represent the broken door
                self.BrokenDoorProp = ents.Create("prop_physics")
                self.BrokenDoorProp:SetModel(door:GetModel())
                self.BrokenDoorProp:SetPos(door:GetPos())
                self.BrokenDoorProp:SetAngles(door:GetAngles())
                self.BrokenDoorProp:Spawn()
                self.BrokenDoorProp:Activate()

                -- Set the broken door prop's skin to match the original door
                self.BrokenDoorProp:SetSkin(door:GetSkin())
                self.BrokenDoorProp:GetPhysicsObject():ApplyForceCenter(self:GetForward() * 5500)
                door:Remove()
            end
        end
    end

    if not IsValid(self.BreakDoor) then
        self:SetState() -- You may need to define what this function does
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnAlert(ent)
    if !IsValid(self) then return false end
    
    local pos = self:GetPos()
    
    effects.BeamRingPoint(pos, 0.3, 2, 100, 15, 0, Color(255, 255, 255), {material = "sprites/physbeama", framerate = 20})
    effects.BeamRingPoint(pos, 0.3, 2, 300, 10, 0, Color(255, 255, 255), {material = "sprites/physbeama", framerate = 20})
    effects.BeamRingPoint(pos, 0.3, 2, 500, 5, 0, Color(255, 255, 255), {material = "sprites/physbeama", framerate = 20})
    local entIndex = self:EntIndex()
    ParticleEffectAttach("env_spark", PATTACH_POINT_FOLLOW, self, entIndex)
    ParticleEffectAttach("env_spark", PATTACH_POINT_FOLLOW, self, entIndex)
    ParticleEffectAttach("env_spark", PATTACH_POINT_FOLLOW, self, entIndex)
    ParticleEffect("explosion_huge_d", pos + self:GetForward() * 1, Angle(0, 0, 0), nil)

    VJ_EmitSound(self, {"call_for_help/order_smoke.wav"}, 100, 100)

    self.CallForHelp = true
    self.CallForHelpDistance = 500000000000
    local bloodPos = pos + self:OBBCenter()
    
    local bloodeffect = EffectData()
    bloodeffect:SetOrigin(bloodPos)
    bloodeffect:SetColor(VJ_Color2Byte(Color(0, 0, 0)))
    bloodeffect:SetScale(275)
    util.Effect("VJ_Blood1", bloodeffect)

    local bloodspray = EffectData()
    bloodspray:SetOrigin(bloodPos)
    bloodspray:SetScale(5)
    bloodspray:SetFlags(3)
    bloodspray:SetColor(1)
    util.Effect("bloodspray", bloodspray)
    util.Effect("bloodspray", bloodspray)

    util.ScreenShake(pos, 12, 7, 5, 1250)

if math.random(1,2) == 1 && IsValid(self) then
self:VJ_ACT_PLAYACTIVITY("vjseq_shoottoidleangry", false, false, false, 0, {vTbl_SequenceInterruptible=false})
end
end

ENT.ScrabSparkT = 1
ENT.VeryLowHealth = false
function ENT:CustomOnThink()
    if self:Health() <= 0 then return false end
    if self:Health() < (self.StartHealth * 0.30) and CurTime() > self.ScrabSparkT then

        self.Spark1 = ents.Create("env_spark")
        if IsValid(self.Spark1) then
            self.Spark1:SetKeyValue("MaxDelay", 0.01)
            self.Spark1:SetKeyValue("Magnitude", "8")
            self.Spark1:SetKeyValue("Spark Trail Length", "3")
            self.Spark1:SetAngles(self:GetAngles())
            self.Spark1:Fire("LightColor", "255 255 255")
            self.Spark1:SetParent(self)
            self.Spark1:Spawn()
            self.Spark1:Activate()
            self.Spark1:Fire("StartSpark", "", 0)
            self.Spark1:Fire("kill", "", 0.1)
            self:DeleteOnRemove(self.Spark1)
        end

        local effectData = EffectData()
        effectData:SetOrigin(self:GetPos() + self:GetUp() * math.random(18,35) + self:GetForward() * math.random(-45,45))
        effectData:SetNormal(Vector(0, 0, 0))
        effectData:SetMagnitude(5)
        effectData:SetScale(0.1)
        effectData:SetRadius(10)
        util.Effect("Sparks", effectData)

        self.FireEffect = ents.Create("env_fire_trail")
        if IsValid(self.FireEffect) then
        self.FireEffect:SetPos(self:GetPos() + self:GetUp() * 100)
        self.FireEffect:Spawn()
        self.FireEffect:SetParent(self)
        self.SoundTbl_Breath = {"ambient/fire/firebig.wav"}

        self.ScrabSparkT = CurTime() + math.random(4, 6)
    end
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.GlowingLightColor = "255 255 255 255"
ENT.GlowingLightProjectedColor = "255 255 255 255"
ENT.AllowedToHaveGlowingEyes = true

function ENT:CustomOnPreInitialize()
local BloodColors = {"Oil"}
local BloodColor = VJ_PICK(BloodColors)
self.BloodColor = BloodColor

local BloodColorPools = {"Normal", "Small", "Tiny"}
local BloodPool = VJ_PICK(BloodColors)
self.BloodPoolSize = BloodPool

timer.Simple(0.1, function()
    if not IsValid(self) or GetConVarNumber("vj_cmb_ss_has_projected_light") == 0 then return end

    local barrelRAttachment = self:LookupAttachment("Barrel_R")
    local barrelLAttachment = self:LookupAttachment("Barrel_L")

    if barrelRAttachment and barrelRAttachment > 0 and barrelLAttachment and barrelLAttachment > 0 then
        if self.AllowedToHaveGlowingEyes then

            self.GlowingLightProjectedR = ents.Create("env_projectedtexture")
            self.GlowingLightProjectedR:SetLocalPos(self:GetPos())
            self.GlowingLightProjectedR:SetLocalAngles(self:GetAngles())
            self.GlowingLightProjectedR:SetKeyValue("lightcolor", self.GlowingLightProjectedColor)
            self.GlowingLightProjectedR:SetKeyValue("lightfov", math.random(45, 80))
            self.GlowingLightProjectedR:SetKeyValue("farz", math.random(350, 720))
            self.GlowingLightProjectedR:SetKeyValue("nearz", math.random(0.1, 0.3))
            self.GlowingLightProjectedR:SetKeyValue("shadowquality", "0")
            self.GlowingLightProjectedR:Input("SpotlightTexture", NULL, NULL, "effects/flashlight001")
            self.GlowingLightProjectedR:SetOwner(self)
            self.GlowingLightProjectedR:SetParent(self)
            self.GlowingLightProjectedR:Spawn()
            self.GlowingLightProjectedR:Activate()
            self.GlowingLightProjectedR:Fire("setparentattachment", "Barrel_R")

            self.GlowingLightProjectedL = ents.Create("env_projectedtexture")
            self.GlowingLightProjectedL:SetLocalPos(self:GetPos())
            self.GlowingLightProjectedL:SetLocalAngles(self:GetAngles())
            self.GlowingLightProjectedL:SetKeyValue("lightcolor", self.GlowingLightProjectedColor)
            self.GlowingLightProjectedL:SetKeyValue("lightfov", math.random(45, 80))
            self.GlowingLightProjectedL:SetKeyValue("farz", math.random(350, 720))
            self.GlowingLightProjectedL:SetKeyValue("nearz", math.random(0.1, 0.3))
            self.GlowingLightProjectedL:SetKeyValue("shadowquality", "0")
            self.GlowingLightProjectedL:Input("SpotlightTexture", NULL, NULL, "effects/flashlight001")
            self.GlowingLightProjectedL:SetOwner(self)
            self.GlowingLightProjectedL:SetParent(self)
            self.GlowingLightProjectedL:Spawn()
            self.GlowingLightProjectedL:Activate()
            self.GlowingLightProjectedL:Fire("setparentattachment", "Barrel_L")
        end
    end
end)
end
---------------------------------------------------------------------------------------------------------------------------------------------



function ENT:CustomOnTakeDamage_BeforeDamage(dmginfo, hitgroup)
    local RandomDamageScaling = math.Rand(0.65, 1.0) 

    local effectData = EffectData()
    effectData:SetOrigin(dmginfo:GetDamagePosition())

    if dmginfo:GetDamage() > 0 then
        dmginfo:ScaleDamage(RandomDamageScaling)
        util.Effect("StunstickImpact", effectData)
    end

    dmginfo:ScaleDamage(RandomDamageScaling)
    if dmginfo:IsBulletDamage() and (hitgroup == HITGROUP_STOMACH or hitgroup == HITGROUP_RIGHTLEG or hitgroup == HITGROUP_RIGHTARM or hitgroup == HITGROUP_LEFTLEG or hitgroup == HITGROUP_LEFTARM or hitgroup == HITGROUP_CHEST or hitgroup == HITGROUP_GUT or hitgroup == HITGROUP_GEAR) then
        dmginfo:ScaleDamage(0.85)
    end

    if self.HasSounds and self.HasImpactSounds then
        VJ_EmitSound(self, "vj_impact_metal/bullet_metal/metalsolid" .. math.random(1, 10) .. ".wav", 70)
    end
    if math.random(1, 5) == 1 then
        local sparkMagnitude = math.random(1, 3) 
        local sparkTrailLength = math.random(1, 3)
        local damageSpark = ents.Create("env_spark")
        if IsValid(damageSpark) then
            damageSpark:SetKeyValue("Magnitude", tostring(sparkMagnitude))
            damageSpark:SetKeyValue("Spark Trail Length", tostring(sparkTrailLength))
            damageSpark:SetPos(dmginfo:GetDamagePosition())
            damageSpark:SetAngles(self:GetAngles())
            damageSpark:Fire("LightColor", "255 255 255")
            damageSpark:SetParent(self)
            damageSpark:Spawn()
            damageSpark:Activate()
            damageSpark:Fire("StartSpark", "", 0)
            damageSpark:Fire("StopSpark", "", 0.001)
            self:DeleteOnRemove(damageSpark)
        end
    end

    if math.random(1, 10) == 1 then
        VJ_EmitSound(self, {
            "phx/epicmetal_hard1.wav", "ambient/energy/spark2.wav",
            "phx/epicmetal_hard7.wav", "ambient/energy/spark4.wav",
            "phx/epicmetal_hard3.wav", "ambient/energy/spark6.wav"
        }, 80, math.random(100, 95))
        ParticleEffect("electrical_arc_01_parent", dmginfo:GetDamagePosition() + VectorRand(-5, 5), Angle(0, 0, 0), nil)
        ParticleEffect("blood_impact_synth_01_short", dmginfo:GetDamagePosition() + VectorRand(-5, 5), Angle(0, 0, 0), nil)
        ParticleEffect("blood_impact_synth_01_spurt", dmginfo:GetDamagePosition() + VectorRand(-5, 5), Angle(0, 0, 0), nil)
    end

   -- // Scuffed Bullet Rocochet \\ -- 
   if math.random(1, 10) == 1 and dmginfo:IsBulletDamage() then
        local bulletDir = self:GetPos() - dmginfo:GetAttacker():GetPos()
        local normal = bulletDir:GetNormalized()

        local reflection = -2 * bulletDir:Dot(normal) * normal + bulletDir

        local bulletRicochet = ents.Create("base_gmodentity")
        if IsValid(bulletRicochet) then
            bulletRicochet:SetPos(dmginfo:GetDamagePosition())
            bulletRicochet:Spawn()

            bulletRicochet:FireBullets({
                Src = dmginfo:GetDamagePosition(),
                Dir = reflection:GetNormalized(),
                Spread = Vector(math.random(-0.5,0.33), math.random(-0.5,0.33), math.random(-0.5,0.33)),
                Num = dmginfo.Num,
                Attacker = dmginfo:GetAttacker(),
                Inflictor = dmginfo:GetInflictor(),
                Damage = math.random(35,50),
                IgnoreEntity = self,
            })

            bulletRicochet:Remove()
        end

        return true
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.HasDeathAnimation = false -- plays an animation when it dies
ENT.AnimTbl_Death = {"desactivate"} -- Death Animations
ENT.DeathAnimationTime = false -- Time until the SNPC spawns its corpse and gets removed
ENT.DeathAnimationChance = 3

function ENT:CustomOnPriorToKilled(dmginfo, hitgroup)
    if math.random(1, 11) == 1 then
        VJ_EmitSound(self, "ambient/energy/whiteflash.wav", 80, math.random(80, 100))
        local pos = self:GetPos() + self:GetUp() * 15
        ParticleEffect("electrical_arc_01_parent", pos, Angle(0, 0, 0), nil)
        ParticleEffect("electrical_arc_01_parent", pos + self:GetForward(), Angle(0, 0, 0), nil)
        ParticleEffect("electrical_arc_01_parent", pos + self:GetUp() * 5, Angle(0, 0, 0), nil)
        ParticleEffect("electrical_arc_01_parent", pos + self:GetUp() * 5 + self:GetForward(), Angle(0, 0, 0), nil)
        effects.BeamRingPoint(pos, 0.3, 2, 400, 16, 0, Color(0, 63, 255, 255), { material = "sprites/physcannon_bluelight2", framerate = 20 })
        effects.BeamRingPoint(pos, 0.3, 2, 200, 16, 0, Color(0, 63, 255, 255), { material = "sprites/physcannon_bluelight2", framerate = 20 })
        util.VJ_SphereDamage(self, self, pos, 20, math.random(150, 250), self.MeleeAttackDamageType, false, true, { Force = 150 })
        util.ScreenShake(pos, 44, 600, 1.5, 1000)
    end
end

function ENT:CustomOnInitialKilled(dmginfo, hitgroup)
if IsValid(self) && math.random(1,2) == 1 then
    local flatlineSounds = {"snpc/overwatch_soldier/flatline1.wav","snpc/overwatch_soldier/flatline2.wav","snpc/overwatch_soldier/flatline3.wav","snpc/overwatch_soldier/flatline4.wav","snpc/overwatch_soldier/flatline5.wav","snpc/overwatch_soldier/flatline6.wav"}
    local randomSound = flatlineSounds[math.random(#flatlineSounds)]
    VJ_EmitSound(self, randomSound, 100, 80)
end
end

function ENT:CustomOnKilled(dmginfo,hitgroup)
if IsValid(self) && math.random(1,3) == 1 then
self:ExplosionDeathEffects()
end
end

function ENT:CustomDeathAnimationCode(dmginfo, hitgroup)
if math.random(1,3) == 1 && IsValid(self) then
self.HasDeathAnimation = false
end
end

function ENT:ExplosionDeathEffects()
util.BlastDamage(self,self,self:GetPos(),400,100)
util.ScreenShake(self:GetPos(),100,200,1,3000)
local effectdata = EffectData()
effectdata:SetOrigin(self:GetPos() +self:OBBCenter()) 
effectdata:SetScale(190) 
util.Effect( "Explosion", effectdata )
ParticleEffect("explosion_huge_d",self:GetPos() +self:GetForward()*1,Angle(0,0,0),nil)
ParticleEffect("aurora_shockwave",self:GetPos()+ self:GetUp()*80,Angle(0,0,0),nil)
ParticleEffect("aurora_shockwave",self:GetPos()+ self:GetUp()*20,Angle(0,0,0),nil)
ParticleEffect("vj_explosion2",self:GetPos(),Angle(0,0,0),nil)
ParticleEffect("vj_explosion2",self:GetPos() + self:GetForward()*60,Angle(0,0,0),nil)
ParticleEffect("vj_explosion2",self:GetPos() + self:GetForward()*50,Angle(0,0,0),nil)
ParticleEffect("vj_explosion2",self:GetPos() + self:GetForward()*-60,Angle(0,0,0),nil)
ParticleEffect("vj_explosion2",self:GetPos() + self:GetForward()*70,Angle(0,0,0),nil)
ParticleEffect("vj_explosion2",self:GetPos() + self:GetForward()*-70,Angle(0,0,0),nil)
ParticleEffect("vj_explosion2",self:GetPos() + self:GetForward()*85,Angle(0,0,0),nil)
ParticleEffect("vj_explosion2",self:GetPos() + self:GetForward()*-85,Angle(0,0,0),nil)
ParticleEffect("vj_explosion2",self:GetPos() + self:GetForward()*30,Angle(0,0,0),nil)
ParticleEffect("vj_explosion2",self:GetPos() + self:GetForward()*-30,Angle(0,0,0),nil)
ParticleEffect("hunter_projectile_explosion_1",self:GetPos()+ self:GetUp()*60,Angle(0,0,0),nil)
ParticleEffect("hunter_projectile_explosion_1",self:GetPos()+ self:GetUp()*60,Angle(0,0,0),nil)
end

function ENT:SetUpGibesOnDeath(dmginfo, hitgroup)
if math.random(1,3) == 1 && IsValid(self) then
print("We gib")
self.HasDeathRagdoll = false
self.HasDeathSounds = false
self.HasPainSounds = false
ParticleEffect("explosion_huge_d",self:GetPos() +self:GetForward()*1,Angle(0,0,0),nil)
self.HasDeathAnimation = false
local effectdata = EffectData()
effectdata:SetOrigin(self:GetPos() +self:OBBCenter()) 
effectdata:SetScale(200) 
util.Effect( "Explosion", effectdata )
ParticleEffect("vj_explosion2",self:GetPos() + self:GetForward()*50,Angle(0,0,0),nil)
local bloodeffect = EffectData()
bloodeffect:SetOrigin(self:GetPos()+self:OBBCenter())
bloodeffect:SetScale(math.random(120,185))
util.Effect("VJ_Blood1",bloodeffect)		
local bloodspray = EffectData()
bloodspray:SetOrigin(self:GetPos()+self:OBBCenter())
bloodspray:SetScale(8)
bloodspray:SetFlags(3)
bloodspray:SetColor(1)
util.Effect("bloodspray",bloodspray)
util.Effect("bloodspray",bloodspray)

local ExplosionShake = DamageInfo()
ExplosionShake:SetDamage(math.random(3,8))
ExplosionShake:SetDamageType(DMG_CRUSH) 
ExplosionShake:SetAttacker(game.GetWorld())
ExplosionShake:SetInflictor(game.GetWorld())
ExplosionShake:SetDamageForce(Vector(0, 0, 0)) 
util.ScreenShake(self:GetPos(), 10, 5, 1, 3000) 
util.VJ_SphereDamage(self,self,self:GetPos(),math.random(120,340),math.random(2,4),DMG_NERVEGAS,true,true)

    local gibs = {
        "models/gibs/shield_scanner_gib1.mdl",
        "models/gibs/shield_scanner_gib6.mdl",
        "models/gibs/shield_scanner_gib1.mdl",
        "models/gibs/shield_scanner_gib6.mdl",
        "models/combine_turrets/floor_turret_gib4.mdl",
        "models/combine_turrets/floor_turret_gib4.mdl",
        "models/combine_turrets/floor_turret_gib4.mdl",
        "models/combine_turrets/floor_turret_gib4.mdl",
        "models/combine_turrets/floor_turret_gib4.mdl",
        "models/gibs/shield_scanner_gib1.mdl",
        "models/gibs/shield_scanner_gib6.mdl",
        "models/strider_parts/strider_brain.mdl",
        "models/gibs/shield_scanner_gib1.mdl",
        "models/gibs/shield_scanner_gib6.mdl",
    }

    for _, gibModel in ipairs(gibs) do
        local gibEnt = self:CreateGibEntity("obj_vj_gib", gibModel, {Pos = self:GetPos() + self:OBBCenter()})
    end
end	
end	


ENT.HasElectricDeathEffects = true
ENT.HasAlteredMaterial = false
function ENT:CustomOnDeath_AfterCorpseSpawned(dmginfo,hitgroup,GetCorpse)
if !IsValid(GetCorpse) then return end

if self.HasAlteredMaterial && self.SavedMaterial then
self.Corpse:SetMaterial(self.SavedMaterial)
end

if math.random(1, 5) == 1 then
self.IsBeingDissolvedDeath = true
self.HasDeathAnimation = false
self.Corpse:SetName("vj_dissolve_corpse")
local dissolver = ents.Create("env_entity_dissolver")
if IsValid(dissolver) then
dissolver:SetKeyValue("magnitude",100)
dissolver:SetKeyValue("dissolvetype",math.random(0,2))
dissolver:Fire("Dissolve","vj_dissolve_corpse")
dissolver:Fire("Kill", "", 0.1)
end
end

if math.random(1,3) == 1 && self.HasElectricDeathEffects == true then
local duration = math.random(3,10)
local interval = 0.1 
local repetitions = duration / interval 
timer.Create("ElectricityEffects"..GetCorpse:EntIndex(), interval, repetitions, function()
if !IsValid(GetCorpse) then return end

local DeathSparkeffect2 = EffectData()
DeathSparkeffect2:SetOrigin(GetCorpse:GetPos())
DeathSparkeffect2:SetStart(GetCorpse:GetPos())
DeathSparkeffect2:SetMagnitude(math.random(50, 90)) 
DeathSparkeffect2:SetEntity(GetCorpse)

local DeathSparkeffect1 = EffectData()
DeathSparkeffect1:SetOrigin(GetCorpse:GetPos())
DeathSparkeffect1:SetStart(GetCorpse:GetPos())
DeathSparkeffect1:SetMagnitude(math.random(5, 29)) 
DeathSparkeffect1:SetEntity(GetCorpse)

local DeathSparkeffect = ents.Create("spark_shower")
DeathSparkeffect:SetAngles(Angle(0,math.random(-90,90)*2,0))
DeathSparkeffect:SetPos(GetCorpse:GetPos())
DeathSparkeffect:Spawn()
DeathSparkeffect:Activate()

util.Effect("spark_shower", DeathSparkeffect2)
util.Effect("spark_shower",DeathSparkeffect2)
GetCorpse:EmitSound("phx/kaboom.wav") 
end)
end
end
---------------------------------------------------------------------------------------------------------------------------------------------