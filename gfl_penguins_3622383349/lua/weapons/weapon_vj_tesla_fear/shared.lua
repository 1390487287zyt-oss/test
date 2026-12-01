if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base 						= "weapon_vj_base"
SWEP.PrintName					= "LP4 Lightning Arc Weapon"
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
SWEP.NPC_NextPrimaryFire 		= 1.086 -- Next time it can use primary fire
SWEP.NPC_TimeUntilFire	 		= 0.1 -- How much time until the bullet/projectile is fired?
SWEP.NPC_AllowCustomSpread		= true -- Should the weapon be able to change the NPC's spread?
SWEP.NPC_CustomSpread	 		= 1
	-- Main Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.ViewModel					= "models/comrade/weapons/fear/v_tesla.mdl"
SWEP.WorldModel					= "models/comrade/weapons/fear/w_tesla.mdl"
SWEP.HoldType 					= "ar2"
SWEP.Spawnable					= true
SWEP.ViewModelFlip				= false 
SWEP.AdminSpawnable				= false
	-- Primary Fire ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Primary.Damage				= 75 -- Damage
SWEP.Secondary.PlayerDamage		= 15 -- Put 1 to make it the same as above
SWEP.Primary.NumberOfShots		= 3 -- How many shots per attack?
SWEP.Primary.ClipSize			= 8 -- Max amount of bullets per clip
SWEP.Primary.ClipSizeReload		= 8 -- If there is x amount of bullets left in the clip, then reload
SWEP.Primary.DefaultClip		= 16 -- How much ammo do you get when you first pick up the weapon?
SWEP.Primary.Recoil				= 1 -- How much recoil does the player get?
SWEP.Primary.TracerType			= "AR2Tracer" -- Tracer type (Examples: AR2, laster, 9mm)
SWEP.Primary.NumShots		= 1
SWEP.Primary.Ammo			= "XBowBolt"
--SWEP.NPC_CustomSpread	 		= 0
SWEP.Primary.Cone				= 0.2 -- How accurate is the bullet? (Players)
SWEP.Primary.Delay				= 1.08 -- Time until it can shoot again
SWEP.Primary.Tracer				= 1
SWEP.Primary.TakeAmmo			= 1 -- How much ammo should it take on each shot?
SWEP.Primary.Automatic			= true -- Is it automatic?
SWEP.Primary.Sound				= "fear/ChainLightningGun/ChainLightningGun_FIRE.wav"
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
SWEP.PrimaryEffects_SpawnShells = false
SWEP.PrimaryEffects_ShellAttachment = "shell"
SWEP.PrimaryEffects_ShellType = "VJ_Weapon_RifleShell1" -- VJ_Weapon_RifleShell1 | VJ_Weapon_PistolShell1 | VJ_Weapon_ShotgunShell1
SWEP.PrimaryEffects_SpawnDynamicLight = true
SWEP.PrimaryEffects_DynamicLightBrightness = 4
SWEP.PrimaryEffects_DynamicLightDistance = 120
SWEP.PrimaryEffects_DynamicLightColor = Color(50, 50, 255)

SWEP.VfxMuzzleParticle 		= "tbolt_muzzle"
SWEP.VfxMuzzleRule 			= 2
SWEP.VfxMuzzleColor 		= Color( 100, 130, 255, 255 )
SWEP.VfxMuzzleBrightness 	= 1
SWEP.VfxMuzzleFOV 			= 120
SWEP.VfxMuzzleFarZ 			= 420
SWEP.IronSightsPos = Vector(-4.511, -6.6, 0.62)
SWEP.IronSightsAng = Vector(-1.4, -1.6, 0)
SWEP.SightsPos = Vector(-4.511, -6.6, 0.62)
SWEP.SightsAng = Vector(-1.4, -1.6, 0)
SWEP.RunSightsPos = Vector(-0.706, 0.225, 1.133)
SWEP.RunSightsAng = Vector(-15.757, 9.204, -12.655)
SWEP.ViewModelFOV			= 62
SWEP.ViewModelFlip			= false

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
SWEP.Charge				= 0.4
SWEP.ChargeDrain			= 0.6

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
PrecacheParticleSystem("sanctum_beam")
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


	if ( game.SinglePlayer() && SERVER ) || ( !game.SinglePlayer() ) then
		self.scifisState = scifis_STATE_IDLE
		self.scifisMeleeCharge = 0
		self.scifisACC = 2.5
	end
	
	if ( CLIENT ) then
		self.scifisState = scifis_STATE_IDLE -- doubled as a hotfix for level transitions.
	end
	
	self.scifisNextAmmoDrain = 0
	
	menu = 0
	sprint = 0
	rouch = 0
	melee = 0
	Mul = 0
	if SERVER then
		self.idlesound = CreateSound(self.Owner, "fear/ChainLightningGun/ChainLightningGun_beam.wav")
		self.idlesound:Play()
		self.idlesound:ChangeVolume(0.25)
	end
