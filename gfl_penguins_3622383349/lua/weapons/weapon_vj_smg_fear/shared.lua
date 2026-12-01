if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base 						= "weapon_vj_base"
SWEP.PrintName					= "RPL Sub-Machinegun"
SWEP.Author 					= "Comrade Communist"
SWEP.Contact					= "http://steamcommunity.com/groups/vrejgaming"
SWEP.Purpose					= "This weapon is made for Players and NPCs"
SWEP.Instructions				= "Controls are like a regular weapon."
SWEP.Category					= "VJ FEAR"
	-- Client Settings ---------------------------------------------------------------------------------------------------------------------------------------------
if (CLIENT) then
SWEP.Slot						= 2 -- Which weapon slot you want your SWEP to be in? (1 2 3 4 5 6) 
SWEP.SlotPos					= 4 -- Which part of that slot do you want the SWEP to be in? (1 2 3 4 5 6)
SWEP.SwayScale 					= 1 -- Default is 1, The scale of the viewmodel sway
end
		-- NPC Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.NPC_EnableDontUseRegulate 	= true -- Used for VJ Base SNPCs, if enabled the SNPC will remove use regulate
SWEP.NPC_NextPrimaryFire 		= 0.076 -- Next time it can use primary fire
SWEP.NPC_TimeUntilFire	 		= 0.1 -- How much time until the bullet/projectile is fired?
SWEP.NPC_AllowCustomSpread		= true -- Should the weapon be able to change the NPC's spread?

	-- Main Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.ViewModel					= "models/comrade/weapons/fear/v_smg.mdl"
SWEP.WorldModel					= "models/comrade/weapons/fear/w_smg.mdl"
SWEP.HoldType 					= "smg"
SWEP.Spawnable					= true
SWEP.ViewModelFlip				= false 
SWEP.AdminSpawnable				= false
	-- Primary Fire ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Primary.Damage				= 75 -- Damage
SWEP.Secondary.PlayerDamage		= 75 -- Put 1 to make it the same as above
SWEP.Primary.NumberOfShots		= 1 -- How many shots per attack?
SWEP.Primary.ClipSize			= 50 -- Max amount of bullets per clip
SWEP.Primary.ClipSizeReload		= 50 -- If there is x amount of bullets left in the clip, then reload
SWEP.Primary.DefaultClip		= 250 -- How much ammo do you get when you first pick up the weapon?
SWEP.Primary.Recoil				= 2 -- How much recoil does the player get?

SWEP.Primary.ConeSpray			= 0.3					// Hip fire accuracy
SWEP.Primary.ConeIncrement		= .5					// Rate of innacuracy
SWEP.Primary.ConeMax			= 1.1					// Maximum Innacuracy
SWEP.Primary.ConeDecrement		= 1.1					// Rate of accuracy

SWEP.Primary.NumShots		= 1
SWEP.Primary.Ammo			= "SMG1"
SWEP.NPC_CustomSpread	 		= 1.1
SWEP.Primary.Cone				= 7.1 -- How accurate is the bullet? (Players)
SWEP.Primary.Delay				= 0.05 -- Time until it can shoot again
SWEP.Primary.Tracer				= 1
SWEP.Primary.TakeAmmo			= 1 -- How much ammo should it take on each shot?
SWEP.Primary.Automatic			= true -- Is it automatic?
SWEP.Primary.Sound				= "bm_smgF"
SWEP.Primary.HasDistantSound	= true -- Does it have a distant sound when the gun is shot?
SWEP.Primary.DistantSound		= "" -- The distant sound
SWEP.Primary.DistantSoundVolume	= 0.5 -- Distant sound volume
SWEP.HasReloadSound				= true -- Does it have a reload sound? Remember even if this is set to false, the animation sound will still play!
SWEP.ReloadSound				= "weapons/smg1/smg1_reload.wav"
	-- Deployment Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.DelayOnDeploy 				= 1 -- Time until it can shoot again after deploying the weapon
	-- Reload Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.SetReloadingToFalseTime	= 2.5 -- Time until self.Reloading becomes false, so the gun for example can holster
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.PrimaryEffects_MuzzleFlash = false
SWEP.PrimaryEffects_MuzzleParticles = {"vj_rifle_top_left_glow"}
SWEP.PrimaryEffects_MuzzleParticlesAsOne = false -- If set to true, the base will spawn all the given particles instead of picking one
SWEP.PrimaryEffects_MuzzleAttachment = "muzzle"
SWEP.PrimaryEffects_SpawnShells = true
SWEP.PrimaryEffects_ShellAttachment = "shell"
SWEP.PrimaryEffects_ShellType = "VJ_Weapon_RifleShell1" -- VJ_Weapon_RifleShell1 | VJ_Weapon_PistolShell1 | VJ_Weapon_ShotgunShell1
SWEP.PrimaryEffects_SpawnDynamicLight = true
SWEP.PrimaryEffects_DynamicLightBrightness = 4
SWEP.PrimaryEffects_DynamicLightDistance = 120
SWEP.PrimaryEffects_DynamicLightColor = Color(255, 150, 60)

