/*--------------------------------------------------
	*** Copyright (c) 2012-2020 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
--------------------------------------------------*/
AddCSLuaFile()
if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end

ENT.Type 			= "anim"
ENT.Base 			= "obj_vj_projectile_base"
ENT.PrintName		= "AT-S Proximity Mine"
ENT.Author 			= "Comrade Communist"
ENT.Contact 		= "http://steamcommunity.com/groups/vrejgaming"
ENT.Information		= "Projectiles for my addons"
ENT.Category		= "VJ Base"

ENT.Spawnable = true
ENT.AdminOnly = false

if (CLIENT) then
	local Name = "N6A3 Fragmentation Grenade"
	local LangName = "obj_vj_fear_mine"
	language.Add(LangName, Name)
	killicon.Add(LangName,"HUD/killicons/default",Color(255,80,0,255))
	language.Add("#"..LangName, Name)
	killicon.Add("#"..LangName,"HUD/killicons/default",Color(255,80,0,255))
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
if !(SERVER) then return end

ENT.Model = {"models/comrade/weapons/fear/w_mine.mdl"} -- The models it should spawn with | Picks a random one from the table
ENT.MoveCollideType = nil -- Move type | Some examples: MOVECOLLIDE_FLY_BOUNCE, MOVECOLLIDE_FLY_SLIDE
ENT.CollisionGroupType = nil -- Collision type, recommended to keep it as it is
ENT.SolidType = SOLID_VPHYSICS -- Solid type, recommended to keep it as it is
ENT.RemoveOnHit = false -- Should it remove itself when it touches something? | It will run the hit sound, place a decal, etc.
ENT.DoesRadiusDamage = true -- Should it do a blast damage when it hits something?
ENT.RadiusDamageRadius = 250 -- How far the damage go? The farther away it's from its enemy, the less damage it will do | Counted in world units
ENT.RadiusDamage = 80 -- How much damage should it deal? Remember this is a radius damage, therefore it will do less damage the farther away the entity is from its enemy
ENT.RadiusDamageUseRealisticRadius = true -- Should the damage decrease the farther away the enemy is from the position that the projectile hit?
ENT.RadiusDamageType = DMG_BLAST -- Damage type
ENT.RadiusDamageForce = 90 -- Put the force amount it should apply | false = Don't apply any force
ENT.DecalTbl_DeathDecals = {"Scorch"}

-- Custom
ENT.FussTime = 2
ENT.TimeSinceSpawn = 0
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomPhysicsObjectOnInitialize(phys)

	local phys = self.Entity:GetPhysicsObject()
	if (phys:IsValid()) then
	phys:Wake()
	        phys:AddGameFlag( FVPHYSICS_NO_IMPACT_DMG )
        phys:AddGameFlag( FVPHYSICS_NO_NPC_IMPACT_DMG )
	phys:SetMass(6.5)
	end
	
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnInitialize()
	timer.Create("sound",1,1,function()
   	  self:EmitSound( Sound("fear/mine/arm.wav") )
	  
	  end)
        self:SetModel( "models/comrade/weapons/fear/w_mine2.mdl" )
        self:PhysicsInit( SOLID_VPHYSICS )
        self:SetMoveType( MOVETYPE_VPHYSICS )
		self:SetColor((Color(255,255,255,255)))
				self:SetBodygroup(0,1)
		local phys = self:GetPhysicsObject()
	    if ( IsValid( phys ) ) then
        phys:Wake()
        phys:AddGameFlag( FVPHYSICS_NO_IMPACT_DMG )
        phys:AddGameFlag( FVPHYSICS_NO_NPC_IMPACT_DMG )	 

        self:SetModel( "models/comrade/weapons/fear/w_mine2.mdl" )
        self:PhysicsInit( SOLID_VPHYSICS )
        self:SetMoveType( MOVETYPE_VPHYSICS )
		self:SetColor((Color(255,255,255,255)))
				self:SetBodygroup(0,1)
		local phys = self:GetPhysicsObject()
	    if ( IsValid( phys ) ) then
        phys:Wake()
        phys:AddGameFlag( FVPHYSICS_NO_IMPACT_DMG )
        phys:AddGameFlag( FVPHYSICS_NO_NPC_IMPACT_DMG )

		timer.Create("sound2",1.07,1,function()
		        self:PhysicsInit( SOLID_VPHYSICS )
        self:SetMoveType( MOVETYPE_VPHYSICS )
			self:SetModel("models/comrade/weapons/fear/w_mine.mdl")
  		local Forward = self:GetAngles():Forward()
	    local Right = self:GetAngles():Right()
	    local Up = self:GetAngles():Up()
				local phys = self:GetPhysicsObject()
	    if ( IsValid( phys ) ) then
        phys:Wake()
        phys:AddGameFlag( FVPHYSICS_NO_IMPACT_DMG )
        phys:AddGameFlag( FVPHYSICS_NO_NPC_IMPACT_DMG )
			
		
end
			end)		
	  
