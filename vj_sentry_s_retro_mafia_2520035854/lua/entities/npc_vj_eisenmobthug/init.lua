AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2019 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.StartHealth = 55 -- or you can use a convar: GetConVarNumber("vj_dum_dummy_h")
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

ENT.B1SoundTbl_Alert = {"vj_snmob1/alert (1).mp3","vj_snmob1/alert (2).mp3","vj_snmob1/alert (3).mp3","vj_snmob1/alert (4).mp3","vj_snmob1/alert (5).mp3","vj_snmob1/alert (6).mp3"}
ENT.B1SoundTbl_BecomeEnemyToPlayer = {"vj_snmob1/becomehos (1).mp3","vj_snmob1/becomehos (2).mp3","vj_snmob1/becomehos (3).mp3"}
ENT.B1SoundTbl_MoveOutOfPlayersWay = {"vj_snmob1/bump (1).mp3","vj_snmob1/bump (2).mp3","vj_snmob1/bump (3).mp3","vj_snmob1/bump (4).mp3","vj_snmob1/bump (5).mp3"} 
ENT.B1SoundTbl_Idle = {"vj_snmob1/chat (1).mp3","vj_snmob1/chat (2).mp3","vj_snmob1/chat (3).mp3","vj_snmob1/chat (4).mp3","vj_snmob1/chat (5).mp3","vj_snmob1/chat (6).mp3","vj_snmob1/chat (7).mp3","vj_snmob1/chat (8).mp3","vj_snmob1/chat (9).mp3","vj_snmob1/chat (10).mp3"}
ENT.B1SoundTbl_CombatIdle = {"vj_snmob1/combat (1).mp3","vj_snmob1/combat (2).mp3","vj_snmob1/combat (3).mp3","vj_snmob1/combat (4).mp3","vj_snmob1/combat (5).mp3","vj_snmob1/combat (6).mp3","vj_snmob1/combat (7).mp3","vj_snmob1/combat (8).mp3"}
ENT.B1SoundTbl_FollowPlayer = {"vj_snmob1/follow (1).mp3","vj_snmob1/follow (2).mp3","vj_snmob1/follow (3).mp3","vj_snmob1/follow (4).mp3","vj_snmob1/follow (5).mp3"}
ENT.B1SoundTbl_MedicReceiveHeal = {"vj_snmob1/gotmedic (1).mp3","vj_snmob1/gotmedic (2).mp3"}
ENT.B1SoundTbl_MedicBeforeHeal = {"vj_snmob1/heal (1).mp3","vj_snmob1/heal (2).mp3","vj_snmob1/heal (3).mp3"} 
ENT.B1SoundTbl_OnPlayerSight = {"vj_snmob1/hi (1).mp3","vj_snmob1/hi (2).mp3"}
ENT.B1SoundTbl_OnGrenadeSight = {"vj_snmob1/hidegrenade (1).mp3","vj_snmob1/hidegrenade (3).mp3","vj_snmob1/hidegrenade (2).mp3","vj_snmob1/hidegrenade (4).mp3","vj_snmob1/hidegrenade (5).mp3"}
ENT.B1SoundTbl_OnKilledEnemy = {"vj_snmob1/kill (1).mp3","vj_snmob1/kill (2).mp3","vj_snmob1/kill (3).mp3","vj_snmob1/kill (4).mp3","vj_snmob1/kill (5).mp3"}
ENT.B1SoundTbl_LostEnemy = {"vj_snmob1/losthim (1).mp3","vj_snmob1/losthim (2).mp3","vj_snmob1/losthim (3).mp3"}
ENT.B1SoundTbl_UnFollowPlayer = {"vj_snmob1/nofollow (1).mp3","vj_snmob1/nofollow (2).mp3","vj_snmob1/nofollow (3).mp3","vj_snmob1/nofollow (4).mp3"}
ENT.B1SoundTbl_Pain = {"vj_snmob1/pain (1).mp3","vj_snmob1/pain (2).mp3","vj_snmob1/pain (3).mp3","vj_snmob1/pain (4).mp3","vj_snmob1/pain (5).mp3","vj_snmob1/pain (6).mp3","vj_snmob1/pain (7).mp3","vj_snmob1/pain (8).mp3"}
ENT.B1SoundTbl_DamageByPlayer = {"vj_snmob1/playerdamage (1).mp3","vj_snmob1/playerdamage (2).mp3","vj_snmob1/playerdamage (3).mp3","vj_snmob1/playerdamage (4).mp3"}
ENT.B1SoundTbl_WeaponReload = {"vj_snmob1/reload (1).mp3","vj_snmob1/reload (2).mp3","vj_snmob1/reload (3).mp3","vj_snmob1/reload (4).mp3","vj_snmob1/reload (5).mp3","vj_snmob1/reload (6).mp3"}
ENT.B1SoundTbl_Suppressing = {"vj_snmob1/suppress (1).mp3","vj_snmob1/suppress (2).mp3","vj_snmob1/suppress (3).mp3","vj_snmob1/suppress (4).mp3","vj_snmob1/suppress (5).mp3"}

