------------------ Addon Information ------------------
local AddonName = "[GF] Paradeus SNPCs by roge"
local AddonType = "SNPC"
-------------------------------------------------------
local VJExists = file.Exists("lua/autorun/vj_base_autorun.lua", "GAME")
if VJExists == true then
	include('autorun/vj_controls.lua')

	local spawnCategory = "[GF] Paradeus SNPCs by roge"
	
		-- -- -- -- -- -- -- -- Weapons -- -- -- -- -- -- -- --
	
		VJ.AddNPCWeapon("VJ_PsiOps_SMG", "weapon_psiops_smg", vCat)
		
		VJ.AddNPCWeapon("VJ_PsiOps_AR", "weapon_psiops_ar", vCat)
				
		VJ.AddNPCWeapon("VJ_PsiOps_Shotgun", "weapon_psiops_shotgun", vCat)
		
		VJ.AddNPCWeapon("VJ_PsiOps_SR", "weapon_psiops_sr", vCat)
		
		VJ.AddNPCWeapon("VJ_PsiOps_Pistol", "weapon_psiops_pistol", vCat)
		
		VJ.AddNPCWeapon("VJ_PsiOps_RPG", "weapon_psiops_rpg", vCat)
		
		-- -- -- -- -- -- -- -- Entities -- -- -- -- -- -- -- --
		
		VJ.AddEntity("VJ_PsiOps_Rocket", "obj_vj_psiops_rocket", vCat)
		
		VJ.AddEntity("VJ_PsiOps_Grenade", "obj_vj_psiops_grenade", vCat)
		
		-- -- -- -- -- -- -- -- SNPCs -- -- -- -- -- -- -- --

		--==== Paradeus ====--
		
		VJ.AddNPC_HUMAN("Paradeus Soldier", "npc_vj_paradeus", {"weapon_psiops_smg","weapon_psiops_ar","weapon_psiops_shotgun"}, "[GF] Paradeus SNPCs by roge")
			
		VJ.AddNPC_HUMAN("Paradeus Medic", "npc_vj_paradeus_medic", {"weapon_psiops_pistol"}, "[GF] Paradeus SNPCs by roge")
		
		VJ.AddNPC_HUMAN("Paradeus Sniper", "npc_vj_paradeus_sniper", {"weapon_psiops_sr"}, "[GF] Paradeus SNPCs by roge")
		
		VJ.AddNPC_HUMAN("Paradeus Rocketeer", "npc_vj_paradeus_rocketeer", {"weapon_psiops_rpg"}, "[GF] Paradeus SNPCs by roge")

		--==== Paradeus ====--
		
		VJ.AddNPC_HUMAN("Paradeus Soldier", "npc_vj_paradeus_type2", {"weapon_psiops_smg","weapon_psiops_ar","weapon_psiops_shotgun"}, "[GF] Paradeus SNPCs by roge")
			
		VJ.AddNPC_HUMAN("Paradeus Medic", "npc_vj_paradeus_medic_type2", {"weapon_psiops_pistol"}, "[GF] Paradeus SNPCs by roge")
		
		VJ.AddNPC_HUMAN("Paradeus Sniper", "npc_vj_paradeus_sniper_type2", {"weapon_psiops_sr"}, "[GF] Paradeus SNPCs by roge")
		
		VJ.AddNPC_HUMAN("Paradeus Rocketeer", "npc_vj_paradeus_rocketeer_type2", {"weapon_psiops_rpg"}, "[GF] Paradeus SNPCs by roge")
		
		--==== Paradeus ====--
		
		VJ.AddNPC_HUMAN("Paradeus Soldier", "npc_vj_paradeus_type3", {"weapon_psiops_smg","weapon_psiops_ar","weapon_psiops_shotgun"}, "[GF] Paradeus SNPCs by roge")
			
		VJ.AddNPC_HUMAN("Paradeus Medic", "npc_vj_paradeus_medic_type3", {"weapon_psiops_pistol"}, "[GF] Paradeus SNPCs by roge")
		
		VJ.AddNPC_HUMAN("Paradeus Sniper", "npc_vj_paradeus_sniper_type3", {"weapon_psiops_sr"}, "[GF] Paradeus SNPCs by roge")
		
		VJ.AddNPC_HUMAN("Paradeus Rocketeer", "npc_vj_paradeus_rocketeer_type3", {"weapon_psiops_rpg"}, "[GF] Paradeus SNPCs by roge")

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
