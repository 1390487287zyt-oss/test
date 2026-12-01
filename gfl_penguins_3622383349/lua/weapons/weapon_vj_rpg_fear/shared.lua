if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base 						= "weapon_vj_base"
SWEP.PrintName					= "MOD-3 Multi-Rocket Launcher"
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
SWEP.NPC_NextPrimaryFire 		= 5.086 -- Next time it can use primary fire
SWEP.NPC_TimeUntilFire	 		= 0.1 -- How much time until the bullet/projectile is fired?
SWEP.NPC_AllowCustomSpread		= true -- Should the weapon be able to change the NPC's spread?
SWEP.NPC_CustomSpread	 		= 0
	-- Main Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.ViewModel					= "models/comrade/weapons/fear/v_rpg.mdl"
SWEP.WorldModel					= "models/comrade/weapons/fear/w_rpg.mdl"
SWEP.HoldType 					= "ar2"
SWEP.Spawnable					= true
SWEP.ViewModelFlip				= false 
SWEP.AdminSpawnable				= false
	-- Primary Fire ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Primary.Damage				= 800 -- Damage
SWEP.Secondary.PlayerDamage		= 25 -- Put 1 to make it the same as above
SWEP.Primary.NumberOfShots		= 3 -- How many shots per attack?
SWEP.Primary.ClipSize			= 15 -- Max amount of bullets per clip
SWEP.Primary.ClipSizeReload		= 15 -- If there is x amount of bullets left in the clip, then reload
SWEP.Primary.DefaultClip		= 30 -- How much ammo do you get when you first pick up the weapon?
SWEP.Primary.Recoil				= 1 -- How much recoil does the player get?

SWEP.Primary.NumShots		= 3
SWEP.Primary.Ammo			= "RPG_Round"
--SWEP.NPC_CustomSpread	 		= 0
SWEP.Primary.Cone				= 0.2 -- How accurate is the bullet? (Players)
SWEP.Primary.Delay				= 3.08 -- Time until it can shoot again
SWEP.Primary.Tracer				= 1
SWEP.Primary.TakeAmmo			= 3 -- How much ammo should it take on each shot?
SWEP.Primary.Automatic			= true -- Is it automatic?
SWEP.Primary.Sound				= "fear/MissileLauncher/fire.wav"
SWEP.Primary.HasDistantSound	= false -- Does it have a distant sound when the gun is shot?
SWEP.Primary.DistantSound		= "fear/AssaultRifle/fire1.wav" -- The distant sound
SWEP.Primary.DistantSoundVolume	= 0.5 -- Distant sound volume
SWEP.HasReloadSound				= true -- Does it have a reload sound? Remember even if this is set to false, the animation sound will still play!
SWEP.ReloadSound				= "weapons/smg1/smg1_reload.wav"
	-- Deployment Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.DelayOnDeploy 				= 1 -- Time until it can shoot again after deploying the weapon
	-- Reload Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.SetReloadingToFalseTime	= 2.5 -- Time until self.Reloading becomes false, so the gun for example can holster
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.PrimaryEffects_MuzzleFlash = true
SWEP.PrimaryEffects_MuzzleParticles = {"vj_rifle_full","vj_rifle_smoke_dark"}
SWEP.PrimaryEffects_MuzzleParticlesAsOne = false -- If set to true, the base will spawn all the given particles instead of picking one
SWEP.PrimaryEffects_MuzzleAttachment = "muzzle"
SWEP.PrimaryEffects_SpawnShells = true
SWEP.PrimaryEffects_ShellAttachment = "shell"
SWEP.PrimaryEffects_ShellType = "VJ_Weapon_RifleShell1" -- VJ_Weapon_RifleShell1 | VJ_Weapon_PistolShell1 | VJ_Weapon_ShotgunShell1
SWEP.PrimaryEffects_SpawnDynamicLight = true
SWEP.PrimaryEffects_DynamicLightBrightness = 4
SWEP.PrimaryEffects_DynamicLightDistance = 120
SWEP.PrimaryEffects_DynamicLightColor = Color(255, 150, 60)



