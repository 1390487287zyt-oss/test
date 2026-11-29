AddCSLuaFile()

SWEP.Base = "weapon_vj_base"
SWEP.PrintName	= "GFL_URNC_ROCKETLAUNCHER"
SWEP.Author = "BUTTHE4D"
SWEP.Contact = "http://steamcommunity.com/groups/vrejgaming"
SWEP.Category = "GFL"
SWEP.AdminSpawnable = false
SWEP.Spawnable = false

SWEP.ViewModel	= "models/gfl1urncweaponssprops/RCCB_Weapon_RPM-2.mdl"
SWEP.WorldModel	= "models/gfl1urncweaponssprops/RCCB_Weapon_RPM-2.mdl"
SWEP.WorldModel_UseCustomPosition = true
SWEP.WorldModel_CustomPositionAngle = Vector(-10,90,180)
SWEP.WorldModel_CustomPositionOrigin = Vector(1.5,-1,3.5)
SWEP.HoldType = "rpg"
SWEP.ViewModelFOV = 90
SWEP.Slot = 4
SWEP.SlotPos = 4
SWEP.UseHands = true


SWEP.NPC_NextPrimaryFire = 5
SWEP.NPC_TimeUntilFire = 0.3
SWEP.NPC_BulletSpawnAttachment = "missile"
SWEP.NPC_FiringDistanceScale = 2.5
SWEP.NPC_StandingOnly = true

SWEP.Primary.Damage = 300
SWEP.Primary.Force = 5
SWEP.Primary.ClipSize = 2
SWEP.Primary.Recoil = 0.6
SWEP.Primary.Delay = 0.3
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "RPG_Round"
SWEP.Primary.Sound				= {"vj_killzone2/weapons/isarocketlauncher/fire.wav"}
SWEP.Primary.DistantSound		= {"vj_killzone2/weapons/shared/rpg_fire_far.wav"}
SWEP.Primary.DisableBulletCode = true
SWEP.PrimaryEffects_MuzzleAttachment = 1
SWEP.PrimaryEffects_SpawnShells = false

SWEP.HasReloadSound = true
SWEP.Reload_TimeUntilAmmoIsSet = 0.8
SWEP.ReloadSound = "vj_base/weapons/reload_rpg.wav"
SWEP.MadeForNPCsOnly = true -- Is this weapon meant to be for NPCs only?
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:OnPrimaryAttack(status, statusData)
	if status == "Init" then
		if CLIENT then return end
		local owner = self:GetOwner()
		local projectile = ents.Create("obj_vj_rocket")
		local spawnPos = self:GetBulletPos()
		if owner:IsPlayer() then
			local plyAng = owner:GetAimVector():Angle()
			projectile:SetPos(owner:GetShootPos() + plyAng:Forward()*-20 + plyAng:Up()*-9 + plyAng:Right()*10)
			owner:GetViewModel():SetBodygroup(1, 1)
		else
			projectile:SetPos(spawnPos)
		end
		projectile:SetOwner(owner)
		projectile:Activate()
		projectile:Spawn()
		
		local phys = projectile:GetPhysicsObject()
		if IsValid(phys) then
			if owner.IsVJBaseSNPC then
				phys:SetVelocity(VJ.CalculateTrajectory(owner, owner:GetEnemy(), "Line", spawnPos, 1, 2500))
			elseif owner:IsPlayer() then
				phys:SetVelocity(owner:GetAimVector() * 2500)
			else
				phys:SetVelocity(VJ.CalculateTrajectory(owner, owner:GetEnemy(), "Line", spawnPos, owner:GetEnemy():GetPos() + owner:GetEnemy():OBBCenter(), 2500))
			end
			projectile:SetAngles(projectile:GetVelocity():GetNormal():Angle())
		end
	end
end