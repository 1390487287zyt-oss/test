AddCSLuaFile("shared.lua")
include('shared.lua')

ENT.Model = {"models/gfl/drhunter/nyto_b/nyto_b_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want
ENT.StartHealth = 5000
ENT.HullType = HULL_HUMAN
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.VJ_NPC_Class = {"CLASS_GIRLS_FRONTLINE_Paradeus"}

ENT.BloodColor = "Red" 
ENT.SightDistance = 15000 -- How far it can see
ENT.HasMeleeAttack = true
ENT.ShootDistance = 15000
ENT.MeleeAttackDamage = 100
ENT.SquadName = "vj_night" -- Squad name, console error will happen if two groups that are enemy and try to squad!
ENT.FootStepTimeRun = 0.4 -- Next foot step sound when it is running
ENT.FootStepTimeWalk = 0.5 -- Next foot step sound when it is walking
ENT.HasGrenadeAttack = false -- Should the SNPC have a grenade attack
ENT.CallForHelp = true -- Does the SNPC call for help
ENT.CallForHelpDistance = 600 -- -- How far away the SNPC's call for help goes | Counted in World Units
ENT.HasCallForHelpAnimation = true -- if true, it will play the call for help animation
ENT.AnimTbl_CallForHelp = {ACT_SIGNAL_ADVANCE,ACT_SIGNAL_FORWARD,ACT_SIGNAL_GROUP} -- Call For Help Animations
ENT.NextCallForHelpTime = 5 -- Time until it calls for help again

	-- ====== Sound File Paths ====== --
ENT.DefaultSoundTbl_MeleeAttack = {"physics/body/body_medium_impact_hard1.wav","physics/body/body_medium_impact_hard2.wav","physics/body/body_medium_impact_hard3.wav","physics/body/body_medium_impact_hard4.wav","physics/body/body_medium_impact_hard5.wav","physics/body/body_medium_impact_hard6.wav"}
ENT.DefaultSoundTbl_MeleeAttackMiss = {"npc/zombie/claw_miss1.wav","npc/zombie/claw_miss2.wav"}
ENT.DefaultSoundTbl_Impact = {"physics/flesh/flesh_impact_bullet1.wav","physics/flesh/flesh_impact_bullet2.wav","physics/flesh/flesh_impact_bullet3.wav","physics/flesh/flesh_impact_bullet4.wav","physics/flesh/flesh_impact_bullet5.wav"}
ENT.DefaultSoundTbl_MedicAfterHeal = {"items/smallmedkit1.wav"}
ENT.DisableFootStepOnRun = true -- It will not play the footstep sound when running
ENT.DisableFootStepOnWalk = true -- It will not play the footstep sound when walking

ENT.FootStepPitch1 = 100
ENT.FootStepPitch2 = 100
ENT.FootStepSoundLevel = 0

ENT.HasGrenadeAttack = true -- Should the SNPC have a grenade attack
ENT.GrenadeAttackEntity = "obj_vj_grenade" -- The entity that the SNPC throws | Half Life 2 Grenade: "npc_grenade_frag"
ENT.GrenadeAttackModel = "models/vj_base/weapons/w_grenade.mdl" -- The model for the grenade entity
ENT.AnimTbl_GrenadeAttack = {"grenThrow"} -- Grenade Attack Animations
ENT.GrenadeAttackAnimationDelay = 0 -- It will wait certain amount of time before playing the animation
ENT.GrenadeAttackAnimationFaceEnemy = true -- Should it face the enemy while playing the grenade attack animation
ENT.NextThrowGrenadeTime1 = 5 -- Time until it runs the throw grenade code again | The first # in math.random
ENT.NextThrowGrenadeTime2 = 6 -- Time until it runs the throw grenade code again | The second # in math.random
ENT.ThrowGrenadeChance = 1 -- Chance that it will throw the grenade | Set to 1 to throw all the time
ENT.GrenadeAttackThrowDistance = 890 -- How far it can throw grenades
ENT.GrenadeAttackThrowDistanceClose = 400 -- How close until it stops throwing grenades
ENT.IdleSoundChance = 2
ENT.AllyDeathSoundChance = 1
ENT.SuppressingSoundChance = 1
ENT.NextSoundTime_Idle1 = 10
ENT.NextSoundTime_Idle2 = 15


ENT.CanCrouchOnWeaponAttack = false
ENT.HasLeapAttack = true
ENT.AnimTbl_LeapAttack = {ACT_JUMP}
ENT.StopLeapAttackAfterFirstHit = true
ENT.LeapAttackAnimationDelay = 0 
ENT.LeapDistance = 1500 -- The distance of the leap, for example if it is set to 500, when the SNPC is 500 Unit away, it will jump
ENT.LeapToMeleeDistance = 0.1 -- How close does it have to be until it uses melee
ENT.TimeUntilLeapAttackDamage = 1 -- How much time until it runs the leap damage code
ENT.NextLeapAttackTime = 5 -- How much time until it can use a leap attack
ENT.NextAnyAttackTime_Leap = 0

ENT.HasRangeAttack = true -- Should the SNPC have a range attack
ENT.RangeAttackEntityToSpawn = "obj_vj_fear_knife" -- The entity that is spawned when range attacking
ENT.AnimTbl_RangeAttack = "throw1" -- Range Attack Animations
ENT.TimeUntilRangeAttackProjectileRelease = 0.5
ENT.RangeDistance = 2500 -- This is how far away it can shoot
ENT.RangeToMeleeDistance = 540 -- How close does it have to be until it uses melee
ENT.NEXT = false
ENT.NEXT2 = false
ENT.NEXT3 = false
ENT.ATTACK = false
ENT.ATTACKT = 5
function ENT:CustomOnThink2()
	self.SquadName = "vj_night_lider"	

if (!IsValid(self:GetEnemy())) or (IsValid(self:GetEnemy()) && self:GetEnemy():Health() <= 0) then
self.SquadActivated = false	
else
self.SquadActivated = true	
end	
	 for k, sqd in pairs( ents.FindInSphere( self:GetPos( ), 500 ) ) do
	if self.SquadNum <= self.MaxSquad then
	if self.SquadActivated == false and !table.HasValue(self.Squad, sqd) then
	self.SquadNum = (self.SquadNum + 1)
	self:ReplicaSquad(sqd)
	end
	end
end		
end
--------------------------------------------------------------------------------------------------------------------------------------------
 function ENT:CustomOnInitialize()
if math.random(1,2) == 1  then self.DisableWandering = true end
self.SquadSound = false	
if math.random(1,5) == 1 then self.IsMedicSNPC = true end
self:SetCollisionBounds(Vector(13, 13, 72), -Vector(13, 13, 1))
self:SetBodygroup(2,1)
self:SetBodygroup(1,3)
self:SetBodygroup(4,0)
self:SetBodygroup(4,0)
self:SetBodygroup(5,0)
self.Squad = {}
self.MaxSquad = 3
self.SquadNum = 0
self:SetSkin(1)
self.SquadActivated = false
end
--------------------------------------------------------------------------------------
function ENT:ReplicaSquad()
 for k, v in pairs( ents.FindInSphere( self:GetPos( ), 500 ) ) do
	table.insert(self.Squad , v)

	if v:IsNPC() and self.SquadActivated == false and v.SquadName == "vj_night" then
	timer.Create("Attack12"..self:EntIndex().."_"..v:EntIndex(), 0.01, 0, function()
	if IsValid(v) and self.SquadActivated == false and IsValid(self) and v:GetPos():Distance(self:GetPos()) > 350 then
	if !v:IsCurrentSchedule( SCHED_FORCED_GO_RUN ) then
	v:SetSchedule( SCHED_FORCED_GO_RUN )	
    v.SquadSound = true	
	local Randoms = {}

	Randoms[1] = self:GetForward() * math.random(40,100)
	Randoms[2] = self:GetRight() * math.random(41,120)
	Randoms[3] = self:GetForward() * math.random(-100,-40)
	Randoms[4] = self:GetRight() * math.random(-100,-40)
	Randoms[5] = self:GetForward() * math.random(140,200)
	Randoms[6] = self:GetRight() * math.random(141,220)
	Randoms[7] = self:GetForward() * math.random(-200,-240)
	Randoms[8] = self:GetRight() * math.random(-400,-340)
	Randoms[9] = self:GetRight() * math.random(500,-540)
	Randoms[10] = self:GetForward() * math.random(340,-200)
	Randoms[11] = self:GetRight() * math.random(341,220)
	Randoms[12] = self:GetForward() * math.random(200,240)
	Randoms[13] = self:GetRight() * math.random(400,340)
	Randoms[14] = self:GetForward() * math.random(-40,-100) + self:GetRight() * math.random(40,100)
	Randoms[15] = self:GetRight() * math.random(40,100) + self:GetRight() * math.random(-100,-40)
	Randoms[16] = self:GetForward() * math.random(-100,-40) + self:GetRight() * math.random(-100,-40)
	Randoms[17] = self:GetRight() * math.random(-200,-80) + self:GetRight() * math.random(80,200)
	v:SetSaveValue( "m_vecLastPosition", self:GetPos() + Randoms[math.random(1,17)] )	
	end end
		if !IsValid(self) or !IsValid(v) then	
		timer.Remove("Attack12")		
		end
	end)
	end
	end
end
 function ENT:CustomOnTakeDamage_AfterDamage(dmginfo,hitgroup)
				local Rand = math.random(1,50)
				if Rand == 10 then 
					self:SetLocalVelocity(self:GetRight()*-500 + self:GetUp()*40)

				elseif Rand == 20 then 
					self:SetLocalVelocity(self:GetRight()*500 + self:GetUp()*40)

				elseif Rand == 30 then 	
					self:SetLocalVelocity(self:GetRight()*-500 + self:GetUp()*40)

				elseif Rand == 40 then 
					self:SetLocalVelocity(self:GetRight()*500 + self:GetUp()*40)
				
				end
 end
 function ENT:CustomOnThink_AIEnabled()
 if (self:GetEnemy() and self:GetEnemy() != nil) then
					local Rand = math.random(1,50)
				if Rand == 10 then 
					self:SetLocalVelocity(self:GetRight()*-500 + self:GetUp()*20)

				elseif Rand == 20 then 
					self:SetLocalVelocity(self:GetRight()*500 + self:GetUp()*20)

				elseif Rand == 30 then 	
					self:SetLocalVelocity(self:GetRight()*-500 + self:GetUp()*20)

				elseif Rand == 40 then 
					self:SetLocalVelocity(self:GetRight()*500 + self:GetUp()*20)
				
				end
	
	
	end
end


function ENT:CustomOnLeapAttack_AfterStartTimer() 
		 		local dm = math.random(1,4)
				if ( dm == 1 ) then
	local ene = self:GetEnemy()
	
	if ene:GetPos():Distance(self:GetPos()) <= 750 then
	self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,0.5)
	self:VJ_ACT_PLAYACTIVITY("range_knife_1",true,0.8,false,0.55,{SequenceDuration=self.DeathFlinchTime})
	self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,1,false,1.05,{SequenceDuration=self.DeathFlinchTime})
	self.LeapAttackVelocityForward = -220 
