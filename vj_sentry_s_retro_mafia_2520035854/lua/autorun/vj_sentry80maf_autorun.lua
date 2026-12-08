/*--------------------------------------------------
	=============== Autorun File ===============
	*** Copyright (c) 2012-2019 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
--------------------------------------------------*/
------------------ Addon Information ------------------
local PublicAddonName = "Sentry's 1980s Mafia SNPCs"
local AddonName = "Sentry Mafia"
local AddonType = "SNPC"
local AutorunFile = "autorun/vj_sentry80maf_autorun.lua"
-------------------------------------------------------
local VJExists = file.Exists("lua/autorun/vj_base_autorun.lua","GAME")
if VJExists == true then
	include('autorun/vj_controls.lua')

	local vCat = "Sentry's 1980s Mafia" -- Category, you can also set a category individually by replacing the vCat with a string value
	local vCCat = "Sentry's Cop SNPCs" -- Category, you can also set a category individually by replacing the vCat with a string value
	local vTCat = "Sentry's Terrorist SNPCs" -- Category, you can also set a category individually by replacing the vCat with a string value
	VJ.AddCategoryInfo(vCat,{Icon = "vj_icons/senmafia.png"})
	list.Set( "ContentCategoryIcons", vCat, "vj_icons/senmafia.png" )

	local vGWeapons = {"weapon_vj_1980coltm","weapon_vj_1980coltm","weapon_vj_1980uzim","weapon_vj_1980greasem"}
	local vRWeapons = {"weapon_vj_1980coltm","weapon_vj_1980assaultm","weapon_vj_1980uzim","weapon_vj_1980greasem"}
	local vMWeapons = {"weapon_vj_1980coltm","weapon_vj_1980coltm","weapon_vj_1980ithacam","weapon_vj_1980assaultm","weapon_vj_1980greasem"}
	local vLWeapons = {"weapon_vj_1980coltm","weapon_vj_1980ithacam","weapon_vj_1980m60m"}
	local vAWeapons = {"weapon_vj_1980coltm","weapon_vj_1980coltm","weapon_vj_1980ithacam","weapon_vj_1980m16m"}


    VJ.AddNPC_HUMAN("Italian Mafia (Member)","npc_vj_eisenmafia",vMWeapons,vCat)
    VJ.AddNPC_HUMAN("Italian Mafia (Goon)","npc_vj_eisenmafiathug",vGWeapons,vCat)
    VJ.AddNPC_HUMAN("Italian Mafia (Boss)","npc_vj_eisenmafiale",vLWeapons,vCat)
    VJ.AddNPC_HUMAN("Italian Mafia (Bodyguard)","npc_vj_eisenmafiasecu",vAWeapons,vCat)
    VJ.AddNPC_HUMAN("Mafia (Member)","npc_vj_eisenmob",vMWeapons,vCat)
    VJ.AddNPC_HUMAN("Mafia (Goon)","npc_vj_eisenmobthug",vGWeapons,vCat)
    VJ.AddNPC_HUMAN("Mafia (Boss)","npc_vj_eisenmoble",vLWeapons,vCat)
    VJ.AddNPC_HUMAN("Mafia (Bodyguard)","npc_vj_eisenmobsecu",vAWeapons,vCat)
    VJ.AddNPC_HUMAN("Black Mafia (Goon)","npc_vj_eisenafr",vGWeapons,vCat)
    VJ.AddNPC_HUMAN("Black Mafia (Boss)","npc_vj_eisenafrle",vLWeapons,vCat)
    VJ.AddNPC_HUMAN("Black Mafia (Member)","npc_vj_eisenafrsu",vMWeapons,vCat)
    VJ.AddNPC_HUMAN("Triad (Goon)","npc_vj_eisenchi",vGWeapons,vCat)
    VJ.AddNPC_HUMAN("Triad (Boss)","npc_vj_eisenchile",vLWeapons,vCat)
    VJ.AddNPC_HUMAN("Triad (Member)","npc_vj_eisenchisu",vRWeapons,vCat)
    VJ.AddNPC_HUMAN("Russian Mafia (Goon)","npc_vj_eisenrussian",vRWeapons,vCat)
    VJ.AddNPC_HUMAN("Russian Mafia (Boss)","npc_vj_eisenrussianle",vLWeapons,vCat)
    VJ.AddNPC_HUMAN("Russian Mafia (Member)","npc_vj_eisenrussiansu",vRWeapons,vCat)
    VJ.AddNPC_HUMAN("Drug Cartel (Goon)","npc_vj_eisencartel",vRWeapons,vCat)
    VJ.AddNPC_HUMAN("Drug Cartel (Boss)","npc_vj_eisencartelle",vLWeapons,vCat)
    VJ.AddNPC_HUMAN("Drug Cartel (Member)","npc_vj_eisencartelsu",vRWeapons,vCat)
    VJ.AddNPC_HUMAN("Yakuza (Goon)","npc_vj_eisenyak",vGWeapons,vCat)
    VJ.AddNPC_HUMAN("Yakuza (Boss)","npc_vj_eisenyakle",vLWeapons,vCat)
    VJ.AddNPC_HUMAN("Yakuza (Member)","npc_vj_eisenyaksu",vMWeapons,vCat)


    VJ.AddNPC_HUMAN("Italian Mafia (Member) (Hostile)","npc_vj_eisenmafiah",vMWeapons,vCat)
    VJ.AddNPC_HUMAN("Italian Mafia (Goon) (Hostile)","npc_vj_eisenmafiathugh",vGWeapons,vCat)
    VJ.AddNPC_HUMAN("Italian Mafia (Boss) (Hostile)","npc_vj_eisenmafialeh",vLWeapons,vCat)
    VJ.AddNPC_HUMAN("Italian Mafia (Bodyguard) (Hostile)","npc_vj_eisenmafiasecuh",vAWeapons,vCat)
    VJ.AddNPC_HUMAN("Mafia (Member) (Hostile)","npc_vj_eisenmobh",vMWeapons,vCat)
    VJ.AddNPC_HUMAN("Mafia (Goon) (Hostile)","npc_vj_eisenmobthugh",vGWeapons,vCat)
    VJ.AddNPC_HUMAN("Mafia (Boss) (Hostile)","npc_vj_eisenmobleh",vLWeapons,vCat)
    VJ.AddNPC_HUMAN("Mafia (Bodyguard) (Hostile)","npc_vj_eisenmobsecuh",vAWeapons,vCat)
    VJ.AddNPC_HUMAN("Black Mafia (Goon) (Hostile)","npc_vj_eisenafrh",vGWeapons,vCat)
    VJ.AddNPC_HUMAN("Black Mafia (Boss) (Hostile)","npc_vj_eisenafrleh",vLWeapons,vCat)
    VJ.AddNPC_HUMAN("Black Mafia (Member) (Hostile)","npc_vj_eisenafrsuh",vMWeapons,vCat)
    VJ.AddNPC_HUMAN("Triad (Goon) (Hostile)","npc_vj_eisenchih",vGWeapons,vCat)
    VJ.AddNPC_HUMAN("Triad (Boss) (Hostile)","npc_vj_eisenchileh",vLWeapons,vCat)
    VJ.AddNPC_HUMAN("Triad (Member) (Hostile)","npc_vj_eisenchisuh",vRWeapons,vCat)
    VJ.AddNPC_HUMAN("Russian Mafia (Goon) (Hostile)","npc_vj_eisenrussianh",vRWeapons,vCat)
    VJ.AddNPC_HUMAN("Russian Mafia (Boss) (Hostile)","npc_vj_eisenrussianleh",vLWeapons,vCat)
    VJ.AddNPC_HUMAN("Russian Mafia (Member) (Hostile)","npc_vj_eisenrussiansuh",vRWeapons,vCat)
    VJ.AddNPC_HUMAN("Drug Cartel (Goon) (Hostile)","npc_vj_eisencartelh",vRWeapons,vCat)
    VJ.AddNPC_HUMAN("Drug Cartel (Boss) (Hostile)","npc_vj_eisencartelleh",vLWeapons,vCat)
    VJ.AddNPC_HUMAN("Drug Cartel (Member) (Hostile)","npc_vj_eisencartelsuh",vRWeapons,vCat)
    VJ.AddNPC_HUMAN("Yakuza (Goon) (Hostile)","npc_vj_eisenyakh",vGWeapons,vCat)
    VJ.AddNPC_HUMAN("Yakuza (Boss) (Hostile)","npc_vj_eisenyakleh",vLWeapons,vCat)
    VJ.AddNPC_HUMAN("Yakuza (Member) (Hostile)","npc_vj_eisenyaksuh",vMWeapons,vCat)


	VJ.AddNPC("Italian Mafia Goons","sent_vj_eisenmafia",vCat)
	VJ.AddNPC("Italian Mafia Guards","sent_vj_eisenmafiales",vCat)
	VJ.AddNPC("Mafia Goons","sent_vj_eisenmob",vCat)
	VJ.AddNPC("Mafia Guards","sent_vj_eisenmobles",vCat)
	VJ.AddNPC("Black Mafia Goons","sent_vj_eisenafr",vCat)
	VJ.AddNPC("Triad Goons","sent_vj_eisenchi",vCat)
	VJ.AddNPC("Russian Mafia Goons","sent_vj_eisenrussian",vCat)
	VJ.AddNPC("Drug Cartel Goons","sent_vj_eisencartel",vCat)
	VJ.AddNPC("Yakuza Goons","sent_vj_eisenyak",vCat)


	VJ.AddNPC("Italian Mafia Goons (Hostile)","sent_vj_eisenmafiah",vCat)
	VJ.AddNPC("Italian Mafia Guards (Hostile)","sent_vj_eisenmafialesh",vCat)
	VJ.AddNPC("Mafia Goons (Hostile)","sent_vj_eisenmobh",vCat)
	VJ.AddNPC("Mafia Guards (Hostile)","sent_vj_eisenmoblesh",vCat)
	VJ.AddNPC("Black Mafia Goons (Hostile)","sent_vj_eisenafrh",vCat)
	VJ.AddNPC("Triad Goons (Hostile)","sent_vj_eisenchih",vCat)
	VJ.AddNPC("Russian Mafia Goons (Hostile)","sent_vj_eisenrussianh",vCat)
	VJ.AddNPC("Drug Cartel Goons (Hostile)","sent_vj_eisencartelh",vCat)
	VJ.AddNPC("Yakuza Goons (Hostile)","sent_vj_eisenyakh",vCat)


    VJ.AddNPCWeapon("VJ_1980 Mafia M37","weapon_vj_1980ithacam")
    VJ.AddNPCWeapon("VJ_1980 Mafia AK-47","weapon_vj_1980assaultm")
    VJ.AddNPCWeapon("VJ_1980 Mafia M60","weapon_vj_1980m60m")
    VJ.AddNPCWeapon("VJ_1980 Mafia MP5","weapon_vj_1980greasem")
    VJ.AddNPCWeapon("VJ_1980 Mafia Colt","weapon_vj_1980coltm")
    VJ.AddNPCWeapon("VJ_1980 Mafia UZI","weapon_vj_1980uzim")
    VJ.AddNPCWeapon("VJ_1980 Mafia M16","weapon_vj_1980m16m")

	-- ConVars --
	VJ.AddConVar("vj_dum_dummy_h",100) -- Example 1
	VJ.AddConVar("vj_dum_dummy_d",20) -- Example 2
	
			local AddConvars = {}
	AddConvars["vj_senwepaccuracy_custom"] = 0
	for k, v in pairs(AddConvars) do
		if !ConVarExists( k ) then CreateConVar( k, v, {FCVAR_ARCHIVE} ) end
	end
	
	if CLIENT then
	local function VJ_SENWEPACCURACY_MAIN(Panel)
		if !game.SinglePlayer() then
		if !LocalPlayer():IsAdmin() or !LocalPlayer():IsSuperAdmin() then
			Panel:AddControl( "Label", {Text = "You are not an admin!"})
			Panel:ControlHelp("Notice: Only admins can change this settings")
			return
			end
		end
		Panel:AddControl( "Label", {Text = "Notice: Only admins can change this settings."})
		local vj_senwepreset = {Options = {}, CVars = {}, Label = "Reset Everything:", MenuButton = "1"}
		vj_senwepreset.Options["#vjbase.menugeneral.default"] = { 
		vj_senwepaccuracy_custom = "0",
		}
		Panel:AddControl("Button",{Text = "Reset Accuracy", Command = "vj_senwepaccuracy_custom 1"})
		Panel:AddControl("Slider", {Label = "Weapon accuracy",min = 0,max = 4,Command = "vj_senwepaccuracy_custom"})
		Panel:ControlHelp("0 = Super Soldier, 1 = Hard (VJ Base Standard), 2 = Normal(Sentry's SNPCs Standard), 3 = Easy, 4 = Spray n Pray")
				
	end
	function VJ_ADDTOMENU_SENWEPAC()
		spawnmenu.AddToolMenuOption( "DrVrej", "SNPC Configures", "Sentry's SNPCs", "Sentry's SNPCs", "", "", VJ_SENWEPACCURACY_MAIN, {} )
	end
		hook.Add( "PopulateToolMenu", "VJ_ADDTOMENU_SENWEPAC", VJ_ADDTOMENU_SENWEPAC )
	end	
	
