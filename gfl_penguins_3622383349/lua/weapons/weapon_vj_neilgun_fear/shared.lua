if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base 						= "weapon_vj_base"
SWEP.PrintName					= "10mm HV Penetrator"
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
SWEP.NPC_NextPrimaryFire 		= 0.236 -- Next time it can use primary fire
SWEP.NPC_TimeUntilFire	 		= 0.1 -- How much time until the bullet/projectile is fired?
SWEP.NPC_AllowCustomSpread		= true -- Should the weapon be able to change the NPC's spread?
SWEP.NPC_CustomSpread	 		= 1
	-- Main Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.ViewModel					= "models/comrade/weapons/fear/v_neil.mdl"
SWEP.WorldModel					= "models/comrade/weapons/fear/w_neil.mdl"
SWEP.HoldType 					= "smg"
SWEP.Spawnable					= true
SWEP.ViewModelFlip				= false 
SWEP.AdminSpawnable				= false
	-- Primary Fire ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Primary.Damage				= 300 -- Damage
SWEP.Secondary.PlayerDamage		= 100 -- Put 1 to make it the same as above
SWEP.Primary.NumberOfShots		= 1 -- How many shots per attack?
SWEP.Primary.ClipSize			= 25 -- Max amount of bullets per clip
SWEP.Primary.ClipSizeReload		= 25 -- If there is x amount of bullets left in the clip, then reload
SWEP.Primary.DefaultClip		= 250 -- How much ammo do you get when you first pick up the weapon?
SWEP.Primary.Recoil				= 1 -- How much recoil does the player get?

SWEP.Primary.NumShots		= 1
SWEP.Primary.Ammo			= "XBowBolt"
--SWEP.NPC_CustomSpread	 		= 0
SWEP.Primary.Cone				= 0.2 -- How accurate is the bullet? (Players)
SWEP.Primary.Delay				= 0.17 -- Time until it can shoot again
SWEP.Primary.Tracer				= 1
SWEP.Primary.TakeAmmo			= 1 -- How much ammo should it take on each shot?
SWEP.Primary.Automatic			= true -- Is it automatic?
SWEP.Primary.Sound				= "fear/nailgun/fire.wav"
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
SWEP.PrimaryEffects_MuzzleParticles = {"vj_rifle_smoke_dark"}
SWEP.PrimaryEffects_MuzzleParticlesAsOne = false -- If set to true, the base will spawn all the given particles instead of picking one
SWEP.PrimaryEffects_MuzzleAttachment = "muzzle"
SWEP.PrimaryEffects_SpawnShells = false
SWEP.PrimaryEffects_ShellAttachment = "shell"
SWEP.PrimaryEffects_ShellType = "VJ_Weapon_RifleShell1" -- VJ_Weapon_RifleShell1 | VJ_Weapon_PistolShell1 | VJ_Weapon_ShotgunShell1
SWEP.PrimaryEffects_SpawnDynamicLight = true
SWEP.PrimaryEffects_DynamicLightBrightness = 4
SWEP.PrimaryEffects_DynamicLightDistance = 120
SWEP.PrimaryEffects_DynamicLightColor = Color(255, 150, 60)

SWEP.Primary.DisableBulletCode	= true

SWEP.ViewModelFOV		= 60
SWEP.Weight				= 5
SWEP.AutoSwitchTo		= false
SWEP.AutoSwitchFrom		= false
SWEP.NextSecondaryAttack = 0
SWEP.ShowWorldModel			= true
SWEP.FiresUnderwater = false

SWEP.UseHands = true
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
	self:CreateNail(75)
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
	self.Idle = 0
self.IdleTimer = CurTime() + 0.6
end