self.LeapAttackVelocityUp = 50
		timer.Simple(0.5,function()

			local Back = ents.Create("obj_vj_grenade")
		Back:SetPos(self:WorldSpaceCenter()+(self:GetUp()*60)+(self:GetForward()*55)+self:GetRight()*10)

		Back:Spawn()
		Back:SetOwner(self)


		self.m_hProjectile = Back

		Back:GetPhysicsObject():Wake()

		local vPos1 = self:WorldSpaceCenter()+Vector(0,0,60)+self:GetForward()*70
		local vPos2 = self:GetEnemy():WorldSpaceCenter()
		Back:SetAngles(Angle((vPos2-vPos1):Angle().p,(vPos2-vPos1):Angle().y,(vPos2-vPos1):Angle().r))
		Back:GetPhysicsObject():SetVelocity(Back:GetForward() * vPos1:Distance(vPos2) * 2.86)
	end)

	end

elseif ( dm == 2 ) then
	local ene = self:GetEnemy()
	if ene:GetPos():Distance(self:GetPos()) <= 750 then
	self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,0.5)
	self:VJ_ACT_PLAYACTIVITY("range_knife_1",true,0.8,false,0.51,{SequenceDuration=false})
	self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,0.5,false,1.32,{SequenceDuration=false})
	self:VJ_ACT_PLAYACTIVITY("CombatIdle1",true,0.1,false,1.37,{SequenceDuration=false})
	self.LeapAttackVelocityForward = -220 
