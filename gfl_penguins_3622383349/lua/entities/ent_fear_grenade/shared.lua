


ENT.Type = "anim"
ENT.PrintName			= ""
ENT.Author			= ""
ENT.Contact			= ""
ENT.Purpose			= ""
ENT.Instructions			= ""

ENT.DoNotDuplicate = true 
ENT.DisableDuplicator = true

/*---------------------------------------------------------
OnRemove
---------------------------------------------------------*/
function ENT:OnRemove()
end

/*---------------------------------------------------------
PhysicsUpdate
---------------------------------------------------------*/
function ENT:PhysicsUpdate()
end

/*---------------------------------------------------------
PhysicsCollide
---------------------------------------------------------*/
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
