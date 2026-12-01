/*--------------------------------------------------
	*** Copyright (c) 2012-2023 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
--------------------------------------------------*/
AddCSLuaFile()
if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end

ENT.Type         = "anim"
ENT.Base         = "obj_vj_projectile_base"
ENT.PrintName    = "Hornet"
ENT.Author       = "DrVrej"
ENT.Contact      = "http://steamcommunity.com/groups/vrejgaming"
ENT.Information  = "Projectiles for my addons"
ENT.Category     = "Projectiles"

if (CLIENT) then
	local Name = "Hornet"
	local LangName = "obj_bms_hornet"
	language.Add(LangName, Name)
	killicon.Add(LangName, "HUD/killicons/default", Color(255,80,0,255))
	language.Add("#"..LangName, Name)
	killicon.Add("#"..LangName, "HUD/killicons/default", Color(255,80,0,255))
end
---------------------------------------------------------------------------------------------------------------------------------------------
if !SERVER then return end

ENT.Model = {"models/Items/AR2_Grenade.mdl"} -- Randomly chosen from table
ENT.MoveCollideType = MOVECOLLIDE_FLY_BOUNCE
ENT.RemoveOnHit = false -- Will run hit sound, decal, etc.
ENT.DoesDirectDamage = true
ENT.DirectDamage = 3.5
ENT.DirectDamageType = DMG_BULLET
ENT.CollideCodeWithoutRemoving = true
ENT.DecalTbl_DeathDecals = {"SmallScorch"}
ENT.DecalTbl_OnCollideDecals = {"SmallScorch"}
ENT.SoundTbl_Startup = {"weapons/rpg/shotdown.wav"}
ENT.SoundTbl_Idle = {"weapons/flaregun/burn.wav"}
ENT.SoundTbl_OnCollide = {"physics/flesh/flesh_impact_bullet1.wav"}

ENT.IdleSoundPitch = VJ_Set(50, 50)

-- Custom
ENT.MyEnemy = NULL
-- Instead of a global "tracking", we use self.Tracking:
-- (It will be initialized in CustomOnInitialize.)

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomPhysicsObjectOnInitialize(phys)
	phys:Wake()
	phys:SetMass(1)
	phys:SetBuoyancyRatio(0)
	phys:EnableDrag(false)
	phys:EnableGravity(false)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnInitialize()
    -- Scale down the model
	self:SetModelScale(self:GetModelScale() * 0.50, 0)
    
	self.RemovalTime = CurTime() + 5
	
	-- Initialize tracking and schedule a reset 1 second later:
	self.Tracking = false
	self.TrackingResetTime = CurTime() + 1
	
	-- Create a sprite trail
	util.SpriteTrail(self, 0, Color(206, 187, 168, 150), false, 1, 12, 5, 5 / ((2 + 10) * 0.5), "trails/smoke.vmt")
	
	-- Create a sprite for additional effect
	local sprite = ents.Create("env_sprite")
	sprite:SetKeyValue("rendercolor", "179 220 214")
	sprite:SetKeyValue("GlowProxySize", "2.0")
	sprite:SetKeyValue("HDRColorScale", "1.0")
	sprite:SetKeyValue("renderfx", "14")
	sprite:SetKeyValue("rendermode", "3")
	sprite:SetKeyValue("renderamt", "240")
	sprite:SetKeyValue("disablereceiveshadows", "0")
	sprite:SetKeyValue("mindxlevel", "0")
	sprite:SetKeyValue("maxdxlevel", "0")
	sprite:SetKeyValue("framerate", "10.0")
	sprite:SetKeyValue("model", "sprites/blueflare1.spr")
	sprite:SetKeyValue("spawnflags", "0")
	sprite:SetKeyValue("scale", "0.10")
	sprite:SetPos(self:GetPos())
	sprite:Spawn()
	sprite:SetParent(self)
	self:DeleteOnRemove(sprite)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnThink()
	local curPos = self:GetPos()
	if IsValid(self.MyEnemy) then
		-- Update tracking based on distance
		if curPos:Distance(self.MyEnemy:GetPos()) <= 400 then
			self.Tracking = true
		else
			self.Tracking = false
		end 
	end

	-- Process homing behavior if tracking is enabled
	local phys = self:GetPhysicsObject()
	if IsValid(phys) then
		if IsValid(self.MyEnemy) and self.Tracking == true then
			local targetPos = self.MyEnemy:GetPos() + self.MyEnemy:OBBCenter() + self.MyEnemy:GetUp() * math.random(-20,20) + self.MyEnemy:GetRight() * math.random(-20,20)
			local newVel = self:CustomCalculateProjectile("Curve", curPos, targetPos, 1000)
			phys:SetVelocity(newVel)
			self:SetAngles(newVel:GetNormal():Angle())
		else
			local newTarget = curPos + self:GetForward() * math.random(60,80) + self:GetRight() * math.random(-3,3) + self:GetUp() * math.random(-8,4)
			local newVel = self:CustomCalculateProjectile("Curve", curPos, newTarget, 800)
			phys:SetVelocity(newVel)
			self:SetAngles(newVel:GetNormal():Angle())
		end
	end

	-- Reset tracking after scheduled time, if applicable
	if self.TrackingResetTime and CurTime() >= self.TrackingResetTime then
		self.Tracking = false
		self.TrackingResetTime = nil
	end

	-- Remove the entity if its scheduled removal time has passed.
	if self.RemovalTime and CurTime() >= self.RemovalTime then
		self:Remove()
		return
	end
