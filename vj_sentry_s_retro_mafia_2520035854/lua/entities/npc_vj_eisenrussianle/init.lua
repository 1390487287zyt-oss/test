AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2019 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.StartHealth = 70 -- or you can use a convar: GetConVarNumber("vj_dum_dummy_h")
ENT.AllowPrintingInChat = true -- Should this SNPC be allowed to post in player's chat Example Blank no longer likes you.
ENT.HasAllies = true -- Put to false if you want it not to have any allies 
ENT.VJ_NPC_Class = {"CLASS_REDMAFIA_FRIENDLY","CLASS_PLAYER_ALLY"} -- NPCs with the same class with be allied to each other 
	-- Common Classes Combine = CLASS_COMBINE  Zombie = CLASS_ZOMBIE  Antlions = CLASS_ANTLION  Xen = CLASS_XEN  Player Friendly = CLASS_PLAYER_ALLY 
ENT.PlayerFriendly = true
ENT.BloodColor = "Red"
ENT.BecomeEnemyToPlayer = true -- Should the friendly SNPC become enemy towards the player if it's damaged by a player 
ENT.BecomeEnemyToPlayerLevel = 1 -- How many times does the player have to hit the SNPC for it to become enemy 
ENT.HasMeleeAttack = true -- Should the SNPC have a melee attack?
ENT.AnimTbl_MeleeAttack = {"swing","pushplayer","thrust"} -- Melee Attack Animations
ENT.MeleeAttackDamage = 15
//ENT.Weapon_FiringDistanceClose = 10 -- How close until it stops shooting
ENT.FootStepTimeRun = 0.4 -- Next foot step sound when it is running
ENT.FootStepTimeWalk = 0.5 -- Next foot step sound when it is walking
ENT.HasOnPlayerSight = true -- Should do something when it sees the enemy? Example: Play a sound
ENT.AnimTbl_Medic_GiveHealth = {"buttonfront"}

ENT.SoundTbl_FootStep = {"npc/footsteps/hardboot_generic1.wav","npc/footsteps/hardboot_generic2.wav","npc/footsteps/hardboot_generic3.wav","npc/footsteps/hardboot_generic4.wav","npc/footsteps/hardboot_generic5.wav","npc/footsteps/hardboot_generic6.wav","npc/footsteps/hardboot_generic8.wav"}
ENT.SoundTbl_Death = {"ivdeath/dead (1).mp3","ivdeath/dead (2).mp3","ivdeath/dead (3).mp3","ivdeath/dead (4).mp3","ivdeath/dead (5).mp3","ivdeath/dead (6).mp3","ivdeath/dead (7).mp3","ivdeath/dead (8).mp3","ivdeath/dead (9).mp3","ivdeath/dead (10).mp3","ivdeath/dead (11).mp3","ivdeath/dead (12).mp3"}