self.LeapAttackVelocityUp = 50
		timer.Simple(0.5,function()

			local Back = ents.Create("obj_vj_fear_knife")
		Back:SetPos(self:WorldSpaceCenter()+(self:GetUp()*60)+(self:GetForward()*55)+self:GetRight()*15)
		Back:Spawn()
		Back:SetOwner(self)
		self.m_hProjectile = Back
		Back:GetPhysicsObject():Wake()
		local vPos1 = self:WorldSpaceCenter()+Vector(60,0,60)+self:GetForward()*70
		local vPos2 = self:GetEnemy():WorldSpaceCenter()
		Back:SetAngles(Angle((vPos2-vPos1):Angle().p,(vPos2-vPos1):Angle().y,(vPos2-vPos1):Angle().r))
		Back:GetPhysicsObject():SetVelocity(Back:GetForward() * vPos1:Distance(vPos2) * 2.86)
	
			local Back2 = ents.Create("obj_vj_fear_knife")
		Back2:SetPos(self:WorldSpaceCenter()+(self:GetUp()*60)+(self:GetForward()*55)+self:GetRight()*0)
		Back2:Spawn()
		Back2:SetOwner(self)
		self.m_hProjectile = Back2
		Back2:GetPhysicsObject():Wake()
		local vPos1 = self:WorldSpaceCenter()+Vector(0,0,60)+self:GetForward()*70
		local vPos2 = self:GetEnemy():WorldSpaceCenter()
		Back2:SetAngles(Angle((vPos2-vPos1):Angle().p,(vPos2-vPos1):Angle().y,(vPos2-vPos1):Angle().r))
		Back2:GetPhysicsObject():SetVelocity(Back2:GetForward() * vPos1:Distance(vPos2) * 2.86)
		
			local Back3 = ents.Create("obj_vj_fear_knife")
		Back3:SetPos(self:WorldSpaceCenter()+(self:GetUp()*60)+(self:GetForward()*55)+self:GetRight()*-15)
		Back3:Spawn()
		Back3:SetOwner(self)
		self.m_hProjectile = Back3
		Back3:GetPhysicsObject():Wake()
		local vPos1 = self:WorldSpaceCenter()+Vector(-60,0,60)+self:GetForward()*70
		local vPos2 = self:GetEnemy():WorldSpaceCenter()
		Back3:SetAngles(Angle((vPos2-vPos1):Angle().p,(vPos2-vPos1):Angle().y,(vPos2-vPos1):Angle().r))
		Back3:GetPhysicsObject():SetVelocity(Back3:GetForward() * vPos1:Distance(vPos2) * 2.86)
	end)
	end
