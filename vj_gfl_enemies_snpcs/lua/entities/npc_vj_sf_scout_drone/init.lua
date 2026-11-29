AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/gflvj/sf/SF_Scout.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
ENT.MovementType = VJ_MOVETYPE_AERIAL -- How does the SNPC move?
ENT.StartHealth = 300
ENT.VJ_NPC_Class = {"CLASS_SF"} -- NPCs with the same class with be allied to each other
ENT.HasMeleeAttack = false -- Should the SNPC have a melee attack?
ENT.SightDistance = 10000 -- How far it can see
ENT.Bleeds = false -- Does the SNPC bleed? (Blood decal, particle, etc.)
ENT.NoChaseAfterCertainRange = true -- Should the SNPC not be able to chase when it's between number x and y?
ENT.NoChaseAfterCertainRange_FarDistance = 1700 -- How far until it can chase again? | "UseRangeDistance" = Use the number provided by the range attack instead
ENT.NoChaseAfterCertainRange_CloseDistance = 0 -- How near until it can chase again? | "UseRangeDistance" = Use the number provided by the range attack instead
ENT.HasRangeAttack = true -- Should the SNPC have a range attack?
ENT.RangeAttackAnimationStopMovement = false -- Should it stop moving when performing a range attack?
ENT.NextRangeAttackTime = 1 -- How much time until it can use a range attack?
ENT.TimeUntilRangeAttackProjectileRelease = 1 -- How much time until the projectile code is ran?
ENT.RangeToMeleeDistance = 0 -- How close does it have to be until it uses melee?
ENT.NextAnyAttackTime_Range = 1 -- How much time until it can use any attack again? | Counted in Seconds
ENT.NextRangeAttackTime_DoRand = 2.5 -- False = Don't use random time | Number = Picks a random number between the regular timer and this timer
ENT.RangeAttackExtraTimers = {1.1,1.2,1.3,1.4,1.5,1.6,1.7,1.8,1.9} -- Extra range attack timers | it will run the projectile code after the given amount of seconds
ENT.RangeDistance = 3000 -- This is how far away it can shoot
ENT.RangeAttackPos_Up = 50 -- Up/Down spawning position for range attack
ENT.RangeAttackPos_Forward = -20 -- Forward/Backward spawning position for range attack
ENT.RangeAttackPos_Right = 0 -- Right/Left spawning position for range attack
ENT.ConstantlyFaceEnemy = true -- Should it face the enemy constantly?
ENT.ConstantlyFaceEnemy_IfVisible = true -- Should it only face the enemy if it"s visible?
ENT.ConstantlyFaceEnemy_IfAttacking = true -- Should it face the enemy when attacking?
ENT.HasDeathRagdoll = false -- If set to false, it will not spawn the regular ragdoll of the SNPC
ENT.TurningSpeed = 10 -- How fast it can turn

	-- ====== Sound File Paths ====== --
ENT.SoundTbl_Alert = {"vj_killzone2/snpcs/helghast/Helghast_Drone/alert.wav"}
ENT.SoundTbl_BeforeRangeAttack = {"vj_killzone2/snpcs/helghast/Helghast_Drone/charge_up.wav"}
--ENT.SoundTbl_Breath = {"vj_killzone2/snpcs/helghast/Helghast_Drone/hover.wav"}
ENT.SoundTbl_Death = {"npc/manhack/gib.wav","npc/manhack/gib.wav"}


ENT.MainSoundPitch = VJ.SET(100, 100) -- Can be a number or VJ.SET
ENT.MainSoundPitchStatic = true -- Should it decide a number on spawn and use it as the main pitch?

ENT.BreathSoundLevel = 80
ENT.PainSoundLevel = 90
ENT.DeathSoundLevel = 90
ENT.AlertSoundLevel = 90
ENT.BeforeRangeAttackSoundLevel = 80

function ENT:Init()

	self.idleLoop = CreateSound(self,"vj_killzone2/snpcs/helghast/Helghast_Drone/hover.wav")
	self.idleLoop:SetSoundLevel(80)
	self.idleLoop:Play()
	self.idleLoop:ChangeVolume(1)
	
	self:SetCollisionBounds(Vector(29.5, 29.5, 18), Vector(-29.5, -29.5, 1))
	
	timer.Simple(0.01,function() 
		if IsValid(self) then 
			self:SetPos(self:GetPos() + self:GetUp() * 60) end
		end)

    if GetConVar("vj_gfl_allysf"):GetInt() > 0 then
	
	self.PlayerFriendly = true -- Makes the SNPC friendly to the player and HL2 Resistance
	self.FollowPlayer = false -- Should the SNPC follow the player when the player presses a certain key?
	
	else
	
	self.PlayerFriendly = false -- Makes the SNPC friendly to the player and HL2 Resistance
	self.FollowPlayer = false -- Should the SNPC follow the player when the player presses a certain key?
	
    end

end

function ENT:OnRangeAttackExecute(status, enemy, projectile) 
	if status == "Init" then
		local Bullet = {}
		Bullet.Num = 1 
		Bullet.Spread = Vector(math.random(-33, -33), math.random(-33, -33), math.random(-33, -33))
		Bullet.Damage = 8
		Bullet.Force = 5
		Bullet.AmmoType = "SMG1"
		Bullet.Tracer = 1
		Bullet.TracerName = "Tracer"
		Bullet.Src = self:GetAttachment(self:LookupAttachment("muzzle")).Pos
		Bullet.Dir = (self:GetEnemy():GetPos()+self:GetEnemy():OBBCenter())-self:GetAttachment(self:LookupAttachment("muzzle")).Pos
		self:FireBullets(Bullet)
		VJ_EmitSound(self, "vj_killzone2/snpcs/helghast/Helghast_Drone/fire.wav", 90, self:VJ_DecideSoundPitch(100, 110))
		
		ParticleEffectAttach("vj_rifle_full",PATTACH_POINT_FOLLOW,self,1)
		timer.Simple(0.2,function() if IsValid(self) then self:StopParticles() end end)

		local muzzlelight = ents.Create("light_dynamic")
		muzzlelight:SetKeyValue("brightness","4")
		muzzlelight:SetKeyValue("distance","120")
		muzzlelight:Fire("Color","255 150 60")
		muzzlelight:SetPos(self:GetAttachment(self:LookupAttachment("muzzle")).Pos)
		muzzlelight:SetLocalAngles(self:GetAngles())
		muzzlelight:Spawn()
		muzzlelight:Activate()
		muzzlelight:SetParent(self)
		muzzlelight:Fire("TurnOn","",0)
		muzzlelight:Fire("Kill","",0.07)
		self:DeleteOnRemove(muzzlelight)
		return true
	end
end

function ENT:CustomOnRemove()
	self.idleLoop:Stop()
end

function ENT:CustomOnPriorToKilled(dmginfo,hitgroup)
	ParticleEffect("explosion_turret_break",self:GetPos(),Angle(0,0,0),nil)
	util.BlastDamage(self,self,self:GetPos(),80,20)
end

-- To add rest of the SNPC and get full list of the function, you need to decompile VJ Base.

/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/