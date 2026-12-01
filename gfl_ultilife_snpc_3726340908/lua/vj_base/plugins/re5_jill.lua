/*--------------------------------------------------
	*** Copyright (c) 2026 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
--------------------------------------------------*/
VJ.AddPlugin("Resident Evil 5 - Jill Valentine SNPC", "NPC")

VJ.AddConVar("vj_re5_jill_hpmult",1)
VJ.AddConVar("vj_re5_jill_dmgmult",1)
VJ.AddConVar("vj_re5_jill_noflinch",0)

VJ_JILL_TRACKS = {
	[1] = "cpthazama/re5/jill.mp3",
	[2] = "cpthazama/re5/jill_solo.mp3",
}
local trackNames = {
	[1] = "Two on Two",
	[2] = "Sad but True",
}

// Theme Settings (0 = Use Default)
VJ.AddClientConVar("vj_re5_em84_theme",0)
VJ.AddClientConVar("vj_re5_em84b_theme",0)
VJ.AddClientConVar("vj_re5_em84_pl_theme",0)

local vCat = "Resident Evil 5"
VJ.AddNPC("Jill Valentine","npc_vj_re5_em84",vCat)
VJ.AddNPC("Jill Valentine (Zipped)","npc_vj_re5_em84b",vCat)
VJ.AddNPC("Jill Valentine (B.S.A.A.)","npc_vj_re5_em84_pl",vCat)

VJ.AddParticle("particles/vj_re5_jill.pcf",{})

if CLIENT then
	hook.Add("PopulateToolMenu","VJ_ADDTOMENU_RE5_JILL",function()
		local textCol = Color(255,255,255)
		spawnmenu.AddToolMenuOption("DrVrej","SNPC Configures","Resident Evil 5 - Jill","Resident Evil 5 - Jill","","",function(Panel)
			Panel:AddControl("Slider",{Label = "Health Multiplier",min = 1,max = 10,Command = "vj_re5_jill_hpmult"})
			Panel:AddControl("Slider",{Label = "Damage Multiplier",min = 1,max = 10,Command = "vj_re5_jill_dmgmult"})
			Panel:AddControl("Checkbox",{Label = "Disable Wesker / Jill's HUD (Client-Side)",Command = "vj_re5_wesker_nohud"})
			Panel:AddControl("Checkbox",{Label = "Disable Jill's Device Stagger",Command = "vj_re5_jill_noflinch"})
			-- Panel:AddControl("Label",{Text = "Theme Settings (0 = Use Default)"})
			local MusicTracks = {Options = {},CVars = {},Label = "Jill Valentine",MenuButton = "0"}
			MusicTracks.Options[" Use Default"] = {vj_re5_em84_theme = "0"}
			for i = 1,#trackNames do
				MusicTracks.Options[trackNames[i]] = {vj_re5_em84_theme = i}
			end
			Panel:AddControl("ComboBox",MusicTracks)
			local MusicTracks = {Options = {},CVars = {},Label = "Jill Valentine (Zipped)",MenuButton = "0"}
			MusicTracks.Options[" Use Default"] = {vj_re5_em84b_theme = "0"}
			for i = 1,#trackNames do
				MusicTracks.Options[trackNames[i]] = {vj_re5_em84b_theme = i}
			end
			Panel:AddControl("ComboBox",MusicTracks)
			local MusicTracks = {Options = {},CVars = {},Label = "Jill Valentine (B.S.A.A.)",MenuButton = "0"}
			MusicTracks.Options[" Use Default"] = {vj_re5_em84_pl_theme = "0"}
			for i = 1,#trackNames do
				MusicTracks.Options[trackNames[i]] = {vj_re5_em84_pl_theme = i}
			end
			Panel:AddControl("ComboBox",MusicTracks)
			-- Panel:AddControl("Slider",{Label = "Jill Valentine",min = 0,max = 2,Command = "vj_re5_em84_theme"})
		end)
	end)
end