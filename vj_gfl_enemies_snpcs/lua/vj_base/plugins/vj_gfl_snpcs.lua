/*--------------------------------------------------
	*** Copyright (c) 2012-2025 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
--------------------------------------------------*/
VJ.AddPlugin("GFL SNPCs", "SNPC")

	VJ.AddCategoryInfo("GFL", {Icon = "vgui/icons/gfl.png"})

	local vCat = "GFL" -- Category, you can also set a category individually by replacing the vCat with a string value 
	
	-- SF --

	VJ.AddNPC_HUMAN("SF Jaeger", "npc_vj_sf_jaeger", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	
	VJ.AddNPC_HUMAN("SF Ripper", "npc_vj_sf_ripper", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	
	VJ.AddNPC_HUMAN("SF Striker", "npc_vj_sf_striker", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	
	VJ.AddNPC_HUMAN("SF Vespid", "npc_vj_sf_vespid", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with

	VJ.AddNPC_HUMAN("SF Guard", "npc_vj_sf_guard", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	
	VJ.AddNPC_HUMAN("SF Ripper Support", "npc_vj_sf_ripper_support", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	
	VJ.AddNPC("SF Deichgraf tank","npc_vj_sf_deichgraf_tank",vCat)
	
	VJ.AddNPC("SF Deichgraf boss tank","npc_vj_sf_deichgrafb_tank",vCat)
	
	VJ.AddNPC("SF Deichgraf elite tank","npc_vj_sf_deichgrafe_tank",vCat)
	
	VJ.AddNPC("SF Jaguar tank","npc_vj_sf_jaguar_tank",vCat)
	
	VJ.AddNPC("SF Jaguar boss tank","npc_vj_sf_jaguarb_tank",vCat)
	
	VJ.AddNPC("SF Transport drop","npc_vj_sf_transport_drop",vCat)
	
	VJ.AddNPC("SF Infantry drop","npc_vj_sf_infantry_drop",vCat)

	VJ.AddNPC("SF Scout drone","npc_vj_sf_scout_drone",vCat) -- Add a regular SNPC to the spawnlist.
	
	-- FB --

	VJ.AddNPC("FB T-14 Armata tank","npc_vj_fb_armata_tank",vCat)
	VJ.AddNPC("FB Missile Car","npc_vj_fb_missilecar_tank",vCat)
	VJ.AddNPC_HUMAN("FB Angriper", "npc_vj_fb_angriper", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Snikskytter", "npc_vj_fb_snikskytter", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Snikskytter Elite", "npc_vj_fb_snikskytter_elite", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Kaste", "npc_vj_fb_felaste", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Medisin", "npc_vj_fb_heal", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Medisin Elite", "npc_vj_fb_heal_elite", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Hagle", "npc_vj_fb_pincer", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Berserker", "npc_vj_fb_berserker", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Felade", "npc_vj_fb_felade", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Urokrake", "npc_vj_fb_imbiber", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Giordre", "npc_vj_fb_commander", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Giordre Elite", "npc_vj_fb_commanderelite", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Oljefat", "npc_vj_fb_oljefat", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Deserter", "npc_vj_fb_targetmachinen1", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Deserter Elite", "npc_vj_fb_targetmachinen2", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Overfaller", "npc_vj_fb_hammer", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with	
	VJ.AddNPC_HUMAN("FB Grenader", "npc_vj_fb_guard", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Kaste Fire", "npc_vj_fb_felaste_fire", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with	
	VJ.AddNPC_HUMAN("FB Felade Fire", "npc_vj_fb_felade_fire", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Snikskytter Fire", "npc_vj_fb_snikskytter_fire", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Giordre DC", "npc_vj_fb_commander_dc", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Giordre RT", "npc_vj_fb_commander_rt", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Giordre Elite DC", "npc_vj_fb_commanderelite_dc", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Giordre Elite RT", "npc_vj_fb_commanderelite_rt", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	VJ.AddNPC_HUMAN("FB Felade Electric", "npc_vj_fb_felade_electric", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with	
	VJ.AddNPC_HUMAN("FB Defensiv", "npc_vj_fb_guards", {}, vCat) -- Adds a NPC to the spawnmenu but with a list of weapons it spawns with
	-- KSSO --

	VJ.AddNPC("KSSO T-42 Typhon","npc_vj_ksso_t42typhon_tank",vCat)
	VJ.AddNPC("KSSO T-42 Typhon Elite","npc_vj_ksso_t42typhone_tank",vCat)
	VJ.AddNPC("KSSO T-45 Coeus","npc_vj_ksso_t45coeus_tank",vCat)
	
	-- PD --

	VJ.AddNPC("PD Uhlan","npc_vj_pd_uhlan_tank",vCat)
	
	-- URNC --

	VJ.AddNPC("URNC T-42 Typhon","npc_vj_urnc_t42typhon_tank",vCat)
	VJ.AddNPC("URNC T-45 Coeus","npc_vj_urnc_t45coeus_tank",vCat)
	
	-- Precache Models --
	util.PrecacheModel("models/pm/sf_jaeger.mdl")
	util.PrecacheModel("models/pm/sf_ripper.mdl")
	util.PrecacheModel("models/pm/sf_vespid.mdl")
	util.PrecacheModel("models/pm/sf_guard.mdl")
	util.PrecacheModel("models/dih/strike.mdl")
	util.PrecacheModel("models/dih/jaeger.mdl")
	util.PrecacheModel("models/dih/guard.mdl")
	util.PrecacheModel("models/dih/ripper.mdl")
	util.PrecacheModel("models/dih/vespid.mdl")
	util.PrecacheModel("models/gflvj/sf/SF_Scout.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_FeiBangZYElite.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_FeiBangZYElite_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_Guard.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_Felade_Electric_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_Felaste_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_Heal_slg_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_Pincer_slg_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_Berserker_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_Felade_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_Imbiber_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_Commander_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_CommanderElite_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_Oljefat_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_TargetMachineN1_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_TargetMachineN2_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_Hammer_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_Guard_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_Felaste_Fire_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_Felade_Fire_sh_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_Felade_Fire_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_Commander_DC_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_Commander_RT_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_CommanderElite_DC_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_CommanderElite_RT_pm.mdl")
	util.PrecacheModel("models/sheepylord/girls_frontline_2/FB_Felade_Electric_slg_pm.mdl")
	
	util.PrecacheModel("models/kz2vjgr/w_grenade.mdl")
	util.PrecacheModel("models/kz2vj/weapons/HelghastRocketLauncher.mdl")
	util.PrecacheModel("models/kz2vj/weapons/ISARocketLauncher.mdl")
	util.PrecacheModel("models/kz2vj/weapons/ISASniperRifle.mdl")
	util.PrecacheModel("models/kz2vj/weapons/medkit.mdl")
	util.PrecacheModel("models/kz2vj/weapons/w_combat_knife.mdl")
	util.PrecacheModel("models/kz2vj/weapons/w_vc32sniperrifle.mdl")
	util.PrecacheModel("models/kzsourcemod/weapons/m82_rework.mdl")
	util.PrecacheModel("models/kzsourcemod/weapons/sta-11.mdl")
	util.PrecacheModel("models/kzsourcemod/weapons/sta52_reworked.mdl")
	util.PrecacheModel("models/kzsourcemod/weapons/sta_3.mdl")
	util.PrecacheModel("models/kzsourcemod/weapons/vc1.mdl")
	util.PrecacheModel("models/kzsourcemod/weapons/w_ls13.mdl")
	util.PrecacheModel("models/kzsourcemod/weapons/w_rifle1.mdl")
	util.PrecacheModel("models/kzsourcemod/weapons/w_rifle1_scoped.mdl")
	util.PrecacheModel("models/gfl1urncweaponssprops/RCCB_Weapon_RPM-2.mdl")
	util.PrecacheModel("models/gfl1urncweaponssprops/RCCB_Weapon_PPC-86.mdl")
	util.PrecacheModel("models/gfl1urncweaponssprops/RCCB_Weapon_SVP-79.mdl")
	util.PrecacheModel("models/gfl1urncweaponssprops/RCCB_Weapon_AT-77.mdl")
	util.PrecacheModel("models/gfl1urncweaponssprops/RCCB_Weapon_AT-77U.mdl")
	util.PrecacheModel("models/gfl1urncweaponssprops/RCCB_Weapon_RPT-83.mdl")
	util.PrecacheModel("models/fbweaponsprops/cw_FB_FeiBangZY_SMG.mdl")
	util.PrecacheModel("models/fbweaponsprops/cw_FB_FeiBangZY_RF.mdl")
	util.PrecacheModel("models/fbweaponsprops/cw_FB_Pincer_WL.mdl")
	util.PrecacheModel("models/fbweaponsprops/cw_Oljefat_flame.mdl")
	util.PrecacheModel("models/fbweaponsprops/cw_FB_FeiBangZY_HG.mdl")
	util.PrecacheModel("models/fbweaponsprops/cw_FB_Guard01_WL2.mdl")
	util.PrecacheModel("models/fbweaponsprops/cw_FB_Hammer01_WL.mdl")
	-- Convars --
	VJ.AddConVar("vj_gfl_allysf",0, {FCVAR_ARCHIVE, FCVAR_NOTIFY})
	VJ.AddConVar("vj_gfl_allyksso",0, {FCVAR_ARCHIVE, FCVAR_NOTIFY})
	VJ.AddConVar("vj_gfl_allypd",0, {FCVAR_ARCHIVE, FCVAR_NOTIFY})
	VJ.AddConVar("vj_gfl_allyfb",0, {FCVAR_ARCHIVE, FCVAR_NOTIFY})
	VJ.AddConVar("vj_gfl_hostileurnc",0, {FCVAR_ARCHIVE, FCVAR_NOTIFY})
	VJ.AddConVar("vj_gfl_disableradectheme",0, {FCVAR_ARCHIVE, FCVAR_NOTIFY})
	VJ.AddConVar("vj_gfl_disabledeathainms",0, {FCVAR_ARCHIVE, FCVAR_NOTIFY})
	
	-- Weapons --
	
	-- Helghast Weapons
	VJ.AddNPCWeapon("VJ KZ2 - STA-52", "weapon_vj_kz2_sta-52") -- Add a weapon for NPCs to use
	
	VJ.AddNPCWeapon("VJ KZ2 - STA-3", "weapon_vj_kz2_sta-3") -- Add a weapon for NPCs to use
	
	VJ.AddNPCWeapon("VJ KZ2 - STA-11", "weapon_vj_kz2_sta-11_weaponoverdrivever") -- Add a weapon for NPCs to use
	
	VJ.AddNPCWeapon("VJ KZ2 - STA-14", "weapon_vj_kz2_sta-14") -- Add a weapon for NPCs to use
	
	VJ.AddNPCWeapon("VJ KZ2 - STA-14 SCOPED", "weapon_vj_kz2_sta-14_scoped") -- Add a weapon for NPCs to use
	
	VJ.AddNPCWeapon("VJ KZ2 - VC32", "weapon_vj_kz2_vc32") -- Add a weapon for NPCs to use
	
	VJ.AddNPCWeapon("VJ KZ2 - HELGHAST ROCKET LAUNCHER", "weapon_vj_kz2_helghastrocketlauncher") -- Add a weapon for NPCs to use
	
	-- ISA Weapons
	VJ.AddNPCWeapon("VJ KZ2 - M82", "weapon_vj_kz2_m82") -- Add a weapon for NPCs to use
	
	VJ.AddNPCWeapon("VJ KZ2 - ISA SNIPER RIFLE", "weapon_vj_kz2_isasniperrifle") -- Add a weapon for NPCs to use
	
	VJ.AddNPCWeapon("VJ KZ2 - ISA ROCKET LAUNCHER", "weapon_vj_kz2_isarocketlauncher") -- Add a weapon for NPCs to use

	-- URNC Weapons

	VJ.AddNPCWeapon("VJ GFL - URNC RPM-2 ROCKET LAUNCHER", "weapon_vj_urnc_rpm2rocketlauncher") -- Add a weapon for NPCs to use
	VJ.AddNPCWeapon("VJ GFL - URNC PPC-86", "weapon_vj_urnc_ppc-86") -- Add a weapon for NPCs to use
	VJ.AddNPCWeapon("VJ GFL - URNC SVP-79", "weapon_vj_urnc_svp-79") -- Add a weapon for NPCs to use
	VJ.AddNPCWeapon("VJ GFL - URNC AT-77", "weapon_vj_urnc_at-77") -- Add a weapon for NPCs to use
	VJ.AddNPCWeapon("VJ GFL - URNC AT-77U", "weapon_vj_urnc_at-77U") -- Add a weapon for NPCs to use
	VJ.AddNPCWeapon("VJ GFL - URNC RPT-83", "weapon_vj_urnc_rpt-83") -- Add a weapon for NPCs to use
	
	-- FB Weapons
	
	VJ.AddNPCWeapon("VJ GFL - FB SMG", "weapon_vj_fb_smg") -- Add a weapon for NPCs to use	

	VJ.AddNPCWeapon("VJ GFL - FB RF", "weapon_vj_fb_rf") -- Add a weapon for NPCs to use	

	VJ.AddNPCWeapon("VJ GFL - FB Pincer", "weapon_vj_fb_pincer") -- Add a weapon for NPCs to use

	VJ.AddNPCWeapon("VJ GFL - FB Flamethrower", "weapon_vj_fb_flamethrower") -- Add a weapon for NPCs to use	

	VJ.AddNPCWeapon("VJ GFL - FB HG", "weapon_vj_fb_hg") -- Add a weapon for NPCs to use		

	VJ.AddNPCWeapon("VJ GFL - FB GP", "weapon_vj_fb_gp") -- Add a weapon for NPCs to use

	VJ.AddNPCWeapon("VJ GFL - FB GPS", "weapon_vj_fb_gps") -- Add a weapon for NPCs to use		

	VJ.AddNPCWeapon("VJ GFL - FB Hammer", "weapon_vj_fb_hammer") -- Add a weapon for NPCs to use		
	
	-- Weapons that both factions use
	VJ.AddNPCWeapon("VJ KZ2 - LS13", "weapon_vj_kz2_ls13") -- Add a weapon for NPCs to use
	
if CLIENT then
hook.Add("PopulateToolMenu", "GFL_SNPCS_MENU", function()

spawnmenu.AddToolMenuOption("DrVrej", "SNPC Configures", "GFL", "GFL", "", "", function(Panel)

Panel:AddControl("Checkbox",{Label = "Players are allied with the SF",Command = "vj_gfl_allysf"})
Panel:ControlHelp("Checking this box makes all players allied with the SF.\n")

Panel:AddControl("Checkbox",{Label = "Players are allied with the KSSO",Command = "vj_gfl_allyksso"})
Panel:ControlHelp("Checking this box makes all players allied with the KSSO.\n")

Panel:AddControl("Checkbox",{Label = "Players are allied with the FB",Command = "vj_gfl_allyfb"})
Panel:ControlHelp("Checking this box makes all players allied with the FB.\n")

Panel:AddControl("Checkbox",{Label = "Players are allied with the PD",Command = "vj_gfl_allypd"})
Panel:ControlHelp("Checking this box makes all players allied with the PD.\n")

Panel:AddControl("Checkbox",{Label = "Hostile URNC",Command = "vj_gfl_hostileurnc"})
Panel:ControlHelp("Checking this box makes URNC Units hostile towards players.\n")

Panel:AddControl("Checkbox",{Label = "Disable Death Animations",Command = "vj_gfl_disabledeathainms"})
Panel:ControlHelp("Checking this box will disable death animations for all SNPCs in this addon, except for Radec.\n")

  end)
 end)
end