ENT.B2SoundTbl_Alert = {"vj_snmob2/alert (1).mp3","vj_snmob2/alert (2).mp3","vj_snmob2/alert (3).mp3","vj_snmob2/alert (4).mp3","vj_snmob2/alert (5).mp3","vj_snmob2/alert (6).mp3"}
ENT.B2SoundTbl_BecomeEnemyToPlayer = {"vj_snmob2/becomehos (1).mp3","vj_snmob2/becomehos (2).mp3","vj_snmob2/becomehos (3).mp3","vj_snmob2/becomehos (4).mp3"}
ENT.B2SoundTbl_MoveOutOfPlayersWay = {"vj_snmob2/bump (1).mp3","vj_snmob2/bump (2).mp3","vj_snmob2/bump (3).mp3","vj_snmob2/bump (4).mp3"} 
ENT.B2SoundTbl_Idle = {"vj_snmob2/chat (1).mp3","vj_snmob2/chat (2).mp3","vj_snmob2/chat (3).mp3","vj_snmob2/chat (4).mp3","vj_snmob2/chat (5).mp3","vj_snmob2/chat (6).mp3","vj_snmob2/chat (7).mp3","vj_snmob2/chat (8).mp3","vj_snmob2/chat (9).mp3","vj_snmob2/chat (10).mp3"}
ENT.B2SoundTbl_CombatIdle = {"vj_snmob2/combat (1).mp3","vj_snmob2/combat (2).mp3","vj_snmob2/combat (3).mp3","vj_snmob2/combat (4).mp3","vj_snmob2/combat (5).mp3","vj_snmob2/combat (6).mp3","vj_snmob2/combat (7).mp3","vj_snmob2/combat (8).mp3","vj_snmob2/combat (9).mp3","vj_snmob2/combat (10).mp3","vj_snmob2/combat (11).mp3"}
ENT.B2SoundTbl_FollowPlayer = {"vj_snmob2/follow (1).mp3","vj_snmob2/follow (2).mp3","vj_snmob2/follow (3).mp3","vj_snmob2/follow (4).mp3","vj_snmob2/follow (5).mp3"}
ENT.B2SoundTbl_MedicReceiveHeal = {"vj_snmob2/gotmedic (1).mp3","vj_snmob2/gotmedic (2).mp3"}
ENT.B2SoundTbl_MedicBeforeHeal = {"vj_snmob2/heal (1).mp3","vj_snmob2/heal (2).mp3","vj_snmob2/heal (3).mp3"} 
ENT.B2SoundTbl_OnPlayerSight = {"vj_snmob2/hi (1).mp3","vj_snmob2/hi (2).mp3"}
ENT.B2SoundTbl_OnGrenadeSight = {"vj_snmob2/hidegrenade (1).mp3","vj_snmob2/hidegrenade (3).mp3","vj_snmob2/hidegrenade (2).mp3","vj_snmob2/hidegrenade (4).mp3"}
ENT.B2SoundTbl_OnKilledEnemy = {"vj_snmob2/kill (1).mp3","vj_snmob2/kill (2).mp3","vj_snmob2/kill (3).mp3","vj_snmob2/kill (4).mp3","vj_snmob2/kill (5).mp3"}
ENT.B2SoundTbl_LostEnemy = {"vj_snmob2/losthim (1).mp3","vj_snmob2/losthim (2).mp3","vj_snmob2/losthim (3).mp3"}
ENT.B2SoundTbl_UnFollowPlayer = {"vj_snmob2/nofollow (1).mp3","vj_snmob2/nofollow (2).mp3","vj_snmob2/nofollow (3).mp3","vj_snmob2/nofollow (4).mp3"}
ENT.B2SoundTbl_Pain = {"vj_snmob2/pain (1).mp3","vj_snmob2/pain (2).mp3","vj_snmob2/pain (3).mp3","vj_snmob2/pain (4).mp3","vj_snmob2/pain (5).mp3","vj_snmob2/pain (6).mp3","vj_snmob2/pain (7).mp3","vj_snmob2/pain (8).mp3"}
ENT.B2SoundTbl_DamageByPlayer = {"vj_snmob2/playerdamage (1).mp3","vj_snmob2/playerdamage (2).mp3","vj_snmob2/playerdamage (3).mp3","vj_snmob2/playerdamage (4).mp3","vj_snmob2/playerdamage (5).mp3","vj_snmob2/playerdamage (6).mp3","vj_snmob2/playerdamage (7).mp3","vj_snmob2/playerdamage (8).mp3"}
ENT.B2SoundTbl_WeaponReload = {"vj_snmob2/reload (1).mp3","vj_snmob2/reload (2).mp3","vj_snmob2/reload (3).mp3","vj_snmob2/reload (4).mp3","vj_snmob2/reload (5).mp3","vj_snmob2/reload (6).mp3"}
ENT.B2SoundTbl_Suppressing = {"vj_snmob2/suppress (1).mp3","vj_snmob2/suppress (2).mp3","vj_snmob2/suppress (3).mp3","vj_snmob2/suppress (4).mp3","vj_snmob2/suppress (5).mp3"}

