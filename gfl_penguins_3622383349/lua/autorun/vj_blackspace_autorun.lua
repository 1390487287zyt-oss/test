------------------ Addon Information ------------------
local AddonName = "[S] Vehicles"
local AddonType = "NPC"
-------------------------------------------------------

-------------------------------------------------------
local VJExists = file.Exists("lua/autorun/vj_base_autorun.lua", "GAME")
if VJExists == true then
	include('autorun/vj_controls.lua')

	local vCat = "[S] Vehicles" -- Category, you can also set a category individually by replacing the vCat with a string value
	local sCat = "[S] Vehicles" -- Category, you can also set a category individually by replacing the vCat with a string value
	--// NPCs
	--// Black Space Personnel
	VJ.AddNPC("Mortar","npc_vj_blackspace_mortar", sCat)
	VJ.AddNPC("APC","npc_vj_blackspace_apc", sCat)
	VJ.AddNPC("Hunter","npc_vj_blackspace_hunter", sCat)
	VJ.AddNPC("Automaton-Spider MK-3","npc_vj_cmb_spider_bot",vCat)

	// -- Menu -- \\
	local AddConvars = {}
	AddConvars["vj_cmb_ss_has_projected_light"] = 0 -- Does the SNPC have the projected light?
	AddConvars["vj_cmb_ss_has_death_animations"] = 1 -- Does the SNPC have death animations? 
	for k, v in pairs(AddConvars) do
		if !ConVarExists( k ) then CreateConVar( k, v, {FCVAR_ARCHIVE} ) end
	end

	if CLIENT then
	local function VJ_CMBSS_MENU_MAIN(Panel)
		if !game.SinglePlayer() && !LocalPlayer():IsAdmin() then
			Panel:AddControl("Label", {Text = "#vjbase.menu.general.admin.not"})
			Panel:ControlHelp("#vjbase.menu.general.admin.only")
			return
		end
		Panel:AddControl( "Label", {Text = "Notice: Only admins can change this settings."})
                Panel:AddControl("Button",{Text = "#vjbase.menu.general.reset.everything", Command = " vj_cmb_ss_has_projected_light 1\n vj_cmb_ss_has_death_animations 1"})

                Panel:AddControl("Checkbox", {Label = "Do the SNPCs have the projected lights?", Command = "vj_cmb_ss_has_projected_light"}) -- Projected Light -- 
		Panel:ControlHelp("This allows whether the SNPCs have the projected lights.")

                Panel:AddControl("Checkbox", {Label = "Do the SNPCs have death animations?", Command = "vj_cmb_ss_has_death_animations"}) -- Death Anims -- 
		Panel:ControlHelp("This allows whether the SNPCs have death animations..")
        end
	function VJ_ADDTOMENU_CMBSS()
		spawnmenu.AddToolMenuOption( "DrVrej", "SNPC Configures", "[VJ] Wehrmacht Spider-Bot Mk.1", "[VJ] Wehrmacht Spider-Bot Mk.1", "", "", VJ_CMBSS_MENU_MAIN, {} )
	end
		hook.Add( "PopulateToolMenu", "VJ_ADDTOMENU_CMBSS", VJ_ADDTOMENU_CMBSS )
	end

-- !!!!!! DON'T TOUCH ANYTHING BELOW THIS !!!!!! -------------------------------------------------------------------------------------------------------------------------
	AddCSLuaFile()
	VJ.AddAddonProperty(AddonName, AddonType)
else
	if CLIENT then
		chat.AddText(Color(0, 200, 200), AddonName,
		Color(0, 255, 0), " was unable to install, you are missing ",
		Color(255, 100, 0), "VJ Base!")
	end
	
	timer.Simple(1, function()
		if not VJBASE_ERROR_MISSING then
			VJBASE_ERROR_MISSING = true
			if CLIENT then
				// Get rid of old error messages from addons running on older code...
				if VJF && type(VJF) == "Panel" then
					VJF:Close()
				end
				VJF = true
				
				local frame = vgui.Create("DFrame")
				frame:SetSize(600, 160)
				frame:SetPos((ScrW() - frame:GetWide()) / 2, (ScrH() - frame:GetTall()) / 2)
				frame:SetTitle("Error: VJ Base is missing!")
				frame:SetBackgroundBlur(true)
				frame:MakePopup()
	
				local labelTitle = vgui.Create("DLabel", frame)
				labelTitle:SetPos(250, 30)
				labelTitle:SetText("VJ BASE IS MISSING!")
				labelTitle:SetTextColor(Color(255,128,128))
				labelTitle:SizeToContents()
				
				local label1 = vgui.Create("DLabel", frame)
				label1:SetPos(170, 50)
				label1:SetText("Garry's Mod was unable to find VJ Base in your files!")
				label1:SizeToContents()
				
				local label2 = vgui.Create("DLabel", frame)
				label2:SetPos(10, 70)
				label2:SetText("You have an addon installed that requires VJ Base but VJ Base is missing. To install VJ Base, click on the link below. Once\n                                                   installed, make sure it is enabled and then restart your game.")
				label2:SizeToContents()
				
				local link = vgui.Create("DLabelURL", frame)
				link:SetSize(300, 20)
				link:SetPos(195, 100)
				link:SetText("VJ_Base_Download_Link_(Steam_Workshop)")
				link:SetURL("https://steamcommunity.com/sharedfiles/filedetails/?id=131759821")
				
				local buttonClose = vgui.Create("DButton", frame)
				buttonClose:SetText("CLOSE")
				buttonClose:SetPos(260, 120)
				buttonClose:SetSize(80, 35)
				buttonClose.DoClick = function()
					frame:Close()
				end
			elseif (SERVER) then
				VJF = true
				timer.Remove("VJBASEMissing")
				timer.Create("VJBASE_ERROR_CONFLICT", 5, 0, function()
					print("VJ Base is missing! Download it from the Steam Workshop! Link: https://steamcommunity.com/sharedfiles/filedetails/?id=131759821")
				end)
			end
		end
	end)
end