SWEP.ViewModelFOV		= 60
SWEP.Weight				= 5
SWEP.AutoSwitchTo		= false
SWEP.AutoSwitchFrom		= false
SWEP.NextSecondaryAttack = 0
SWEP.ShowWorldModel			= true
SWEP.FiresUnderwater = false

SWEP.UseHands = true
SWEP.HoldType = "ar2"
SWEP.FiresUnderwater = false
SWEP.ViewModelFlip = true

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

SWEP.Primary.DisableBulletCode	= true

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
SWEP.MuzzleName				= "fear_50mp_muzzle"
SWEP.LightRight				= 6
SWEP.LightUp				= -15

function SWEP:CustomOnInitialize()
if self.Owner:IsNPC() then
self.Primary.ClipSize			= 9 -- Max amount of bullets per clip
self.Primary.ClipSizeReload		= 9 -- If there is x amount of bullets left in the clip, then reload
end
self:SetWeaponHoldType( self.HoldType )
self.Idle = 0
self.IdleTimer = CurTime() + 1

self.Owner.DropWeaponOnDeath = true -- Should it drop its weapon on death?
self.Owner.DropWeaponOnDeathAttachment = "anim_attachment_RH" -- Which attachment should it use for the weapon's position

 end

function SWEP:CustomOnDeploy()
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


function SWEP:CustomOnReload()
if self.Owner:IsPlayer() then
if self.Weapon:Clip1() < self.Primary.ClipSize and self.Weapon:Ammo1() > 0 then
self.Weapon:DefaultReload( ACT_VM_RELOAD )
self.Scope = 0
self.Owner:SetFOV( 0, 0 )
self.Primary.CurrentSpread = self.Primary.MinSpread
self.Primary.SpreadTimer = CurTime()
self.Idle = 0
self.IdleTimer = CurTime() + 3
end
end
end

function SWEP:CustomOnThink()
if self.Primary.SpreadTimer <= CurTime() then
self.Primary.CurrentSpread = self.Primary.MinSpread
end
if self.Idle == 0 and self.IdleTimer > CurTime() and self.IdleTimer < CurTime() + 0.1 then
self.Weapon:SendWeaponAnim( ACT_VM_IDLE )
self.Idle = 1
end

end
function SWEP:SecondaryAttack()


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

function SWEP:PrimaryAttack()

	self:SetNextPrimaryFire(CurTime() + self.Primary.Delay)
	local owner = self:GetOwner()
	local isnpc = owner:IsNPC()
	local isply = owner:IsPlayer()
	
	if self.Reloading == true then return end
	if isnpc && owner.VJ_IsBeingControlled == false && !IsValid(owner:GetEnemy()) then return end -- If the NPC owner isn't being controlled and doesn't have an enemy, then return end
	if (isply && self.Primary.AllowFireInWater == false && owner:WaterLevel() == 3) or (self:Clip1() <= 0) then owner:EmitSound(VJ_PICK(self.DryFireSound),self.DryFireSoundLevel,math.random(self.DryFireSoundPitch1,self.DryFireSoundPitch2)) return end
	if (!self:CanPrimaryAttack()) then return end

	if isnpc then
		timer.Simple(self.NPC_ExtraFireSoundTime, function()
			if IsValid(self) && IsValid(owner) then
				VJ_EmitSound(owner,self.NPC_ExtraFireSound,self.NPC_ExtraFireSoundLevel,math.Rand(self.NPC_ExtraFireSoundPitch.a, self.NPC_ExtraFireSoundPitch.b))
			end
		end)
	end
