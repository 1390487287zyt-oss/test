/*--------------------------------------------------
	=============== Dummy Spawn ===============
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
INFO: Used to load spawns for Dummy
--------------------------------------------------*/
if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
include('autorun/vj_controls.lua')

local vCat = "[S] URNC unit" -- Category

VJ.AddNPC_HUMAN("Автоматон","npc_vj_urnc_aut",{"weapon_vj_laser_fear"},vCat) -- Add a human SNPC to the spawnlist'

	VJ.AddParticle("particles/electrical_fx.pcf",{"electrical_arc_01_parent"}) -- Add a human SNPC to the spawnlist

VJ.AddParticle("particles/mortar_fx.pcf",{"striderbuster_break_lightnings1"}) -- Add a human SNPC to the spawnlist
VJ.AddParticle("particles/vorti_fx.pcf",{"striderbuster_break_lightnings2"}) -- Add a human SNPC to the spawnlist		
game.AddParticles("particles/vortigaunte_fx.pcf")
PrecacheParticleSystem("vortigaunt_hand_glow_bs")
PrecacheParticleSystem("vortigaunt_hand_glow_cs")
PrecacheParticleSystem("vortigaunt_hand_glows")