end
function SWEP:OnRemove()
	if SERVER then
		if self.idlesound then self.idlesound:Stop() end
	end
	
end
local ent = {
	"combine_mine",
	"sanctum_mine_ent",
	"s_ar_grenade",
	"s_bc_sticky_grenade",
	"s_hc_ball",
	"s_hc_rocket",
	"s_rex_projectile",
	"s_rex_missile",
	"npc_grenade_frag",
	"npc_satchel",
	"rpg_missile",
	"grenade_ar2",
	"prop_combine_ball",
	"hunter_flechette"
	}
	function SWEP:PlayDeploySound()

	local owner = self:GetOwner()
	if (owner && owner:IsValid() && owner:IsPlayer() && owner:Alive()) then
		self:EmitSound(self.DeploySound)
	end
end
function SWEP:Holster(wep)
	if SERVER then
		if self.idlesound then self.idlesound:Stop() end
	end
	
	//if CLIENT then return end
	if self == wep or self.Reloading == true then return end
	self.HasIdleAnimation = false
	//self:SendWeaponAnim(ACT_VM_HOLSTER)
	return true
end


function SWEP:CustomOnThink()
if (SERVER) then
	self.StartLight1 = ents.Create("light_dynamic")
	self.StartLight1:SetKeyValue("brightness", "1")
	self.StartLight1:SetKeyValue("distance", "200")
	self.StartLight1:SetLocalPos(self:GetPos())
	self.StartLight1:SetLocalAngles( self:GetAngles() )
	self.StartLight1:Fire("Color", "50 50 255")
	self.StartLight1:SetParent(self)
	self.StartLight1:Spawn()
	self.StartLight1:Activate()
	self.StartLight1:Fire("TurnOn", "", 0)
	self.StartLight1:Fire("Kill","",0.1)
	self:DeleteOnRemove(self.StartLight1)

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
			local effectdata = EffectData()
		effectdata:SetOrigin(self.Owner:GetPos())
				util.Effect("s_tesla_light_effect", effectdata)


	local bullet = {}
			bullet.Num = self.Primary.NumberOfShots
			bullet.Tracer = self.Primary.Tracer
			bullet.HullSize = 16
			bullet.TracerName = "tbolt_tracer_cheap"
			bullet.Distance = 92560
			bullet.Force = 5
			bullet.Dir = owner:GetAimVector()
			bullet.AmmoType = self.Primary.Ammo
			self:Shoot()
			
	local cmdDamage = 15		
	local iDmg = ( 1 + ( self.Charge / 60 ) ) * cmdDamage
	local pOwnerAV = self.Owner:GetAimVector()
	local pOwnerSP = self.Owner:GetShootPos()
	local pOwnerEA = self.Owner:EyeAngles()
	local fw = pOwnerEA:Forward()
	local cone = ents.FindInCone( pOwnerSP, pOwnerAV, 256, 0 )
	local scan = util.TraceHull( {
		start = pOwnerSP + fw * 32,
		endpos = pOwnerSP + fw * 256,
		filter = function( ent ) if ( IsValid( ent ) && ( ent ~= self.Owner || ent:GetOwner() == self.Owner ) ) then return true end end,
		mins = Vector( -128, -128, -128 ),
		maxs = Vector( 128, 128, 128 ),
		mask = MASK_SHOT_HULL,
		ignoreworld = true
	} )			


	
	
	local ptru = {}
	ptru.Num = 1
	ptru.Spread = Vector( .2, .2 )
	ptru.Tracer = 1
	ptru.TracerName = "tbolt_tracer_cheap"
	ptru.HullSize = 4
	ptru.Distance = 9256
	ptru.Damage = iDmg
	ptru.Force = 10.1
	ptru.Callback = function( attacker, tr, dmginfo )
		dmginfo:SetDamageType( DMG_ENERGYBEAM )
		if ( tr.HitGroup == HITGROUP_HEAD ) then
			dmginfo:SetDamage( dmginfo:GetDamage() / 2 )
		end
		
		if ( tr.MatType == MAT_METAL ) then
			dmginfo:SetDamage( dmginfo:GetDamage() * 2 )
		end


			ParticleEffect( "eml_generic_shock", tr.HitPos, tr.Normal:Angle(), self )
		end


	
	local boff = {}
	boff.Num = 1
	boff.Spread = Vector( 0, 0 )
	boff.Tracer = 0
	boff.HullSize = 4
	boff.Distance = 9128
	boff.Damage = iDmg / 2
	boff.Force = 10.1
	boff.Callback = function( attacker, tr, dmginfo )
		dmginfo:SetDamageType( DMG_ENERGYBEAM )
		if ( tr.HitGroup == HITGROUP_HEAD ) then
			dmginfo:SetDamage( dmginfo:GetDamage() / 2 )
		end

		util.ParticleTracerEx( 
			"tbolt_tracer_cheap",
			tr.StartPos,
			tr.HitPos,
			self:EntIndex(),
			0,
			-1
		)
	end


			-- Spawn Position
			local spawnpos = owner:GetShootPos()
			if isnpc then
				spawnpos = self:GetNWVector("VJ_CurBulletPos")
			end
			//print(spawnpos)
			//VJ_CreateTestObject(spawnpos,self:GetAngles(),Color(0,0,255))
			bullet.Src = spawnpos
			
			-- Callback
			bullet.Callback = function(attacker, tr, dmginfo)
		dmginfo:SetDamageType( DMG_ENERGYBEAM )
		if ( tr.HitGroup == HITGROUP_HEAD ) then
			dmginfo:SetDamage( dmginfo:GetDamage() / 2 )
		end
		


			ParticleEffect( "eml_generic_shock", tr.HitPos, tr.Normal:Angle(), self )

		
		if ( table.HasValue( cone, scan.Entity ) ) then
			local tEntitySP = scan.Entity:WorldToLocal( scan.Entity:EyePos() ) 
			local tPosition = scan.Entity:GetPos() + ( tEntitySP / 2 )
			
			ptru.Src = tr.HitPos - pOwnerAV * 916
			ptru.Dir = ( tPosition - ptru.Src )
			self.Owner:FireBullets( ptru, false )
		end

		boff.Src = tr.HitPos - pOwnerAV
		boff.Dir = ( tr.Normal + tr.HitNormal )
		self.Owner:FireBullets( boff, false )			

			end
			
			-- Damage
			if isply then
				bullet.Spread = Vector((self.Primary.Cone / 60) / 4, (self.Primary.Cone / 60) / 4, 0)
				if self.Primary.PlayerDamage == "Same" then
					bullet.Damage = self.Primary.Damage
				elseif self.Primary.PlayerDamage == "Double" then
					bullet.Damage = self.Primary.Damage * 2
				elseif isnumber(self.Primary.PlayerDamage) then
					bullet.Damage = self.Primary.PlayerDamage
				end
			else
				if owner.IsVJBaseSNPC == true then
					bullet.Damage = owner:VJ_GetDifficultyValue(self.Primary.Damage)
				else
					bullet.Damage = self.Primary.Damage
				end
			end
		owner:FireBullets(bullet)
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
		self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
		owner:SetAnimation(PLAYER_ATTACK1)
		owner:ViewPunch(Angle(-self.Primary.Recoil, 0, 0))
		self:TakePrimaryAmmo(self.Primary.TakeAmmo)
	end

		self.Owner:SetAnimation(PLAYER_ATTACK1)	
