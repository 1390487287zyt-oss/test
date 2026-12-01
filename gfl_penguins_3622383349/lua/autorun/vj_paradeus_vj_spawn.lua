/*--------------------------------------------------
	=============== Dummy Spawn ===============
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
INFO: Used to load spawns for Dummy
--------------------------------------------------*/
if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
include('autorun/vj_controls.lua')

local vCat = "[S] Paradeus unit" -- Category

VJ.AddNPC_HUMAN("Нито","npc_vj_paradeus_nyto",{"weapon_vj_ves"},vCat) -- Add a human SNPC to the spawnlist
VJ.AddNPC_HUMAN("Нитер","npc_vj_paradeus_niter",{"weapon_vj_ves", "weapon_vj_spas_fear", weapon_vj_laser_fear},vCat) -- Add a human SNPC to the spawnlist'
VJ.AddNPC_HUMAN("Стрелец Парадеуса","npc_vj_paradeus_assassin",{"weapon_vj_ves", "weapon_vj_spas_fear"},vCat) -- Add a human SNPC to the spawnlist'
VJ.AddNPC_HUMAN("Культист Парадеуса","npc_vj_night_soldier1paradeus",{"weapon_vj_laser_fear", "weapon_vj_g2a2", "weapon_vj_smg_fear"},vCat) -- Add a human SNPC to the spawnlist
VJ.AddNPC_HUMAN("Разведчик Парадеуса","npc_vj_night_soldier5paradeus",{"weapon_vj_asp", "weapon_vj_type-7"},vCat) -- Add a human SNPC to the spawnlist
VJ.AddNPC_HUMAN("Пулеметчик Парадеуса","npc_vj_night_soldier2paradeus",{"weapon_vj_minigun_fear2"},vCat) -- Add a human SNPC to the spawnlist
VJ.AddNPC_HUMAN("Ракетчик Парадеуса","npc_vj_night_soldier4paradeus",{"weapon_vj_rpg_fear", "weapon_vj_rpg"},vCat) -- Add a human SNPC to the spawnlist
VJ.AddNPC_HUMAN("Ослабленный Стрелец","npc_vj_night_soldier3paradeus",{"weapon_vj_laser_fear", "weapon_vj_g2a2", "weapon_vj_minigun_fear2", "weapon_vj_laser_fear", "weapon_vj_ves", "weapon_vj_spas_fear"},vCat) -- Add a human SNPC to the spawnlist
VJ.AddNPC_HUMAN("Кустос Парадеуса","npc_vj_night_soldier6paradeus",{"weapon_vj_ak74m", "weapon_vj_m16a1m", "weapon_vj_spas_fear"},vCat) -- Add a human SNPC to the spawnlist
VJ.AddNPC_HUMAN("Снайпер Парадеуса","npc_vj_night_soldier7paradeus",{"weapon_vj_ssg08m"},vCat) -- Add a human SNPC to the spawnlist
VJ.AddNPC_HUMAN("Изомер","npc_vj_paradeus_isomer",{"weapon_vj_ssg08m", "weapon_vj_asp"},vCat) -- Add a human SNPC to the spawnlist





	VJ.AddParticle("particles/electrical_fx.pcf",{"electrical_arc_01_parent"}) -- Add a human SNPC to the spawnlist

VJ.AddParticle("particles/mortar_fx.pcf",{"striderbuster_break_lightnings1"}) -- Add a human SNPC to the spawnlist
VJ.AddParticle("particles/vorti_fx.pcf",{"striderbuster_break_lightnings2"}) -- Add a human SNPC to the spawnlist		
game.AddParticles("particles/vortigaunte_fx.pcf")
PrecacheParticleSystem("vortigaunt_hand_glow_bs")
PrecacheParticleSystem("vortigaunt_hand_glow_cs")
PrecacheParticleSystem("vortigaunt_hand_glows")