ENT.B3SoundTbl_Alert = {"vj_snmob3/alert (1).mp3","vj_snmob3/alert (2).mp3","vj_snmob3/alert (3).mp3","vj_snmob3/alert (4).mp3","vj_snmob3/alert (5).mp3","vj_snmob3/alert (6).mp3"}
ENT.B3SoundTbl_BecomeEnemyToPlayer = {"vj_snmob3/becomehos (1).mp3","vj_snmob3/becomehos (2).mp3","vj_snmob3/becomehos (3).mp3"}
ENT.B3SoundTbl_MoveOutOfPlayersWay = {"vj_snmob3/bump (1).mp3","vj_snmob3/bump (2).mp3","vj_snmob3/bump (3).mp3","vj_snmob3/bump (4).mp3","vj_snmob3/bump (5).mp3"} 
ENT.B3SoundTbl_CombatIdle = {"vj_snmob3/combat (1).mp3","vj_snmob3/combat (2).mp3","vj_snmob3/combat (3).mp3","vj_snmob3/combat (4).mp3","vj_snmob3/combat (5).mp3","vj_snmob3/combat (6).mp3","vj_snmob3/combat (7).mp3","vj_snmob3/combat (8).mp3"}
ENT.B3SoundTbl_FollowPlayer = {"vj_snmob3/follow (1).mp3","vj_snmob3/follow (2).mp3"}
ENT.B3SoundTbl_MedicReceiveHeal = {"vj_snmob3/gotmedic (1).mp3","vj_snmob3/gotmedic (2).mp3"}
ENT.B3SoundTbl_MedicBeforeHeal = {"vj_snmob3/heal (1).mp3","vj_snmob3/heal (2).mp3"} 
ENT.B3SoundTbl_OnPlayerSight = {"vj_snmob3/hi (1).mp3","vj_snmob3/hi (2).mp3"}
ENT.B3SoundTbl_OnGrenadeSight = {"vj_snmob3/hidegrenade (1).mp3","vj_snmob3/hidegrenade (3).mp3","vj_snmob3/hidegrenade (2).mp3","vj_snmob3/hidegrenade (4).mp3","vj_snmob3/hidegrenade (5).mp3"}
ENT.B3SoundTbl_OnKilledEnemy = {"vj_snmob3/kill (1).mp3","vj_snmob3/kill (2).mp3","vj_snmob3/kill (3).mp3"}
ENT.B3SoundTbl_LostEnemy = {"vj_snmob3/losthim (1).mp3","vj_snmob3/losthim (2).mp3","vj_snmob3/losthim (3).mp3"}
ENT.B3SoundTbl_UnFollowPlayer = {"vj_snmob3/nofollow (1).mp3","vj_snmob3/nofollow (2).mp3","vj_snmob3/nofollow (3).mp3","vj_snmob3/nofollow (4).mp3"}
ENT.B3SoundTbl_Pain = {"vj_snmob3/pain (1).mp3","vj_snmob3/pain (2).mp3","vj_snmob3/pain (3).mp3","vj_snmob3/pain (4).mp3","vj_snmob3/pain (5).mp3","vj_snmob3/pain (6).mp3"}
ENT.B3SoundTbl_DamageByPlayer = {"vj_snmob3/playerdamage (1).mp3","vj_snmob3/playerdamage (2).mp3","vj_snmob3/playerdamage (3).mp3","vj_snmob3/playerdamage (4).mp3","vj_snmob3/playerdamage (5).mp3","vj_snmob3/playerdamage (6).mp3"}
ENT.B3SoundTbl_WeaponReload = {"vj_snmob3/reload (1).mp3","vj_snmob3/reload (2).mp3","vj_snmob3/reload (3).mp3","vj_snmob3/reload (4).mp3","vj_snmob3/reload (5).mp3"}
ENT.B3SoundTbl_Suppressing = {"vj_snmob3/suppress (1).mp3","vj_snmob3/suppress (2).mp3","vj_snmob3/suppress (3).mp3","vj_snmob3/suppress (4).mp3","vj_snmob3/suppress (5).mp3"}

ENT.B4SoundTbl_Alert = {"vj_snmob4/alert (1).mp3","vj_snmob4/alert (2).mp3","vj_snmob4/alert (3).mp3","vj_snmob4/alert (4).mp3","vj_snmob4/alert (5).mp3","vj_snmob4/alert (6).mp3"}
ENT.B4SoundTbl_BecomeEnemyToPlayer = {"vj_snmob4/becomehos (1).mp3","vj_snmob4/becomehos (2).mp3","vj_snmob4/becomehos (3).mp3"}
ENT.B4SoundTbl_MoveOutOfPlayersWay = {"vj_snmob4/bump (1).mp3","vj_snmob4/bump (2).mp3","vj_snmob4/bump (3).mp3","vj_snmob4/bump (4).mp3","vj_snmob4/bump (5).mp3"} 
ENT.B4SoundTbl_CombatIdle = {"vj_snmob4/combat (1).mp3","vj_snmob4/combat (2).mp3","vj_snmob4/combat (3).mp3","vj_snmob4/combat (4).mp3","vj_snmob4/combat (5).mp3","vj_snmob4/combat (6).mp3","vj_snmob4/combat (7).mp3","vj_snmob4/combat (8).mp3"}
ENT.B4SoundTbl_FollowPlayer = {"vj_snmob4/follow (1).mp3","vj_snmob4/follow (2).mp3"}
ENT.B4SoundTbl_MedicReceiveHeal = {"vj_snmob4/gotmedic (1).mp3"}
ENT.B4SoundTbl_MedicBeforeHeal = {"vj_snmob4/heal (1).mp3"} 
ENT.B4SoundTbl_OnPlayerSight = {"vj_snmob4/hi (1).mp3","vj_snmob4/hi (2).mp3"}
ENT.B4SoundTbl_OnGrenadeSight = {"vj_snmob4/hidegrenade (1).mp3","vj_snmob4/hidegrenade (3).mp3","vj_snmob4/hidegrenade (2).mp3","vj_snmob4/hidegrenade (4).mp3","vj_snmob4/hidegrenade (5).mp3"}
ENT.B4SoundTbl_OnKilledEnemy = {"vj_snmob4/kill (1).mp3","vj_snmob4/kill (2).mp3","vj_snmob4/kill (3).mp3"}
ENT.B4SoundTbl_LostEnemy = {"vj_snmob4/losthim (1).mp3","vj_snmob4/losthim (2).mp3","vj_snmob4/losthim (3).mp3"}
ENT.B4SoundTbl_UnFollowPlayer = {"vj_snmob4/nofollow (1).mp3","vj_snmob4/nofollow (2).mp3"}
ENT.B4SoundTbl_Pain = {"vj_snmob4/pain (1).mp3","vj_snmob4/pain (2).mp3","vj_snmob4/pain (3).mp3","vj_snmob4/pain (4).mp3","vj_snmob4/pain (5).mp3","vj_snmob4/pain (6).mp3","vj_snmob4/pain (7).mp3"}
ENT.B4SoundTbl_DamageByPlayer = {"vj_snmob4/playerdamage (1).mp3","vj_snmob4/playerdamage (2).mp3","vj_snmob4/playerdamage (3).mp3","vj_snmob4/playerdamage (4).mp3"}
ENT.B4SoundTbl_WeaponReload = {"vj_snmob4/reload (1).mp3","vj_snmob4/reload (2).mp3","vj_snmob4/reload (3).mp3","vj_snmob4/reload (4).mp3","vj_snmob4/reload (5).mp3"}
ENT.B4SoundTbl_Suppressing = {"vj_snmob4/suppress (1).mp3","vj_snmob4/suppress (2).mp3","vj_snmob4/suppress (3).mp3","vj_snmob4/suppress (4).mp3","vj_snmob4/suppress (5).mp3"}