end
end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnThink()
		for k,v in pairs(ents.FindInSphere(self:GetPos(),35)) do
	if SERVER and IsValid(self) and (v:IsPlayer() or v:IsNPC() or type( v ) == "NextBot" && v:Disposition(self) == D_HT) and v != self and v != self.nowner then
	
		if v.SquadName == "vj_night_soldier" or v.SquadName == "vj_night_elite" or v.SquadName == "vj_night_lider" or v.SquadName == "vj_night_commando" then
	
	else
	self:EmitSound( Sound("fear/mine/activate.wav") )
	self:DeathEffects()
	
	break
	end
	end
	end
	self.TimeSinceSpawn = self.TimeSinceSpawn + 0.2
	

						local lamp2 = ents.Create("env_sprite")
					lamp2:SetKeyValue("model","vj_base/sprites/vj_glow1.vmt")
					lamp2:SetKeyValue("scale","0.031")
					lamp2:SetKeyValue("rendermode","5")
					lamp2:SetKeyValue("rendercolor","255 0 0")
					lamp2:SetKeyValue("spawnflags","1") -- If animated
					lamp2:SetParent(self)
					lamp2:Fire("SetParentAttachment","beam_attach3",0)
					lamp2:Spawn()
					lamp2:Activate()
					lamp2:Fire("Kill","",0.15)
					self:DeleteOnRemove(lamp2)
	  
	self.StartLight1 = ents.Create("light_dynamic")
	self.StartLight1:SetKeyValue("brightness", "1")
	self.StartLight1:SetKeyValue("distance", "50")
	self.StartLight1:SetLocalPos(self:GetPos())
	self.StartLight1:SetLocalAngles( self:GetAngles() )
	self.StartLight1:Fire("Color", "255 0 0")
	self.StartLight1:SetParent(self)
	self.StartLight1:Spawn()
	self.StartLight1:Activate()
	self.StartLight1:Fire("Kill","",0.15)
	self:DeleteOnRemove(self.StartLight1)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PhysicsCollide(data,phys)
	if data.Speed > 50 then
		self.Entity:EmitSound(Sound("HEGrenade.Bounce"))
	end
	
	local impulse = -data.Speed * data.HitNormal * .2 + (data.OurOldVelocity * -.3)
	phys:ApplyForceCenter(impulse)
	
	local damage = data.Speed * 0
	
	local Ent = data.HitEntity
	if !(Ent:IsValid() or Ent:IsWorld()) then return end
	
	if Ent.Health then
		if (Ent:IsPlayer() or Ent:IsNPC() or Ent:GetClass() == "prop_ragdoll") then 
			local effectdata = EffectData()
			effectdata:SetStart(data.HitPos)
			effectdata:SetOrigin(data.HitPos)
			effectdata:SetScale(1)
			util.Effect("BloodImpact", effectdata)

			sound.Play(Sound("Flesh.BulletImpact"), Ent:GetPos(), 100, 100)
			self.Entity:SetCollisionGroup(COLLISION_GROUP_WEAPON)
			self.Entity:GetPhysicsObject():SetVelocity(data.OurOldVelocity / 4)
			
			local dmginfo = DamageInfo()
			dmginfo:SetAttacker( self:OwnerCheck() )
			dmginfo:SetDamageType( DMG_CRUSH+DMG_PHYSGUN )
			dmginfo:SetInflictor( self.Entity )
			dmginfo:SetDamage( damage )
			
			Ent:TakeDamageInfo( dmginfo )			
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DeathEffects()

        self:SetMoveType( MOVETYPE_NONE )
		self:SetNotSolid(true)
		self:SetNoDraw(true)
		self:DrawShadow(false)
		
		local effectdata = EffectData()
        effectdata:SetStart( self:GetPos() )
        effectdata:SetOrigin( self:GetPos() )
	    effectdata:SetAngles( self:GetAngles() )
        effectdata:SetScale( 1 )
	    if self:WaterLevel() == 3 then
	    util.Effect( "WaterSurfaceExplosion", effectdata )
        else
        util.Effect( "HelicopterMegaBomb", effectdata )
	    self:EmitSound(Sound("BaseExplosionEffect.Sound"))
	    end
	    local effectdata = EffectData()
        effectdata:SetOrigin( self:GetPos() )             
        util.Effect( "fearmine_light", effectdata )
		util.Effect("fear_exp1", effectdata)
		util.Effect("fear_50mp_exp", effectdata)
		util.Effect("fear_50mp_exp1", effectdata)
util.BlastDamage( self, self:OwnerCheck(), self:GetPos(), 170, 700 )
        self:Fire("kill","",1)
		self:Remove()
end

function ENT:OwnerCheck()
	if IsValid(self.Owner) then
		return (self.Owner)
	else
		return (self.Entity)
	end
end
/*-----------------------------------------------
	*** Copyright (c) 2012-2020 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/