function SWEP:PrimaryAttackEffects()
	local vjeffectmuz = EffectData()
	vjeffectmuz:SetOrigin(self.Owner:GetShootPos())
	vjeffectmuz:SetEntity(self.Weapon)
	vjeffectmuz:SetStart(self.Owner:GetShootPos())
	vjeffectmuz:SetNormal(self.Owner:GetAimVector())
	vjeffectmuz:SetAttachment(1)
	vjeffectmuz:SetMagnitude(0)
	util.Effect("fear_muzzle2",vjeffectmuz)
	
	if GetConVarNumber("vj_wep_nobulletshells") == 0 then
	if !self.Owner:IsPlayer() then
	local vjeffect = EffectData()
	vjeffect:SetEntity(self.Weapon)
	vjeffect:SetOrigin(self.Owner:GetShootPos())
	vjeffect:SetNormal(self.Owner:GetAimVector())
	vjeffect:SetAttachment(1)
	util.Effect("VJ_Weapon_RifleShell1",vjeffect) end
	end

	if (SERVER) then
	if GetConVarNumber("vj_wep_nomuszzleflash") == 0 then
	local FireLight1 = ents.Create("light_dynamic")
	FireLight1:SetKeyValue("brightness", "2")
	if self.Owner:IsPlayer() then
	FireLight1:SetKeyValue("distance", "200") else FireLight1:SetKeyValue("distance", "350") end
	FireLight1:SetLocalPos(self.Owner:GetShootPos() +self:GetForward()*40 + self:GetUp()*-40)
	FireLight1:SetLocalAngles(self:GetAngles())
	FireLight1:Fire("Color", "255 250 60")
	FireLight1:SetParent(self)
	FireLight1:Spawn()
	FireLight1:Activate()
	FireLight1:Fire("TurnOn", "", 0)
	self:DeleteOnRemove(FireLight1)
	timer.Simple(0.07,function() if self:IsValid() then FireLight1:Remove() end end)
	end
 end
end

SWEP.ViewModelFOV		= 60
SWEP.Weight				= 5
SWEP.AutoSwitchTo		= false
SWEP.AutoSwitchFrom		= false
SWEP.NextSecondaryAttack = 0
SWEP.ShowWorldModel			= true
SWEP.FiresUnderwater = false



SWEP.DrawAmmo = true

SWEP.Primary.MinSpread = 0.4
SWEP.Primary.MaxSpread = 3
SWEP.Primary.MovementSpread = 5
SWEP.Primary.CurrentSpread = 0.4
SWEP.Primary.SpreadTimer = CurTime()
SWEP.Primary.SpreadTimerNumber = 0.25
SWEP.Primary.SpreadRecoil = 0.75
SWEP.Primary.NumberofShots = 1
SWEP.Primary.Force = 1

SWEP.Primary.TakeAmmo = 1
SWEP.Scope = 0
SWEP.ZoomFOV				= 75
SWEP.Idle = 0
SWEP.IdleTimer = CurTime()

--Extras
SWEP.ReloadHolster			= 2.2
SWEP.SilenceHolster			= 2


