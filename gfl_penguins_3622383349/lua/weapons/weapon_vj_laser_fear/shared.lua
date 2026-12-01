if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base 						= "weapon_vj_base"
SWEP.PrintName					= "Type-12 Laser Carbine"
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
SWEP.NPC_NextPrimaryFire 		= 0.086 -- Next time it can use primary fire
SWEP.NPC_TimeUntilFire	 		= 0.1 -- How much time until the bullet/projectile is fired?
SWEP.NPC_AllowCustomSpread		= true -- Should the weapon be able to change the NPC's spread?
SWEP.NPC_CustomSpread	 		= 0
	-- Main Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.ViewModel					= "models/comrade/weapons/fear/v_laser.mdl"
SWEP.WorldModel					= "models/comrade/weapons/fear/w_laser.mdl"
SWEP.HoldType 					= "ar2"
SWEP.Spawnable					= true
SWEP.ViewModelFlip				= false 
SWEP.AdminSpawnable				= false
	-- Primary Fire ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Primary.Damage				= 40 -- Damage
SWEP.Secondary.PlayerDamage		= 40 -- Put 1 to make it the same as above
SWEP.Primary.NumberOfShots		= 1 -- How many shots per attack?
SWEP.Primary.ClipSize			= 60 -- Max amount of bullets per clip
SWEP.Primary.ClipSizeReload		= 60 -- If there is x amount of bullets left in the clip, then reload
SWEP.Primary.DefaultClip		= 660 -- How much ammo do you get when you first pick up the weapon?
SWEP.Primary.Recoil				= 1 -- How much recoil does the player get?

SWEP.Primary.NumShots		= 1
SWEP.Primary.Ammo			= "ar2"
--SWEP.NPC_CustomSpread	 		= 0.5
SWEP.Primary.Cone				= 0.2 -- How accurate is the bullet? (Players)
SWEP.Primary.Delay				= 0.08 -- Time until it can shoot again
SWEP.Primary.Tracer				= 1
SWEP.Primary.TakeAmmo			= 1 -- How much ammo should it take on each shot?
SWEP.Primary.Automatic			= true -- Is it automatic?
SWEP.Primary.Sound				= "fear/LaserCarbine/LaserCarbine_Select_01.wav"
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
SWEP.PrimaryEffects_MuzzleFlash = false
SWEP.PrimaryEffects_MuzzleParticles = {"vj_rifle_smoke_dark"}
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
SWEP.Damage						= 40
SWEP.Force						= 10
SWEP.Primary.TakeAmmo = 1
SWEP.Scope = 0
SWEP.ZoomFOV				= 75
SWEP.Idle = 0
SWEP.IdleTimer = CurTime()
SWEP.Spread						= Vector(0.01, 0.001, 0)
--Extras
SWEP.ReloadHolster			= 2.2
SWEP.SilenceHolster			= 2
SWEP.MuzzleEffect    			= "MuzzleFlash"
SWEP.ShellEffect				= ""
SWEP.Tracer						= "red_ray_6"
SWEP.SpreadMPenalty				= 0.5
SWEP.BurstCount					= 0
SWEP.BurstDelay					= 0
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
self.Primary.Damage				= 40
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
function SWEP:Think()
	if 	self.Owner:KeyPressed(IN_ATTACK) then

	end

	if 	self.Owner:KeyReleased(IN_ATTACK) then
		self:KillSounds()
		self.Owner:ConCommand("pp_mat_overlay \"\"")
		self.Weapon:EmitSound(Sound("fear/lasercarbine/lasercarbine_fire_stop_01.wav"))
	end
if self.Primary.SpreadTimer <= CurTime() then
self.Primary.CurrentSpread = self.Primary.MinSpread
end
if self.Idle == 0 and self.IdleTimer > CurTime() and self.IdleTimer < CurTime() + 0.1 then
self.Weapon:SendWeaponAnim( ACT_VM_IDLE )
self.Idle = 1
end
if self.Weapon:Ammo1() > self.Primary.DefaultClip then
self.Owner:SetAmmo( self.Primary.DefaultClip, self.Primary.Ammo )
end
end

SWEP.Primary.Special		= Sound("fear/LaserCarbine/LaserCarbine_Select_01.wav")
SWEP.Primary.Special1		= Sound("fear/LaserCarbine/LaserCarbine_Deselect_01.wav")
function SWEP:Deploy()
self:EmitSound(self.Primary.Special)
self:SetWeaponHoldType( self.HoldType )
self.Weapon:SendWeaponAnim( ACT_VM_DRAW )
self:SetNextPrimaryFire( CurTime() + self.Owner:GetViewModel():SequenceDuration() )
self:SetNextSecondaryFire( CurTime() + self.Owner:GetViewModel():SequenceDuration() )
	self:NextThink( CurTime() + self:SequenceDuration() )
self.Scope = 0

self.Primary.CurrentSpread = self.Primary.MinSpread
self.Primary.SpreadTimer = CurTime()
self.Idle = 0
self.IdleTimer = CurTime() + self.Owner:GetViewModel():SequenceDuration()

