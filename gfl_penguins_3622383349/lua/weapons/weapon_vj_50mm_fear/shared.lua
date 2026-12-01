if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base 						= "weapon_vj_base"
SWEP.PrintName					= "MP-50 Repeating Cannon"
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
SWEP.NPC_NextPrimaryFire 		= 0.686 -- Next time it can use primary fire
SWEP.NPC_TimeUntilFire	 		= 0.1 -- How much time until the bullet/projectile is fired?
SWEP.NPC_AllowCustomSpread		= true -- Should the weapon be able to change the NPC's spread?
SWEP.NPC_CustomSpread	 		= 0
	-- Main Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.ViewModel					= "models/comrade/weapons/fear/v_50mm.mdl"
SWEP.WorldModel					= "models/comrade/weapons/fear/w_50mm.mdl"
SWEP.HoldType 					= "ar2"
SWEP.Spawnable					= true
SWEP.ViewModelFlip				= false 
SWEP.AdminSpawnable				= false
	-- Primary Fire ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Primary.Damage				= 175 -- Damage
SWEP.Secondary.PlayerDamage		= 175 -- Put 1 to make it the same as above
SWEP.Primary.NumberOfShots		= 1 -- How many shots per attack?
SWEP.Primary.ClipSize			= 50 -- Max amount of bullets per clip
SWEP.Primary.ClipSizeReload		= 50 -- If there is x amount of bullets left in the clip, then reload
SWEP.Primary.DefaultClip		= 150 -- How much ammo do you get when you first pick up the weapon?
SWEP.Primary.Recoil				= 1 -- How much recoil does the player get?

SWEP.Primary.NumShots		= 1
SWEP.Primary.Ammo			= "ar2"
--SWEP.NPC_CustomSpread	 		= 0
SWEP.Primary.Cone				= 0.2 -- How accurate is the bullet? (Players)
SWEP.Primary.Delay				= 0.08 -- Time until it can shoot again
SWEP.Primary.Tracer				= 1
SWEP.Primary.TakeAmmo			= 1 -- How much ammo should it take on each shot?
SWEP.Primary.Automatic			= true -- Is it automatic?
SWEP.Primary.Sound				= ""
SWEP.Primary.Round         = "fear_50mp_55mm_v2"
SWEP.Primary.HasDistantSound	= true -- Does it have a distant sound when the gun is shot?
SWEP.Primary.DistantSound		= "50mmF" -- The distant sound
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
SWEP.PrimaryEffects_SpawnShells = false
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
SWEP.Primary.DisableBulletCode	= true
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
self.Primary.Damage				= 175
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
function SWEP:WeaponSound(snd, lvl)
	lvl = 75
	local chan = CHAN_AUTO
	if self.Owner:IsNPC() then
		chan = CHAN_WEAPON
	end
	self:EmitSound(snd, lvl, 100, 1, chan)
end
function SWEP:PrimaryAttack()

if self.Owner:IsPlayer() then

	self:WeaponSound("fear/cannon/fire.wav")
		self:FireRocket()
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
		self.Weapon:TakePrimaryAmmo(1)
		self.Weapon:SendWeaponAnim( ACT_VM_PRIMARYATTACK )
		self.Owner:SetAnimation( PLAYER_ATTACK1 )
		self.Weapon:SetNextPrimaryFire(CurTime()+1/(100/60))
		local fx 		= EffectData()
		fx:SetEntity(self.Weapon)
		fx:SetOrigin(self.Owner:GetShootPos())
		fx:SetNormal(self.Owner:GetAimVector())

		util.Effect("fear_muzzlelight",fx)
		self.Owner:SetAnimation( PLAYER_ATTACK1 )
		self.Owner:MuzzleFlash()

	if SERVER then
	local launcher = ents.Create("")
	if !launcher:IsValid() then return false end
	launcher:SetAngles(self.Owner:GetAngles()+Angle(0,0,0))
	launcher:SetPos(self.Owner:GetPos()+Vector(0,0,50))
	launcher:Spawn()
			launcher.Callback = function ( attacker, tr, dmginfo ) 
 		local dm = math.random(1,2)
				if ( dm == 1 ) then
			dmginfo:SetDamageType(DMG_BLAST)
				elseif ( dm == 2 ) then		
			dmginfo:SetDamageType(DMG_AIRBOAT)
			else
			end
			end
	end
	local myself = self
		local phys = ent:GetPhysicsObject()
		if IsValid(phys) then
			phys:SetVelocity(ang:Forward()*9999999999999999999999999999)
		end	
	self:SetWeaponHoldType("rpg")
	


	self.Idle = 0