self.Weapon:EmitSound(self.Primary.Sound)

	if SERVER then
		if self.Owner:IsPlayer() then

			timer.Simple(0.1, function()
		local pos = self.Owner:GetShootPos()
		local ang = self.Owner:GetAimVector():Angle()
		pos = pos +ang:Right() *1 +ang:Up() *-4
		local ent = ents.Create("fear_rocket")
		ent:SetAngles(ang)
		ent:SetPos(pos)
		ent:SetOwner(self.Owner)
		ent:Spawn()
		ent:Activate()
				local phys = ent:GetPhysicsObject()
		if IsValid(phys) then
			phys:SetVelocity(ang:Forward() *3300)
		end	
		end)		
		timer.Simple(0.2, function()
				local pos2 = self.Owner:GetShootPos()
		local ang = self.Owner:GetAimVector():Angle()
		pos2 = pos2 +ang:Right() *10 +ang:Up() *-20
				local ent2 = ents.Create("fear_rocket")
		ent2:SetAngles(ang)
		ent2:SetPos(pos2)
		ent2:SetOwner(self.Owner)
		ent2:Spawn()
		ent2:Activate()
		local phys = ent2:GetPhysicsObject()
		if IsValid(phys) then
			phys:SetVelocity(ang:Forward() * 3300)
end
		end	)
				timer.Simple(0.3, function()
						local pos3 = self.Owner:GetShootPos()
		local ang = self.Owner:GetAimVector():Angle()
		pos3 = pos3 +ang:Right() *20 +ang:Up() *-4
				local ent3 = ents.Create("fear_rocket")
		ent3:SetAngles(ang)
		ent3:SetPos(pos3)
		ent3:SetOwner(self.Owner)
		ent3:Spawn()
		ent3:Activate()
		local phys = ent3:GetPhysicsObject()
		if IsValid(phys) then
			phys:SetVelocity(ang:Forward() * 3300)
		end	
		end)
	end	

	
		if self.Owner:IsNPC() then

	--self:TakePrimaryAmmo( 5 )
			timer.Simple(0.1, function()
		local pos = self.Owner:GetShootPos()
		local ang = self.Owner:GetAimVector():Angle()
		pos = pos +ang:Right() *1 +ang:Up() *10
		local ent = ents.Create("fear_rocket")
		ent:SetAngles(ang)
		ent:SetPos(pos)
		ent:SetOwner(self.Owner)
		ent:Spawn()
		ent:Activate()

				local phys = ent:GetPhysicsObject()
						if IsValid(phys) then
			phys:SetVelocity(ang:Forward() *3300)

		end	
		end)		
		timer.Simple(0.2, function()
				local pos2 = self.Owner:GetShootPos()
		local ang = self.Owner:GetAimVector():Angle()
		pos2 = pos2 +ang:Right() *10 +ang:Up() *10
				local ent2 = ents.Create("fear_rocket")
		ent2:SetAngles(ang)
		ent2:SetPos(pos2)
		ent2:SetOwner(self.Owner)
		ent2:Spawn()
		ent2:Activate()
		local phys = ent2:GetPhysicsObject()
		if IsValid(phys) then
			phys:SetVelocity(ang:Forward() * 3300)
end
		end	)
				timer.Simple(0.3, function()
						local pos3 = self.Owner:GetShootPos()
		local ang = self.Owner:GetAimVector():Angle()
		pos3 = pos3 +ang:Right() *20 +ang:Up() *10
				local ent3 = ents.Create("fear_rocket")
		ent3:SetAngles(ang)
		ent3:SetPos(pos3)
		ent3:SetOwner(self.Owner)
		ent3:Spawn()
		ent3:Activate()
		local phys = ent3:GetPhysicsObject()
		if IsValid(phys) then
			phys:SetVelocity(ang:Forward() * 3300)
		end	
		end)
	end	
end
		if GetConVarNumber("vj_wep_nomuszzleflash") == 0 then owner:MuzzleFlash() end
	self:PrimaryAttackEffects()
		if isnpc && owner.IsVJBaseSNPC == true then -- Make sure the VJ SNPC recognizes that it lost a ammunition, even though it was a custom bullet code
			self:SetClip1(self:Clip1() - 1)
		end
	if isply then
		//self:ShootEffects("ToolTracer") -- Deprecated
		self:SendWeaponAnim(VJ_PICK(self.AnimTbl_PrimaryFire))
		owner:SetAnimation(PLAYER_ATTACK1)
		owner:ViewPunch(Angle(-self.Primary.Recoil, 0, 0))
		self:TakePrimaryAmmo(self.Primary.TakeAmmo)
	end

	if ((game.SinglePlayer() && SERVER) || CLIENT) then
		self.Weapon:SetNetworkedFloat("LastShootTime", CurTime())
	end
end

function SWEP:Fire()

	end
	SWEP.Spawnable	= false
SWEP.MadeForNPCsOnly = true