ENT.B4SoundTbl_Alert = {"vj_sruboss/alert (1).mp3","vj_sruboss/alert (2).mp3","vj_sruboss/alert (3).mp3","vj_sruboss/alert (4).mp3","vj_sruboss/alert (5).mp3","vj_sruboss/alert (6).mp3","vj_sruboss/alert (7).mp3"}
ENT.B4SoundTbl_BecomeEnemyToPlayer = {"vj_sruboss/becomehos (1).mp3","vj_sruboss/becomehos (2).mp3","vj_sruboss/becomehos (3).mp3","vj_sruboss/becomehos (4).mp3"}
ENT.B4SoundTbl_MoveOutOfPlayersWay = {"vj_sruboss/bump (1).mp3","vj_sruboss/bump (2).mp3","vj_sruboss/bump (3).mp3","vj_sruboss/bump (4).mp3","vj_sruboss/bump (5).mp3"} 
ENT.B4SoundTbl_Idle = {"vj_sruboss/chat (1).mp3","vj_sruboss/chat (2).mp3","vj_sruboss/chat (3).mp3","vj_sruboss/chat (4).mp3","vj_sruboss/chat (5).mp3","vj_sruboss/chat (6).mp3","vj_sruboss/chat (7).mp3","vj_sruboss/chat (8).mp3","vj_sruboss/chat (9).mp3","vj_sruboss/chat (10).mp3"}
ENT.B4SoundTbl_CombatIdle = {"vj_sruboss/combat (1).mp3","vj_sruboss/combat (2).mp3","vj_sruboss/combat (3).mp3","vj_sruboss/combat (4).mp3","vj_sruboss/combat (5).mp3","vj_sruboss/combat (6).mp3","vj_sruboss/combat (7).mp3","vj_sruboss/combat (8).mp3","vj_sruboss/combat (9).mp3"}
ENT.B4SoundTbl_Death = {"death/death (1).mp3","death/death (2).mp3","death/death (3).mp3","death/death (4).mp3","death/death (5).mp3","death/death (6).mp3","death/death (7).mp3","death/death (8).mp3","death/death (9).mp3","death/death (10).mp3","death/death (11).mp3","death/death (12).mp3","death/death (13).mp3","death/death (14).mp3","death/death (15).mp3","death/death (16).mp3","death/death (18).mp3","death/death (17).mp3","death/death (19).mp3","death/death (20).mp3"}
ENT.B4SoundTbl_FollowPlayer = {"vj_sruboss/follow (1).mp3","vj_sruboss/follow (2).mp3","vj_sruboss/follow (3).mp3","vj_sruboss/follow (4).mp3","vj_sruboss/follow (5).mp3","vj_sruboss/follow (6).mp3"}
ENT.B4SoundTbl_MedicReceiveHeal = {"vj_sruboss/gotmedic (1).mp3","vj_sruboss/gotmedic (2).mp3","vj_sruboss/gotmedic (3).mp3"}
ENT.B4SoundTbl_GrenadeAttack = {"vj_sruboss/grenade (1).mp3","vj_sruboss/grenade (2).mp3"}
ENT.B4SoundTbl_MedicBeforeHeal = {"vj_sruboss/heal (1).mp3"} 
ENT.B4SoundTbl_OnPlayerSight = {"vj_sruboss/hi (1).mp3","vj_sruboss/hi (2).mp3"}
ENT.B4SoundTbl_OnGrenadeSight = {"vj_sruboss/hidegrenade (1).mp3","vj_sruboss/hidegrenade (3).mp3","vj_sruboss/hidegrenade (2).mp3","vj_sruboss/hidegrenade (4).mp3","vj_sruboss/hidegrenade (5).mp3","vj_sruboss/hidegrenade (6).mp3"}
ENT.B4SoundTbl_Investigate = {"vj_sruboss/invest (1).mp3","vj_sruboss/invest (2).mp3","vj_sruboss/invest (3).mp3","vj_sruboss/invest (4).mp3","vj_sruboss/invest (5).mp3","vj_sruboss/invest (6).mp3"}
ENT.B4SoundTbl_OnKilledEnemy = {"vj_sruboss/kill (1).mp3","vj_sruboss/kill (2).mp3","vj_sruboss/kill (3).mp3","vj_sruboss/kill (4).mp3"}
ENT.B4SoundTbl_LostEnemy = {"vj_sruboss/losthim (1).mp3","vj_sruboss/losthim (2).mp3","vj_sruboss/losthim (3).mp3"}
ENT.B4SoundTbl_UnFollowPlayer = {"vj_sruboss/nofollow (1).mp3","vj_sruboss/nofollow (2).mp3","vj_sruboss/nofollow (3).mp3","vj_sruboss/nofollow (4).mp3","vj_sruboss/nofollow (5).mp3","vj_sruboss/nofollow (6).mp3"}
ENT.B4SoundTbl_Pain = {"vj_sruboss/pain (1).mp3","vj_sruboss/pain (2).mp3","vj_sruboss/pain (3).mp3","vj_sruboss/pain (4).mp3","vj_sruboss/pain (5).mp3","vj_sruboss/pain (6).mp3","vj_sruboss/pain (7).mp3"}
ENT.B4SoundTbl_DamageByPlayer = {"vj_sruboss/playerdamage (1).mp3","vj_sruboss/playerdamage (2).mp3","vj_sruboss/playerdamage (3).mp3","vj_sruboss/playerdamage (4).mp3","vj_sruboss/playerdamage (5).mp3","vj_sruboss/playerdamage (6).mp3","vj_sruboss/playerdamage (7).mp3","vj_sruboss/playerdamage (8).mp3"}
ENT.B4SoundTbl_WeaponReload = {"vj_sruboss/reload (1).mp3","vj_sruboss/reload (2).mp3","vj_sruboss/reload (3).mp3","vj_sruboss/reload (4).mp3","vj_sruboss/reload (5).mp3","vj_sruboss/reload (6).mp3",}
ENT.B4SoundTbl_Suppressing = {"vj_sruboss/suppress (1).mp3","vj_sruboss/suppress (2).mp3","vj_sruboss/suppress (3).mp3","vj_sruboss/suppress (4).mp3","vj_sruboss/suppress (5).mp3"}


function ENT:CustomInitialize()
	self:SetSkin(math.random(0,1))
	self:SetBodygroup(1,math.random(0,2))
	self:SetBodygroup(2,math.random(4,5))
	self:SetBodygroup(3,math.random(0,0))
	if math.random(1,1) == 1 then self.IsMedicSNPC = true end
	   end

