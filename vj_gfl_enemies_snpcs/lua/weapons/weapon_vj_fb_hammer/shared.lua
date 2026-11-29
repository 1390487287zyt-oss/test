if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base 						= "weapon_vj_base"
SWEP.PrintName					= "GFL_FB_Hammer"
SWEP.Author 					= "BUTTHE4D"
SWEP.Contact					= "http://steamcommunity.com/profiles/76561198180831682/"
SWEP.Purpose					= "This weapon is made for NPCs only"
SWEP.Instructions				= "Controls are like a regular weapon."
SWEP.Category					= "GFL"

SWEP.MadeForNPCsOnly = true
SWEP.ReplacementWeapon = "weapon_crowbar"
SWEP.WorldModel = "models/fbweaponsprops/cw_FB_Hammer01_WL.mdl"
SWEP.HoldType = "melee"
SWEP.WorldModel_UseCustomPosition = true
SWEP.WorldModel_CustomPositionAngle = Vector(-10,0,180)
SWEP.WorldModel_CustomPositionOrigin = Vector(-10,10,-25.2)
SWEP.WorldModel_CustomPositionBone = "ValveBiped.Bip01_R_Hand"

SWEP.NPC_TimeUntilFire = 0.4

SWEP.Primary.Damage = 80
SWEP.IsMeleeWeapon = true