ENT.B5SoundTbl_Alert = {"vj_snmob5/alert (1).mp3","vj_snmob5/alert (2).mp3","vj_snmob5/alert (3).mp3","vj_snmob5/alert (4).mp3","vj_snmob5/alert (5).mp3","vj_snmob5/alert (6).mp3"}
ENT.B5SoundTbl_BecomeEnemyToPlayer = {"vj_snmob5/becomehos (1).mp3","vj_snmob5/becomehos (2).mp3","vj_snmob5/becomehos (3).mp3"}
ENT.B5SoundTbl_MoveOutOfPlayersWay = {"vj_snmob5/bump (1).mp3","vj_snmob5/bump (2).mp3","vj_snmob5/bump (3).mp3","vj_snmob5/bump (4).mp3","vj_snmob5/bump (5).mp3"} 
ENT.B5SoundTbl_Idle = {"vj_snmob5/chat (1).mp3","vj_snmob5/chat (2).mp3","vj_snmob5/chat (3).mp3","vj_snmob5/chat (4).mp3","vj_snmob5/chat (5).mp3","vj_snmob5/chat (6).mp3","vj_snmob5/chat (7).mp3","vj_snmob5/chat (8).mp3","vj_snmob5/chat (9).mp3","vj_snmob5/chat (10).mp3"}
ENT.B5SoundTbl_CombatIdle = {"vj_snmob5/combat (1).mp3","vj_snmob5/combat (2).mp3","vj_snmob5/combat (3).mp3","vj_snmob5/combat (4).mp3","vj_snmob5/combat (5).mp3","vj_snmob5/combat (6).mp3","vj_snmob5/combat (7).mp3","vj_snmob5/combat (8).mp3"}
ENT.B5SoundTbl_FollowPlayer = {"vj_snmob5/follow (1).mp3","vj_snmob5/follow (2).mp3","vj_snmob5/follow (3).mp3","vj_snmob5/follow (4).mp3","vj_snmob5/follow (5).mp3","vj_snmob5/follow (6).mp3"}
ENT.B5SoundTbl_MedicReceiveHeal = {"vj_snmob5/gotmedic (1).mp3","vj_snmob5/gotmedic (2).mp3","vj_snmob5/gotmedic (3).mp3"}
ENT.B5SoundTbl_MedicBeforeHeal = {"vj_snmob5/heal (1).mp3","vj_snmob5/heal (2).mp3","vj_snmob5/heal (3).mp3"} 
ENT.B5SoundTbl_OnPlayerSight = {"vj_snmob5/hi (1).mp3","vj_snmob5/hi (2).mp3"}
ENT.B5SoundTbl_OnGrenadeSight = {"vj_snmob5/hidegrenade (1).mp3","vj_snmob5/hidegrenade (3).mp3","vj_snmob5/hidegrenade (2).mp3","vj_snmob5/hidegrenade (4).mp3","vj_snmob5/hidegrenade (5).mp3"}
ENT.B5SoundTbl_Investigate = {"vj_snmob5/invest (1).mp3","vj_snmob5/invest (2).mp3","vj_snmob5/invest (3).mp3","vj_snmob5/invest (4).mp3","vj_snmob5/invest (5).mp3","vj_snmob5/invest (6).mp3"}
ENT.B5SoundTbl_OnKilledEnemy = {"vj_snmob5/kill (1).mp3","vj_snmob5/kill (2).mp3","vj_snmob5/kill (3).mp3","vj_snmob5/kill (4).mp3","vj_snmob5/kill (5).mp3","vj_snmob5/kill (6).mp3"}
ENT.B5SoundTbl_LostEnemy = {"vj_snmob5/losthim (1).mp3","vj_snmob5/losthim (2).mp3","vj_snmob5/losthim (3).mp3"}
ENT.B5SoundTbl_UnFollowPlayer = {"vj_snmob5/nofollow (1).mp3","vj_snmob5/nofollow (2).mp3","vj_snmob5/nofollow (3).mp3","vj_snmob5/nofollow (4).mp3","vj_snmob5/nofollow (5).mp3","vj_snmob5/nofollow (6).mp3"}
ENT.B5SoundTbl_Pain = {"vj_snmob5/pain (1).mp3","vj_snmob5/pain (2).mp3","vj_snmob5/pain (3).mp3","vj_snmob5/pain (4).mp3","vj_snmob5/pain (5).mp3","vj_snmob5/pain (6).mp3","vj_snmob5/pain (7).mp3","vj_snmob5/pain (8).mp3"}
ENT.B5SoundTbl_DamageByPlayer = {"vj_snmob5/playerdamage (1).mp3","vj_snmob5/playerdamage (2).mp3","vj_snmob5/playerdamage (3).mp3","vj_snmob5/playerdamage (4).mp3","vj_snmob5/playerdamage (5).mp3","vj_snmob5/playerdamage (6).mp3"}
ENT.B5SoundTbl_WeaponReload = {"vj_snmob5/reload (1).mp3","vj_snmob5/reload (2).mp3","vj_snmob5/reload (3).mp3","vj_snmob5/reload (4).mp3","vj_snmob5/reload (5).mp3","vj_snmob5/reload (6).mp3"}
ENT.B5SoundTbl_Suppressing = {"vj_snmob5/suppress (1).mp3","vj_snmob5/suppress (2).mp3","vj_snmob5/suppress (3).mp3","vj_snmob5/suppress (4).mp3","vj_snmob5/suppress (5).mp3","vj_snmob5/suppress (6).mp3"}

