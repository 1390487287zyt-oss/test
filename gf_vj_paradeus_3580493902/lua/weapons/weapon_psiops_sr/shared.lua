if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base 						= "weapon_vj_base"
SWEP.PrintName					= "Psi-Ops SR"
SWEP.Author 					= "Unknown"
SWEP.Contact					= "http://steamcommunity.com/groups/vrejgaming"
SWEP.Purpose					= "This weapon is made for Players and NPCs"
SWEP.Instructions				= "Controls are like a regular weapon."
	-- Main Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.ViewModel					= "models/weapons/c_irifle.mdl"
SWEP.WorldModel					= "models/weapons/psiops_sniper_rifle.mdl"
SWEP.HoldType 					= "ar2"
SWEP.MadeForNPCsOnly 			= true
	-- World Model ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.WorldModel_UseCustomPosition = true -- Should the gun use custom position? This can be used to fix guns that are in the crotch
SWEP.WorldModel_CustomPositionAngle = Vector(0, 90, 185)
SWEP.WorldModel_CustomPositionOrigin = Vector(-1.2, -1, 0)
	-- NPC Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.NPC_NextPrimaryFire = 1.75 -- Next time it can use primary fire
SWEP.NPC_CustomSpread = 0.5 -- This is added on top of the custom spread that's set inside the SNPC! | Starting from 1: Closer to 0 = better accuracy, Farther than 1 = worse accuracy
SWEP.NPC_StandingOnly = true -- If true, the weapon can only be fired if the NPC is standing still
SWEP.NPC_FiringDistanceScale = 2.5 -- Changes how far the NPC can fire | 1 = No change, x < 1 = closer, x > 1 = farther
SWEP.NPC_ReloadSound = {"vj_weapons/reload_rifle.wav"}
	-- Primary Fire ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Primary.Damage				= 160 -- Damage
SWEP.Primary.Force = 1.5 -- Force applied on the object the bullet hits
SWEP.Primary.ClipSize			= 8 -- Max amount of bullets per clip
SWEP.Primary.Delay				= 0.70 -- Time until it can shoot again
SWEP.Primary.Cone				= 1
SWEP.Primary.Automatic			= true -- Is it automatic?
SWEP.Primary.Ammo				= "SniperRound" -- Ammo type
SWEP.Primary.Sound				= {
	"weapon/sr.wav",
}
SWEP.Primary.DistantSound		= {
	"weapon/sr_echo1.wav",
	"weapon/sr_echo2.wav",
	"weapon/sr_echo3.wav",
	"weapon/sr_echo4.wav",
}