function SWEP:CreateNail(vel)

	if IsValid(self.Owner) && IsValid(self.Weapon) then

		if (SERVER) then
		if self.Owner:IsPlayer() then
			local ent = ents.Create("fear_nail2")
			if !ent then return end
			ent.Owner = self.Owner
			ent.Inflictor = self.Weapon
			ent:SetOwner(self.Owner)
					local Forward = self.Owner:EyeAngles():Forward()
	    local Right = self.Owner:EyeAngles():Right()
	    local Up = self.Owner:EyeAngles():Up()	
	    ent:SetPos(self.Owner:GetShootPos() + Forward * -13 + Right * 10 + Up * -25 )
			ent:SetAngles(Angle(-100,0,0))
			ent:SetPhysicsAttacker(self.Owner)
			ent:SetModelScale(0.5)
			ent:Spawn()
				
			local phys = ent:GetPhysicsObject()
			if phys:IsValid() then
				phys:SetVelocity(self.Owner:GetAimVector() * 500000 )			
			end		
		end		
		if self.Owner:IsNPC() then
			local ent = ents.Create("fear_nail2")
			if !ent then return end
			ent.Owner = self.Owner
			ent.Inflictor = self.Weapon
			ent:SetOwner(self.Owner)
					local Forward = self.Owner:EyeAngles():Forward()
	    local Right = self.Owner:EyeAngles():Right()
	    local Up = self.Owner:EyeAngles():Up()	
	    ent:SetPos(self.Owner:GetShootPos() + Forward * -13 + Right * 0 + Up * 0 )
			ent:SetAngles(Angle(-100,0,0))
			ent:SetPhysicsAttacker(self.Owner)
			ent:SetModelScale(0.5)
			ent:Spawn()
				
			local phys = ent:GetPhysicsObject()
			if phys:IsValid() then
				phys:SetVelocity(self.Owner:GetAimVector() * 500000 )			
			end		
		end
	end
	end	

	
	self.Weapon:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
	self.Owner:MuzzleFlash()
	self.Owner:SetAnimation(PLAYER_ATTACK1)

	if (self.Owner:IsNPC()) then return end
	
	if ( (game.SinglePlayer() && SERVER) || (!game.SinglePlayer() && CLIENT && IsFirstTimePredicted()) ) then
	
		local eyeang = self.Owner:EyeAngles()
		eyeang.pitch = eyeang.pitch - self.Primary.Recoil
		self.Owner:SetEyeAngles(eyeang)
	
	end
	
end

local ENT = {}

ENT.Type = "anim"  
ENT.Base = "base_anim"    