ENT.B6SoundTbl_Alert = {"vj_snmob6/alert (1).mp3","vj_snmob6/alert (2).mp3","vj_snmob6/alert (3).mp3","vj_snmob6/alert (4).mp3","vj_snmob6/alert (5).mp3","vj_snmob6/alert (6).mp3"}
ENT.B6SoundTbl_BecomeEnemyToPlayer = {"vj_snmob6/becomehos (1).mp3","vj_snmob6/becomehos (2).mp3","vj_snmob6/becomehos (3).mp3"}
ENT.B6SoundTbl_MoveOutOfPlayersWay = {"vj_snmob6/bump (1).mp3","vj_snmob6/bump (2).mp3","vj_snmob6/bump (3).mp3","vj_snmob6/bump (4).mp3","vj_snmob6/bump (5).mp3"} 
ENT.B6SoundTbl_Idle = {"vj_snmob6/chat (1).mp3","vj_snmob6/chat (2).mp3","vj_snmob6/chat (3).mp3","vj_snmob6/chat (4).mp3","vj_snmob6/chat (5).mp3","vj_snmob6/chat (6).mp3","vj_snmob6/chat (7).mp3","vj_snmob6/chat (8).mp3","vj_snmob6/chat (9).mp3","vj_snmob6/chat (10).mp3"}
ENT.B6SoundTbl_CombatIdle = {"vj_snmob6/combat (1).mp3","vj_snmob6/combat (2).mp3","vj_snmob6/combat (3).mp3","vj_snmob6/combat (4).mp3","vj_snmob6/combat (5).mp3","vj_snmob6/combat (6).mp3","vj_snmob6/combat (7).mp3","vj_snmob6/combat (8).mp3"}
ENT.B6SoundTbl_FollowPlayer = {"vj_snmob6/follow (1).mp3","vj_snmob6/follow (2).mp3","vj_snmob6/follow (3).mp3","vj_snmob6/follow (4).mp3","vj_snmob6/follow (5).mp3","vj_snmob6/follow (6).mp3"}
ENT.B6SoundTbl_MedicReceiveHeal = {"vj_snmob6/gotmedic (1).mp3","vj_snmob6/gotmedic (2).mp3"}
ENT.B6SoundTbl_MedicBeforeHeal = {"vj_snmob6/heal (1).mp3","vj_snmob6/heal (2).mp3"} 
ENT.B6SoundTbl_OnPlayerSight = {"vj_snmob6/hi (1).mp3","vj_snmob6/hi (2).mp3"}
ENT.B6SoundTbl_OnGrenadeSight = {"vj_snmob6/hidegrenade (1).mp3","vj_snmob6/hidegrenade (3).mp3","vj_snmob6/hidegrenade (2).mp3","vj_snmob6/hidegrenade (4).mp3"}
ENT.B6SoundTbl_Investigate = {"vj_snmob6/invest (1).mp3","vj_snmob6/invest (2).mp3","vj_snmob6/invest (3).mp3","vj_snmob6/invest (4).mp3","vj_snmob6/invest (5).mp3"}
ENT.B6SoundTbl_OnKilledEnemy = {"vj_snmob6/kill (1).mp3","vj_snmob6/kill (2).mp3","vj_snmob6/kill (3).mp3","vj_snmob6/kill (4).mp3","vj_snmob6/kill (5).mp3"}
ENT.B6SoundTbl_LostEnemy = {"vj_snmob6/losthim (1).mp3","vj_snmob6/losthim (2).mp3","vj_snmob6/losthim (3).mp3"}
ENT.B6SoundTbl_UnFollowPlayer = {"vj_snmob6/nofollow (1).mp3","vj_snmob6/nofollow (2).mp3","vj_snmob6/nofollow (3).mp3","vj_snmob6/nofollow (4).mp3","vj_snmob6/nofollow (5).mp3","vj_snmob6/nofollow (6).mp3"}
ENT.B6SoundTbl_Pain = {"vj_snmob6/pain (1).mp3","vj_snmob6/pain (2).mp3","vj_snmob6/pain (3).mp3","vj_snmob6/pain (4).mp3","vj_snmob6/pain (5).mp3","vj_snmob6/pain (6).mp3","vj_snmob6/pain (7).mp3","vj_snmob6/pain (8).mp3"}
ENT.B6SoundTbl_DamageByPlayer = {"vj_snmob6/playerdamage (1).mp3","vj_snmob6/playerdamage (2).mp3","vj_snmob6/playerdamage (3).mp3","vj_snmob6/playerdamage (4).mp3","vj_snmob6/playerdamage (5).mp3","vj_snmob6/playerdamage (6).mp3"}
ENT.B6SoundTbl_WeaponReload = {"vj_snmob6/reload (1).mp3","vj_snmob6/reload (2).mp3","vj_snmob6/reload (3).mp3","vj_snmob6/reload (4).mp3","vj_snmob6/reload (5).mp3","vj_snmob6/reload (6).mp3"}
ENT.B6SoundTbl_Suppressing = {"vj_snmob6/suppress (1).mp3","vj_snmob6/suppress (2).mp3","vj_snmob6/suppress (3).mp3","vj_snmob6/suppress (4).mp3","vj_snmob6/suppress (5).mp3"}

