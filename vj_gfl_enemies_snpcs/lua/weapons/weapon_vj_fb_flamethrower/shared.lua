if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base 						= "weapon_vj_base"
SWEP.PrintName					= "GFL_FB_Flamethrower"
SWEP.Author 					= "BUTTHE4D"
SWEP.Contact					= "http://steamcommunity.com/profiles/76561198180831682/"
SWEP.Purpose					= "This weapon is made for NPCs"
SWEP.Instructions				= "Controls are like a regular weapon."
SWEP.Category					= "GFL"
	-- Client Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.WorldModel = "models/fbweaponsprops/cw_Oljefat_flame.mdl"
SWEP.ViewModel	= "models/fbweaponsprops/cw_Oljefat_flame.mdl"
SWEP.HoldType = "smg"
SWEP.MadeForNPCsOnly = true
SWEP.Spawnable = false
SWEP.AdminOnly = false
SWEP.WorldModel_UseCustomPosition = true -- Should the gun use custom position? This can be used to fix guns that are in the crotch
SWEP.WorldModel_CustomPositionAngle = Vector(-10,0,180)
SWEP.WorldModel_CustomPositionOrigin = Vector(-5,20,-1.2)
SWEP.WorldModel_CustomPositionBone = "ValveBiped.Bip01_R_Hand"
-- NPC Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.NPC_NextPrimaryFire = 0.02
SWEP.NPC_TimeUntilFire = 0
SWEP.NPC_FiringDistanceScale = 0.30
SWEP.NPC_ReloadSound = {"vj_killzone2/weapons/port_flamer/flamer_reload.wav"}
-- Primary Fire ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Primary.ClipSize = 200
SWEP.Primary.Ammo = "SMG1"
SWEP.Primary.Sound = {}
SWEP.Primary.DisableBulletCode = true
--SWEP.PrimaryEffects_MuzzleFlash = false
SWEP.PrimaryEffects_MuzzleParticles = {"vj_rifle_sparks1"}
SWEP.PrimaryEffects_SpawnShells = false
SWEP.PrimaryEffects_SpawnDynamicLight = false
-- Dry Fire Variables ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.DryFireSound = {"vj_killzone2/weapons/port_flamer/ft_empty1.wav","vj_killzone2/weapons/port_flamer/ft_empty2.wav","vj_killzone2/weapons/port_flamer/ft_empty3.wav"}
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:CustomOnInitialize()
 self.IsUsingFlame = false
 -- Initialize the firing loop sounds that will be used later
 self.NextStopFireLoop = CurTime()
 self.FireLoop1 = CreateSound(self, "vj_killzone2/weapons/port_flame/flamer_fire.wav")
 self.FireLoop1:SetSoundLevel(80)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:OnThink()
    -- Stop the firing loop sound if we are no longer firing!
    if CurTime() > self.NextStopFireLoop then
        if self.FireLoop1:IsPlaying() then self.FireLoop1:Stop() VJ.EmitSound(self, "vj_killzone2/weapons/port_flame/flamer_stop.wav", 75, 100) self:StopParticles() if IsValid(self.LightGlow_Fire) then self.LightGlow_Fire:Remove() end self.IsUsingFlame = false end
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:OwnerChanged()
    VJ.STOPSOUND(self.FireLoop1)
    self:StopParticles()
    if IsValid(self.LightGlow) then self.LightGlow:Remove() end
    if IsValid(self.LightGlow_Fire) then self.LightGlow_Fire:Remove() end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:OnPrimaryAttack(status, statusData)
	if status == "Init" then
		if CLIENT then return end
		-- Create flame particles
		if !self.IsUsingFlame then
			self:StopParticles()
			ParticleEffectAttach("flame_glcw",PATTACH_POINT_FOLLOW,self,1)
			local LightGlow_Fire = ents.Create("light_dynamic")
			LightGlow_Fire:SetKeyValue("brightness", "4")
			LightGlow_Fire:SetKeyValue("distance", "120")
			LightGlow_Fire:SetLocalPos(self:GetPos() +self:OBBCenter())
			LightGlow_Fire:SetLocalAngles(self:GetAngles())
			LightGlow_Fire:Fire("Color", "182 136 11")
			LightGlow_Fire:SetParent(self)
			LightGlow_Fire:Spawn()
			LightGlow_Fire:Activate()
			LightGlow_Fire:Fire("SetParentAttachment","muzzle")
			LightGlow_Fire:Fire("TurnOn", "", 0)
			self:DeleteOnRemove(LightGlow_Fire)
			self.LightGlow_Fire = LightGlow_Fire
			self.IsUsingFlame = true
		end
		-- Play the firing sound
		self.NextStopFireLoop = CurTime() + 0.2
		self.FireLoop1:Play()

		-- Deal radius fire damage
		VJ.ApplyRadiusDamage(self.Owner, self.Owner, self.Owner:GetPos() + self.Owner:OBBCenter(), 250, math.random(2,5), DMG_BURN, true, true, {UseCone=true, UseConeDegree=20}, function(ent) if !ent:IsOnFire() && (ent:IsPlayer() or ent:IsNPC()) then ent:Ignite(5) end end)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function SWEP:CustomOnRemove()
    VJ.STOPSOUND(self.FireLoop1)
    self:StopParticles()
end