function ENT:CustomOnPreInitialize()
	local randomvoice = math.random(4,4)
	if randomvoice == 1 then
		self.Race = "B1"
	
		self.SoundTbl_Idle = self.B1SoundTbl_Idle
		self.SoundTbl_LostEnemy = self.B1SoundTbl_LostEnemy
		self.SoundTbl_CombatIdle = self.B1SoundTbl_CombatIdle
		self.SoundTbl_Alert = self.B1SoundTbl_Alert
        self.SoundTbl_Pain = self.B1SoundTbl_Pain
		self.SoundTbl_AllyDeath = self.B1SoundTbl_AllyDeath
		self.SoundTbl_Suppressing = self.B1SoundTbl_Suppressing
        self.SoundTbl_BecomeEnemyToPlayer = self.B1SoundTbl_BecomeEnemyToPlayer
        self.SoundTbl_MoveOutOfPlayersWay = self.B1SoundTbl_MoveOutOfPlayersWay
        self.SoundTbl_UnFollowPlayer = self.B1SoundTbl_UnFollowPlayer
        self.SoundTbl_Investigate = self.B1SoundTbl_Investigate
        self.SoundTbl_IdleDialogue = self.B1SoundTbl_IdleDialogue
        self.SoundTbl_OnPlayerSight = self.B1SoundTbl_OnPlayerSight
        self.SoundTbl_MedicBeforeHeal = self.B1SoundTbl_MedicBeforeHeal
        self.SoundTbl_MedicReceiveHeal = self.B1SoundTbl_MedicReceiveHeal
        self.SoundTbl_FollowPlayer = self.B1SoundTbl_FollowPlayer
        self.SoundTbl_DamageByPlayer = self.B1SoundTbl_DamageByPlayer
		self.SoundTbl_WeaponReload = self.B1SoundTbl_WeaponReload
		self.SoundTbl_OnGrenadeSight = self.B1SoundTbl_OnGrenadeSight
		self.SoundTbl_OnKilledEnemy = self.B1SoundTbl_OnKilledEnemy
		self.SoundTbl_CallForHelp = self.B1SoundTbl_CallForHelp
		self.Model = {"models/sentry/sentrycag/russian/male_06_open.mdl","models/sentry/sentrycag/russian/male_02_open.mdl","models/sentry/sentrycag/russian/male_04_open.mdl"}
	else
		if randomvoice == 4 then
		self.Race = "B4"
	
		self.SoundTbl_Idle = self.B4SoundTbl_Idle
		self.SoundTbl_IdleDialogueAnswer = self.B4SoundTbl_IdleDialogueAnswer
		self.SoundTbl_LostEnemy = self.B4SoundTbl_LostEnemy
		self.SoundTbl_AllyDeath = self.B4SoundTbl_AllyDeath
		self.SoundTbl_CombatIdle = self.B4SoundTbl_CombatIdle
		self.SoundTbl_Alert = self.B4SoundTbl_Alert
        self.SoundTbl_BecomeEnemyToPlayer = self.B4SoundTbl_BecomeEnemyToPlayer
        self.SoundTbl_Pain = self.B4SoundTbl_Pain
        self.SoundTbl_MoveOutOfPlayersWay = self.B4SoundTbl_MoveOutOfPlayersWay
        self.SoundTbl_UnFollowPlayer = self.B4SoundTbl_UnFollowPlayer
        self.SoundTbl_Investigate = self.B4SoundTbl_Investigate
        self.SoundTbl_IdleDialogue = self.B4SoundTbl_IdleDialogue
        self.SoundTbl_OnPlayerSight = self.B4SoundTbl_OnPlayerSight
        self.SoundTbl_MedicBeforeHeal = self.B4SoundTbl_MedicBeforeHeal
        self.SoundTbl_MedicReceiveHeal = self.B4SoundTbl_MedicReceiveHeal
        self.SoundTbl_FollowPlayer = self.B4SoundTbl_FollowPlayer
        self.SoundTbl_DamageByPlayer = self.B4SoundTbl_DamageByPlayer
		self.SoundTbl_Suppressing = self.B4SoundTbl_Suppressing
		self.SoundTbl_WeaponReload = self.B4SoundTbl_WeaponReload
		self.SoundTbl_OnGrenadeSight = self.B4SoundTbl_OnGrenadeSight
		self.SoundTbl_OnKilledEnemy = self.B4SoundTbl_OnKilledEnemy
		self.SoundTbl_CallForHelp = self.B4SoundTbl_CallForHelp
		self.Model = {"models/sentry/sentrycag/eigrussian/sentrykorbossmale8.mdl"}
		end	
		end
		end

/*-----------------------------------------------
	*** Copyright (c) 2012-2019 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/