if SERVER then

	function ENT:Initialize()

		self.Hit = false

		self:SetModel("models/scavy/nail.mdl")
		//self:SetModel("models/comrade/weapons/w_models/w_nail.mdl")
		self:PhysicsInitBox(Vector(-1,-1,-1),Vector(1,1,1))
		self:SetMoveType(MOVETYPE_VPHYSICS)
		self:SetSolid(SOLID_VPHYSICS)
		self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)
		self:DrawShadow(false)
		
		local phys = self:GetPhysicsObject()  	
		if (phys:IsValid()) then  		
			phys:Wake()
			phys:EnableDrag(false)
			phys:AddGameFlag(FVPHYSICS_NO_IMPACT_DMG)
			phys:AddGameFlag(FVPHYSICS_NO_PLAYER_PICKUP)
			phys:SetMass(1)
			phys:SetBuoyancyRatio(0)
		end
		
		//self:StartMotionController()

	end

	function ENT:PhysicsUpdate(phys)
		if !self.Hit then
			self:SetLocalAngles(phys:GetVelocity():Angle())
		end
	end

	//Since Entity:SetGravity() seems to be broken.  Great idea Zero.
	function ENT:PhysicsSimulate(phys, deltatime)
		local angforce = angle_zero
		local vel = Vector(0,0,0)
		
		if self:WaterLevel() <= 0 then
			phys:EnableGravity(false)
			vel = Vector(0,0,0)
		else
			phys:EnableGravity(true)
		end
		
		phys:AddVelocity(vel)
		return angforce,grav,SIM_LOCAL_ACCELERATION
	end

	function ENT:Think()

		if self.PinData then
			
			local ent = self.PinData.Entity
			local rag = self.PinData.Entity
			local pos = self.PinData.Pos
			
			if IsValid(ent) then
				
				if ent:GetMoveType() == MOVETYPE_VPHYSICS then
					rag = ents.Create("prop_physics")
				else
					rag = ents.Create("prop_ragdoll")
				end
							local Forward = self.Owner:EyeAngles():Forward()
	    local Right = self.Owner:EyeAngles():Right()
	    local Up = self.Owner:EyeAngles():Up()		
				rag:SetModel(ent:GetModel())
				rag:SetPos(ent:GetPos() + Forward * 0 + Right * 0 + Up * 7)
				rag:SetAngles(Angle(-05,90,0))
				rag:SetColor(ent:GetColor())
				rag:SetMaterial(ent:GetMaterial())
				//rag:SetBodygroup(ent:GetBodygroup())
				rag:Spawn()
				rag:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
				rag:Fire("Kill",1,60)
				
				if self.PinData then
					if ent:IsNPC() then
						ent:Remove()
					else
						ent:KillSilent()
					end
				end
						
			end
			
			if pos then
			
				local temptrace = {}
				temptrace.start = self:GetPos()
				temptrace.endpos = self:GetPos()+self:GetForward()*300
				temptrace.filter = {self, self.Owner, "fear_nail2"}
				temptrace.mask = MASK_SHOT-CONTENTS_SOLID
				local tr = util.TraceLine(temptrace)

				if IsValid(self) then
					self:SetPos(pos)
				end

				if IsValid(rag) then	
					local bone = rag:GetPhysicsObjectNum(tr.PhysicsBone)	
					if bone then		
						bone:SetPos(pos)
						bone:EnableMotion(false)
						constraint.Weld(game.GetWorld(),rag,0,tr.PhysicsBone,0,false)
					end
				end
				
			end
			
			self.PinData = false
			
		end
		
		self:NextThink(CurTime())
		return true	
		
	end

	function ENT:PhysicsCollide(data, physobj)
		
		local trace = {}
		trace.start = self:GetPos()
		trace.endpos = data.HitPos
		trace.filter = {self, self.Owner}
		trace.mask = MASK_SHOT
		trace.mins = self:OBBMins()
		trace.maxs = self:OBBMaxs()
		local tr = util.TraceHull(trace)
		local ent = data.HitEntity
		
		if tr.HitSky || !self:IsInWorld() then self:Remove() end
		
		if self:IsValid() && !self.Hit then
		
			if IsValid(self.Trail) then self.Trail:Fire("kill", 1, 2) end
			
			self:SetSolid(SOLID_NONE)
			self:SetMoveType(MOVETYPE_NONE)
			
			if IsValid(ent) && !ent:IsWorld() then
				
				if !ent:IsPlayer() && !ent:IsNPC() && ent:GetClass() ~= "fear_nail2" then
					self:SetPos(data.HitPos)
					self:SetParent(ent)
				end
				
			end
			

			
			if tr.Hit then
			
				local ef = EffectData()
				ef:SetStart(self:GetVelocity():GetNormalized()*-1)
				ef:SetOrigin(data.HitPos)
			
				if (tr.MatType == MAT_BLOODYFLESH) || (tr.MatType == MAT_FLESH) then
					util.Effect("BloodImpact", ef)
					self:EmitSound("physics/flesh/flesh_impact_bullet"..math.random(1,5)..".wav", 80, 100)
					self:EmitSound("weapons/nailgun/nailgun_impact_02.wav", 90, 100)
				elseif (tr.MatType == MAT_CONCRETE) then
					util.Effect("GlassImpact", ef)
					self:EmitSound("physics/concrete/concrete_impact_bullet"..math.random(1,4)..".wav", 80, 100)
				elseif (tr.MatType == MAT_PLASTIC) then
					util.Effect("GlassImpact", ef)
					self:EmitSound("physics/plastic/plastic_box_impact_hard"..math.random(1,4)..".wav", 80, 100)
				elseif (tr.MatType == MAT_GLASS) || (tr.MatType == MAT_TILE) then
					util.Effect("GlassImpact", ef)
					self:EmitSound("physics/concrete/concrete_impact_bullet"..math.random(1,4)..".wav", 80, 100)
				elseif (tr.MatType == MAT_METAL) || (tr.MatType == MAT_GRATE) then
					util.Effect("MetalSpark", ef)
					self:EmitSound("physics/metal/metal_solid_impact_bullet"..math.random(1,4)..".wav", 80, 100)
				elseif (tr.MatType == MAT_WOOD) then
					util.Effect("SmallImpact", ef)
					self:EmitSound("physics/wood/wood_solid_impact_bullet"..math.random(1,5)..".wav", 80, 100)
				elseif (tr.MatType == MAT_DIRT) || (tr.MatType == MAT_SAND) then
					util.Effect("SmallImpact", ef)
					self:EmitSound("physics/surfaces/sand_impact_bullet"..math.random(1,4)..".wav", 80, 100)
				end
			
			end
			
			local dmg = DamageInfo()
			
			if IsValid(self.Owner) then
				dmg:SetAttacker(self.Owner)
			else
				dmg:SetAttacker(self)
			end
			
			if IsValid(self.Inflictor) then
				dmg:SetInflictor(self.Inflictor)
				else
				dmg:SetInflictor(self)
			end
			
			dmg:SetDamage(20)
			dmg:SetDamagePosition(data.HitPos)
			dmg:SetDamageForce(vector_origin)
			
			if !self:GetParent():IsValid() && ent:IsWorld() then
				self:SetPos(data.HitPos)
			end

			if IsValid(ent) then
			
				if ent:IsNPC() || ent:IsPlayer() then
				
					local tracew = {}
					tracew.start = self:GetPos()
					tracew.endpos = self:GetPos()+self:GetForward()*100
					tracew.mask = MASK_SOLID_BRUSHONLY
					local trw = util.TraceLine(tracew)					
				
					if ent:Health() <= dmg:GetDamage() && trw.Hit then
						local pos = data.HitPos
						offpos = pos - ( data.HitPos - trw.HitPos )
						
						self.PinData = {}
						self.PinData.Entity = ent
						self.PinData.Pos = offpos
					end
					
					if !self.PinData then
						self:Remove()
					end
					
				end
					
				if !self.PinData then
					ent:TakeDamageInfo(dmg)
				end
				
			end
			
			self.Hit = true
			self:Fire("kill", 1, 6000)
		
		end
		
	end

end

scripted_ents.Register( ENT, "fear_nail2", true )

if CLIENT then

	local EFFECT = {}

	function EFFECT:Init(ed)

		local vOrig = ed:GetOrigin()
		local pe = ParticleEmitter(vOrig)
		
		for i=1,4 do

			local part = pe:Add("particle/particle_smokegrenade", vOrig)

			if (part) then

				part:SetColor(255, 255, 255)
				part:SetVelocity(VectorRand():GetNormal()*math.random(20, 40))
				part:SetRoll(math.Rand(0, 360))
				part:SetRollDelta(math.Rand(-2, 2))
				part:SetDieTime(99999999999999999999999999999)
				part:SetLifeTime(999999999999999999999999999999)
				part:SetStartSize(999999999999999999999999999999)
				part:SetStartAlpha(9999999999999999999999999)
				part:SetEndSize(9999999999999999999999999999)
				part:SetEndAlpha(99999999999999999999999999999)
				part:SetGravity(Vector(0,0,-90))

			end

		end
		
	end

	function EFFECT:Think()
		return false
	end

	function EFFECT:Render()
	end

	effects.Register( EFFECT, "SmallImpact", true )

end
SWEP.Spawnable	= false
SWEP.MadeForNPCsOnly = true