-- Accuracy
SWEP.CrouchCone				= 0.01 -- Accuracy when we're crouching
SWEP.CrouchWalkCone			= 0.02 -- Accuracy when we're crouching and walking
SWEP.WalkCone				= 0.025 -- Accuracy when we're walking
SWEP.AirCone				= 0.1 -- Accuracy when we're in air
SWEP.StandCone				= 0.015 -- Accuracy when we're standing still
SWEP.Delay					= 0.08	-- Delay For Not Zoom
SWEP.Recoil					= 1	-- Recoil For not Aimed
SWEP.RecoilZoom				= 0.6	-- Recoil For Zoom

function SWEP:CustomOnInitialize()
if self.Owner:IsPlayer() then
self.Primary.Damage				= 35

self:SetWeaponHoldType( self.HoldType )
self.Idle = 0
self.IdleTimer = CurTime() + 1

self.Owner.DropWeaponOnDeath = true -- Should it drop its weapon on death?
self.Owner.DropWeaponOnDeathAttachment = "anim_attachment_RH" -- Which attachment should it use for the weapon's position
end
 end

function SWEP:CustomOnDeploy()
if self.Owner:IsPlayer() then
self:SetWeaponHoldType( self.HoldType )
self.Weapon:SendWeaponAnim( ACT_VM_DRAW )
self:SetNextPrimaryFire( CurTime() + self.Owner:GetViewModel():SequenceDuration() )
self:SetNextSecondaryFire( CurTime() + self.Owner:GetViewModel():SequenceDuration() )
self.Scope = 0
self.Owner:SetFOV( 0, 0 )
self.Primary.CurrentSpread = self.Primary.MinSpread
self.Primary.SpreadTimer = CurTime()
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()
end
end




function SWEP:CustomOnThink()
if self.Owner:IsPlayer() then
if self.Primary.SpreadTimer <= CurTime() then
self.Primary.CurrentSpread = self.Primary.MinSpread
end
if self.Idle == 0 and self.IdleTimer > CurTime() and self.IdleTimer < CurTime() + 0.1 then
self.Weapon:SendWeaponAnim( ACT_VM_IDLE )
self.Idle = 1
end
end
end
function SWEP:SecondaryAttack()
if self.Owner:IsPlayer() then

	if self.Owner:KeyDown(IN_USE) and (self.Silenceable) then
	
	self:SetNWInt("skipthink", true)
	timer.Simple(self.SilenceHolster, 
		function() 
		if self.Weapon == nil then return end
		self:SetNWInt("skipthink", false)
	end)
	//Skip the entire Think Function
	
	self:SetIronsights( false )
	//Set the ironsight to false
	
	self:Silence()

	self.Owner:SetFOV(0, 0.15)
	self.Primary.Recoil = self.Recoil
	
	end

	--if not self.Owner:OnGround() then return end
	if self.Owner:KeyDown(IN_SPEED) then return end
	if self.Owner:KeyDown(IN_USE) then return end
	
	if ( self.NextSecondaryAttack > CurTime() ) then return end
	
	bIronsights = !self.Weapon:GetNetworkedBool( "Ironsights", false )
	
	self:SetIronsights( bIronsights )
	
	self.NextSecondaryAttack = CurTime() + 0.3
	end
end
function SWEP:SetIronsights(b)

	
	if self.Owner:KeyDown(IN_USE) then return end
	
	if self.Owner:KeyDown(IN_SPEED) then return end
	
	self.Weapon:SetNetworkedBool("Ironsights", b)
	
		if self.Weapon:GetNetworkedBool( "Ironsights", true) then
			self.Primary.Recoil = self.RecoilZoom
			self.IronSightsPos = self.AimSightsPos
			self.IronSightsAng = self.AimSightsAng
			self.Weapon:EmitSound("weapons/universal/iron_in.wav")
			self:GetOwner():SetFOV(45, 0.3)
				if self.CSSZoom then
					self.Primary.Recoil = self.RecoilZoom
					self.Primary.Delay  = self.DelayZoom
				end
		else
				self.Primary.Recoil = self.Recoil
				self.Owner:SetFOV(0, 0.15)
				if self.CSSZoom then
						self.Primary.Recoil = self.Recoil
						self.Primary.Delay  = self.Delay
				end
				self.Weapon:EmitSound("weapons/universal/iron_out.wav")
		end
		
end
SWEP.Spawnable	= false
SWEP.MadeForNPCsOnly = true