ENT.B7SoundTbl_Alert = {"vj_snmoble/alert (1).mp3","vj_snmoble/alert (2).mp3","vj_snmoble/alert (3).mp3","vj_snmoble/alert (4).mp3","vj_snmoble/alert (5).mp3","vj_snmoble/alert (6).mp3","vj_snmoble/alert (7).mp3"}
ENT.B7SoundTbl_BecomeEnemyToPlayer = {"vj_snmoble/becomehos (1).mp3","vj_snmoble/becomehos (2).mp3","vj_snmoble/becomehos (3).mp3"}
ENT.B7SoundTbl_MoveOutOfPlayersWay = {"vj_snmoble/bump (1).mp3","vj_snmoble/bump (2).mp3","vj_snmoble/bump (3).mp3","vj_snmoble/bump (4).mp3","vj_snmoble/bump (5).mp3"} 
ENT.B7SoundTbl_Idle = {"vj_snmoble/chat (1).mp3","vj_snmoble/chat (2).mp3","vj_snmoble/chat (3).mp3","vj_snmoble/chat (4).mp3","vj_snmoble/chat (5).mp3","vj_snmoble/chat (6).mp3","vj_snmoble/chat (7).mp3","vj_snmoble/chat (8).mp3","vj_snmoble/chat (9).mp3","vj_snmoble/chat (10).mp3","vj_snmoble/chat (11).mp3"}
ENT.B7SoundTbl_CombatIdle = {"vj_snmoble/combat (1).mp3","vj_snmoble/combat (2).mp3","vj_snmoble/combat (3).mp3","vj_snmoble/combat (4).mp3","vj_snmoble/combat (5).mp3","vj_snmoble/combat (6).mp3","vj_snmoble/combat (7).mp3","vj_snmoble/combat (8).mp3"}
ENT.B7SoundTbl_FollowPlayer = {"vj_snmoble/follow (1).mp3","vj_snmoble/follow (2).mp3","vj_snmoble/follow (3).mp3","vj_snmoble/follow (4).mp3","vj_snmoble/follow (5).mp3"}
ENT.B7SoundTbl_MedicReceiveHeal = {"vj_snmoble/gotmedic (1).mp3","vj_snmoble/gotmedic (2).mp3"}
ENT.B7SoundTbl_MedicBeforeHeal = {"vj_snmoble/heal (1).mp3","vj_snmoble/heal (2).mp3","vj_snmoble/heal (3).mp3"} 
ENT.B7SoundTbl_OnPlayerSight = {"vj_snmoble/hi (1).mp3","vj_snmoble/hi (2).mp3","vj_snmoble/hi (3).mp3"}
ENT.B7SoundTbl_OnGrenadeSight = {"vj_snmoble/hidegrenade (1).mp3","vj_snmoble/hidegrenade (3).mp3","vj_snmoble/hidegrenade (2).mp3","vj_snmoble/hidegrenade (4).mp3","vj_snmoble/hidegrenade (5).mp3"}
ENT.B7SoundTbl_Investigate = {"vj_snmoble/invest (1).mp3","vj_snmoble/invest (2).mp3","vj_snmoble/invest (3).mp3","vj_snmoble/invest (4).mp3","vj_snmoble/invest (5).mp3","vj_snmoble/invest (6).mp3"}
ENT.B7SoundTbl_OnKilledEnemy = {"vj_snmoble/kill (1).mp3","vj_snmoble/kill (2).mp3","vj_snmoble/kill (3).mp3","vj_snmoble/kill (4).mp3","vj_snmoble/kill (5).mp3","vj_snmoble/kill (6).mp3"}
ENT.B7SoundTbl_LostEnemy = {"vj_snmoble/losthim (1).mp3","vj_snmoble/losthim (2).mp3","vj_snmoble/losthim (3).mp3"}
ENT.B7SoundTbl_UnFollowPlayer = {"vj_snmoble/nofollow (1).mp3","vj_snmoble/nofollow (2).mp3","vj_snmoble/nofollow (3).mp3","vj_snmoble/nofollow (4).mp3","vj_snmoble/nofollow (5).mp3","vj_snmoble/nofollow (6).mp3"}
ENT.B7SoundTbl_Pain = {"vj_snmoble/pain (1).mp3","vj_snmoble/pain (2).mp3","vj_snmoble/pain (3).mp3","vj_snmoble/pain (4).mp3","vj_snmoble/pain (5).mp3","vj_snmoble/pain (6).mp3","vj_snmoble/pain (7).mp3","vj_snmoble/pain (8).mp3"}
ENT.B7SoundTbl_DamageByPlayer = {"vj_snmoble/playerdamage (1).mp3","vj_snmoble/playerdamage (2).mp3","vj_snmoble/playerdamage (3).mp3","vj_snmoble/playerdamage (4).mp3","vj_snmoble/playerdamage (5).mp3","vj_snmoble/playerdamage (6).mp3"}
ENT.B7SoundTbl_WeaponReload = {"vj_snmoble/reload (1).mp3","vj_snmoble/reload (2).mp3","vj_snmoble/reload (3).mp3","vj_snmoble/reload (4).mp3","vj_snmoble/reload (5).mp3","vj_snmoble/reload (6).mp3"}
ENT.B7SoundTbl_Suppressing = {"vj_snmoble/suppress (1).mp3","vj_snmoble/suppress (2).mp3","vj_snmoble/suppress (3).mp3","vj_snmoble/suppress (4).mp3","vj_snmoble/suppress (5).mp3"}


function ENT:CustomInitialize()
	self:SetSkin(math.random(0,7))
	self:SetBodygroup(1,math.random(0,2))
	self:SetBodygroup(3,math.random(0,2))
	self:SetBodygroup(4,math.random(1,5))
   local hands = math.random(1,6)
        if hands == 1 then
self:SetBodygroup(2,0)
self:SetBodygroup(5,0)	
	elseif hands == 2 then
self:SetBodygroup(2,1)
self:SetBodygroup(5,0)	
    elseif hands == 3 then
self:SetBodygroup(2,2)
self:SetBodygroup(5,0)	
    elseif hands == 4 then
self:SetBodygroup(2,3)
self:SetBodygroup(5,1)	
    elseif hands == 5 then
self:SetBodygroup(2,4)
self:SetBodygroup(5,1)	
    elseif hands == 6 then
self:SetBodygroup(2,5)
self:SetBodygroup(5,1)	
       end   
	   end