elseif ( dm == 3 ) then
	local ene = self:GetEnemy()
	if ene:GetPos():Distance(self:GetPos()) <= 750 then
	self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,0.5)
	self:VJ_ACT_PLAYACTIVITY("range_knife_1",true,0.8,false,0.51,{SequenceDuration=false})
	self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,0.5,false,1.32,{SequenceDuration=false})
	self:VJ_ACT_PLAYACTIVITY("CombatIdle1",true,0.1,false,1.37,{SequenceDuration=false})
	self.LeapAttackVelocityForward = -220 
self.LeapAttackVelocityUp = 50
		timer.Simple(0.5,function()

			local Back = ents.Create("obj_vj_grenade")
		Back:SetPos(self:WorldSpaceCenter()+(self:GetUp()*60)+(self:GetForward()*55)+self:GetRight()*15)
		Back:Spawn()
		Back:SetOwner(self)
		self.m_hProjectile = Back
		Back:GetPhysicsObject():Wake()
		local vPos1 = self:WorldSpaceCenter()+Vector(160,80,60)+self:GetForward()*70
		local vPos2 = self:GetEnemy():WorldSpaceCenter()
		Back:SetAngles(Angle((vPos2-vPos1):Angle().p,(vPos2-vPos1):Angle().y,(vPos2-vPos1):Angle().r))
		Back:GetPhysicsObject():SetVelocity(Back:GetForward() * vPos1:Distance(vPos2) * 2.86)
	
			local Back2 = ents.Create("obj_vj_grenade")
		Back2:SetPos(self:WorldSpaceCenter()+(self:GetUp()*60)+(self:GetForward()*55)+self:GetRight()*0)
		Back2:Spawn()
		Back2:SetOwner(self)
		self.m_hProjectile = Back2
		Back2:GetPhysicsObject():Wake()
		local vPos1 = self:WorldSpaceCenter()+Vector(0,0,60)+self:GetForward()*70
		local vPos2 = self:GetEnemy():WorldSpaceCenter()
		Back2:SetAngles(Angle((vPos2-vPos1):Angle().p,(vPos2-vPos1):Angle().y,(vPos2-vPos1):Angle().r))
		Back2:GetPhysicsObject():SetVelocity(Back2:GetForward() * vPos1:Distance(vPos2) * 2.86)
		
			local Back3 = ents.Create("obj_vj_grenade")
		Back3:SetPos(self:WorldSpaceCenter()+(self:GetUp()*60)+(self:GetForward()*55)+self:GetRight()*-15)
		Back3:Spawn()
		Back3:SetOwner(self)
		self.m_hProjectile = Back3
		Back3:GetPhysicsObject():Wake()
		local vPos1 = self:WorldSpaceCenter()+Vector(-160,-80,60)+self:GetForward()*70
		local vPos2 = self:GetEnemy():WorldSpaceCenter()
		Back3:SetAngles(Angle((vPos2-vPos1):Angle().p,(vPos2-vPos1):Angle().y,(vPos2-vPos1):Angle().r))
		Back3:GetPhysicsObject():SetVelocity(Back3:GetForward() * vPos1:Distance(vPos2) * 2.86)
			end)
	end	
	
