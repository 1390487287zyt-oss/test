AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/dih/strike.mdl"}
ENT.StartHealth = 300
ENT.VJ_NPC_Class = {"CLASS_SF"}

ENT.WeaponInventory_Melee = true
ENT.WeaponInventory_MeleeList = {"weapon_vj_kz2_combatknife"}

-- ====== Sound File Paths ====== --
ENT.SoundTbl_Alert = {
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_spotted.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_in_sight.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_aircraft_in_the_sector.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_armored_vehicles_spotted.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/the_enemy_received_reinforcements.wav"
}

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
"vj_killzone2/snpcs/helghast/sf_units_russian/we_need_reinforcements.wav"
}

ENT.SoundTbl_Suppressing = {
"vj_killzone2/snpcs/helghast/sf_units_russian/cover_me.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/Im_conducting_sniper_fire.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/need_air_support.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/need_sniper_cover.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/reinforcements_have_arrived.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/stay_back_Ill_take_care_of_it.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/suppressive_fire.wav"
}

ENT.SoundTbl_GrenadeAttack = {
"vj_killzone2/snpcs/helghast/sf_units_russian/I_throw_a_grenade.wav"
}

ENT.SoundTbl_GrenadeSight = {
"vj_killzone2/snpcs/helghast/sf_units_russian/careful_grenade.wav"
}

ENT.SoundTbl_DangerSight = {
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_aircraft_in_the_sector.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_armored_vehicles_spotted.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/take_cover.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/the_enemy_received_reinforcements.wav"
}

ENT.SoundTbl_WeaponReload = {
"vj_killzone2/snpcs/helghast/sf_units_russian/reload.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/reload_2.wav"
}

ENT.SoundTbl_KilledEnemy = {
"vj_killzone2/snpcs/helghast/sf_units_russian/target_destroyed.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/enemy_killed.wav"
}

ENT.SoundTbl_Pain = {
"vj_killzone2/snpcs/helghast/sf_units_russian/pain1.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/pain2.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/pain3.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/we_need_a_medic.wav"
}

ENT.SoundTbl_Death = {
"vj_killzone2/snpcs/helghast/sf_units_russian/die1.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/die2.wav",
"vj_killzone2/snpcs/helghast/sf_units_russian/die3.wav"
}

ENT.MainSoundPitch = VJ.SET(100, 100)
ENT.MainSoundPitchStatic = true

-- =========================
-- СИГНАЛЬНАЯ ГРАНАТА / ВЫЗОВ ДЕСАНТА
-- =========================
ENT.CanCallDropship = true
ENT.DropshipCallChance = 35
ENT.DropshipTryCooldown = 25
ENT.DropshipClass = "npc_vj_sf_infantry_drop"
ENT.SignalGrenadeClass = "ent_vj_sf_signal_grenade"
ENT.NextDropshipCallT = 0

function ENT:Init()
	self:Give("weapon_vj_urnc_rpt-83")

	if math.random(1,5) == 1 then
		self.IsMedicSNPC = true
	end

    if GetConVar("vj_gfl_allysf"):GetInt() > 0 then
		self.PlayerFriendly = true
		self.FollowPlayer = true
	else
		self.PlayerFriendly = false
		self.FollowPlayer = false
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

function ENT:CanThrowSignalGrenade()
	if not self.CanCallDropship then return false end
	if self.IsBusy && self:IsBusy() then return false end
	if self.Dead then return false end
	if self.NextDropshipCallT && self.NextDropshipCallT > CurTime() then return false end

	local enemy = self:GetEnemy()
	if not IsValid(enemy) then return false end
	if self:GetPos():Distance(enemy:GetPos()) < 500 then return false end

	return true
end

function ENT:ThrowSignalGrenade()
	if not self:CanThrowSignalGrenade() then return false end

	local enemy = self:GetEnemy()
	if not IsValid(enemy) then return false end

	local startPos = self:GetPos() + self:GetUp() * 55 + self:GetForward() * 18
	local targetPos = enemy:GetPos() + enemy:GetVelocity() * 0.35

	local dir = (targetPos - startPos)
	if dir:Length() <= 0 then
		dir = self:GetForward()
	else
		dir:Normalize()
	end

	local grenade = ents.Create(self.SignalGrenadeClass or "ent_vj_sf_signal_grenade")
	if not IsValid(grenade) then return false end

	grenade:SetPos(startPos)
	grenade:SetAngles(dir:Angle())
	grenade:SetOwner(self)

	grenade.SpawnChance = self.DropshipCallChance or 35
	grenade.DropShipClass = self.DropshipClass or "npc_vj_sf_infantry_drop"
	grenade.DropShipHeightOffset = 0

	grenade:Spawn()
	grenade:Activate()

	local phys = grenade:GetPhysicsObject()
	if IsValid(phys) then
		phys:SetVelocity(dir * 700 + Vector(0, 0, 240))
		phys:AddAngleVelocity(VectorRand() * 250)
	end

	if self.SoundTbl_GrenadeAttack then
		self:PlaySoundSystem("GrenadeAttack")
	else
		self:EmitSound("WeaponFrag.Throw", 75, 100)
	end

	self.NextDropshipCallT = CurTime() + (self.DropshipTryCooldown or 25)
	return true
end

function ENT:TryCallDropship()
	if not self:CanThrowSignalGrenade() then return false end

	if math.random(1, 100) <= 20 then
		return self:ThrowSignalGrenade()
	end

	return false
end

function ENT:OnDamaged(dmginfo, hitgroup, status)
	if status == "PostDamage" then
		if !self:IsBusy() && !self.IsReloadingWeapon && !self.Flinching then
			self:StopMoving()
			local dododge = math.random(1,3)
			if dododge == 1 then
				local randomdirection = math.random(1,2)
				if randomdirection == 1 then
					self:PlayAnim("vjseq_roll_right", true, 1, false)
				else
					if randomdirection == 2 then
						self:PlayAnim("vjseq_roll_left", true, 1, false)
					end
				end
			end
		end

		if math.random(1,100) <= 18 then
			self:TryCallDropship()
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

-- Необязательная логика: вызывать десант по дистанции до врага
function ENT:CustomOnThink_AIEnabled()
	local enemy = self:GetEnemy()
	if not IsValid(enemy) then return end

	if self:GetPos():Distance(enemy:GetPos()) > 900 then
		self:TryCallDropship()
	end
end

/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/