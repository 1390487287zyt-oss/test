if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base = "weapon_vj_spas12"
SWEP.Author = "Rycch"
SWEP.PrintName = "SPAS-12 MK2"

SWEP.MadeForNPCsOnly          = true
SWEP.NPC_CustomSpread = 1 -- This is added on top of the custom spread that's set inside the SNPC! | Starting from 1: Closer to 0 = better accuracy, Farther than 1 = worse accuracy
--SWEP.NPC_ExtraFireSound = {"weapons/shotgun/shotgun_cock.wav"} -- Plays an extra sound after it fires (Example: Bolt action sound)
SWEP.NPC_FiringDistanceScale = 1 -- Changes how far the NPC can fire | 1 = No change, x < 1 = closer, x > 1 = farther
--SWEP.MadeForNPCsOnly = true

SWEP.Primary.ClipSize			= 5 -- Max amount of bullets per clip
SWEP.Primary.Damage = 20 -- Damage
SWEP.Primary.PlayerDamage = "Same" -- Only applies for players | "Same" = Same as self.Primary.Damage, "Double" = Double the self.Primary.Damage OR put a number to be different from self.Primary.Damage
SWEP.Primary.NumberOfShots = 10 -- How many shots per attack?
SWEP.Primary.Delay = 0.75 -- Time until it can shoot again
SWEP.NPC_FiringDistanceMax = 10000 -- Maximum firing distance | Clamped at the maximum sight distance of the NPC


SWEP.Primary.DistantSoundLevel = 130 -- Distant sound level
SWEP.Primary.DistantSoundVolume	= 0.75 -- Distant sound volume
SWEP.Primary.TracerType = "AR2Tracer" -- Tracer type (Examples: AR2, laster, 9mm)
SWEP.HoldType = "ar2"
SWEP.Primary.Automatic = true -- Is it automatic?
SWEP.WorldModel = "models/weapons/cup_weapons/w_shotgun.mdl"

SWEP.Primary.Sound = {"weapons/shotgun/shotgun_fire6.wav"}
SWEP.Primary.DistantSound = {"weapons/shotgun/shotgun_fire6.wav","weapons/shotgun/shotgun_fire6.wav","weapons/shotgun/shotgun_fire7.wav"}
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:CustomOnPrimaryAttack_AfterShoot()

end
---------------------------------------------------------------------------------------------------------------------------------------------