elseif ( dm == 4 ) then
	local ene = self:GetEnemy()
	if ene:GetPos():Distance(self:GetPos()) <= 750 then
	self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,0.5)
	self:VJ_ACT_PLAYACTIVITY("range_knife_1",true,0.8,false,0.51,{SequenceDuration=false})
	self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,0.5,false,1.32,{SequenceDuration=false})
	self:VJ_ACT_PLAYACTIVITY("CombatIdle1",true,0.1,false,1.37,{SequenceDuration=false})
	self.LeapAttackVelocityForward = -220 
self.LeapAttackVelocityUp = 50
		timer.Simple(0.5,function()

			local Back = ents.Create("obj_vj_grenade")
		Back:SetPos(self:WorldSpaceCenter()+(self:GetUp()*60)+(self:GetForward()*55)+self:GetRight()*15)
		Back:Spawn()
		Back:SetOwner(self)
		self.m_hProjectile = Back
		Back:GetPhysicsObject():Wake()
		local vPos1 = self:WorldSpaceCenter()+Vector(160,80,60)+self:GetForward()*70
		local vPos2 = self:GetEnemy():WorldSpaceCenter()
		Back:SetAngles(Angle((vPos2-vPos1):Angle().p,(vPos2-vPos1):Angle().y,(vPos2-vPos1):Angle().r))
		Back:GetPhysicsObject():SetVelocity(Back:GetForward() * vPos1:Distance(vPos2) * 2.86)
	

			end)
	end	
	


	end
	local ene = self:GetEnemy()
	if ene:GetPos():Distance(self:GetPos()) > 751 then
		self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,0.5)
	self:VJ_ACT_PLAYACTIVITY("range_knife_1",true,0.8,false,0.55,{SequenceDuration=self.DeathFlinchTime})
	self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,1,false,1.05,{SequenceDuration=self.DeathFlinchTime})
	self.LeapAttackVelocityForward = 300 
self.LeapAttackVelocityUp = 0
	end



	local ene = self:GetEnemy()
	if ene:GetPos():Distance(self:GetPos()) > 751 then
	self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,0.5)
	self:VJ_ACT_PLAYACTIVITY("range_knife_1",true,0.8,false,0.51,{SequenceDuration=false})
	self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,0.5,false,1.32,{SequenceDuration=false})
	self:VJ_ACT_PLAYACTIVITY("CombatIdle1",true,0.1,false,1.37,{SequenceDuration=false})
	self.LeapAttackVelocityForward = 300 
self.LeapAttackVelocityUp = 0
	end

end
