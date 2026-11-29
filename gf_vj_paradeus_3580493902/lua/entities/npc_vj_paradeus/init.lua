AddCSLuaFile("shared.lua")
include('shared.lua')

---------------------------------------------------------------------------------------------------------------------------------------------
-----|  |--|  |------|  \  |  |--------------------------------------------------------------------------------------------------------------
-----|  |--|  |------|   \-|  |--------------------------------------------------------------------------------------------------------------
-----|  |--|  |------|    \|  |--------------------------------------------------------------------------------------------------------------
-----|  |--|  |------|        |--------------------------------------------------------------------------------------------------------------
-----|  |--|  |------|  |\    |----- Soldier ------------------------------------------------------------------------------------------------
-----|  |--|  |------|  |-\   |--------------------------------------------------------------------------------------------------------------
-----|  |--|  |------|  |--\  |--------------------------------------------------------------------------------------------------------------
-----|  |--|  |-|  |-|  |--|  |-|  |---------------------------------------------------------------------------------------------------------
-----|        |-|  |-|  |--|  |-|  |---------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.Model = {"models/roge_zaebalsia_rabotat/npc/Paradeus1.mdl"}
ENT.StartHealth = 400
ENT.HullType = HULL_HUMAN
ENT.AllowMovementJumping = true
ENT.CanOpenDoors = true
ENT.VJ_NPC_Class = {"CLASS_GIRLS_FRONTLINE_Paradeus"}
ENT.Bleeds = true
ENT.BloodColor = "Red"
ENT.CanFlinch = 1
ENT.AnimTbl_Flinch = {ACT_FLINCH_PHYSICS}
ENT.FootStepTimeRun = 0.3
ENT.FootStepTimeWalk = 0.5
ENT.HasOnPlayerSight = true
ENT.OnPlayerSightDistance = 2000
ENT.OnPlayerSightDispositionLevel = 2
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.HasGrenadeAttack = true
ENT.AnimTbl_GrenadeAttack = {"GrenThrow"}
ENT.ThrowGrenadeChance = 3
ENT.GrenadeAttackEntity = "obj_vj_psiops_grenade"
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.SoundTbl_Idle = {"soldier/idle1.wav","soldier/idle2.wav","soldier/idle3.wav","soldier/idle4.wav","soldier/idle5.wav","soldier/idle6.wav","soldier/idle7.wav","soldier/idle8.wav","soldier/idle9.wav","soldier/idle10.wav"}
ENT.SoundTbl_CombatIdle = {"soldier/combat1.wav","soldier/combat2.wav","soldier/combat3.wav","soldier/combat4.wav","soldier/combat5.wav","soldier/combat6.wav"}
ENT.SoundTbl_MeleeAttack = {"melee_attack.wav"}
ENT.SoundTbl_BeforeMeleeAttack = {"soldier/melee1.wav","soldier/melee2.wav","soldier/melee3.wav","soldier/melee4.wav"}
ENT.SoundTbl_OnPlayerSight = {"soldier/playeralert1.wav","soldier/playeralert2.wav","soldier/playeralert3.wav","soldier/playeralert4.wav"}
ENT.SoundTbl_Investigate = {"soldier/investigate1.wav","soldier/investigate2.wav","soldier/investigate3.wav","soldier/investigate4.wav","soldier/investigate5.wav","soldier/investigate6.wav"}
ENT.SoundTbl_LostEnemy = {"soldier/lostenemy1.wav","soldier/lostenemy2.wav","soldier/lostenemy3.wav"}
ENT.SoundTbl_Alert = {"soldier/alert1.wav","soldier/alert2.wav","soldier/alert3.wav","soldier/alert4.wav","soldier/alert5.wav","soldier/alert6.wav","soldier/alert7.wav"}
ENT.SoundTbl_CallForHelp = {"soldier/help1.wav","soldier/help2.wav","soldier/help3.wav"}
ENT.SoundTbl_Suppressing = {"soldier/suppress1.wav","soldier/suppress2.wav","soldier/suppress3.wav","soldier/suppress4.wav","soldier/suppress5.wav"}
ENT.SoundTbl_WeaponReload = {"soldier/reloading1.wav","soldier/reloading2.wav","soldier/reloading3.wav","soldier/reloading4.wav"}
ENT.SoundTbl_GrenadeAttack = {"soldier/throwgrenade1.wav","soldier/throwgrenade2.wav","soldier/throwgrenade3.wav","soldier/throwgrenade4.wav"}
ENT.SoundTbl_OnGrenadeSight = {"soldier/grenade1.wav","soldier/grenade2.wav","soldier/grenade3.wav","soldier/grenade4.wav"}
ENT.SoundTbl_OnDangerSight = {"soldier/danger1.wav","soldier/danger2.wav","soldier/danger3.wav","soldier/danger4.wav","soldier/danger5.wav","soldier/danger6.wav"}
ENT.SoundTbl_OnKilledEnemy = {"soldier/targetdeath1.wav","soldier/targetdeath2.wav","soldier/targetdeath3.wav","soldier/targetdeath4.wav"}
ENT.SoundTbl_AllyDeath = {"soldier/allydeath1.wav","soldier/allydeath2.wav","soldier/allydeath3.wav"}
ENT.SoundTbl_Death = {"soldier/death1.wav","soldier/death2.wav","soldier/death3.wav","soldier/death4.wav","soldier/death5.wav","soldier/death6.wav","soldier/death7.wav","soldier/death8.wav"}
ENT.SoundTbl_Pain = {"soldier/pain1.wav","soldier/pain2.wav","soldier/pain3.wav","soldier/pain4.wav","soldier/pain5.wav","soldier/pain6.wav","soldier/pain7.wav","soldier/pain8.wav","soldier/pain9.wav","soldier/pain10.wav"}
ENT.SoundTbl_MedicReceiveHeal = {"medkithealth.wav"}
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.LastFireActionTime = 0
---------------------------------------------------------------------------------------------------------------------------------------------
local sdPsiOps_HeadExplode = {"head_explode.wav"}
local sdPsiOps_OnFire = {"worker/burning1.wav","worker/burning2.wav","worker/burning3.wav"}
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnInitialize()
	self:SetBodygroup(5,1)
