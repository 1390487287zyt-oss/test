AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2017 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted, 
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.SingleSpawner = true -- If set to true, it will spawn the entities once then remove itself
ENT.Model = {"models/props_junk/popcan01a.mdl"} -- The models it should spawn with | Picks a random one from the table
ENT.EntitiesToSpawn = {
	{EntityName = "NPC1",SpawnPosition = {vForward=40,vRight=40,vUp=0},Entities = {"npc_vj_eisenrussianh"},WeaponsList = {"weapon_vj_1980uzim","weapon_vj_1980uzim","weapon_vj_1980coltm"}},
	{EntityName = "NPC2",SpawnPosition = {vForward=-40,vRight=-40,vUp=0},Entities = {"npc_vj_eisenrussiansuh"}, WeaponsList = {"weapon_vj_1980assaultm","weapon_vj_1980uzim","weapon_vj_1980coltm"}},
	{EntityName = "NPC3",SpawnPosition = {vForward=40,vRight=-40,vUp=0},Entities = {"npc_vj_eisenrussianh"}, WeaponsList = {"weapon_vj_1980greasem","weapon_vj_1980ithacam","weapon_vj_1980coltm"}},
	{EntityName = "NPC4",SpawnPosition = {vForward=-40,vRight=40,vUp=0},Entities = {"npc_vj_eisenrussiansuh"}, WeaponsList = {"weapon_vj_1980assaultm","weapon_vj_1980assaultm","weapon_vj_1980ithacam"}},
	{EntityName = "NPC5",SpawnPosition = {vForward=0,vRight=0,vUp=0},Entities = {"npc_vj_eisenrussiansuh","npc_vj_eisenrussianh"}, WeaponsList = {"weapon_vj_1980assaultm","weapon_vj_1980uzim"}}
	}
/*-----------------------------------------------
	*** Copyright (c) 2012-2017 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted, 
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/