if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base 						= "weapon_vj_base"
SWEP.PrintName					= "TG-2A Minigun and Shield"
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
SWEP.NPC_NextPrimaryFire 		= 0.046 -- Next time it can use primary fire
SWEP.NPC_TimeUntilFire	 		= 0.1 -- How much time until the bullet/projectile is fired?
SWEP.NPC_AllowCustomSpread		= true -- Should the weapon be able to change the NPC's spread?
SWEP.NPC_CustomSpread	 		= 0.6
	-- Main Settings ---------------------------------------------------------------------------------------------------------------------------------------------

SWEP.HoldType = "duel"
SWEP.NPC_FiringDistanceMax = 1500
SWEP.UseHands = false
SWEP.ViewModel = "models/comrade/weapons/fear/v_minigun.mdl"
SWEP.WorldModel = "models/comrade/weapons/fear/w_miniguno.mdl"
SWEP.ShowViewModel = true
SWEP.ShowWorldModel = true
SWEP.ViewModelBoneMods = {
	["ValveBiped.root"] = { scale = Vector(1, 1, 1), pos = Vector(5, -4.259, -3.889), angle = Angle(1.11, 0, 0) },
	["ValveBiped.root2"] = { scale = Vector(1, 1, 1), pos = Vector(1.037, -1.5, -4.779), angle = Angle(3, 0, 0) },
	["ValveBiped.bone2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-3, 0, 0) },
	["ValveBiped.Bip01_R_Finger11"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(16.666, 0, 0) },
	["ValveBiped.Bip01_R_Clavicle"] = { scale = Vector(1, 1, 1), pos = Vector(6.111, -3.889, -5.37), angle = Angle(-3.333, 0, 0) },
	["ValveBiped.Bip01_R_Finger01"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0.185, 0), angle = Angle(0, 0, 0) },
	["ValveBiped.bone"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(16.666, 0, 0) },
	["ValveBiped.Bip01_R_Finger1"] = { scale = Vector(1, 1, 1), pos = Vector(-2.037, -0.926, 0.555), angle = Angle(0, 0, 0) },
	["ValveBiped.Bip01_R_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(-1.297, 0.185, -0.186), angle = Angle(-7.778, 0, 0) },
	["ValveBiped.Bip01_R_Finger02"] = { scale = Vector(1, 1, 1), pos = Vector(0, -0.186, 0.185), angle = Angle(0, 0, 0) },
	["ValveBiped.Bip01_R_Finger2"] = { scale = Vector(1, 1, 1), pos = Vector(-1.668, -0.186, -0.556), angle = Angle(0, 0, 0) },
	["ValveBiped.Bip01_R_Finger4"] = { scale = Vector(1, 1, 1), pos = Vector(-4.259, -0.926, 0.185), angle = Angle(25.555, 0, 0) },
	["ValveBiped.Bip01_L_Clavicle"] = { scale = Vector(1, 1, 1), pos = Vector(-2.037, -3.889, 0.925), angle = Angle(23.333, 0, 0) },
	["ValveBiped.Bip01_L_Hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0.95, 0), angle = Angle(18.888, 0, 0) },
	["ValveBiped.Bip01_R_Finger3"] = { scale = Vector(1, 1, 1), pos = Vector(-2.779, -0.556, -0.556), angle = Angle(0, 0, 0) },
	["ValveBiped.Bip01"] = { scale = Vector(0.978, 0.978, 0.978), pos = Vector(0, 0, 0), angle = Angle(0, 0, 0) },
	["ValveBiped.Bip01_L_Finger0"] = { scale = Vector(1, 1, 1), pos = Vector(-0.186, -0.556, 2.367), angle = Angle(-10, 0, 0) }
}


SWEP.VElements = {
	["shield"] = { type = "Model", model = "models/comrade/weapons/fear/shield.mdl", bone = "ValveBiped.Bip01", rel = "", pos = Vector(17.142, 28.57, 30.805), angle = Angle(59.662, -12.858, -75.637), size = Vector(1, 1, 0.95), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.IronSightsPos = Vector(0, 0, 0)
SWEP.IronSightsAng = Vector(0, 0, 0)
SWEP.WElements = {
	["minigun"] = { type = "Model", model = "models/comrade/weapons/fear/w_vulcan.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(9.869, -2.557, -0), angle = Angle(124.662, 170.337, -77.532), size = Vector(0.885, 0.885, 0.885), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {} },
--	["shield"] = { type = "Model", model = "models/comrade//weapons/fear/shield.mdl", bone = "ValveBiped.Bip01_R_Hand", rel = "", pos = Vector(24.675, 36.882, 25.649), angle = Angle(-30.195, -17.532, -167.144), size = Vector(0.885, 0.885, 0.885), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {} }
}

SWEP.Spawnable					= false
SWEP.ViewModelFlip				= false 
SWEP.AdminSpawnable				= false
	-- Primary Fire ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Primary.Damage				= 15 -- Damage
SWEP.Secondary.PlayerDamage		= 2 -- Put 1 to make it the same as above
SWEP.Primary.NumberOfShots		= 1 -- How many shots per attack?
SWEP.Primary.ClipSize			= 900 -- Max amount of bullets per clip
SWEP.Primary.ClipSizeReload		= 900 -- If there is x amount of bullets left in the clip, then reload
SWEP.Primary.DefaultClip		= 900 -- How much ammo do you get when you first pick up the weapon?
SWEP.Primary.Recoil				= 1 -- How much recoil does the player get?
SWEP.Primary.TracerType			= "AR2Tracer" -- Tracer type (Examples: AR2, laster, 9mm)
SWEP.Primary.NumShots		= 1
SWEP.Primary.Ammo			= "ar2"
SWEP.NPC_CustomSpread	 		= 0.6
SWEP.Primary.Cone				= 0.002 -- How accurate is the bullet? (Players)
SWEP.Primary.Delay				= 0.04 -- Time until it can shoot again
SWEP.Primary.Tracer				= 1
SWEP.Primary.TakeAmmo			= 1 -- How much ammo should it take on each shot?
SWEP.Primary.Automatic			= true -- Is it automatic?
SWEP.Primary.Sound = Sound("fear/minigun/Minigun_Fire_Loop_01.wav")
SWEP.Primary.Special		= Sound("fear/minigun/Minigun_Fire_Start_01.wav")
SWEP.Primary.Special1		= Sound("fear/minigun/Minigun_Fire_Stop_01.wav")
SWEP.Primary.HasDistantSound	= false -- Does it have a distant sound when the gun is shot?
SWEP.Primary.DistantSound		= "fear/AssaultRifle/fire1.wav" -- The distant sound
SWEP.Primary.DistantSoundVolume	= 0.5 -- Distant sound volume
SWEP.HasReloadSound				= false -- Does it have a reload sound? Remember even if this is set to false, the animation sound will still play!
SWEP.ReloadSound				= "weapons/smg1/smg1_reload.wav"
	-- Deployment Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.DelayOnDeploy 				= 1 -- Time until it can shoot again after deploying the weapon
	-- Reload Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.SetReloadingToFalseTime	= 2.5 -- Time until self.Reloading becomes false, so the gun for example can holster
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.PrimaryEffects_MuzzleFlash = true
SWEP.PrimaryEffects_MuzzleParticles = {"vj_rifle_full_blue"}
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



SWEP.DrawAmmo = true

SWEP.Primary.MinSpread = 0.4
SWEP.Primary.MaxSpread = 3
SWEP.Primary.MovementSpread = 5
SWEP.Primary.CurrentSpread = 0.04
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
self.Primary.Damage				= 6
end
if self.Owner:IsNPC() then
	if SERVER then
		if IsValid(self.ent) then return end
		self:SetNoDraw(true)
		self.ent = ents.Create("prop_physics")
			self.ent:SetModel("models/comrade/weapons/fear/shield.mdl")
			self.ent:SetPos(self.Owner:GetPos() + Vector(0,0,85) + (self.Owner:GetForward()*0) + (self.Owner:GetRight()*-0) + (self.Owner:GetUp()*0))
			self.ent:SetAngles(Angle(-10,self.Owner:EyeAngles().y-60,self.Owner:EyeAngles().r-160))
			self.ent:SetParent(self.Owner)
			self.ent:Fire("SetParentAttachmentMaintainOffset", "anim_attachment_LH", 0.01)
			self.ent:SetCollisionGroup( COLLISION_GROUP_WORLD )
			self.ent:Spawn()
			self.ent:Activate()
	end
end
self.Owner.ShootDistance = 1000
self.Owner.CanCrouchOnWeaponAttackChance = 2
	if CLIENT then
		self:CreateModels(self.VElements) 
		self:CreateModels(self.WElements) 
		if IsValid(self.Owner) then
			if IsValid(vm) then
				self:ResetBonePositions(vm)
				if (self.ShowViewModel == nil or self.ShowViewModel) then
					vm:SetColor(Color(255,255,255,255))
				else
	 end end end end
self.Idle = 0
self.IdleTimer = CurTime() + 1
 end

function SWEP:CustomOnDeploy()
if self.Owner:IsPlayer() then
	if SERVER then
	if IsValid(self.ent) then return end
	    self.ent = ents.Create("prop_physics")
		self.ent:SetModel("models/comrade/weapons/fear/shield.mdl")
		self.ent:SetOwner(self.Owner)
		self.ent:Spawn()

		local Phys = self.ent:GetPhysicsObject()
		Phys:AddGameFlag(FVPHYSICS_NO_PLAYER_PICKUP)
		Phys:EnableMotion(true)
	end end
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

function SWEP:OnRemove()
if self.Owner:IsPlayer() then
		if(self.ent and self.ent:IsValid()) then
				self.ent:Remove()
				return true
		end
	end
	self:CustomOnRemove()
	self:StopParticles()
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

self.Owner.AnimationTranslations[ACT_IDLE] 						= ACT_DOD_RUN_ZOOM_BAZOOKA
self.Owner.AnimationTranslations[ACT_IDLE_ANGRY] 				= ACT_DOD_RUN_ZOOM_BAZOOKA -- No need to translate, it's already the correct animation
self.Owner.AnimationTranslations[ACT_RUN] 						= ACT_DOD_WALK_ZOOM_PSCHRECK
self.Owner.AnimationTranslations[ACT_WALK] 				= ACT_DOD_WALK_ZOOM_PSCHRECK -- No need to translate, it's already the correct animation
self.Owner.AnimTbl_WeaponAttack = {ACT_DOD_RUN_ZOOM_BAZOOKA}
self.Owner.AnimTbl_WeaponAttackFiringGesture = {ACT_DOD_RUN_ZOOM_BAZOOKA}
			self.Owner.AnimationTranslations[ACT_RUN_AGITATED] 				= ACT_DOD_WALK_ZOOM_PSCHRECK
			self.Owner.AnimationTranslations[ACT_RUN_AIM] 					= ACT_DOD_WALK_ZOOM_PSCHRECK
			self.Owner.AnimationTranslations[ACT_RUN_CROUCH] 					= ACT_DOD_WALK_ZOOM_PSCHRECK
			self.Owner.AnimationTranslations[ACT_RUN_CROUCH_AIM] 				= ACT_DOD_WALK_ZOOM_PSCHRECK
if self.Owner:IsPlayer() then
		if(self.ent and self.ent:IsValid()) then
			local Offset = Vector(15,14,15)
			if(self.Owner:Crouching()) then
				Offset.z = Offset.z - 20
				Offset.x = Offset.x + 5
			end
			local Pos, Ang = LocalToWorld(Offset,Angle(0,10,0),self.Owner:GetPos(),Angle(0,self.Owner:GetAngles().y,0))
			self.ent:SetAngles(Ang)
			self.ent:SetPos(Pos)
		end
end
	self:SetCollisionBounds(Vector(10, 10, 40), Vector(10, 10, 20))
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
	

	
	self.NextSecondaryAttack = CurTime() + 0.3
	
end

SWEP.Secondary.ClipSize			= 0					// Size of a clip
SWEP.Secondary.DefaultClip		= 0					// Default number of bullets in a clip
SWEP.Secondary.Automatic		= false					// Automatic/Semi Auto
SWEP.Secondary.Ammo			= "none"
SWEP.Secondary.IronFOV			= 45					// How much you 'zoom' in. Less is more! 
SWEP.Secondary.ScopeZoom		= 4
SWEP.Secondary.UseACOG			= false	
SWEP.Secondary.UseMilDot		= false		
SWEP.Secondary.UseSVD			= false	
SWEP.Secondary.UseParabolic		= false	
SWEP.Secondary.UseElcan			= false
SWEP.Secondary.UseGreenDuplex		= false	
SWEP.Secondary.UseRangefinder		= false	
SWEP.ScopeScale 			= 0.5					// This is the size of the scope overlay
SWEP.ReticleScale 			= 0.6					// This is the size of the scope crosshairs
SWEP.CrossScale 			= 0.07


function SWEP:PrimaryAttack(UseAlt)
--[[
self.Owner.AnimTbl_WeaponReload = {ACT_DOD_RUN_ZOOM_BAZOOKA}
self.Owner.AnimTbl_IdleStand = {ACT_DOD_RUN_ZOOM_BAZOOKA}
self.Owner.AnimTbl_Walk = {ACT_DOD_WALK_ZOOM_PSCHRECK}
self.Owner.AnimTbl_Run = {ACT_DOD_WALK_ZOOM_PSCHRECK}
self.Owner.AnimTbl_WeaponAttack = {ACT_DOD_RUN_ZOOM_BAZOOKA}
self.Owner.AnimTbl_WeaponAttackFiringGesture = {ACT_DOD_RUN_ZOOM_BAZOOKA}
self.Owner.AnimTbl_ShootWhileMovingRun = {ACT_DOD_WALK_ZOOM_PSCHRECK} 
self.Owner.AnimTbl_ShootWhileMovingWalk = {ACT_DOD_WALK_ZOOM_PSCHRECK}
self.Owner.IsGuard = true
self.Owner.IsGuard = true]]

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
		self:EmitSound(firesd, 40, 100)
		//sound.Play(firesd, 40, 100)
	end
	if self.Owner:IsNPC() then
		local firesd = VJ_PICK(self.Primary.Sound)
	if firesd != false then
		self:EmitSound(firesd, 75, 100)
		//sound.Play(firesd, 75, 100)
	end
	
	end
	if self.Primary.HasDistantSound == true then
		local farsd = VJ_PICK(self.Primary.DistantSound)
		if farsd != false then
			sound.Play(farsd,self:GetPos(),self.Primary.DistantSoundLevel,math.random(self.Primary.DistantSoundPitch1,self.Primary.DistantSoundPitch2),self.Primary.DistantSoundVolume)
		end
	end
	
		if !self.Primary.DisableBulletCode then
			local bullet = {}
				bullet.Num = self.Primary.NumberOfShots
				bullet.Tracer = self.Primary.Tracer
				bullet.TracerName = self.Primary.TracerType
				bullet.Force = self.Primary.Force
				bullet.AmmoType = self.Primary.Ammo
				
				-- Bullet spawn position & spread & damage
				if isPly then
					bullet.Spread = Vector((self.Primary.Cone / 60) / 4, (self.Primary.Cone / 60) / 4, 0)
					bullet.Src = owner:GetShootPos()
					bullet.Dir = owner:GetAimVector()
					local plyDmg = self.Primary.PlayerDamage
					if plyDmg == "Same" then
						bullet.Damage = self.Primary.Damage
					elseif plyDmg == "Double" then
						bullet.Damage = self.Primary.Damage * 2
					elseif isnumber(plyDmg) then
						bullet.Damage = plyDmg
					end
				elseif owner.IsVJBaseSNPC then
					local ene = owner:GetEnemy()
					local spawnPos = self:GetBulletPos()
					local aimPos = owner:GetAimPosition(ene, spawnPos, 0)
					local spread = owner:GetAimSpread(ene, aimPos, self.NPC_CustomSpread or 1) // owner:GetPos():Distance(owner.VJ_TheController:GetEyeTrace().HitPos) -- Was used when NPC was being controlled
					bullet.Spread = Vector(spread, spread, 0)
					bullet.Dir = (aimPos - spawnPos):GetNormal()
					bullet.Src = spawnPos
					bullet.Damage = owner:ScaleByDifficulty(self.Primary.Damage)
				else
					local spawnPos = self:GetBulletPos()
					bullet.Spread = Vector(0.05, 0.05, 0)
					bullet.Dir = (owner:GetEnemy():BodyTarget(spawnPos) - spawnPos):GetNormal()
					bullet.Src = spawnPos
					bullet.Damage = self.Primary.Damage
				end
				
				-- Callback
				bullet.Callback = function(attacker, tr, dmginfo)
					dmginfo:SetWeapon(self)
					dmginfo:SetInflictor(self)
					return self:OnPrimaryAttack_BulletCallback(attacker, tr, dmginfo)
				end
			owner:FireBullets(bullet)
		end
	
	if GetConVarNumber("vj_wep_nomuszzleflash") == 0 then owner:MuzzleFlash() end
	self:PrimaryAttackEffects()
			self:TakePrimaryAmmo(self.Primary.TakeAmmo)
end
function SWEP:PrimarySoundStart()
	if !self.LoopSound then
		self.LoopSound = CreateSound(self.Owner, self.Primary.Sound)
	end
	if self.LoopSound and !self.LoopSound:IsPlaying() then
		self.LoopSound:Play()
	end end
if CLIENT then
	function SWEP:DrawWorldModel()
		if (self.ShowWorldModel == nil or self.ShowWorldModel) then
			self:DrawModel()
		end
		if (!self.WElements) then return end
		if (!self.wRenderOrder) then
			self.wRenderOrder = {}
					self:SetCollisionGroup(COLLISION_GROUP_VEHICLE)
						self:PhysicsInit( SOLID_BBOX )
	self:SetMoveType( MOVETYPE_VPHYSICS )
	self:SetSolid( SOLID_BBOX )
	self:SetMoveCollide(COLLISION_GROUP_VEHICLE )
	self:SetCollisionBounds(Vector(100, 100, 40), Vector(-10, -10, -2))
			for k, v in pairs( self.WElements ) do
				if (v.type == "Model") then
					table.insert(self.wRenderOrder, 1, k)
				elseif (v.type == "Sprite" or v.type == "Quad") then
					table.insert(self.wRenderOrder, k)
				end end end
		if (IsValid(self.Owner)) then
			bone_ent = self.Owner
		else
			bone_ent = self
		end
		for k, name in pairs( self.wRenderOrder ) do
			local v = self.WElements[name]
			if (!v) then self.wRenderOrder = nil break end
			if (v.hide) then continue end
			local pos, ang
			if (v.bone) then
				pos, ang = self:GetBoneOrientation( self.WElements, v, bone_ent )
			else
				pos, ang = self:GetBoneOrientation( self.WElements, v, bone_ent, "ValveBiped.Bip01_R_Hand" )
			end	
			if (!pos) then continue end
			local model = v.modelEnt
			local sprite = v.spriteMaterial
			if (v.type == "Model" and IsValid(model)) then
				model:SetPos(pos + ang:Forward() * v.pos.x + ang:Right() * v.pos.y + ang:Up() * v.pos.z )
				ang:RotateAroundAxis(ang:Up(), v.angle.y)
				ang:RotateAroundAxis(ang:Right(), v.angle.p)
				ang:RotateAroundAxis(ang:Forward(), v.angle.r)
					model:SetCollisionGroup(COLLISION_GROUP_VEHICLE)
						model:PhysicsInit( SOLID_BBOX )
	model:SetMoveType( MOVETYPE_VPHYSICS )
	model:SetSolid( SOLID_BBOX )
	model:SetMoveCollide(COLLISION_GROUP_VEHICLE )
	model:SetCollisionBounds(Vector(100, 100, 40), Vector(-10, -10, -2))
				model:SetAngles(ang)
				local matrix = Matrix()
				matrix:Scale(v.size)
				model:EnableMatrix( "RenderMultiply", matrix )
				if (v.material == "") then
					model:SetMaterial("")
				elseif (model:GetMaterial() != v.material) then
					model:SetMaterial( v.material )
				end
				if (v.skin and v.skin != model:GetSkin()) then
					model:SetSkin(v.skin)
				end
				if (v.bodygroup) then
					for k, v in pairs( v.bodygroup ) do
						if (model:GetBodygroup(k) != v) then
							model:SetBodygroup(k, v)
						end end end
				if (v.surpresslightning) then
					render.SuppressEngineLighting(true)
				end
				render.SetColorModulation(v.color.r/255, v.color.g/255, v.color.b/255)
				render.SetBlend(v.color.a/255)
				model:DrawModel()
				render.SetBlend(1)
				render.SetColorModulation(1, 1, 1)
				if (v.surpresslightning) then
					render.SuppressEngineLighting(false)
				end
			elseif (v.type == "Sprite" and sprite) then
				local drawpos = pos + ang:Forward() * v.pos.x + ang:Right() * v.pos.y + ang:Up() * v.pos.z
				render.SetMaterial(sprite)
				render.DrawSprite(drawpos, v.size.x, v.size.y, v.color)	
			elseif (v.type == "Quad" and v.draw_func) then	
				local drawpos = pos + ang:Forward() * v.pos.x + ang:Right() * v.pos.y + ang:Up() * v.pos.z
				ang:RotateAroundAxis(ang:Up(), v.angle.y)
				ang:RotateAroundAxis(ang:Right(), v.angle.p)
				ang:RotateAroundAxis(ang:Forward(), v.angle.r)
				
				cam.Start3D2D(drawpos, ang, v.size)
					v.draw_func( self )
				cam.End3D2D()
			end end end
	function SWEP:GetBoneOrientation( basetab, tab, ent, bone_override )
		local bone, pos, ang
		if (tab.rel and tab.rel != "") then
			local v = basetab[tab.rel]
			if (!v) then return end
			pos, ang = self:GetBoneOrientation( basetab, v, ent )
			if (!pos) then return end
			pos = pos + ang:Forward() * v.pos.x + ang:Right() * v.pos.y + ang:Up() * v.pos.z
			ang:RotateAroundAxis(ang:Up(), v.angle.y)
			ang:RotateAroundAxis(ang:Right(), v.angle.p)
			ang:RotateAroundAxis(ang:Forward(), v.angle.r)	
		else
			bone = ent:LookupBone(bone_override or tab.bone)
			if (!bone) then return end
			pos, ang = Vector(0,0,0), Angle(0,0,0)
			local m = ent:GetBoneMatrix(bone)
			if (m) then
				pos, ang = m:GetTranslation(), m:GetAngles()
			end
			if (IsValid(self.Owner) and self.Owner:IsPlayer() and 
				ent == self.Owner:GetViewModel() and self.ViewModelFlip) then
				ang.r = -ang.r 
			end end
		return pos, ang
	end
	function SWEP:CreateModels( tab )
		if (!tab) then return end
		for k, v in pairs( tab ) do
			if (v.type == "Model" and v.model and v.model != "" and (!IsValid(v.modelEnt) or v.createdModel != v.model) and 
					string.find(v.model, ".mdl") and file.Exists (v.model, "GAME") ) then	
				v.modelEnt = ClientsideModel(v.model, RENDERGROUP_OPAQUE)
				if (IsValid(v.modelEnt)) then
					v.modelEnt:SetPos(self:GetPos())
					v.modelEnt:SetAngles(self:GetAngles())
					v.modelEnt:SetParent(self)
					v.modelEnt:SetCollisionGroup(COLLISION_GROUP_VEHICLE)
						v.modelEnt:PhysicsInit( SOLID_BBOX )
	v.modelEnt:SetMoveType( MOVETYPE_VPHYSICS )
	v.modelEnt:SetSolid( SOLID_BBOX )
	v.modelEnt:SetMoveCollide(COLLISION_GROUP_VEHICLE )
	v.modelEnt:SetCollisionBounds(Vector(100, 100, 40), Vector(-10, -10, -2))
					v.modelEnt:SetNoDraw(true)
					v.createdModel = v.model
				else
					v.modelEnt = nil
				end	
			elseif (v.type == "Sprite" and v.sprite and v.sprite != "" and (!v.spriteMaterial or v.createdSprite != v.sprite) 
				and file.Exists ("materials/"..v.sprite..".vmt", "GAME")) then
				local name = v.sprite.."-"
				local params = { ["$basetexture"] = v.sprite }
				local tocheck = { "nocull", "additive", "vertexalpha", "vertexcolor", "ignorez" }
				for i, j in pairs( tocheck ) do
					if (v[j]) then
						params["$"..j] = 1
						name = name.."1"
					else
						name = name.."0"
					end end
				v.createdSprite = v.sprite
				v.spriteMaterial = CreateMaterial(name,"UnlitGeneric",params)		
			end end end
 	local allbones
	local hasGarryFixedBoneScalingYet = false
 end
SWEP.Spawnable	= false
SWEP.MadeForNPCsOnly = true