end
---------------------------------------------------------------------------------------------------------------------------------------------
local FireActivityCooldown = 3

function ENT:CustomOnThink_AIEnabled()
    local currentTime = CurTime()

    if self:IsOnFire() then
		self.HasDeathSounds = false
		self.HasPainSounds = false
		self.HasIdleSounds = false
		self.HasCombatIdleSounds = false
		
        if currentTime - self.LastFireActionTime >= FireActivityCooldown then
            self:VJ_ACT_PLAYACTIVITY("moveonfire", true, false, true)
            VJ_EmitSound(self, sdPsiOps_OnFire)

            self.LastFireActionTime = currentTime
        end
	
	elseif !self:IsOnFire() then
		self.HasDeathSounds = true
		self.HasPainSounds = true
		self.HasIdleSounds = true
		self.HasCombatIdleSounds = true
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnGrenadeAttackExecute(status, grenade, overrideEnt, landDir, landingPos)
	if status == "PostSpawn" && !IsValid(overrideEnt) then
		self:SetBodygroup(5,0)
		
        timer.Simple(15, function()
            if IsValid(self) then
                self:SetBodygroup(5,1)
            end
        end)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnPriorToKilled(dmginfo, hitgroup)
	if hitgroup == HITGROUP_HEAD then
		if IsValid(self) then
			if dmginfo:GetDamage() > 30 then
				self.HasDeathSounds = false
				self:SetBodygroup(1,1)
				VJ_EmitSound(self, sdPsiOps_HeadExplode)
		
				if self.HasGibDeathParticles == true then
					local bloodeffect = EffectData()
					bloodeffect:SetOrigin(self:GetAttachment(self:LookupAttachment("anim_attachment_head")).Pos)
					bloodeffect:SetColor(VJ_Color2Byte(Color(100,19,10)))
					bloodeffect:SetScale(20)
					util.Effect("VJ_Blood1",bloodeffect)
			
					local bloodspray = EffectData()
					bloodspray:SetOrigin(self:GetAttachment(self:LookupAttachment("anim_attachment_head")).Pos)
					bloodspray:SetScale(10)
					bloodspray:SetFlags(3)
					bloodspray:SetColor(0)
					util.Effect("bloodspray",bloodspray)
					util.Effect("bloodspray",bloodspray)
				end
			end
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetAnimationTranslations(wepHoldType)
	if self.ModelAnimationSet == VJ.ANIM_SET_METROCOP or VJ.ANIM_SET_COMBINE or VJ.ANIM_SET_REBEL then
		if !self.Weapon_AimTurnDiff then self.Weapon_AimTurnDiff_Def = 0.71120220422745 end
		self.AnimationTranslations[ACT_RUN_PROTECTED] 				= ACT_RUN_CROUCH_RIFLE
		
		-- Use rifle animations with minor edits if it's holding a melee weapon
		local rifle_idle = ACT_IDLE_SMG1
		local rifle_walk = VJ.PICK({ACT_WALK_RIFLE, VJ.SequenceToActivity(self, "walkeasy_all")})
		if wepHoldType == "melee" or wepHoldType == "melee2" or wepHoldType == "knife" then
			rifle_idle = VJ.SequenceToActivity(self, "idle_unarmed")
			rifle_walk = VJ.SequenceToActivity(self, "walkunarmed_all")
		end
		
		-- "Leanwall_CrouchLeft_A_idle", "Leanwall_CrouchLeft_B_idle", "Leanwall_CrouchLeft_C_idle", "Leanwall_CrouchLeft_D_idle"
		self.AnimationTranslations[ACT_COVER_LOW] 						= {ACT_COVER, "vjseq_Leanwall_CrouchLeft_A_idle", "vjseq_Leanwall_CrouchLeft_B_idle", "vjseq_Leanwall_CrouchLeft_C_idle", "vjseq_Leanwall_CrouchLeft_D_idle"}
		if wepHoldType == "ar2" or wepHoldType == "smg" or wepHoldType == "melee" or wepHoldType == "melee2" or wepHoldType == "knife" then
			if wepHoldType == "ar2" then
				self.AnimationTranslations[ACT_RANGE_ATTACK1] 			= ACT_RANGE_ATTACK_AR2
				self.AnimationTranslations[ACT_GESTURE_RANGE_ATTACK1] 	= ACT_GESTURE_RANGE_ATTACK_AR2
				self.AnimationTranslations[ACT_RANGE_ATTACK1_LOW] 		= ACT_RANGE_ATTACK_AR2_LOW
				//self.AnimationTranslations[ACT_RELOAD] 				= ACT_RELOAD_SMG1 -- No need to translate
				//self.AnimationTranslations[ACT_IDLE_ANGRY] 			= ACT_IDLE_ANGRY -- No need to translate, it's already the correct animation
			elseif wepHoldType == "smg" then
				self.AnimationTranslations[ACT_RANGE_ATTACK1] 			= ACT_RANGE_ATTACK_SMG1
				self.AnimationTranslations[ACT_GESTURE_RANGE_ATTACK1] 	= ACT_GESTURE_RANGE_ATTACK_SMG1
				self.AnimationTranslations[ACT_RANGE_ATTACK1_LOW] 		= ACT_RANGE_ATTACK_SMG1_LOW
				//self.AnimationTranslations[ACT_RELOAD] 				= ACT_RELOAD_SMG1 -- No need to translate
				self.AnimationTranslations[ACT_IDLE_ANGRY] 				= ACT_IDLE_ANGRY_SMG1
			elseif wepHoldType == "melee" or wepHoldType == "melee2" or wepHoldType == "knife" then
				self.AnimationTranslations[ACT_RANGE_ATTACK1] 			= ACT_MELEE_ATTACK1
				self.AnimationTranslations[ACT_GESTURE_RANGE_ATTACK1] 	= false -- Don't play anything!
				//self.AnimationTranslations[ACT_RANGE_ATTACK1_LOW] 	= ACT_RANGE_ATTACK_SMG1_LOW -- Not used for melee
				//self.AnimationTranslations[ACT_RELOAD] 				= ACT_RELOAD_SMG1 -- Not used for melee
				self.AnimationTranslations[ACT_IDLE_ANGRY] 				= rifle_idle
			end
			//self.AnimationTranslations[ACT_RELOAD_LOW] 				= ACT_RELOAD_SMG1_LOW -- No need to translate
			
			self.AnimationTranslations[ACT_IDLE] 						= rifle_idle
			
			self.AnimationTranslations[ACT_WALK] 						= rifle_walk
			self.AnimationTranslations[ACT_WALK_AIM] 					= ACT_WALK_AIM_RIFLE
			self.AnimationTranslations[ACT_WALK_CROUCH] 				= ACT_WALK_CROUCH_RIFLE
			self.AnimationTranslations[ACT_WALK_CROUCH_AIM] 			= ACT_WALK_CROUCH_AIM_RIFLE
			
			self.AnimationTranslations[ACT_RUN] 						= ACT_RUN_RIFLE
			self.AnimationTranslations[ACT_RUN_AIM] 					= ACT_RUN_AIM_RIFLE
			self.AnimationTranslations[ACT_RUN_CROUCH] 					= ACT_RUN_CROUCH_RIFLE
			self.AnimationTranslations[ACT_RUN_CROUCH_AIM] 				= ACT_RUN_CROUCH_AIM_RIFLE
			
		elseif wepHoldType == "crossbow" or wepHoldType == "shotgun" then
			self.AnimationTranslations[ACT_RANGE_ATTACK1] 				= ACT_RANGE_ATTACK_SHOTGUN
			if wepHoldType == "crossbow" then
				self.AnimationTranslations[ACT_GESTURE_RANGE_ATTACK1] 	= ACT_GESTURE_RANGE_ATTACK_AR2
			else
				self.AnimationTranslations[ACT_GESTURE_RANGE_ATTACK1] 	= ACT_GESTURE_RANGE_ATTACK_SHOTGUN
			end
			self.AnimationTranslations[ACT_RANGE_ATTACK1_LOW] 			= ACT_RANGE_ATTACK_SHOTGUN_LOW
			//self.AnimationTranslations[ACT_RELOAD] 					= VJ.SequenceToActivity(self, "Reload_Shotgun1")
			//self.AnimationTranslations[ACT_RELOAD_LOW] 				= ACT_RELOAD_SMG1_LOW -- No need to translate
			
			self.AnimationTranslations[ACT_IDLE] 						= ACT_IDLE_SMG1
			self.AnimationTranslations[ACT_IDLE_ANGRY] 					= ACT_IDLE_ANGRY_SHOTGUN
			
			self.AnimationTranslations[ACT_WALK] 						= ACT_WALK_AIM_SHOTGUN
			self.AnimationTranslations[ACT_WALK_AIM] 					= ACT_WALK_AIM_SHOTGUN
			self.AnimationTranslations[ACT_WALK_CROUCH] 				= ACT_WALK_CROUCH_RIFLE
			self.AnimationTranslations[ACT_WALK_CROUCH_AIM] 			= ACT_WALK_CROUCH_AIM_RIFLE
			
			self.AnimationTranslations[ACT_RUN] 						= ACT_RUN_RIFLE
			self.AnimationTranslations[ACT_RUN_AIM] 					= ACT_RUN_AIM_SHOTGUN
			self.AnimationTranslations[ACT_RUN_CROUCH] 					= ACT_RUN_CROUCH_RIFLE
			self.AnimationTranslations[ACT_RUN_CROUCH_AIM] 				= ACT_RUN_CROUCH_AIM_RIFLE
			
		elseif wepHoldType == "rpg" then
			self.AnimationTranslations[ACT_RANGE_ATTACK1] 				= ACT_RANGE_ATTACK_RPG
			self.AnimationTranslations[ACT_GESTURE_RANGE_ATTACK1] 		= ACT_GESTURE_RANGE_ATTACK_RPG
			self.AnimationTranslations[ACT_RANGE_ATTACK1_LOW] 			= ACT_RANGE_ATTACK_SMG1_LOW
			self.AnimationTranslations[ACT_RELOAD] 						= VJ.SequenceToActivity(self, "Reload")
			self.AnimationTranslations[ACT_RELOAD_LOW] 					= VJ.SequenceToActivity(self, "Reload")
			
			self.AnimationTranslations[ACT_IDLE] 						= ACT_IDLE_RPG
			self.AnimationTranslations[ACT_IDLE_ANGRY] 					= ACT_IDLE_ANGRY_RPG
			
			self.AnimationTranslations[ACT_WALK] 						= ACT_WALK_RPG
			self.AnimationTranslations[ACT_WALK_AIM] 					= ACT_WALK_AIM_RIFLE
			self.AnimationTranslations[ACT_WALK_CROUCH] 				= ACT_WALK_CROUCH_RPG
			self.AnimationTranslations[ACT_WALK_CROUCH_AIM] 			= ACT_WALK_CROUCH_AIM_RIFLE
			
			self.AnimationTranslations[ACT_RUN] 						= ACT_RUN_RPG
			self.AnimationTranslations[ACT_RUN_AIM] 					= ACT_RUN_AIM_RIFLE
			self.AnimationTranslations[ACT_RUN_CROUCH] 					= ACT_RUN_CROUCH_RPG
			self.AnimationTranslations[ACT_RUN_CROUCH_AIM] 				= ACT_RUN_CROUCH_AIM_RIFLE
			
		elseif wepHoldType == "pistol" or wepHoldType == "revolver" then
			self.AnimationTranslations[ACT_RANGE_ATTACK1] 				= ACT_RANGE_ATTACK_PISTOL
			self.AnimationTranslations[ACT_GESTURE_RANGE_ATTACK1] 		= ACT_GESTURE_RANGE_ATTACK_PISTOL
			self.AnimationTranslations[ACT_RANGE_ATTACK1_LOW] 			= ACT_RANGE_ATTACK_PISTOL_LOW
			self.AnimationTranslations[ACT_COVER_LOW] 					= ACT_COVER_PISTOL_LOW
			self.AnimationTranslations[ACT_RELOAD] 						= ACT_RELOAD_PISTOL
			self.AnimationTranslations[ACT_RELOAD_LOW] 					= ACT_RELOAD_PISTOL_LOW
			
			self.AnimationTranslations[ACT_IDLE] 						= VJ.SequenceToActivity(self, "Pistolidle1")
			self.AnimationTranslations[ACT_IDLE_ANGRY] 					= ACT_IDLE_ANGRY_PISTOL
			
			self.AnimationTranslations[ACT_WALK] 						= VJ.SequenceToActivity(self, "Walk_Hold_Pistol")
			self.AnimationTranslations[ACT_WALK_AIM] 					= ACT_WALK_AIM_PISTOL
			//self.AnimationTranslations[ACT_WALK_CROUCH] 				= ACT_WALK_CROUCH_RIFLE -- No need to translate
			self.AnimationTranslations[ACT_WALK_CROUCH_AIM] 			= ACT_WALK_CROUCH_AIM_RIFLE
			
			self.AnimationTranslations[ACT_RUN] 						= VJ.SequenceToActivity(self, "Run_Hold_Pistol")
			self.AnimationTranslations[ACT_RUN_AIM] 					= ACT_RUN_AIM_PISTOL
			//self.AnimationTranslations[ACT_RUN_CROUCH] 				= ACT_RUN_CROUCH_RIFLE -- No need to translate
			self.AnimationTranslations[ACT_RUN_CROUCH_AIM] 				= ACT_RUN_CROUCH_AIM_RIFLE
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
