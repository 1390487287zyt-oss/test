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
ENT.VJ_NPC_Class = {"CLASS_MOB_FRIENDLY","CLASS_PLAYER_ALLY"} -- NPCs with the same class with be allied to each other 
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

ENT.B1SoundTbl_Alert = {"vj_rayboc/alert (1).mp3","vj_rayboc/alert (2).mp3","vj_rayboc/alert (3).mp3","vj_rayboc/alert (4).mp3","vj_rayboc/alert (5).mp3","vj_rayboc/alert (6).mp3"}
ENT.B1SoundTbl_BecomeEnemyToPlayer = {"vj_rayboc/becomehos (1).mp3","vj_rayboc/becomehos (2).mp3","vj_rayboc/becomehos (3).mp3"}
ENT.B1SoundTbl_CombatIdle = {"vj_rayboc/combat (1).mp3","vj_rayboc/combat (2).mp3","vj_rayboc/combat (3).mp3","vj_rayboc/combat (4).mp3","vj_rayboc/combat (5).mp3","vj_rayboc/combat (6).mp3"}
ENT.B1SoundTbl_FollowPlayer = {"vj_rayboc/follow (1).mp3","vj_rayboc/follow (2).mp3","vj_rayboc/follow (3).mp3"}
ENT.B1SoundTbl_MedicBeforeHeal = {"vj_rayboc/heal (1).mp3","vj_rayboc/heal (2).mp3"} 
ENT.B1SoundTbl_OnGrenadeSight = {"vj_rayboc/hidegrenade (1).mp3","vj_rayboc/hidegrenade (3).mp3","vj_rayboc/hidegrenade (2).mp3","vj_rayboc/hidegrenade (4).mp3","vj_rayboc/hidegrenade (5).mp3"}
ENT.B1SoundTbl_OnKilledEnemy = {"vj_rayboc/kill (1).mp3","vj_rayboc/kill (2).mp3","vj_rayboc/kill (3).mp3"}
ENT.B1SoundTbl_LostEnemy = {"vj_rayboc/losthim (1).mp3","vj_rayboc/losthim (2).mp3","vj_rayboc/losthim (3).mp3"}
ENT.B1SoundTbl_UnFollowPlayer = {"vj_rayboc/nofollow (1).mp3","vj_rayboc/nofollow (2).mp3","vj_rayboc/nofollow (3).mp3"}
ENT.B1SoundTbl_Pain = {"vj_rayboc/pain (1).mp3","vj_rayboc/pain (2).mp3","vj_rayboc/pain (3).mp3","vj_rayboc/pain (4).mp3","vj_rayboc/pain (5).mp3","vj_rayboc/pain (6).mp3","vj_rayboc/pain (7).mp3"}
ENT.B1SoundTbl_DamageByPlayer = {"vj_rayboc/playerdamage (1).mp3","vj_rayboc/playerdamage (2).mp3","vj_rayboc/playerdamage (3).mp3","vj_rayboc/playerdamage (4).mp3"}
ENT.B1SoundTbl_WeaponReload = {"vj_rayboc/reload (1).mp3","vj_rayboc/reload (2).mp3","vj_rayboc/reload (3).mp3","vj_rayboc/reload (4).mp3"}
ENT.B1SoundTbl_Suppressing = {"vj_rayboc/suppress (1).mp3","vj_rayboc/suppress (2).mp3","vj_rayboc/suppress (3).mp3","vj_rayboc/suppress (4).mp3","vj_rayboc/suppress (5).mp3"}


function ENT:CustomInitialize()
	self:SetSkin(math.random(3,4))
	self:SetBodygroup(1,math.random(0,1))
	self:SetBodygroup(2,math.random(3,3))
	self:SetBodygroup(3,math.random(0,0))
	self:SetBodygroup(4,math.random(6,6))
	self:SetBodygroup(5,math.random(1,1))
	if math.random(1,1) == 1 then self.IsMedicSNPC = true end
end

	function ENT:CustomOnPreInitialize()
	local randomvoice = math.random(1,1)
	if randomvoice == 1 then
		self.Race = "B1"
	
		self.SoundTbl_Idle = self.B1SoundTbl_Idle
		self.SoundTbl_LostEnemy = self.B1SoundTbl_LostEnemy
		self.SoundTbl_CombatIdle = self.B1SoundTbl_CombatIdle
		self.SoundTbl_Alert = self.B1SoundTbl_Alert
		self.SoundTbl_AllyDeath = self.B1SoundTbl_AllyDeath
		self.SoundTbl_Suppressing = self.B1SoundTbl_Suppressing
        self.SoundTbl_BecomeEnemyToPlayer = self.B1SoundTbl_BecomeEnemyToPlayer
        self.SoundTbl_MoveOutOfPlayersWay = self.B1SoundTbl_MoveOutOfPlayersWay
        self.SoundTbl_Pain = self.B1SoundTbl_Pain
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
		self.Model = {"models/sentry/sentrycag/eigitalian/sentrychibossmale8.mdl"}
	else
	if randomvoice == 2 then
		self.Race = "B2"
	
        self.SoundTbl_Death = self.B2SoundTbl_Death
		self.SoundTbl_Idle = self.B2SoundTbl_Idle
		self.SoundTbl_IdleDialogueAnswer = self.B2SoundTbl_IdleDialogueAnswer
		self.SoundTbl_LostEnemy = self.B2SoundTbl_LostEnemy
		self.SoundTbl_AllyDeath = self.B2SoundTbl_AllyDeath
		self.SoundTbl_CombatIdle = self.B2SoundTbl_CombatIdle
		self.SoundTbl_Alert = self.B2SoundTbl_Alert
        self.SoundTbl_BecomeEnemyToPlayer = self.B2SoundTbl_BecomeEnemyToPlayer
        self.SoundTbl_MoveOutOfPlayersWay = self.B2SoundTbl_MoveOutOfPlayersWay
        self.SoundTbl_UnFollowPlayer = self.B2SoundTbl_UnFollowPlayer
        self.SoundTbl_Investigate = self.B2SoundTbl_Investigate
        self.SoundTbl_Pain = self.B2SoundTbl_Pain
        self.SoundTbl_IdleDialogue = self.B2SoundTbl_IdleDialogue
        self.SoundTbl_OnPlayerSight = self.B2SoundTbl_OnPlayerSight
        self.SoundTbl_MedicBeforeHeal = self.B2SoundTbl_MedicBeforeHeal
        self.SoundTbl_MedicReceiveHeal = self.B2SoundTbl_MedicReceiveHeal
        self.SoundTbl_FollowPlayer = self.B2SoundTbl_FollowPlayer
        self.SoundTbl_DamageByPlayer = self.B2SoundTbl_DamageByPlayer
		self.SoundTbl_Suppressing = self.B2SoundTbl_Suppressing
		self.SoundTbl_WeaponReload = self.B2SoundTbl_WeaponReload
		self.SoundTbl_OnGrenadeSight = self.B2SoundTbl_OnGrenadeSight
		self.SoundTbl_OnKilledEnemy = self.B2SoundTbl_OnKilledEnemy
		self.SoundTbl_CallForHelp = self.B2SoundTbl_CallForHelp
		self.Model = {"models/sentry/sentrycag/italian/male_08_closed_tie.mdl"}
		end
		end
		end
/*-----------------------------------------------
	*** Copyright (c) 2012-2019 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/