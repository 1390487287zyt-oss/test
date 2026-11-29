AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/pm/sf_ripper.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
ENT.StartHealth = 150
ENT.VJ_NPC_Class = {"CLASS_SF"} -- NPCs with the same class with be allied to each other

ENT.WeaponInventory_Melee = true -- If true, the NPC will spawn with one of the given weapons (Will only be given the weapon if it already has another!)
ENT.WeaponInventory_MeleeList = {"weapon_vj_kz2_combatknife"} -- It will randomly be given one of these weapons


	-- ====== Sound File Paths ====== --
ENT.SoundTbl_Alert = {
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_spotted.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_in_sight.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_aircraft_in_the_sector.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_armored_vehicles_spotted.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/the_enemy_received_reinforcements.wav"}



ENT.SoundTbl_CombatIdle = {
"vj_killzone2/snpcs/helghast/sf_units_russian/agree.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/armored_support_needed.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/cover_me.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/go_go.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/goal_lost_start_searching.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/I_cant_do_this.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/I_m_joining_the_fight.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/Im_conducting_sniper_fire.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/need_air_support.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/need_sniper_cover.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/reinforcements_have_arrived.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/stay_back_Ill_take_care_of_it.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/suppressive_fire.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/take_cover.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/the_enemy_received_reinforcements.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/the_order_is_clear.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/we_have_losses.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/we_need_a_medic.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/we_need_reinforcements.wav"}


ENT.SoundTbl_Suppressing = {
"vj_killzone2/snpcs/helghast/sf_units_russian/cover_me.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/Im_conducting_sniper_fire.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/need_air_support.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/need_sniper_cover.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/reinforcements_have_arrived.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/stay_back_Ill_take_care_of_it.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/suppressive_fire.wav"}


ENT.SoundTbl_GrenadeAttack = {
"vj_killzone2/snpcs/helghast/sf_units_russian/I_throw_a_grenade.wav"}


ENT.SoundTbl_GrenadeSight = {
"vj_killzone2/snpcs/helghast/sf_units_russian/careful_grenade.wav"}


ENT.SoundTbl_DangerSight = {
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_aircraft_in_the_sector.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_armored_vehicles_spotted.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/take_cover.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/the_enemy_received_reinforcements.wav"}

ENT.SoundTbl_WeaponReload = {
"vj_killzone2/snpcs/helghast/sf_units_russian/reload.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/reload_2.wav"}


ENT.SoundTbl_KilledEnemy = {
"vj_killzone2/snpcs/helghast/sf_units_russian/target_destroyed.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_killed.wav"}


ENT.SoundTbl_Pain = {
"vj_killzone2/snpcs/helghast/sf_units_russian/pain1.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/pain2.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/pain3.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/we_need_a_medic.wav"}

ENT.SoundTbl_Death = {
"vj_killzone2/snpcs/helghast/sf_units_russian/die1.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/die2.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/die3.wav"}

ENT.MainSoundPitch = VJ.SET(100, 100) -- Can be a number or VJ.SET
ENT.MainSoundPitchStatic = true -- Should it decide a number on spawn and use it as the main pitch?

function ENT:Init()

	--self:Give("weapon_vj_kz2_sta-11")
	  self:Give("weapon_vj_urnc_ppc-86")
	if math.random(1,5) == 1 then self.IsMedicSNPC = true end

    if GetConVar("vj_gfl_allysf"):GetInt() > 0 then
	
	self.PlayerFriendly = true -- Makes the SNPC friendly to the player and HL2 Resistance
	self.FollowPlayer = true -- Should the SNPC follow the player when the player presses a certain key?
	
	else
	
	self.PlayerFriendly = false -- Makes the SNPC friendly to the player and HL2 Resistance
	self.FollowPlayer = false -- Should the SNPC follow the player when the player presses a certain key?
	
    end

	if GetConVar("vj_gfl_disabledeathainms"):GetInt() > 0 then	
			self.HasDeathAnimation = false
		else
			self.HasDeathAnimation = true
	end

end

function ENT:OnInput(key, activator, caller, data)
	if key == "Impact" then
		VJ_EmitSound(self, "physics/body/body_medium_impact_soft"..math.random(1,7)..".wav", 75, 100)
	end
end

function ENT:OnDamaged(dmginfo, hitgroup, status)
	if status == "PostDamage" then
		if !self:IsBusy() && !self.IsReloadingWeapon && !self.Flinching then
		self:StopMoving()
		local dododge = math.random(1,3)
			if dododge == 1 then
				local randomdirection = math.random(1,2)
				if randomdirection == 1 then self:PlayAnim("vjseq_roll_right",true, 1, false)  else
				if randomdirection == 2 then self:PlayAnim("vjseq_roll_left",true, 1, false) end
				end 
			end
		end
	end
end

function ENT:OnWeaponChange(newWeapon, oldWeapon, invSwitch)

	if self:GetActiveWeapon():GetClass() == "weapon_vj_kz2_combatknife" then
		self:EmitSound("vj_killzone2/snpcs/helghast/Helghast_Shock_Trooper/takeoutknife_"..math.random(1,16)..".mp3", 100, 100, 100)
		VJ.STOPSOUND(self.CurrentSpeechSound)
		VJ.STOPSOUND(self.CurrentIdleSound)
	end
	
end

-- To add rest of the SNPC and get full list of the function, you need to decompile VJ Base.

/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/