end
function SWEP:DrawWorldModel()

	self.Weapon:DrawModel()
	
	if not IsValid(self.Weapon) then return end
	if not IsValid(self.Owner) then return end
	
	local position = self.Weapon:GetAttachment(1).Pos
	local angles = self.Weapon:GetAttachment(1).Ang
	


end
local PainMulti = 1
function SWEP:Shoot()

	local ply = self.Owner
	local currentdamage = 150 * math.Rand(0.9,1.05) * PainMulti

	if self.Owner:IsPlayer() then
		self.Owner:LagCompensation(true)
	end
	
	local tracer1 = util.QuickTrace(ply:EyePos(), ply:GetAimVector() * 1500, ply)
		tracer1.filter = { self.Owner }
		
	if self.Owner:IsPlayer() then
		self.Owner:LagCompensation(false)
	end
	if self.Owner:IsPlayer() then
	util.ParticleTracerEx("sanctum_beam", ply:GetPos(), tracer1.HitPos, true, self.Weapon:EntIndex(), self.Weapon:LookupAttachment("1"))
end
	if self.Owner:IsNPC() then
	util.ParticleTracerEx("sanctum_beam", ply:GetPos(), tracer1.HitPos, true, self.Weapon:EntIndex(), self.Weapon:LookupAttachment("muzzle"))
