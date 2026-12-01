/*--------------------------------------------------
	*** Copyright (c) 2012-2023 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
--------------------------------------------------*/
AddCSLuaFile()

ENT.Type 			= "anim"
ENT.Base 			= "obj_vj_projectile_base"
ENT.PrintName		= "Psi-Ops Grenade"
ENT.Author 			= "lil_gomer"
ENT.Contact 		= "http://steamcommunity.com/groups/vrejgaming"
ENT.Information		= "Projectiles for my addons"
ENT.Category		= "Psi-Ops SNPCs"

ENT.Spawnable = true
ENT.AdminOnly = false

ENT.VJ_ID_Grenade = true
ENT.VJ_ID_Grabbable = true
---------------------------------------------------------------------------------------------------------------------------------------------
if CLIENT then
	local Name = "Psi-Ops Grenade"
	local LangName = "obj_vj_psiops_grenade"
	VJ.AddKillIcon("obj_vj_grenade", ENT.PrintName, VJ.KILLICON_GRENADE)
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
if !SERVER then return end

ENT.Model = {"models/weapons/psiops_grenade.mdl"} -- The models it should spawn with | Picks a random one from the table
ENT.ProjectileType = VJ.PROJ_TYPE_PROP
ENT.DoesRadiusDamage = true -- Should it do a blast damage when it hits something?
ENT.RadiusDamageRadius = 250 -- How far the damage go? The farther away it's from its enemy, the less damage it will do | Counted in world units
ENT.RadiusDamage = 80 -- How much damage should it deal? Remember this is a radius damage, therefore it will do less damage the farther away the entity is from its enemy
ENT.RadiusDamageUseRealisticRadius = true -- Should the damage decrease the farther away the enemy is from the position that the projectile hit?
ENT.RadiusDamageType = DMG_BLAST -- Damage type
ENT.RadiusDamageForce = 90 -- Put the force amount it should apply | false = Don't apply any force
ENT.CollisionBehavior = VJ.PROJ_COLLISION_NONE
ENT.CollisionDecal = "Scorch"
ENT.SoundTbl_OnCollide = {"weapon/grenade_bounce1.wav","weapon/grenade_bounce2.wav","weapon/grenade_bounce3.wav","weapon/grenade_bounce4.wav"}

-- Custom
ENT.FuseTime = 3.90
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Init()
	self:AddFlags(FL_GRENADE)

	ParticleEffectAttach("smoke_gib_01", PATTACH_ABSORIGIN_FOLLOW, self, 0)
	
	timer.Simple(self.FuseTime, function()
		if IsValid(self) then
			self:Destroy()
		end
	end)
	
	timer.Simple(self.FuseTime,function() if IsValid(self) then self:Destroy() end end)
	timer.Simple(0,function() if IsValid(self) then self:Beep(85) end end)
	timer.Simple(1,function() if IsValid(self) then self:Beep(85) end end)
	timer.Simple(2,function() if IsValid(self) then self:Beep(85) end end)
	timer.Simple(3,function() if IsValid(self) then self:Beep(85) end end)
	timer.Simple(3.15,function() if IsValid(self) then self:Beep(85) end end)
	timer.Simple(3.30,function() if IsValid(self) then self:Beep(85) end end)
	timer.Simple(3.45,function() if IsValid(self) then self:Beep(85) end end)
	timer.Simple(3.60,function() if IsValid(self) then self:Beep(85) end end)
	timer.Simple(3.75,function() if IsValid(self) then self:Beep(85) end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Beep(vol)
	self:EmitSound("weapon/grenade_beep.wav", vol, 100)
	
	local redGlow = ents.Create("env_sprite")
	redGlow:SetKeyValue("model", "sprites/light_glow02_add.vmt")
	redGlow:SetKeyValue("scale", "0.4")
	redGlow:SetKeyValue("rendermode", "5")
	redGlow:SetKeyValue("rendercolor", "150 0 0")
	redGlow:SetKeyValue("spawnflags", "1")
	redGlow:SetParent(self)
	redGlow:Fire("SetParentAttachment", "fuse", 0)
	redGlow:Spawn()
	redGlow:Activate()
	self:DeleteOnRemove(redGlow)
	
	timer.Simple(0.2,function()
		if IsValid(self) then
			redGlow:Remove()
		end
	end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnDamaged(dmginfo)
	local phys = self:GetPhysicsObject()
	if IsValid(phys) then
		phys:AddVelocity(dmginfo:GetDamageForce() * 0.1)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnCollision(data, phys)
	local getVel = phys:GetVelocity()
	local curVelSpeed = getVel:Length()
	//print(curVelSpeed)
	if curVelSpeed > 500 then -- Or else it will go flying!
		phys:SetVelocity(getVel * 0.9)
	end
	
	if curVelSpeed > 100 then -- If the grenade is going faster than 100, then play the touch sound
		self:PlaySound("OnCollide")
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
local defAngle = Angle(0, 0, 0)
local vecZ4 = Vector(0, 0, 4)
local vezZ100 = Vector(0, 0, 100)
--
function ENT:OnDestroy()
	local myPos = self:GetPos()
	
	VJ.EmitSound(self, "VJ.Explosion")
	ParticleEffect("vj_explosion1", myPos, defAngle)
	util.ScreenShake(myPos, 100, 200, 1, 2500)
	
	local effectData = EffectData()
	effectData:SetOrigin(myPos)
	//effectData:SetScale(500)
	//util.Effect("HelicopterMegaBomb", effectData)
	//util.Effect("ThumperDust", effectData)
	//util.Effect("Explosion", effectData)
	util.Effect("VJ_Small_Explosion1", effectData)

	local expLight = ents.Create("light_dynamic")
	expLight:SetKeyValue("brightness", "4")
	expLight:SetKeyValue("distance", "300")
	expLight:SetLocalPos(myPos)
	expLight:SetLocalAngles(self:GetAngles())
	expLight:Fire("Color", "255 150 0")
	expLight:SetParent(self)
	expLight:Spawn()
	expLight:Activate()
	expLight:Fire("TurnOn", "", 0)
	self:DeleteOnRemove(expLight)

	self:SetLocalPos(myPos + vecZ4) -- Because the entity is too close to the ground
	local tr = util.TraceLine({
		start = myPos,
		endpos = myPos - vezZ100,
		filter = self
	})
	util.Decal(VJ.PICK(self.CollisionDecal), tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal)
	
	self:DealDamage()
	VJ.EmitSound(self, "explosion.wav", 100, 100)
end
---------------------------------------------------------------------------------------------------------------------------------------------