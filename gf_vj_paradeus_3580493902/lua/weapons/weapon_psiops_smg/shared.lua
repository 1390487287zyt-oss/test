if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base 						= "weapon_vj_base"
SWEP.PrintName					= "Psi-Ops SMG"
SWEP.Author 					= "Unknown"
SWEP.Contact					= "http://steamcommunity.com/groups/vrejgaming"
SWEP.Purpose					= "This weapon is made for Players and NPCs"
SWEP.Instructions				= "Controls are like a regular weapon."

if CLIENT then
	VJ.AddKillIcon("weapon_psiops_smg", SWEP.PrintName, VJ.KILLICON_TYPE_ALIAS, "weapon_smg1")
end
	-- Main Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.ViewModel					= "models/weapons/c_smg1.mdl"
SWEP.WorldModel					= "models/weapons/psiops_machine_gun.mdl"
SWEP.HoldType 					= "ar2"
SWEP.MadeForNPCsOnly 			= true
	-- NPC Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.NPC_NextPrimaryFire = 0.07 -- Next time it can use primary fire
SWEP.NPC_HasSecondaryFire = false -- Can the weapon have a secondary fire?
SWEP.NPC_SecondaryFireSound = {} -- The sound it plays when the secondary fire is used
SWEP.NPC_ReloadSound = {"weapons/smg1/smg1_reload.wav"}
	-- Primary Fire ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Primary.Damage				= 30 -- Damage
SWEP.Primary.ClipSize			= 40 -- Max amount of bullets per clip
SWEP.Primary.Delay				= 0.07 -- Time until it can shoot again
SWEP.Primary.Automatic			= true -- Is it automatic?
SWEP.Primary.Ammo				= "SMG1" -- Ammo type
SWEP.Primary.Sound				= {
	"weapon/smg.wav",
}
SWEP.Primary.DistantSound		= {
	"weapon/smg_echo.wav",
}