end

--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomCalculateProjectile(projType, startPos, endPos, projVel)
	if projType == "Line" then -- Suggested to disable gravity!
		return ((endPos - startPos):GetNormal()) * projVel
	elseif projType == "Curve" then
		-- Oknoutyoun: https://gamedev.stackexchange.com/questions/53552/how-can-i-find-a-projectiles-launch-angle
		-- Negar: https://wikimedia.org/api/rest_v1/media/math/render/svg/4db61cb4c3140b763d9480e51f90050967288397
		local result = Vector(endPos.x - startPos.x, endPos.y - startPos.y, 0) -- Verchnagan deghe
		local pos_x = result:Length()
		local pos_y = endPos.z - startPos.z
		local grav = physenv.GetGravity():Length()
		local sqrtcalc1 = (projVel * projVel * projVel * projVel)
		local sqrtcalc2 = grav * ((grav * (pos_x * pos_x)) + (2 * pos_y * (projVel * projVel)))
		local calcsum = sqrtcalc1 - sqrtcalc2 -- Yergou tevere aveltsour
		if calcsum < 0 then -- Yete teve nevas e, ooremen sharnage
			calcsum = math.abs(calcsum)
		end
		local angsqrt =  math.sqrt(calcsum)
		local angpos = math.atan(((projVel * projVel) + angsqrt) / (grav * pos_x))
		local angneg = math.atan(((projVel * projVel) - angsqrt) / (grav * pos_x))
		local pitch = 1
		if angpos > angneg then
			pitch = angneg -- Yete asiga angpos enes ne, aveli veregele
		else
			pitch = angpos
		end
		result.z = math.tan(pitch) * pos_x
		return result:GetNormal() * projVel
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnDoDamage(data, phys, hitent)
	if data.HitEntity:IsNPC() or data.HitEntity:IsPlayer() then
		self:SetDeathVariablesTrue(data, phys)
		self:Remove()
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnPhysicsCollide(data, phys)
	local lastvel = math.max(data.OurOldVelocity:Length(), data.Speed)
	local newvel = phys:GetVelocity():GetNormal()
	lastvel = math.max(newvel:Length(), lastvel)
	local setvel = newvel * lastvel * 0.3
	phys:SetVelocity(setvel)
	self:SetAngles(self:GetVelocity():GetNormal():Angle())
	self:Remove()
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DeathEffects(data, phys)
	local effectdata = EffectData()
	effectdata:SetOrigin(data.HitPos)
	effectdata:SetScale(0.6)
	util.Effect("StriderBlood", effectdata)
	ParticleEffect("antlion_gib_02_floaters", data.HitPos, Angle(0,0,0), nil)
end
/*-----------------------------------------------
	*** Copyright (c) 2012-2023 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