end
function SWEP:PrimaryAttack(UseAlt)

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
	local firesd = VJ_PICK(self.Primary.Sound)
	if firesd != false then
		self:EmitSound(firesd, 80, math.random(90,100))
		//sound.Play(firesd,self:GetPos(),80,math.random(90,100))
	end
	if self.Primary.HasDistantSound == true then
		local farsd = VJ_PICK(self.Primary.DistantSound)
		if farsd != false then
			sound.Play(farsd,self:GetPos(),self.Primary.DistantSoundLevel,math.random(self.Primary.DistantSoundPitch1,self.Primary.DistantSoundPitch2),self.Primary.DistantSoundVolume)
		end
	end
	
	if self.Primary.DisableBulletCode == false then
	self:Effect("effect_laser_trrd", "effect_laser_trrd")
if self.Owner:IsPlayer() then

		local trace = self.Owner:GetEyeTrace()
	local length = (self.Owner:GetShootPos() - trace.HitPos):Length()
		local bullet = {}
	bullet.Num 		= 1
	bullet.Src 		= self.Owner:GetShootPos()			-- Source
	bullet.Dir 		= self.Owner:GetAimVector()			-- Dir of bullet
	bullet.Spread 	= Vector( 0, 0, 0 )			-- Aim Cone
	bullet.Tracer	= 100									-- Show a tracer on every x bullets 
	bullet.Force	= 0	
bullet.Damage	= 80	-- Amount of force to give to phys objects
	bullet.AmmoType = "GaussEnergy"
	bullet.TracerName = "faton"
			bullet.Callback = function ( attacker, tr, dmginfo ) 
 		local dm = math.random(1,2)
				if ( dm == 1 ) then
			dmginfo:SetDamageType(DMG_AIRBOAT)
				elseif ( dm == 2 ) then		
			dmginfo:SetDamageType(DMG_AIRBOAT)
			else
			end
			end
			self.Owner:ViewPunchReset()
	self.Owner:SetVelocity(self.Owner:GetAimVector()*0)
	self.Owner:FireBullets( bullet )			
		local Pos1 = trace.HitPos + trace.HitNormal
	local Pos2 = trace.HitPos - trace.HitNormal
	util.Decal( "RedGlowFade", Pos1, Pos2 ) 
	local effectdata = EffectData()
		effectdata:SetOrigin( trace.HitPos )
		effectdata:SetStart( self.Owner:GetShootPos() )
		effectdata:SetAttachment( 1 )
		effectdata:SetEntity( self.Weapon )
		effectdata:SetScale( length * 10 )	
	
	util.Effect( "effect_laser_trrd", effectdata )
	self:SetNextPrimaryFire(CurTime()+0.045)
	self:SetNextSecondaryFire(CurTime()+0.2)
	self:Tracer()		
	self.Idle = 0
self.IdleTimer = CurTime() + 0.6
		self.Weapon:EmitSound(Sound("fear/lasercarbine/lasercarbine_fire_start_01.wav"))
		self.EmitMusic = CreateSound( self.Owner, Sound( "fear/lasercarbine/lasercarbine_fire_loop_01.mp3" ) )
		if ( self.EmitMusic ) then
		self.EmitMusic:Play()

	end	
end	
	if self.Owner:IsNPC()  then
		local curtime = CurTime()

		for i=0, self.BurstCount do
		
			timer.Simple(i * self.BurstDelay, function()
						
	local owner = self.Owner
	
	local muzzlePos = self.Weapon:GetAttachment(1).Pos

	local spread = nil
	
		spread = self.Spread
	
	local bullet = {}
	bullet.Attacker = owner
	bullet.Damage = self.Damage + math.random(2, 3)
	bullet.Force  = 0
	bullet.Num = 1
	bullet.Tracer = 1
	bullet.TracerName = "red_ray_6"
	bullet.AmmoType = self.Primary.Ammo
	bullet.Src 		= self.Owner:GetShootPos()			-- Source
	bullet.Dir 		= self.Owner:GetAimVector()			-- Dir of bullet
	bullet.Spread = Vector( 0, 0, 0 )
	
	owner:FireBullets(bullet)
	self:ShootEffects()
				bullet.Callback = function ( attacker, tr, dmginfo ) 
 		local dm = math.random(1,2)
				if ( dm == 1 ) then
			dmginfo:SetDamageType(DMG_AIRBOAT)
				elseif ( dm == 2 ) then		
			dmginfo:SetDamageType(DMG_AIRBOAT)
			else
			end
			end

	
self.Owner:EmitSound("npc_fear_weps/laser/fire.wav", 75, 100)
			
			end)
		
		end
		
	end
			-- Spawn Position
			local spawnpos = owner:GetShootPos()
			if isnpc then
				spawnpos = self:GetNWVector("VJ_CurBulletPos")
			end
			//print(spawnpos)
			//VJ_CreateTestObject(spawnpos,self:GetAngles(),Color(0,0,255))

	else
		if isnpc && owner.IsVJBaseSNPC == true then -- Make sure the VJ SNPC recognizes that it lost a ammunition, even though it was a custom bullet code
			self:SetClip1(self:Clip1() - 1)
		end
	end
			self:TakePrimaryAmmo(self.Primary.TakeAmmo)
	if GetConVarNumber("vj_wep_nomuszzleflash") == 0 then owner:MuzzleFlash() end
	self:PrimaryAttackEffects()
	if isply then
		//self:ShootEffects("ToolTracer") -- Deprecated
		self:SendWeaponAnim(VJ_PICK(self.AnimTbl_PrimaryFire))
		owner:SetAnimation(PLAYER_ATTACK1)
		owner:ViewPunch(Angle(-self.Primary.Recoil, 0, 0))

	end

	end


