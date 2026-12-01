AddCSLuaFile("shared.lua")
include('shared.lua')

ENT.Model = {"models/fear3/npc_combine_s/atcspecops.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want
ENT.StartHealth = 1200
ENT.HullType = HULL_HUMAN
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.VJ_NPC_Class = {"CLASS_RUSSIAN_ULTRANATIONALIST","CLASS_CIS"}

ENT.BloodColor = "Red" 
ENT.SightDistance = 9000 -- How far it can see
ENT.HasMeleeAttack = true
ENT.ShootDistance = 4500
ENT.MeleeAttackDamage = 35
ENT.SquadName = "vj_night" -- Squad name, console error will happen if two groups that are enemy and try to squad!
ENT.FootStepTimeRun = 0.4 -- Next foot step sound when it is running
ENT.FootStepTimeWalk = 0.5 -- Next foot step sound when it is walking
ENT.HasGrenadeAttack = false -- Should the SNPC have a grenade attack
ENT.CallForHelp = true -- Does the SNPC call for help
ENT.CallForHelpDistance = 2500 -- -- How far away the SNPC's call for help goes | Counted in World Units
ENT.HasCallForHelpAnimation = true -- if true, it will play the call for help animation
ENT.AnimTbl_CallForHelp = {ACT_SIGNAL_ADVANCE,ACT_SIGNAL_FORWARD,ACT_SIGNAL_GROUP} -- Call For Help Animations
ENT.NextCallForHelpTime = 3 -- Time until it calls for help again

	-- ====== Sound File Paths ====== --
ENT.DefaultSoundTbl_MeleeAttack = {"physics/body/body_medium_impact_hard1.wav","physics/body/body_medium_impact_hard2.wav","physics/body/body_medium_impact_hard3.wav","physics/body/body_medium_impact_hard4.wav","physics/body/body_medium_impact_hard5.wav","physics/body/body_medium_impact_hard6.wav"}
ENT.DefaultSoundTbl_MeleeAttackMiss = {"npc/zombie/claw_miss1.wav","npc/zombie/claw_miss2.wav"}
ENT.DefaultSoundTbl_Impact = {"physics/flesh/flesh_impact_bullet1.wav","physics/flesh/flesh_impact_bullet2.wav","physics/flesh/flesh_impact_bullet3.wav","physics/flesh/flesh_impact_bullet4.wav","physics/flesh/flesh_impact_bullet5.wav"}
ENT.DefaultSoundTbl_MedicAfterHeal = {"items/smallmedkit1.wav"}

ENT.DisableFootStepOnRun = true -- It will not play the footstep sound when running
ENT.DisableFootStepOnWalk = true -- It will not play the footstep sound when walking
ENT.FootStepPitch1 = 100
ENT.FootStepPitch2 = 100
ENT.FootStepSoundLevel = 55
ENT.AllyDeathSoundChance = 1

ENT.HasGrenadeAttack = true -- Should the SNPC have a grenade attack
ENT.GrenadeAttackEntity = "obj_vj_fear_grenade3" -- The entity that the SNPC throws | Half Life 2 Grenade: "npc_grenade_frag"
ENT.GrenadeAttackModel = "models/comrade/weapons/fear/w_grenade.mdl" -- The model for the grenade entity
ENT.AnimTbl_GrenadeAttack = {"grenThrow"} -- Grenade Attack Animations
ENT.GrenadeAttackAnimationDelay = 0 -- It will wait certain amount of time before playing the animation
ENT.GrenadeAttackAnimationFaceEnemy = true -- Should it face the enemy while playing the grenade attack animation
ENT.NextThrowGrenadeTime1 = 10 -- Time until it runs the throw grenade code again | The first # in math.random
ENT.NextThrowGrenadeTime2 = 15 -- Time until it runs the throw grenade code again | The second # in math.random
ENT.ThrowGrenadeChance = 1 -- Chance that it will throw the grenade | Set to 1 to throw all the time
ENT.GrenadeAttackThrowDistance = 890 -- How far it can throw grenades
ENT.GrenadeAttackThrowDistanceClose = 400 -- How close until it stops throwing grenades
ENT.IdleSoundChance = 2
ENT.AllyDeathSoundChance = 1
ENT.SuppressingSoundChance = 1
ENT.NextSoundTime_Idle1 = 10
ENT.NextSoundTime_Idle2 = 15

function ENT:CustomOnThink()
		self.SquadName = "vj_night_soldier"
end
--------------------------------------------------------------------------------------------------------------------------------------------
 function ENT:CustomOnInitialize()
if math.random(1,2) == 1  then self.DisableWandering = true end
self.SquadSound = false	
if math.random(1,5) == 1 then self.IsMedicSNPC = true end
self:SetCollisionBounds(Vector(13, 13, 72), -Vector(13, 13, 1))
self:SetBodygroup(1,1)
self:SetBodygroup(0,0)
self:SetBodygroup(2,0)
self:SetBodygroup(3,0)
self:SetBodygroup(4,0)
self.Squad = {}
self.MaxSquad = 3
self.SquadNum = 0
self:SetSkin(1)
self.SquadActivated = false
end
ENT.FootStepPitch = VJ_Set(100, 100)
ENT.BreathSoundPitch = VJ_Set(100, 100)
ENT.IdleSoundPitch = VJ_Set(100, 100)
ENT.IdleDialogueSoundPitch = VJ_Set(100, 100)
ENT.IdleDialogueAnswerSoundPitch = VJ_Set(100, 100)
ENT.CombatIdleSoundPitch = VJ_Set(100, 100)
ENT.OnReceiveOrderSoundPitch = VJ_Set(100, 100)
ENT.FollowPlayerPitch = VJ_Set(100, 100)
ENT.UnFollowPlayerPitch = VJ_Set(100, 100)
ENT.MoveOutOfPlayersWaySoundPitch = VJ_Set(100, 100)
ENT.BeforeHealSoundPitch = VJ_Set(100, 100)
ENT.AfterHealSoundPitch = VJ_Set(100, 100)
ENT.MedicReceiveHealSoundPitch = VJ_Set(100, 100)
ENT.OnPlayerSightSoundPitch = VJ_Set(100, 100)
ENT.InvestigateSoundPitch = VJ_Set(100, 100)
ENT.LostEnemySoundPitch = VJ_Set(100, 100)
ENT.AlertSoundPitch = VJ_Set(100, 100)
ENT.CallForHelpSoundPitch = VJ_Set(100, 100)
ENT.BecomeEnemyToPlayerPitch = VJ_Set(100, 100)
ENT.BeforeMeleeAttackSoundPitch = VJ_Set(100, 100)
ENT.MeleeAttackSoundPitch = VJ_Set(100, 100)
ENT.ExtraMeleeSoundPitch = VJ_Set(100, 100)
ENT.MeleeAttackMissSoundPitch = VJ_Set(90, 100)
ENT.SuppressingPitch = VJ_Set(100, 100)
ENT.WeaponReloadSoundPitch = VJ_Set(100, 100)
ENT.GrenadeAttackSoundPitch = VJ_Set(100, 100)
ENT.OnGrenadeSightSoundPitch = VJ_Set(100, 100)
ENT.OnDangerSightSoundPitch = VJ_Set(100, 100)
ENT.OnKilledEnemySoundPitch = VJ_Set(100, 100)
ENT.AllyDeathSoundPitch = VJ_Set(100, 100)
ENT.PainSoundPitch = VJ_Set(100, 100)
ENT.ImpactSoundPitch = VJ_Set(100, 100)
ENT.DamageByPlayerPitch = VJ_Set(100, 100)
ENT.DeathSoundPitch = VJ_Set(100, 100)