-- !!!!!! DON'T TOUCH ANYTHING BELOW THIS !!!!!! -------------------------------------------------------------------------------------------------------------------------
	AddCSLuaFile(AutorunFile)
	VJ.AddAddonProperty(AddonName,AddonType)
else
	if (CLIENT) then
		chat.AddText(Color(0,200,200),PublicAddonName,
		Color(0,255,0)," was unable to install, you are missing ",
		Color(255,100,0),"VJ Base!")
	end
	timer.Simple(1,function()
		if not VJF then
			if (CLIENT) then
				VJF = vgui.Create("DFrame")
				VJF:SetTitle("ERROR!")
				VJF:SetSize(790,560)
				VJF:SetPos((ScrW()-VJF:GetWide())/2,(ScrH()-VJF:GetTall())/2)
				VJF:MakePopup()
				VJF.Paint = function()
					draw.RoundedBox(8,0,0,VJF:GetWide(),VJF:GetTall(),Color(200,0,0,150))
				end
				
				local VJURL = vgui.Create("DHTML",VJF)
				VJURL:SetPos(VJF:GetWide()*0.005, VJF:GetTall()*0.03)
				VJURL:Dock(FILL)
				VJURL:SetAllowLua(true)
				VJURL:OpenURL("https://sites.google.com/site/vrejgaming/vjbasemissing")
			elseif (SERVER) then
				timer.Create("VJBASEMissing",5,0,function() print("VJ Base is Missing! Download it from the workshop!") end)
			end
		end
	end)
end