end
	if SERVER then
		if IsValid(tracer1.Entity) then
			local dmg1 = DamageInfo()
				dmg1:SetDamageType(DMG_SHOCK)
				dmg1:SetDamage(currentdamage)
				dmg1:SetAttacker(ply)
				dmg1:SetInflictor(self)
				dmg1:SetDamagePosition(tracer1.HitPos)
				dmg1:SetDamageForce(ply:GetAimVector() * 150)
			tracer1.Entity:TakeDamageInfo(dmg1)

			for k,v in ipairs(ents.FindInSphere(tracer1.Entity:GetPos(), 192)) do
				if IsValid(v) and (v:IsPlayer() or v:IsNPC()) then
					if not (v == ply or v == tracer1.Entity) then
						local dmg2 = DamageInfo()
							dmg2:SetDamageType(DMG_SHOCK)	
							dmg2:SetDamage(currentdamage * math.Rand(90.9,91.05) * 10.5)
							dmg2:SetAttacker(ply)
							dmg2:SetInflictor(self)
							dmg2:SetDamagePosition(v:GetPos() + Vector(0, 0, 0))
							dmg2:SetDamageForce((v:GetPos() - tracer1.Entity:GetPos()):GetNormal() * 50)
						v:TakeDamageInfo(dmg2)
						local id
						if tracer1.Entity:GetClass() == "npc_combine_s" then
							id = 4
						elseif tracer1.Entity:GetClass() == "npc_citizen" then
							id = 3
						else
							id = tracer1.Entity:LookupAttachment("chest")
						end
						if id == nil then
							id = 0
						end

						util.ParticleTracerEx("sanctum_beam", tracer1.HitPos, v:GetPos() + Vector(0, 0, 32), true, tracer1.Entity:EntIndex(), id)

					end
				end
			end
		end
	end

end

function SWEP:ShootView()

	local angle = Angle(math.Rand(-self.Primary.KickUp,0.5), math.Rand(-self.Primary.KickHorizontal,self.Primary.KickHorizontal), 0)
	self.Owner:ViewPunch(angle)
	
	if SERVER and game.SinglePlayer() and !self.Owner:IsNPC() then
		local offlineeyes = self.Owner:EyeAngles()
		offlineeyes.pitch = offlineeyes.pitch + angle.pitch
		offlineeyes.yaw = offlineeyes.yaw + angle.yaw
		self.Owner:SetEyeAngles(offlineeyes)
	end
	
	if CLIENT and !game.SinglePlayer() and !self.Owner:IsNPC() then
		local eyes = self.Owner:EyeAngles()
		eyes.pitch = eyes.pitch + (angle.pitch * 0.85)
		eyes.yaw = eyes.yaw + (angle.yaw * 0.85)
		self.Owner:SetEyeAngles(eyes)
	end

