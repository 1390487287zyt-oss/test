if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base 						= "weapon_vj_base"
SWEP.PrintName					= "KILLZONE_COMBAT_KNIFE"
SWEP.Author 					= "Helghast Loyalist"
SWEP.Contact					= "http://steamcommunity.com/groups/vrejgaming"
SWEP.Purpose					= "This weapon is made for Players and NPCs"
SWEP.Instructions				= "Controls are like a regular weapon."
SWEP.Category					= "VJ Base"
SWEP.MadeForNPCsOnly = true -- Is this weapon meant to be for NPCs only?
	-- NPC Settings ---------------------------------------------------------------------------------------------------------------------------------------------
--SWEP.NPC_NextPrimaryFire = 1 -- Next time it can use primary fire
--SWEP.NPC_TimeUntilFire = 0.5 -- How much time until the bullet/projectile is fired?
	-- Main Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.WorldModel = "models/kz2vj/weapons/w_combat_knife.mdl"
SWEP.HoldType = "knife"
	-- Primary Fire ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Primary.Damage = 55 -- Damage
SWEP.IsMeleeWeapon = true -- Should this weapon be a melee weapon?
SWEP.MeleeWeaponSound_Hit = {"vj_killzone2/weapons/combatknife/knife_hit1.wav","vj_killzone2/weapons/combatknife/knife_hit2.wav","vj_killzone2/weapons/combatknife/knife_hit3.wav","vj_killzone2/weapons/combatknife/knife_hit4.wav",} -- Sound it plays when it hits something
SWEP.MeleeWeaponSound_Miss = {"vj_killzone2/weapons/combatknife/knife_slash1.wav","vj_killzone2/weapons/combatknife/knife_slash2.wav"} -- Sound it plays when it misses (Doesn't hit anything)
--SWEP.MeleeWeaponDistance = 80 -- If it's this close, it will attack

