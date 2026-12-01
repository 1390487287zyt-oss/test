AddCSLuaFile("shared.lua")
include("shared.lua")
/*--------------------------------------------------
	=============== Projectile Base ===============
	*** Copyright (c) 2012-2018 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
INFO: Used to make projectiles.
--------------------------------------------------*/
ENT.Model = {"models/kz2vj/weapons/w_combat_knife.mdl"} -- The models it should spawn with | Picks a random one from the table
ENT.PhysicsInitType = SOLID_VPHYSICS
ENT.MoveType = MOVETYPE_VPHYSICS -- Move type, recommended to keep it as it is
ENT.MoveCollideType = MOVECOLLIDE_DEFAULT -- Move type | Some examples: MOVECOLLIDE_FLY_BOUNCE, MOVECOLLIDE_FLY_SLIDE
ENT.CollisionGroupType = COLLISION_GROUP_PROJECTILE -- Collision type, recommended to keep it as it is
ENT.SolidType = SOLID_CUSTOM -- Solid type, recommended to keep it as it is
ENT.ShouldSetOwner = true -- Should it set a owner?
ENT.DoesDirectDamage = true -- Should it do a direct damage when it hits something?
ENT.DirectDamage = 25 -- How much damage should it do when it hits something
ENT.DirectDamageType = DMG_SLASH  -- Damage type
ENT.DecalTbl_DeathDecals = {"ManhackCut"}
ENT.SoundTbl_OnCollide = {"weapons/melee/knife/knife_slash_"..math.random(1,3)..".wav"}
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomPhysicsObjectOnInitialize(phys)
	phys:Wake()

	phys:SetBuoyancyRatio(0)
	phys:EnableDrag(false)
	
	if phys:IsValid() then
		phys:EnableGravity( false ) -- This is required. Since we are creating our own gravity.
		phys:Wake()
	end
end
function ENT:CustomOnInitialize()
self:SetAngles( Angle(-90,0,0) )
end
function ENT:PhysicsUpdate( phys )
	local phys = self:GetPhysicsObject()
	phys:ApplyForceCenter( Vector( 0, 0, phys:GetMass()*-1 ) )
end	


function ENT:DoDamageCode(data,phys)
	local gethitpos = self:GetPos()
	local hitent = NULL
	if data != nil then
		gethitpos = data.HitPos
	end
	
	if self.DoesRadiusDamage == true then
		local DoEntCheck = true
		local DamageAttacker = true
		local AttackEnt = self:GetOwner()
		if self:GetOwner():IsPlayer() == true then DoEntCheck = false DamageAttacker = true end
		if self.VJHumanTossingAway == true && IsValid(self:GetParent()) && self:GetParent():IsNPC() then gethitpos = self:GetParent():GetPos() end
		if self:GetOwner() == NULL then AttackEnt = self DoEntCheck = false end
		//util.VJ_SphereDamage(AttackEnt,AttackEnt,gethitpos,self.RadiusDamageRadius,self.RadiusDamage,self.RadiusDamageType,DoEntCheck,self.RadiusDamageUseRealisticRadius,self.RadiusDamageForce,self.RadiusDamageForceTowardsRagdolls,self.RadiusDamageForceTowardsPhysics)
		hitent = util.VJ_SphereDamage(AttackEnt,AttackEnt,gethitpos,self.RadiusDamageRadius,self.RadiusDamage,self.RadiusDamageType,DoEntCheck,self.RadiusDamageUseRealisticRadius,{DisableVisibilityCheck=self.RadiusDamageDisableVisibilityCheck,Force=self.RadiusDamageForce,UpForce=self.RadiusDamageForce_Up,DamageAttacker=DamageAttacker})
	end
	
	if self.DoesDirectDamage == true then
		hitent = data.HitEntity
		//if hitent:IsNPC() or hitent:IsPlayer() then
		if self:GetOwner() != NULL then


			local damagecode = DamageInfo()
			damagecode:SetDamage(self.DirectDamage)
			damagecode:SetDamageType(self.DirectDamageType)
			damagecode:SetAttacker(self)
			damagecode:SetInflictor(self)
			damagecode:SetDamagePosition(data.HitPos)
			hitent:TakeDamageInfo(damagecode, self)
			VJ_DestroyCombineTurret(self,hitent)
		end
	end
	self:CustomOnDoDamage(data,phys,hitent)
end

function ENT:OnCollideSoundCode()

end
--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemoveSoundCode()

end
/*-----------------------------------------------
	*** Copyright (c) 2012-2019 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/