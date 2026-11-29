
AddCSLuaFile("shared.lua")
include('shared.lua')

ENT.Model = {"models/gflvj/ksso/T-42TyphonN_turret.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want

ENT.VJ_NPC_Class = {"CLASS_URNC"}

ENT.PlayerFriendly = true
ENT.FollowPlayer = false
ENT.DisableMakingSelfEnemyToNPCs = true

ENT.Tank_Shell_SpawnPos = Vector(200,0,136)
ENT.Tank_Shell_DynamicLightPos = Vector(200,0,0)
ENT.Tank_Shell_MuzzleFlashPos = Vector(200,0,136)
ENT.Tank_Shell_ParticlePos = Vector(200,0,136)
ENT.Tank_AngleDiffuseNumber = 0
ENT.Tank_UseNegativeAngleDiffuseNumber = false
ENT.Tank_AngleDiffuseGeneralNumber = 2.5
ENT.Tank_UsesRightAngles = false
ENT.Tank_NotFacingTargetShootPos = 100

util.AddNetworkString("vj_urnc_t42typhon_shooteffects")

function ENT:StartShootEffects()
	net.Start("vj_urnc_t42typhon_shooteffects")
	net.WriteEntity(self)
	net.Broadcast()
end

function ENT:FireGun() 


	local Bullet = {}
	Bullet.Num = 1 
	Bullet.Spread = Vector(math.random(-20, 20), math.random(-20, 20), math.random(-20, 20))
	Bullet.Damage = 8
	Bullet.Force = 5
	Bullet.AmmoType = "SMG1"
	Bullet.Tracer = 1
	Bullet.TracerName = "vj_underhell_heavytracer"
	Bullet.Src = self:GetAttachment(1).Pos
	Bullet.Dir = (self:GetEnemy():GetPos()+self:GetEnemy():OBBCenter())-self:GetAttachment(1).Pos
	self:FireBullets(Bullet)
	VJ_EmitSound(self, "vj_underhell/snpc/pmc_sentry_gun/shoot1.wav", 90, self:VJ_DecideSoundPitch(100, 110))
	
	ParticleEffectAttach("vj_bms_turret_full",PATTACH_POINT_FOLLOW,self,1)
	timer.Simple(0.3,function() if IsValid(self) then self:StopParticles() end end)

	local muzzlelight = ents.Create("light_dynamic")
	muzzlelight:SetKeyValue("brightness","4")
	muzzlelight:SetKeyValue("distance","120")
	muzzlelight:Fire("Color","255 150 60")
	muzzlelight:SetPos(self:GetAttachment(1).Pos)
	muzzlelight:SetLocalAngles(self:GetAngles())
	muzzlelight:Spawn()
	muzzlelight:Activate()
	muzzlelight:SetParent(self)
	muzzlelight:Fire("TurnOn","",0)
	muzzlelight:Fire("Kill","",0.07)
	self:DeleteOnRemove(muzzlelight)
	
end

function ENT:CustomAttack()
	if IsValid(self:GetEnemy()) && !self.VJ_IsBeingControlled then
		local enemyDistance = self:GetEnemy():GetPos():Distance(self:GetPos())
		if self.Tank_FacingTarget && enemyDistance <= 3000 then
			self:FireGun()
		end
	end
end


-- All functions and variables are located inside the base files. It can be found in the GitHub Repository: https://github.com/DrVrej/VJ-Base