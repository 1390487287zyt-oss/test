/*--------------------------------------------------
	=============== Dummy Spawn ===============
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
INFO: Used to load spawns for Dummy
--------------------------------------------------*/
if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
include('autorun/vj_controls.lua')

local vCat = "[S] AU Base" -- Category

VJ.AddNPC_HUMAN("AU Commando","npc_vj_night_commando",{"weapon_vj_ves", "weapon_vj_spas_fear"},vCat) -- Add a human SNPC to the spawnlist
VJ.AddNPC_HUMAN("AU Soldier","npc_vj_night_soldier1",{"weapon_vj_g2a2", "weapon_vj_smg_fear", "weapon_vj_laser_fear"},vCat) -- Add a human SNPC to the spawnlist
VJ.AddNPC_HUMAN("AU Elite Soldier","npc_vj_night_soldier3",{"weapon_vj_ves", "weapon_vj_50mm_fear"},vCat) -- Add a human SNPC to the spawnlist
VJ.AddNPC_HUMAN("AU Heavy Soldier","npc_vj_night_soldier2",{"weapon_vj_rpg_fear", "weapon_vj_rpg", "weapon_vj_spas_fear", "weapon_vj_minigun_fear2", "weapon_vj_50mm_fear", "weapon_vj_rg_fear", "weapon_vj_spas_fear", "weapon_vj_50mm_fear"},vCat) -- Add a human SNPC to the spawnlist
VJ.AddNPC_HUMAN("AU Elite","npc_vj_night_assassin",{"weapon_vj_ves", "weapon_vj_ak74m", "weapon_vj_rg_fear", "weapon_vj_50mm_fear", "weapon_vj_laser_fear"},vCat) -- Add a human SNPC to the spawnlist
VJ.AddNPC_HUMAN("AU Assasin","npc_vj_night_assassin2",{"weapon_vj_spas_fear", "weapon_vj_laser_fear", "weapon_vj_ves", "weapon_vj_ssg08m"},vCat) -- Add a human SNPC to the spawnlist
VJ.AddNPC_HUMAN("AU Commander","npc_vj_night_lider",{"weapon_vj_ak74m", "weapon_vj_laser_fear", "weapon_vj_ves"},vCat) -- Add a human SNPC to the spawnlist


VJ.AddNPCWeapon("VJ MP-50 Repeating Cannon", "weapon_vj_50mm_fear")
VJ.AddNPCWeapon("VJ Type-7 Particle Weapon", "weapon_vj_type-7")
VJ.AddNPCWeapon("VJ VK-12 Combat Shotgun", "weapon_vj_spas_fear")
VJ.AddNPCWeapon("VJ Type-12 Laser Carbine", "weapon_vj_laser_fear")
VJ.AddNPCWeapon("VJ K3-BT Grenade Launcher", "weapon_vj_rg_fear")
VJ.AddNPCWeapon("VJ MOD-3 Multi-Rocket Launcher", "weapon_vj_rpg_fear")
VJ.AddNPCWeapon("VJ 10mm HV Penetrator", "weapon_vj_neilgun_fear")
VJ.AddNPCWeapon("VJ LP4 Lightning Arc Weapon", "weapon_vj_tesla_fear")
VJ.AddNPCWeapon("VJ G2A2 Assault Rifle", "weapon_vj_g2a2")
VJ.AddNPCWeapon("VJ RPL Sub-Machinegun", "weapon_vj_smg_fear")
VJ.AddNPCWeapon("VJ ASP Rifle", "weapon_vj_asp")
VJ.AddNPCWeapon("VJ TG-2A Minigun", "weapon_vj_minigun_fear2")
VJ.AddNPCWeapon("VJ AT14 Pistol", "weapon_vj_at14")
VJ.AddNPCWeapon("VJ VES Advanced Rifle", "weapon_vj_ves")


	VJ.AddParticle("particles/electrical_fx.pcf",{"electrical_arc_01_parent"}) -- Add a human SNPC to the spawnlist

VJ.AddParticle("particles/mortar_fx.pcf",{"striderbuster_break_lightnings1"}) -- Add a human SNPC to the spawnlist
VJ.AddParticle("particles/vorti_fx.pcf",{"striderbuster_break_lightnings2"}) -- Add a human SNPC to the spawnlist		
game.AddParticles("particles/vortigaunte_fx.pcf")
PrecacheParticleSystem("vortigaunt_hand_glow_bs")
PrecacheParticleSystem("vortigaunt_hand_glow_cs")
PrecacheParticleSystem("vortigaunt_hand_glows")