if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base 						= "weapon_vj_base"
SWEP.PrintName					= "1980s 1911"
SWEP.Author 					= "DrVrej"
SWEP.Contact					= "http://steamcommunity.com/groups/vrejgaming"
SWEP.Purpose					= "This weapon is made for Players and NPCs"
SWEP.Instructions				= "Controls are like a regular weapon."
SWEP.Category					= "VJ Sentry"
	-- NPC Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.NPC_EnableDontUseRegulate 	= false -- Used for VJ Base SNPCs, if enabled the SNPC will remove use regulate
SWEP.NPC_NextPrimaryFire 		= 0.3 -- Next time it can use primary fire
SWEP.NPC_UsePistolBehavior 		= true
--SWEP.NPC_CustomSpread	 		= 2
	-- Main Settings ---------------------------------------------------------------------------------------------------------------------------------------------

SWEP.ViewModel					= "models/sentry/weapons/f_dmgf_co1911.mdl"
SWEP.WorldModel					= "models/sentry/weapons/s_dmgf_co1911.mdl" -- The world model (Third person, when a NPC is holding it, on ground, etc.)
SWEP.HoldType 					= "pistol" -- List of holdtypes are in the GMod wiki
SWEP.ViewModelFlip				= false -- Flip the model? Usally used for CS:S models
SWEP.Spawnable					= true
SWEP.AdminSpawnable				= false
SWEP.Primary.Damage				= 13 -- Damage
SWEP.Primary.NumberOfShots		= 1 -- How many shots per attack?
SWEP.Primary.ClipSize			= 7 -- Max amount of bullets per clip
SWEP.Primary.Automatic			= false -- Is it automatic?
SWEP.Primary.Ammo				= "Pistol" -- Ammo type
SWEP.Primary.Sound				= "eisen1911/shot.mp3"
SWEP.Primary.HasDistantSound	= true -- Does it have a distant sound when the gun is shot?
SWEP.Primary.DistantSound		= "eisen1911/shot.mp3"
SWEP.Primary.DistantSoundVolume	= 0.25 -- Distant sound volume

SWEP.PrimaryEffects_MuzzleAttachment = 1
SWEP.PrimaryEffects_ShellAttachment = 2
SWEP.PrimaryEffects_ShellType = "VJ_Weapon_PistolShell1"
	-- Reload Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.HasReloadSound				= true -- Does it have a reload sound? Remember even if this is set to false, the animation sound will still play!
SWEP.NPC_ReloadSound			= {"eisen1911/reload.mp3"}
SWEP.ReloadSound				= "eisen1911/reload.mp3"
SWEP.Reload_TimeUntilAmmoIsSet	= 2 -- Time until ammo is set to the weapon
SWEP.Reload_TimeUntilFinished	= 2 -- How much time until the player can play idle animation, shoot, etc.

function SWEP:CustomOnInitialize()
if self.Owner:IsPlayer() then
end
self.Owner.AnimTbl_IdleStand = {ACT_IDLE}
self.Owner.AnimTbl_Walk = {ACT_WALK_PISTOL}
self.Owner.AnimTbl_Run = {ACT_RUN_PISTOL}
self.Owner.AnimTbl_WeaponAttack = {ACT_RANGE_ATTACK_PISTOL}
self.Owner.AnimTbl_WeaponAttackCrouch = {ACT_RANGE_ATTACK_PISTOL_LOW}
self.Owner.AnimTbl_ShootWhileMovingRun = {ACT_RUN_AIM_PISTOL} 
self.Owner.AnimTbl_ShootWhileMovingWalk = {ACT_WALK_AIM_PISTOL}
self.Owner.AnimTbl_WeaponReload = {ACT_RELOAD_PISTOL}
self.Owner.AnimTbl_WeaponReloadBehindCover = {ACT_RELOAD_PISTOL_LOW}
self:SetWeaponHoldType( self.HoldType )
self.Idle = 0
self.IdleTimer = CurTime() + 1

	if GetConVarNumber("vj_senwepaccuracy_custom") == 0 then
	self.NPC_CustomSpread = 0.1
	elseif GetConVarNumber("vj_senwepaccuracy_custom") == 1 then
	self.NPC_CustomSpread = 1
	elseif GetConVarNumber("vj_senwepaccuracy_custom") == 2 then
	self.NPC_CustomSpread = 2
	elseif GetConVarNumber("vj_senwepaccuracy_custom") == 3 then
	self.NPC_CustomSpread = 3
	elseif GetConVarNumber("vj_senwepaccuracy_custom") == 4 then
	self.NPC_CustomSpread = 4
	end

 end