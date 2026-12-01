/*--------------------------------------------------
	*** Copyright (c) 2012-2020 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
--------------------------------------------------*/
AddCSLuaFile()
if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end

ENT.Type 			= "anim"
ENT.Base 			= "obj_vj_projectile_base"
ENT.PrintName		= "N6A3 Fragmentation Grenade"
ENT.Author 			= "Comrade Communist"
ENT.Contact 		= "http://steamcommunity.com/groups/vrejgaming"
ENT.Information		= "Projectiles for my addons"
ENT.Category		= "VJ Base"

ENT.Spawnable = true
ENT.AdminOnly = false

if (CLIENT) then
	local Name = "N6A3 Fragmentation Grenade"
	local LangName = "obj_vj_fear_grenade"
	language.Add(LangName, Name)
	killicon.Add(LangName,"HUD/killicons/default",Color(255,80,0,255))
	language.Add("#"..LangName, Name)
	killicon.Add("#"..LangName,"HUD/killicons/default",Color(255,80,0,255))
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
if !(SERVER) then return end

ENT.Model = {"models/advent/advent_grenade.mdl"} -- The models it should spawn with | Picks a random one from the table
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
ENT.SoundTbl_OnCollide = {"weapons/hegrenade/he_bounce-1.wav"}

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
	//if self:GetOwner():IsValid() && (self:GetOwner().GrenadeAttackFussTime) then
	//timer.Simple(self:GetOwner().GrenadeAttackFussTime,function() if IsValid(self) then self:DeathEffects() end end) else
	timer.Simple(self.FussTime,function() if IsValid(self) then self:DeathEffects() end end)
	//end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnThink()
		for k,v in pairs(ents.FindInSphere(self:GetPos(),10)) do
		
	if SERVER and IsValid(self) and (v:IsNPC() or type( v ) == "NextBot" && v:Disposition(self) == D_HT ) and v != self and v != self.nowner then
		if v.SquadName == "vj_replica_sniper" or v.SquadName == "vj_replica_urban_commando" or v.SquadName == "vj_replica_elite_commando" or v.SquadName == "vj_replica_tactical_commando" or v.SquadName == "vj_replica_commando" or v.SquadName == "vj_fettel" or v.SquadName == "vj_replica_force" or v.SquadName == "vj_replica_assassin" or v.SquadName == "vj_replica_scout" or v.SquadName == "vj_replica_recon" or v.SquadName == "vj_replica_desert" or v.SquadName == "vj_replica_hight" or v.SquadName == "vj_replica_echo" or v.SquadName == "vj_replica_pilot" or v.SquadName == "vj_replica_elite" or v.SquadName == "vj_replica_tactical" or v.SquadName == "vj_replica_urban" or v.SquadName == "vj_replica_enginer" then
	
	else
	self:DeathEffects()
	break
	end
	end
	end
	self.TimeSinceSpawn = self.TimeSinceSpawn + 0.2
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
	local effectdata = EffectData()
		effectdata:SetOrigin(self.Entity:GetPos())
	util.Effect("HelicopterMegaBomb", effectdata)

	       util.Effect( "fearmine_light", effectdata )
util.Effect("fear_exp", effectdata)
		util.Effect("fear_exp1", effectdata)

		

	util.BlastDamage(self.Entity, self:OwnerCheck(), self.Entity:GetPos(), 280, 185)
	

		
	local explosion = ents.Create("env_explosion")
		explosion:SetKeyValue("spawnflags",461)
		explosion:SetPos(self.Entity:GetPos())
		explosion:Spawn()
		explosion:Fire("explode","",0)

	self.Entity:EmitSound("fear/mine/explode.wav",100,100)

	self.Entity:Remove()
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