self.IdleTimer = CurTime() + 0.6
end

	if self.Owner:IsNPC()  then
	//if self:GetOwner():KeyDown(IN_RELOAD) then return end
	//self:GetOwner():SetFOV(45, 0.3)
	//if !IsFirstTimePredicted() then return end
	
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
		
	local randomvector1 = math.Rand(-25,25)
	local randomvector2 = math.Rand(-25,25)		
	local att = self:GetAttachment(1)
	local posTgt = self.Owner:GetEnemy():LocalToWorld(self.Owner:GetEnemy():OBBCenter() + Vector(randomvector1,randomvector1,randomvector2)) 
	local angAcc = (posTgt -att.Pos):Angle()
	self:WeaponSound("fear/cannon/fire.wav")
	local trace = {}
		trace.start = self.Owner:GetShootPos()
		if self.Owner:GetEnemy():GetPos():Distance(self:GetPos()) > 10 then

		trace.endpos = self.Owner:GetShootPos() + self.Owner:GetAimVector() * 10^14
		end
		trace.filter = self.Owner
	local tr = util.TraceLine(trace)
	
	local vAng = (tr.HitPos-self.Owner:GetShootPos()):GetNormal():Angle()
	
	local dmginfo = DamageInfo();
	if tr.Entity:IsPlayer() then 
	dmginfo:SetDamage( 175 );
	else
	dmginfo:SetDamage( 175 );
	end
	dmginfo:SetAttacker( self:GetOwner() );
	dmginfo:SetInflictor( self.Weapon );
	

		
	local RailBeam = EffectData()
		RailBeam:SetEntity(self.Weapon)
		RailBeam:SetNormal(self.Owner:GetAimVector())
		RailBeam:SetAttachment(1)
		RailBeam:SetOrigin(tr.HitPos)

		util.Effect("fear_muzzlelight",RailBeam)
	
	local RailExplosion = EffectData()
		RailExplosion:SetStart(tr.HitPos)
		RailExplosion:SetNormal(tr.HitNormal)
		RailExplosion:SetScale(0.4)
		util.Effect("fear_50mp_exp", RailExplosion)
	    util.Effect("fear_50mp_exp1", RailExplosion)

	
	util.Decal("Scorch", tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal)
	
	if( dmginfo.SetDamageType ) then
		dmginfo:SetDamagePosition( tr.HitPos );
		dmginfo:SetDamageType( DMG_ENERGYBEAM  );
		util.BlastDamage(self.Weapon,self.Owner,tr.HitPos,100,50)
	end
	
				local spawnpos = owner:GetShootPos()
			if isnpc then
				spawnpos = self:GetNWVector("VJ_CurBulletPos")
			end
			//print(spawnpos)
			//VJ_CreateTestObject(spawnpos,self:GetAngles(),Color(0,0,255))


		if isnpc && owner.IsVJBaseSNPC == true then -- Make sure the VJ SNPC recognizes that it lost a ammunition, even though it was a custom bullet code
			self:SetClip1(self:Clip1() - 1)
		end
		if GetConVarNumber("vj_wep_nomuszzleflash") == 0 then owner:MuzzleFlash() end
	self:PrimaryAttackEffects()
	if isply then
		//self:ShootEffects("ToolTracer") -- Deprecated
		self:SendWeaponAnim(VJ_PICK(self.AnimTbl_PrimaryFire))
		owner:SetAnimation(PLAYER_ATTACK1)
		owner:ViewPunch(Angle(-self.Primary.Recoil, 0, 0))
		self:TakePrimaryAmmo(self.Primary.TakeAmmo)
	end

end

	
end	
function SWEP:FireRocket()

	if (CLIENT) then return end
	local proj = ents.Create("fear_50mp_55mm_v2")
	local ply_Ang = self:GetOwner():GetAimVector():Angle()
	local ply_Pos = self:GetOwner():GetShootPos() + ply_Ang:Forward()*-20 + ply_Ang:Up()*-9 + ply_Ang:Right()*10
	if self:GetOwner():IsPlayer() then proj:SetPos(ply_Pos) else proj:SetPos(self:GetNWVector("VJ_CurBulletPos")) end
	if self:GetOwner():IsPlayer() then proj:SetAngles(ply_Ang) else proj:SetAngles(self:GetOwner():GetAngles()) end
	proj:SetOwner(self:GetOwner())
	proj:Activate()
	proj:Spawn()
	
	local phys = proj:GetPhysicsObject()
	if phys:IsValid() then
		if self:GetOwner():IsPlayer() then
			phys:SetVelocity(self:GetOwner():GetAimVector() * 2500)
		else
			phys:SetVelocity(self:GetOwner():CalculateProjectile("Line", self:GetNWVector("VJ_CurBulletPos"), self:GetOwner():GetEnemy():GetPos() + self:GetOwner():GetEnemy():OBBCenter(), 2500))
		end
	end	
	
end
function SWEP:OnRemove()

	self:CustomOnRemove()
	self:StopParticles()
end
SWEP.Spawnable	= false
SWEP.MadeForNPCsOnly = true