function SWEP:Effect(tr,p)

	local ef = EffectData()


	util.Effect(p, ef, true, true)		

	if self.Owner:IsPlayer() then
	ef:SetOrigin(self.Owner:GetEyeTrace().HitPos)	
	end
	for i = 1, 25 do
		util.Effect(tr, ef, true, true)
	end

end	
function SWEP:StopIdle()
timer.Destroy( "weapon_idle" .. self:EntIndex() )
end
function SWEP:Reload()
if self.Owner:IsPlayer() then
		self:KillSounds()
		self:EntIndex()
if self.Weapon:Clip1() < self.Primary.ClipSize and self.Weapon:Ammo1() > 0 then
self.Weapon:DefaultReload( ACT_VM_RELOAD )
self.Scope = 0
		self:KillSounds()
		self:EntIndex()
self.Owner:SetFOV( 0, 0 )
self.Primary.CurrentSpread = self.Primary.MinSpread
self.Primary.SpreadTimer = CurTime()
self.Idle = 0
self.IdleTimer = CurTime() + 2.8
end
end
	if !IsValid(self) or !IsValid(self:GetOwner()) or !self:GetOwner():Alive() or !self:GetOwner():IsPlayer() or self:GetOwner():GetAmmoCount(self.Primary.Ammo) == 0 or !self:GetOwner():KeyDown(IN_RELOAD) or self.Reloading == true then return end
	local smallerthanthis = self.Primary.ClipSize - 1
	if self:Clip1() <= smallerthanthis then
		local setcorrectnum = self.Primary.ClipSize - self:Clip1()
		local test = setcorrectnum + self:Clip1()
		self.Reloading = true
		self:CustomOnReload()
		if self.HasReloadSound == true then self:GetOwner():EmitSound(VJ_PICK(self.ReloadSound),50,math.random(90,100)) end
		if self:GetOwner():IsPlayer() then
			self:SendWeaponAnim(VJ_PICK(self.AnimTbl_Reload)) //self:SendWeaponAnim(VJ_PICK(self.AnimTbl_Reload))
			self:GetOwner():SetAnimation(PLAYER_RELOAD)
			timer.Simple(self.Reload_TimeUntilAmmoIsSet,function() if IsValid(self) then self:GetOwner():RemoveAmmo(setcorrectnum,self.Primary.Ammo) self:SetClip1(test) end end)
			timer.Simple(self.Reload_TimeUntilFinished,function() if IsValid(self) then self.Reloading = false self:DoIdleAnimation() end end)
		end
		return true
	end
end


function SWEP:KillSounds()
	if ( self.EmitMusic ) then self.EmitMusic:Stop() self.EmitMusic = nil end
end
function SWEP:Tracer()

			local tr = self.Owner:GetEyeTrace()
			
			local effectdata = EffectData() 
			effectdata:SetOrigin( tr.HitPos ) 
			effectdata:SetStart( self.Owner:GetShootPos() )
			effectdata:SetAttachment( 1 ) 
			effectdata:SetEntity( self.Weapon )

			util.Effect("laser_muzzlelight", effectdata, true, true )
end

function SWEP:DoImpactEffect( tr )
if self.Owner:IsPlayer() then
	if (tr.HitSky) then return end
	--util.Decal("FadingScorch", tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal)

	local effect = EffectData()
	effect:SetOrigin(tr.HitPos)
	effect:SetNormal( tr.HitNormal )
	util.Effect("cball_explode", effect)
	
	return true
	end
end
function SWEP:Shoot()

end

function SWEP:ShootEffects()


	local muzzleEffect = EffectData()
	local muzzleAttach = self.Weapon:GetAttachment(1)
	muzzleEffect:SetEntity(self.Weapon)
	muzzleEffect:SetAngles(muzzleAttach.Ang)
	muzzleEffect:SetScale(1)
	muzzleEffect:SetMagnitude(1)
	muzzleEffect:SetRadius(1)
	util.Effect(self.MuzzleEffect, muzzleEffect)

	local shellEffect = EffectData()
	local shellAttach = self.Weapon:GetAttachment(1)
	shellEffect:SetEntity(self.Weapon)
	shellEffect:SetAngles(shellAttach.Ang)
	shellEffect:SetScale(1)
	shellEffect:SetMagnitude(1)
	shellEffect:SetRadius(1)
	util.Effect(self.ShellEffect, shellEffect)

	util.Effect("laser_muzzlelight", shellEffect)
	self.Owner:MuzzleFlash()


end
SWEP.Spawnable	= false
SWEP.MadeForNPCsOnly = true