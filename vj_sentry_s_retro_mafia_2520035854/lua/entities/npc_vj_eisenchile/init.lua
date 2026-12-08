AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2019 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sentry/sentrycag/eigboss/sentrykorbossmale5.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want
ENT.StartHealth = 60 -- or you can use a convar: GetConVarNumber("vj_dum_dummy_h")
ENT.AllowPrintingInChat = true -- Should this SNPC be allowed to post in player's chat Example Blank no longer likes you.
ENT.HasAllies = true -- Put to false if you want it not to have any allies 
ENT.VJ_NPC_Class = {"CLASS_TRIAD_FRIENDLY","CLASS_PLAYER_ALLY"} -- NPCs with the same class with be allied to each other 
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

function ENT:CustomInitialize()
	self:SetSkin(math.random(6,6))
	self:SetBodygroup(1,math.random(0,0))
	self:SetBodygroup(2,math.random(3,3))
	self:SetBodygroup(3,math.random(5,5))
	self:SetBodygroup(4,math.random(6,6))
	if math.random(1,1) == 1 then self.IsMedicSNPC = true end
	   local voices = math.random(2,2)
        if voices == 1 then
self.SoundTbl_Alert = {"vj_ivchile1/alert (1).mp3","vj_ivchile1/alert (2).mp3","vj_ivchile1/alert (3).mp3","vj_ivchile1/alert (4).mp3","vj_ivchile1/alert (5).mp3","vj_ivchile1/alert (6).mp3"}
self.SoundTbl_BecomeEnemyToPlayer = {"vj_ivchile1/becomehos (1).mp3","vj_ivchile1/becomehos (2).mp3","vj_ivchile1/becomehos (3).mp3"}
self.SoundTbl_MoveOutOfPlayersWay = {"vj_ivchile1/bump (1).mp3","vj_ivchile1/bump (2).mp3","vj_ivchile1/bump (3).mp3","vj_ivchile1/bump (4).mp3","vj_ivchile1/bump (5).mp3","vj_ivchile1/bump (6).mp3"} 
self.SoundTbl_Idle = {"vj_ivchile1/chat (1).mp3","vj_ivchile1/chat (2).mp3","vj_ivchile1/chat (3).mp3","vj_ivchile1/chat (4).mp3","vj_ivchile1/chat (5).mp3","vj_ivchile1/chat (6).mp3","vj_ivchile1/chat (7).mp3","vj_ivchile1/chat (8).mp3"}
self.SoundTbl_CombatIdle = {"vj_ivchile1/combat (1).mp3","vj_ivchile1/combat (2).mp3","vj_ivchile1/combat (3).mp3","vj_ivchile1/combat (4).mp3","vj_ivchile1/combat (5).mp3","vj_ivchile1/combat (6).mp3","vj_ivchile1/combat (7).mp3","vj_ivchile1/combat (8).mp3","vj_ivchile1/combat (9).mp3","vj_ivchile1/combat (10).mp3"}
self.SoundTbl_Death = {"ivdeath/dead (1).mp3","ivdeath/dead (2).mp3","ivdeath/dead (3).mp3","ivdeath/dead (4).mp3","ivdeath/dead (5).mp3","ivdeath/dead (6).mp3","ivdeath/dead (7).mp3","ivdeath/dead (8).mp3","ivdeath/dead (9).mp3","ivdeath/dead (10).mp3","ivdeath/dead (11).mp3","ivdeath/dead (12).mp3"}
self.SoundTbl_FollowPlayer = {"vj_ivchile1/follow (1).mp3","vj_ivchile1/follow (2).mp3","vj_ivchile1/follow (3).mp3","vj_ivchile1/follow (4).mp3","vj_ivchile1/follow (5).mp3","vj_ivchile1/follow (6).mp3"}
self.SoundTbl_MedicReceiveHeal = {"vj_ivchile1/gotmedic (1).mp3","vj_ivchile1/gotmedic (2).mp3","vj_ivchile1/gotmedic (3).mp3"}
self.SoundTbl_MedicBeforeHeal = {"vj_ivchile1/heal (1).mp3","vj_ivchile1/heal (2).mp3"} 
self.SoundTbl_OnPlayerSight = {"vj_ivchile1/hi (1).mp3","vj_ivchile1/hi (2).mp3","vj_ivchile1/hi (3).mp3","vj_ivchile1/hi (4).mp3"}
self.SoundTbl_OnGrenadeSight = {"vj_ivchile1/hidegrenade (1).mp3","vj_ivchile1/hidegrenade (3).mp3","vj_ivchile1/hidegrenade (2).mp3","vj_ivchile1/hidegrenade (4).mp3"}
self.SoundTbl_Investigate = {"vj_ivchile1/invest (1).mp3","vj_ivchile1/invest (2).mp3","vj_ivchile1/invest (3).mp3","vj_ivchile1/invest (4).mp3","vj_ivchile1/invest (5).mp3","vj_ivchile1/invest (6).mp3"}
self.SoundTbl_OnKilledEnemy = {"vj_ivchile1/kill (1).mp3","vj_ivchile1/kill (2).mp3","vj_ivchile1/kill (3).mp3","vj_ivchile1/kill (4).mp3"}
self.SoundTbl_LostEnemy = {"vj_ivchile1/losthim (1).mp3","vj_ivchile1/losthim (2).mp3","vj_ivchile1/losthim (3).mp3"}
self.SoundTbl_UnFollowPlayer = {"vj_ivchile1/nofollow (1).mp3","vj_ivchile1/nofollow (2).mp3","vj_ivchile1/nofollow (3).mp3"}
self.SoundTbl_Pain = {"vj_ivchile1/pain (1).mp3","vj_ivchile1/pain (2).mp3","vj_ivchile1/pain (3).mp3","vj_ivchile1/pain (4).mp3","vj_ivchile1/pain (5).mp3","vj_ivchile1/pain (6).mp3","vj_ivchile1/pain (7).mp3","vj_ivchile1/pain (8).mp3"}
self.SoundTbl_DamageByPlayer = {"vj_ivchile1/playerdamage (1).mp3","vj_ivchile1/playerdamage (2).mp3","vj_ivchile1/playerdamage (3).mp3","vj_ivchile1/playerdamage (4).mp3","vj_ivchile1/playerdamage (5).mp3","vj_ivchile1/playerdamage (6).mp3","vj_ivchile1/playerdamage (7).mp3","vj_ivchile1/playerdamage (8).mp3"}
self.SoundTbl_WeaponReload = {"vj_ivchile1/reload (1).mp3","vj_ivchile1/reload (2).mp3","vj_ivchile1/reload (3).mp3","vj_ivchile1/reload (4).mp3","vj_ivchile1/reload (5).mp3"}
self.SoundTbl_Suppressing = {"vj_ivchile1/suppress (1).mp3","vj_ivchile1/suppress (2).mp3","vj_ivchile1/suppress (3).mp3","vj_ivchile1/suppress (4).mp3","vj_ivchile1/suppress (5).mp3","vj_ivchile1/suppress (6).mp3"}
	elseif voices == 2 then