end
function SWEP:DoIdleAnimation()
	self:SendWeaponAnim(ACT_VM_IDLE)
end

function SWEP:CloseSight()

	local dir = self.Owner:EyeAngles():Forward()
	
	local td = {}
		td.start = self.Owner:EyePos() - dir * 10
		td.endpos = td.start + dir * 88
		td.filter = { self.Owner }
		td.mask = MASK_PLAYERSOLID
	local tr = util.TraceLine(td)
	local frc = math.Clamp(1/tr.Fraction - 1, 0, 0.6)
	frc = 4 * math.sqrt(frc)
	
	local in_close
	if tr.Hit then
		in_close = true
	else
		in_close = false
	end
	
	return in_close, dir, frc
end
local IRONSIGHT_TIME = 0.2
local fFraction = 1.0
local oldfraction = 1.0
function SWEP:GetViewModelPosition(pos, ang)

	local close, direction, fraction = self:CloseSight()
	
	if math.abs(fraction - oldfraction) > 0.2 then
		oldfraction = oldfraction + math.Clamp(fraction - oldfraction, -0.2, 0.2)
		fraction = math.Clamp(oldfraction, 0, 3)
	else
		oldfraction = fraction
	end
	
	if close != self.LastClose then
		self.LastClose = close
		self.fCloseTime = CurTime()
	end
	
	local fCloseTime = self.fCloseTime or 0
	
	local cmul = 1.0
	cmul = math.Clamp((CurTime() + 0.001 - fCloseTime)/0.2, 0, 1)
	
	if close then
		pos = pos - direction * fraction * cmul
		ang:RotateAroundAxis(ang:Up(), 0.5 * cmul)
		fFraction = fraction
	else
		cmul = 1 -  math.Clamp((CurTime() + 0.001 - fCloseTime)/(0.05 * fFraction), 0, 1)
		pos = pos - direction * fFraction * cmul
		cmul = 1 -  math.Clamp((CurTime() + 0.001 - fCloseTime)/0.15, 0, 1)
		ang:RotateAroundAxis(ang:Up(), 0.5 * cmul)
		oldfraction = fraction
	end

	if !self.IronSightsPos then return pos, ang end

	local fIronTime = self.fIronTime or 0



	local mul = 1.0

	if (fIronTime > CurTime() - IRONSIGHT_TIME) then
		mul = math.Clamp((CurTime() - fIronTime)/IRONSIGHT_TIME, 0, 1)



	local Offset = self.IronSightsPos

	if self.IronSightsAng then
		ang:RotateAroundAxis(ang:Right(), self.IronSightsAng.x * mul)
		ang:RotateAroundAxis(ang:Up(), self.IronSightsAng.y * mul)
		ang:RotateAroundAxis(ang:Forward(), self.IronSightsAng.z * mul)
	end

	local Right = ang:Right()
	local Up = ang:Up()
	local Forward = ang:Forward()

	pos = pos + Offset.x * Right * mul
	pos = pos + Offset.y * Forward * mul
	pos = pos + Offset.z * Up * mul

	return pos, ang
end
end
function SWEP:DoImpactEffect( tr, nDamageType )

	if ( tr.HitSky ) then return end
	if ( SERVER ) then return end
	
--	print( util.GetSurfacePropName( tr.SurfaceProps ) )

	ParticleEffect( "tbolt_hit", tr.HitPos, tr.Normal:Angle(), self )
	sound.Play( "LoudSpark", tr.HitPos, SOUNDLVL_GUNFIRE, math.random( 90, 100 ), 1.0 )
	
	if ( self.Owner:IsPlayer() ) then
		if ( tr.MatType == MAT_GLASS ) then return true end
		local dlight = DynamicLight( self:EntIndex() ) 
		if ( dlight ) then
			dlight.pos = tr.HitPos 
			dlight.r = 100
			dlight.g = 130
			dlight.b = 255
			dlight.brightness = 2
			dlight.Decay = 2048
			dlight.Size = 512
			dlight.DieTime = CurTime() + 0.5
		end
	end
	
	return true

end
SWEP.Spawnable	= false
SWEP.MadeForNPCsOnly = true