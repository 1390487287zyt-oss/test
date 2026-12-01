AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2017 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/

ENT.Model = {"models/vanquish/player/augmented_reaction_suit.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want
ENT.StartHealth = 3000
ENT.HullType = HULL_HUMAN
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.VJ_NPC_Class = {"CLASS_GIRLS_FRONTLINE_Paradeus"} 

ENT.BloodColor = "Red" 
ENT.SightDistance = 15000 -- How far it can see
ENT.HasMeleeAttack = true
ENT.ShootDistance = 15000
ENT.MeleeAttackDamage = 150
ENT.SquadName = "vj_night" -- Squad name, console error will happen if two groups that are enemy and try to squad!
ENT.FootStepTimeRun = 0.4 -- Next foot step sound when it is running
ENT.FootStepTimeWalk = 0.5 -- Next foot step sound when it is walking
ENT.HasGrenadeAttack = true -- Should the SNPC have a grenade attack
ENT.CallForHelp = true -- Does the SNPC call for help
ENT.CallForHelpDistance = 600 -- -- How far away the SNPC's call for help goes | Counted in World Units
ENT.HasCallForHelpAnimation = true -- if true, it will play the call for help animation
ENT.AnimTbl_CallForHelp = {ACT_SIGNAL_ADVANCE,ACT_SIGNAL_FORWARD,ACT_SIGNAL_GROUP} -- Call For Help Animations
ENT.NextCallForHelpTime = 5 -- Time until it calls for help again
ENT.DisableFootStepOnRun = true -- It will not play the footstep sound when running
ENT.DisableFootStepOnWalk = true -- It will not play the footstep sound when walking
	-- ====== Sound File Paths ====== --
ENT.DefaultSoundTbl_MeleeAttack = {"physics/body/body_medium_impact_hard1.wav","physics/body/body_medium_impact_hard2.wav","physics/body/body_medium_impact_hard3.wav","physics/body/body_medium_impact_hard4.wav","physics/body/body_medium_impact_hard5.wav","physics/body/body_medium_impact_hard6.wav"}
ENT.DefaultSoundTbl_MeleeAttackMiss = {"npc/zombie/claw_miss1.wav","npc/zombie/claw_miss2.wav"}
ENT.DefaultSoundTbl_Impact = {"physics/flesh/flesh_impact_bullet1.wav","physics/flesh/flesh_impact_bullet2.wav","physics/flesh/flesh_impact_bullet3.wav","physics/flesh/flesh_impact_bullet4.wav","physics/flesh/flesh_impact_bullet5.wav"}
ENT.DefaultSoundTbl_MedicAfterHeal = {"items/smallmedkit1.wav"}

ENT.FootStepPitch1 = 100
ENT.FootStepPitch2 = 100
ENT.FootStepSoundLevel = 0
ENT.AllyDeathSoundChance = 1

ENT.HasGrenadeAttack = true -- Should the SNPC have a grenade attack
ENT.GrenadeAttackEntity = "obj_vj_fear_grenade3" -- The entity that the SNPC throws | Half Life 2 Grenade: "npc_grenade_frag"
ENT.GrenadeAttackModel = "models/comrade/weapons/fear/w_grenade.mdl" -- The model for the grenade entity
ENT.AnimTbl_GrenadeAttack = {"grenThrow"} -- Grenade Attack Animations
ENT.GrenadeAttackAnimationDelay = 0 -- It will wait certain amount of time before playing the animation
ENT.GrenadeAttackAnimationFaceEnemy = true -- Should it face the enemy while playing the grenade attack animation
ENT.NextThrowGrenadeTime1 = 3 -- Time until it runs the throw grenade code again | The first # in math.random
ENT.NextThrowGrenadeTime2 = 4 -- Time until it runs the throw grenade code again | The second # in math.random
ENT.ThrowGrenadeChance = 2 -- Chance that it will throw the grenade | Set to 1 to throw all the time
ENT.GrenadeAttackThrowDistance = 890 -- How far it can throw grenades
ENT.GrenadeAttackThrowDistanceClose = 400 -- How close until it stops throwing grenades
ENT.IdleSoundChance = 2
ENT.AllyDeathSoundChance = 1
ENT.SuppressingSoundChance = 1
ENT.NextSoundTime_Idle1 = 10
ENT.NextSoundTime_Idle2 = 15

ENT.CanCrouchOnWeaponAttack = false
ENT.HasLeapAttack = true
ENT.AnimTbl_LeapAttack = {ACT_JUMP}
ENT.StopLeapAttackAfterFirstHit = true
ENT.LeapAttackAnimationDelay = 0 
ENT.LeapDistance = 1500 -- The distance of the leap, for example if it is set to 500, when the SNPC is 500 Unit away, it will jump
ENT.LeapToMeleeDistance = 0.1 -- How close does it have to be until it uses melee
ENT.TimeUntilLeapAttackDamage = 1 -- How much time until it runs the leap damage code
ENT.NextLeapAttackTime = 5 -- How much time until it can use a leap attack
ENT.NextAnyAttackTime_Leap = 0

ENT.HasRangeAttack = true -- Should the SNPC have a range attack
ENT.RangeAttackEntityToSpawn = "obj_vj_fear_knife" -- The entity that is spawned when range attacking
ENT.AnimTbl_RangeAttack = "throw1" -- Range Attack Animations
ENT.TimeUntilRangeAttackProjectileRelease = 0.5
ENT.RangeDistance = 2500 -- This is how far away it can shoot
ENT.RangeToMeleeDistance = 540 -- How close does it have to be until it uses melee
ENT.NEXT = false
ENT.NEXT2 = false
ENT.NEXT3 = false
ENT.ATTACK = false
ENT.ATTACKT = 5

function ENT:CustomOnThink2()
			self.SquadName = "vj_night_elite"	
end
--------------------------------------------------------------------------------------------------------------------------------------------
 function ENT:CustomOnInitialize()
if math.random(1,2) == 1  then self.DisableWandering = true end
self.SquadSound = false	
if math.random(1,5) == 1 then self.IsMedicSNPC = true end
self:SetCollisionBounds(Vector(13, 13, 72), -Vector(13, 13, 1))

end
--------------------------------------------------------------------------------------
 function ENT:CustomOnTakeDamage_AfterDamage(dmginfo,hitgroup)
				local Rand = math.random(1,50)
				if Rand == 10 then 
					self:SetLocalVelocity(self:GetRight()*-500 + self:GetUp()*40)

				elseif Rand == 20 then 
					self:SetLocalVelocity(self:GetRight()*500 + self:GetUp()*40)

				elseif Rand == 30 then 	
					self:SetLocalVelocity(self:GetRight()*-500 + self:GetUp()*40)

				elseif Rand == 40 then 
					self:SetLocalVelocity(self:GetRight()*500 + self:GetUp()*40)
				
				end
 end
 function ENT:CustomOnThink_AIEnabled()
 if (self:GetEnemy() and self:GetEnemy() != nil) then
					local Rand = math.random(1,50)
				if Rand == 10 then 
					self:SetLocalVelocity(self:GetRight()*-500 + self:GetUp()*20)

				elseif Rand == 20 then 
					self:SetLocalVelocity(self:GetRight()*500 + self:GetUp()*20)

				elseif Rand == 30 then 	
					self:SetLocalVelocity(self:GetRight()*-500 + self:GetUp()*20)

				elseif Rand == 40 then 
					self:SetLocalVelocity(self:GetRight()*500 + self:GetUp()*20)
				
				end
	
	
	end
end