self.SoundTbl_Alert = {"vj_ivchile2/alert (1).mp3","vj_ivchile2/alert (2).mp3","vj_ivchile2/alert (3).mp3","vj_ivchile2/alert (4).mp3","vj_ivchile2/alert (5).mp3"}
self.SoundTbl_BecomeEnemyToPlayer = {"vj_ivchile2/becomehos (1).mp3","vj_ivchile2/becomehos (2).mp3","vj_ivchile2/becomehos (3).mp3","vj_ivchile2/becomehos (4).mp3"}
self.SoundTbl_MoveOutOfPlayersWay = {"vj_ivchile2/bump (1).mp3","vj_ivchile2/bump (2).mp3","vj_ivchile2/bump (3).mp3","vj_ivchile2/bump (4).mp3","vj_ivchile2/bump (5).mp3","vj_ivchile2/bump (6).mp3"} 
self.SoundTbl_Idle = {"vj_ivchile2/chat (1).mp3","vj_ivchile2/chat (2).mp3","vj_ivchile2/chat (3).mp3","vj_ivchile2/chat (5).mp3","vj_ivchile2/chat (6).mp3","vj_ivchile2/chat (7).mp3","vj_ivchile2/chat (8).mp3"}
self.SoundTbl_CombatIdle = {"vj_ivchile2/combat (1).mp3","vj_ivchile2/combat (2).mp3","vj_ivchile2/combat (3).mp3","vj_ivchile2/combat (4).mp3","vj_ivchile2/combat (5).mp3","vj_ivchile2/combat (6).mp3","vj_ivchile2/combat (7).mp3","vj_ivchile2/combat (8).mp3","vj_ivchile2/combat (9).mp3","vj_ivchile2/combat (10).mp3","vj_ivchile2/combat (11).mp3","vj_ivchile2/combat (12).mp3"}
self.SoundTbl_Death = {"ivdeath/dead (1).mp3","ivdeath/dead (2).mp3","ivdeath/dead (3).mp3","ivdeath/dead (4).mp3","ivdeath/dead (5).mp3","ivdeath/dead (6).mp3","ivdeath/dead (7).mp3","ivdeath/dead (8).mp3","ivdeath/dead (9).mp3","ivdeath/dead (10).mp3","ivdeath/dead (11).mp3","ivdeath/dead (12).mp3"}
self.SoundTbl_FollowPlayer = {"vj_ivchile2/follow (1).mp3","vj_ivchile2/follow (2).mp3","vj_ivchile2/follow (3).mp3","vj_ivchile2/follow (4).mp3","vj_ivchile2/follow (5).mp3"}
self.SoundTbl_MedicReceiveHeal = {"vj_ivchile2/gotmedic (1).mp3","vj_ivchile2/gotmedic (2).mp3"}
self.SoundTbl_MedicBeforeHeal = {"vj_ivchile2/heal (1).mp3","vj_ivchile2/heal (2).mp3"} 
self.SoundTbl_OnPlayerSight = {"vj_ivchile2/hi (1).mp3","vj_ivchile2/hi (2).mp3"}
self.SoundTbl_OnGrenadeSight = {"vj_ivchile2/hidegrenade (1).mp3","vj_ivchile2/hidegrenade (3).mp3","vj_ivchile2/hidegrenade (2).mp3","vj_ivchile2/hidegrenade (4).mp3","vj_ivchile2/hidegrenade (5).mp3"}
self.SoundTbl_Investigate = {"vj_ivchile2/invest (1).mp3","vj_ivchile2/invest (2).mp3","vj_ivchile2/invest (3).mp3","vj_ivchile2/invest (4).mp3","vj_ivchile2/invest (5).mp3","vj_ivchile2/invest (6).mp3"}
self.SoundTbl_OnKilledEnemy = {"vj_ivchile2/kill (1).mp3","vj_ivchile2/kill (2).mp3","vj_ivchile2/kill (3).mp3","vj_ivchile2/kill (4).mp3"}
self.SoundTbl_LostEnemy = {"vj_ivchile2/losthim (1).mp3","vj_ivchile2/losthim (2).mp3","vj_ivchile2/losthim (3).mp3"}
self.SoundTbl_UnFollowPlayer = {"vj_ivchile2/nofollow (1).mp3","vj_ivchile2/nofollow (2).mp3","vj_ivchile2/nofollow (3).mp3","vj_ivchile2/nofollow (4).mp3","vj_ivchile2/nofollow (5).mp3"}
self.SoundTbl_Pain = {"vj_ivchile2/pain (1).mp3","vj_ivchile2/pain (2).mp3","vj_ivchile2/pain (3).mp3","vj_ivchile2/pain (4).mp3","vj_ivchile2/pain (5).mp3","vj_ivchile2/pain (6).mp3","vj_ivchile2/pain (7).mp3","vj_ivchile2/pain (8).mp3"}
self.SoundTbl_DamageByPlayer = {"vj_ivchile2/playerdamage (1).mp3","vj_ivchile2/playerdamage (2).mp3","vj_ivchile2/playerdamage (3).mp3","vj_ivchile2/playerdamage (4).mp3","vj_ivchile2/playerdamage (5).mp3","vj_ivchile2/playerdamage (6).mp3"}
self.SoundTbl_WeaponReload = {"vj_ivchile2/reload (1).mp3","vj_ivchile2/reload (2).mp3","vj_ivchile2/reload (3).mp3","vj_ivchile2/reload (4).mp3","vj_ivchile2/reload (5).mp3","vj_ivchile2/reload (6).mp3"}
self.SoundTbl_Suppressing = {"vj_ivchile2/suppress (1).mp3","vj_ivchile2/suppress (2).mp3","vj_ivchile2/suppress (3).mp3","vj_ivchile2/suppress (4).mp3","vj_ivchile2/suppress (5).mp3","vj_ivchile2/suppress (6).mp3"}
end
end

/*-----------------------------------------------
	*** Copyright (c) 2012-2019 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/