function ENT:CustomOnPreInitialize()
	local randomvoice = math.random(1,7)
	if randomvoice == 1 then
		self.Race = "B1"
	
		self.SoundTbl_Idle = self.B1SoundTbl_Idle
		self.SoundTbl_LostEnemy = self.B1SoundTbl_LostEnemy
		self.SoundTbl_CombatIdle = self.B1SoundTbl_CombatIdle
        self.SoundTbl_Pain = self.B1SoundTbl_Pain
		self.SoundTbl_Alert = self.B1SoundTbl_Alert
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
		self.Model = {"models/sentry/sentrycag/eigitalian/sentrychibossmale2.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale4.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale6.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale7.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale9.mdl"}
	else
	if randomvoice == 2 then
		self.Race = "B2"
	
		self.SoundTbl_Idle = self.B2SoundTbl_Idle
		self.SoundTbl_IdleDialogueAnswer = self.B2SoundTbl_IdleDialogueAnswer
		self.SoundTbl_LostEnemy = self.B2SoundTbl_LostEnemy
		self.SoundTbl_AllyDeath = self.B2SoundTbl_AllyDeath
		self.SoundTbl_CombatIdle = self.B2SoundTbl_CombatIdle
        self.SoundTbl_Pain = self.B2SoundTbl_Pain
		self.SoundTbl_Alert = self.B2SoundTbl_Alert
        self.SoundTbl_BecomeEnemyToPlayer = self.B2SoundTbl_BecomeEnemyToPlayer
        self.SoundTbl_MoveOutOfPlayersWay = self.B2SoundTbl_MoveOutOfPlayersWay
        self.SoundTbl_UnFollowPlayer = self.B2SoundTbl_UnFollowPlayer
        self.SoundTbl_Investigate = self.B2SoundTbl_Investigate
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
		self.Model = {"models/sentry/sentrycag/eigitalian/sentrychibossmale2.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale4.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale6.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale7.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale9.mdl"}
		end
		if randomvoice == 3 then
		self.Race = "B3"
	
		self.SoundTbl_Idle = self.B3SoundTbl_Idle
		self.SoundTbl_IdleDialogueAnswer = self.B3SoundTbl_IdleDialogueAnswer
		self.SoundTbl_LostEnemy = self.B3SoundTbl_LostEnemy
		self.SoundTbl_AllyDeath = self.B3SoundTbl_AllyDeath
		self.SoundTbl_CombatIdle = self.B3SoundTbl_CombatIdle
        self.SoundTbl_Pain = self.B3SoundTbl_Pain
		self.SoundTbl_Alert = self.B3SoundTbl_Alert
        self.SoundTbl_BecomeEnemyToPlayer = self.B3SoundTbl_BecomeEnemyToPlayer
        self.SoundTbl_MoveOutOfPlayersWay = self.B3SoundTbl_MoveOutOfPlayersWay
        self.SoundTbl_UnFollowPlayer = self.B3SoundTbl_UnFollowPlayer
        self.SoundTbl_Investigate = self.B3SoundTbl_Investigate
        self.SoundTbl_IdleDialogue = self.B3SoundTbl_IdleDialogue
        self.SoundTbl_OnPlayerSight = self.B3SoundTbl_OnPlayerSight
        self.SoundTbl_MedicBeforeHeal = self.B3SoundTbl_MedicBeforeHeal
        self.SoundTbl_MedicReceiveHeal = self.B3SoundTbl_MedicReceiveHeal
        self.SoundTbl_FollowPlayer = self.B3SoundTbl_FollowPlayer
        self.SoundTbl_DamageByPlayer = self.B3SoundTbl_DamageByPlayer
		self.SoundTbl_Suppressing = self.B3SoundTbl_Suppressing
		self.SoundTbl_WeaponReload = self.B3SoundTbl_WeaponReload
		self.SoundTbl_OnGrenadeSight = self.B3SoundTbl_OnGrenadeSight
		self.SoundTbl_OnKilledEnemy = self.B3SoundTbl_OnKilledEnemy
		self.SoundTbl_CallForHelp = self.B3SoundTbl_CallForHelp
		self.Model = {"models/sentry/sentrycag/eigitalian/sentrychibossmale2.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale4.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale6.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale7.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale9.mdl"}
		end
		if randomvoice == 4 then
		self.Race = "B4"
	
		self.SoundTbl_Idle = self.B4SoundTbl_Idle
		self.SoundTbl_IdleDialogueAnswer = self.B4SoundTbl_IdleDialogueAnswer
		self.SoundTbl_LostEnemy = self.B4SoundTbl_LostEnemy
		self.SoundTbl_AllyDeath = self.B4SoundTbl_AllyDeath
		self.SoundTbl_CombatIdle = self.B4SoundTbl_CombatIdle
		self.SoundTbl_Alert = self.B4SoundTbl_Alert
        self.SoundTbl_BecomeEnemyToPlayer = self.B4SoundTbl_BecomeEnemyToPlayer
        self.SoundTbl_MoveOutOfPlayersWay = self.B4SoundTbl_MoveOutOfPlayersWay
        self.SoundTbl_Pain = self.B4SoundTbl_Pain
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
		self.Model = {"models/sentry/sentrycag/eigitalian/sentrychibossmale2.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale4.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale6.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale7.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale9.mdl"}
		end	
		if randomvoice == 5 then
		self.Race = "B5"
	
		self.SoundTbl_Idle = self.B5SoundTbl_Idle
		self.SoundTbl_IdleDialogueAnswer = self.B5SoundTbl_IdleDialogueAnswer
		self.SoundTbl_LostEnemy = self.B5SoundTbl_LostEnemy
		self.SoundTbl_AllyDeath = self.B5SoundTbl_AllyDeath
		self.SoundTbl_CombatIdle = self.B5SoundTbl_CombatIdle
        self.SoundTbl_Pain = self.B5SoundTbl_Pain
		self.SoundTbl_Alert = self.B5SoundTbl_Alert
        self.SoundTbl_BecomeEnemyToPlayer = self.B5SoundTbl_BecomeEnemyToPlayer
        self.SoundTbl_MoveOutOfPlayersWay = self.B5SoundTbl_MoveOutOfPlayersWay
        self.SoundTbl_UnFollowPlayer = self.B5SoundTbl_UnFollowPlayer
        self.SoundTbl_Investigate = self.B5SoundTbl_Investigate
        self.SoundTbl_IdleDialogue = self.B5SoundTbl_IdleDialogue
        self.SoundTbl_OnPlayerSight = self.B5SoundTbl_OnPlayerSight
        self.SoundTbl_MedicBeforeHeal = self.B5SoundTbl_MedicBeforeHeal
        self.SoundTbl_MedicReceiveHeal = self.B5SoundTbl_MedicReceiveHeal
        self.SoundTbl_FollowPlayer = self.B5SoundTbl_FollowPlayer
        self.SoundTbl_DamageByPlayer = self.B5SoundTbl_DamageByPlayer
		self.SoundTbl_Suppressing = self.B5SoundTbl_Suppressing
		self.SoundTbl_WeaponReload = self.B5SoundTbl_WeaponReload
		self.SoundTbl_OnGrenadeSight = self.B5SoundTbl_OnGrenadeSight
		self.SoundTbl_OnKilledEnemy = self.B5SoundTbl_OnKilledEnemy
		self.SoundTbl_CallForHelp = self.B5SoundTbl_CallForHelp
		self.Model = {"models/sentry/sentrycag/eigitalian/sentrychibossmale2.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale4.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale6.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale7.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale9.mdl"}
		end	
		if randomvoice == 6 then
		self.Race = "B6"
	
        self.SoundTbl_Pain = self.B6SoundTbl_Pain
		self.SoundTbl_Idle = self.B6SoundTbl_Idle
		self.SoundTbl_Alert = self.B6SoundTbl_Alert
		self.SoundTbl_LostEnemy = self.B6SoundTbl_LostEnemy
		self.SoundTbl_AllyDeath = self.B6SoundTbl_AllyDeath
		self.SoundTbl_CombatIdle = self.B6SoundTbl_CombatIdle
		self.SoundTbl_Suppressing = self.B6SoundTbl_Suppressing
        self.SoundTbl_Investigate = self.B6SoundTbl_Investigate
		self.SoundTbl_CallForHelp = self.B6SoundTbl_CallForHelp
        self.SoundTbl_FollowPlayer = self.B6SoundTbl_FollowPlayer
        self.SoundTbl_IdleDialogue = self.B6SoundTbl_IdleDialogue
		self.SoundTbl_WeaponReload = self.B6SoundTbl_WeaponReload
        self.SoundTbl_OnPlayerSight = self.B6SoundTbl_OnPlayerSight
		self.SoundTbl_OnKilledEnemy = self.B6SoundTbl_OnKilledEnemy
        self.SoundTbl_UnFollowPlayer = self.B6SoundTbl_UnFollowPlayer
        self.SoundTbl_DamageByPlayer = self.B6SoundTbl_DamageByPlayer
		self.SoundTbl_OnGrenadeSight = self.B6SoundTbl_OnGrenadeSight
        self.SoundTbl_MedicBeforeHeal = self.B6SoundTbl_MedicBeforeHeal
        self.SoundTbl_MedicReceiveHeal = self.B6SoundTbl_MedicReceiveHeal
		self.SoundTbl_IdleDialogueAnswer = self.B6SoundTbl_IdleDialogueAnswer
        self.SoundTbl_BecomeEnemyToPlayer = self.B6SoundTbl_BecomeEnemyToPlayer
        self.SoundTbl_MoveOutOfPlayersWay = self.B6SoundTbl_MoveOutOfPlayersWay
		self.Model = {"models/sentry/sentrycag/eigitalian/sentrychibossmale2.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale4.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale6.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale7.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale9.mdl"}
		end	
		if randomvoice == 7 then
		self.Race = "B7"
	
        self.SoundTbl_Pain = self.B7SoundTbl_Pain
		self.SoundTbl_Idle = self.B7SoundTbl_Idle
		self.SoundTbl_Alert = self.B7SoundTbl_Alert
		self.SoundTbl_LostEnemy = self.B7SoundTbl_LostEnemy
		self.SoundTbl_AllyDeath = self.B7SoundTbl_AllyDeath
		self.SoundTbl_CombatIdle = self.B7SoundTbl_CombatIdle
		self.SoundTbl_Suppressing = self.B7SoundTbl_Suppressing
        self.SoundTbl_Investigate = self.B7SoundTbl_Investigate
		self.SoundTbl_CallForHelp = self.B7SoundTbl_CallForHelp
        self.SoundTbl_FollowPlayer = self.B7SoundTbl_FollowPlayer
        self.SoundTbl_IdleDialogue = self.B7SoundTbl_IdleDialogue
		self.SoundTbl_WeaponReload = self.B7SoundTbl_WeaponReload
        self.SoundTbl_OnPlayerSight = self.B7SoundTbl_OnPlayerSight
		self.SoundTbl_OnKilledEnemy = self.B7SoundTbl_OnKilledEnemy
        self.SoundTbl_UnFollowPlayer = self.B7SoundTbl_UnFollowPlayer
        self.SoundTbl_DamageByPlayer = self.B7SoundTbl_DamageByPlayer
		self.SoundTbl_OnGrenadeSight = self.B7SoundTbl_OnGrenadeSight
        self.SoundTbl_MedicBeforeHeal = self.B7SoundTbl_MedicBeforeHeal
        self.SoundTbl_MedicReceiveHeal = self.B7SoundTbl_MedicReceiveHeal
		self.SoundTbl_IdleDialogueAnswer = self.B7SoundTbl_IdleDialogueAnswer
        self.SoundTbl_BecomeEnemyToPlayer = self.B7SoundTbl_BecomeEnemyToPlayer
        self.SoundTbl_MoveOutOfPlayersWay = self.B7SoundTbl_MoveOutOfPlayersWay
		self.Model = {"models/sentry/sentrycag/eigitalian/sentrychibossmale2.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale4.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale6.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale7.mdl","models/sentry/sentrycag/eigitalian/sentrychibossmale9.mdl"}
		end	
		end
		end
		
/*-----------------------------------------------
	*** Copyright (c) 2012-2019 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/