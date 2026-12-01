AddCSLuaFile("shared.lua")
include('shared.lua')

ENT.Model = {"models/ultass_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want
ENT.StartHealth = 520
ENT.HullType = HULL_HUMAN
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.VJ_NPC_Class = {"CLASS_ultilife"} 
ENT.LastSeenEnemyTimeUntilReset = 160
ENT.SightDistance = 99999 -- How far it can see
ENT.SightAngle = 180
ENT.Bleeds = false
ENT.HasBloodParticle = false -- Does it spawn a particle when damaged
ENT.HasBloodDecal = false -- Does it spawn a decal when damaged
ENT.HasBloodPool = false -- Does it have a blood pool
ENT.UsePlayerModelMovement  = true
ENT.HasMeleeAttack = true

ENT.ShootDistance = 6000
ENT.TimeUntilMeleeAttackDamage = 0.5 -- This counted in seconds | This calculates the time until it hits something
ENT.NextAnyAttackTime_Melee = 0.5 -- How much time until it can use any attack again | Counted in Seconds
ENT.MeleeAttackDamage = 26
ENT.MeleeAttackDistance = 32 -- How close does it have to be until it attacks
ENT.SquadName = "vj_ult" -- Squad name, console error will happen if two groups that are enemy and try to squad!
ENT.FootStepTimeRun = 0.4 -- Next foot step sound when it is running
ENT.FootStepTimeWalk = 0.5 -- Next foot step sound when it is walking
ENT.HasGrenadeAttack = false -- Should the SNPC have a grenade attack
ENT.CallForHelp = true -- Does the SNPC call for help
ENT.CallForHelpDistance = 600 -- -- How far away the SNPC's call for help goes | Counted in World Units
ENT.HasCallForHelpAnimation = true -- if true, it will play the call for help animation
ENT.AnimTbl_CallForHelp = {ACT_SIGNAL_ADVANCE,ACT_SIGNAL_FORWARD,ACT_SIGNAL_GROUP} -- Call For Help Animations
ENT.NextCallForHelpTime = 10 -- Time until it calls for help again
ENT.WaitForEnemyToComeOutTime1 = 2 -- How much time should it wait until it starts chasing the enemy | First number in math.random
ENT.WaitForEnemyToComeOutTime2 = 3 -- How much time should it wait until it starts chasing the enemy | Second number in math.random
ENT.AnimTbl_Flinch = {ACT_FLINCH_PHYSICS} -- If it uses normal based animation, use this
ENT.OnlyDoKillFriendlyWhenClear = true
ENT.HasOnKilledFriendlySound = true
ENT.AnimTbl_IdleStand = "idle_knife_1" -- The idle animation when AI is enabled
ENT.AnimTbl_Walk = ACT_WALK_CROUCH -- Set the walking animations | Put multiple to let the base pick a random animation when it moves
ENT.AnimTbl_Run = ACT_RUN_CROUCH -- Set the running animations | Put multiple to let the base pick a random animation when it moves
ENT.AnimTbl_MeleeAttack = {"Swing","range_fists_r_1","MeleeAttack01","melee_gunhit","range_fists_r_2","range_knife_1","range_knife_2","range_fistse_r_1","range_fistse_r_2","range_fistse_l_1","range_fistse_head_1","range_fistse_hook_1"} -- Melee Attack Animations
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
ENT.AnimTbl_RangeAttack = {"throw1"} -- Range Attack Animations
ENT.TimeUntilRangeAttackProjectileRelease = 1
ENT.RangeDistance = 2500 -- This is how far away it can shoot
ENT.RangeToMeleeDistance = 540 -- How close does it have to be until it uses melee

ENT.LeapAttackAnimationDecreaseLengthAmount = 0
ENT.LeapAttackDamageDistance = 100 -- How far does the damage go
ENT.LeapAttackDamageType = DMG_SLASH
ENT.LeapAttackDamage = 0
ENT.FootStepTimeRun = 0.2 
ENT.FootStepTimeWalk = 0.5 
ENT.LeapAttackJumpSoundLevel = 85
	-- ====== Sound File Paths ====== --

ENT.SoundTbl_Alert = {"fear/assassin/land.wav"}
ENT.SoundTbl_Pain = {"fear/assassin/lope_b_start.wav"}
ENT.SoundTbl_Death = {"fear/assassin/lunge_big_scream.wav"}
ENT.SoundTbl_LeapAttackJump = {"fear/assassin/on_wall.wav"}
ENT.SoundTbl_RangeAttack = {"fear/assassin/lunge_b.wav"}

ENT.DefaultSoundTbl_MeleeAttack = {"fear/assassin/claw_1.wav","fear/assassin/claw_2.wav","fear/assassin/claw_3.wav","physics/body/body_medium_impact_hard4.wav","physics/body/body_medium_impact_hard5.wav","physics/body/body_medium_impact_hard6.wav"}
ENT.DefaultSoundTbl_MeleeAttackMiss = {"npc/zombie/claw_miss1.wav","npc/zombie/claw_miss2.wav","fear/assassin/land.wav"}
ENT.DefaultSoundTbl_Impact = {"physics/flesh/flesh_impact_bullet1.wav","physics/flesh/flesh_impact_bullet2.wav","physics/flesh/flesh_impact_bullet3.wav","physics/flesh/flesh_impact_bullet4.wav","physics/flesh/flesh_impact_bullet5.wav"}


ENT.NEXT = false
ENT.NEXT2 = false
ENT.NEXT3 = false
ENT.ATTACK = false
ENT.ATTACKT = 5


function ENT:CustomOnThink()
			self.AnimationTranslations[ACT_IDLE] = self.AnimTbl_IdleStand
			self.AnimationTranslations[ACT_WALK] = self.AnimTbl_Walk
			self.AnimationTranslations[ACT_RUN] = self.AnimTbl_Run
		if self.ResetedEnemy == false then
			if self.LastSeenEnemyTime > self.LastSeenEnemyTimeUntilReset && (!self.IsVJBaseSNPC_Tank) then
				
				self.ResetedEnemy = true
				self:ResetEnemy(true)

 if self.tok == false then
 self.tok = true
self:DrawShadow(true)
self:EmitSound("fear/assassin/uncloak_01.wav",100,100)	
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 1)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 2)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 3)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 4)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 5)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 6)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 7)
end

			end

			if (!IsValid(self:GetEnemy())) or (IsValid(self:GetEnemy()) && self:GetEnemy():Health() <= 0) then
				self.ResetedEnemy = true
				self:ResetEnemy(true)

 if self.tok == false then
 self.tok = true
self:DrawShadow(true)
self:EmitSound("fear/assassin/uncloak_01.wav",100,100)	
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 1)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 2)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 3)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 4)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 5)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 6)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 7)
end
	
			end
		end
	if self:GetEnemy() != nil && self.NEXT == false then
 if (self:GetPos( ):Distance( self:GetEnemy():GetPos( ) ) < 150 ) and self.tok == false then
 self.tok = true
self:DrawShadow(true)
self:EmitSound("fear/assassin/uncloak_01.wav",100,100)	
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 1)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 2)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 3)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 4)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 5)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 6)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 7)
end
end	
self.SquadName = "vj_ult_assassin"
if self.SquadSound == true then
self.SoundTbl_Alert = {"npc/fear_soldier/vo/fear_commandwegothostiles.wav"}
self.SoundTbl_CombatIdle = {"npc/fear_soldier/vo/fear_commandwehavecontactatsectorthree.wav","npc/fear_soldier/vo/fear_negative.wav","npc/fear_soldier/vo/fear_negative2.wav","npc/fear_soldier/vo/fear_nosir.wav","npc/fear_soldier/vo/fear_rogerthat.wav","npc/fear_soldier/vo/fear_spreadout.wav","npc/fear_soldier/vo/fear_spreadout3.wav","npc/fear_soldier/vo/fear_squadmoveup.wav","npc/fear_soldier/vo/fear_wegotenemymovementinthissector.wav"}
self.SoundTbl_OnGrenadeSight = {"npc/fear_soldier/vo/fear_squadgettocover.wav"} 
self.SoundTbl_Idle = {"npc/fear_soldier/vo/fear_commandwelostcontactwiththesearchteam.wav","npc/fear_soldier/vo/fear_commandwhatsthesiprep.wav","npc/fear_soldier/vo/fear_negative.wav","npc/fear_soldier/vo/fear_negative2.wav","npc/fear_soldier/vo/fear_negativeilldispatchasearchteam.wav","npc/fear_soldier/vo/fear_negativestayput2.wav","npc/fear_soldier/vo/fear_nosir.wav","npc/fear_soldier/vo/fear_rogerthat.wav","npc/fear_soldier/vo/fear_squadcheckin.wav","npc/fear_soldier/vo/fear_wait.wav","npc/fear_soldier/vo/fear_waithere2.wav","npc/fear_soldier/vo/fear_yessir3.wav","npc/fear_soldier/vo/fear_zuluandsevennothingtoreport.wav"}
self.SoundTbl_AllyDeath = {"npc/fear_soldier/vo/fear_commandwecouldusesomereinfocements.wav","npc/fear_soldier/vo/fear_whatisit.wav"}

end			
end
--------------------------------------------------------------------------------------------------------------------------------------------
 function ENT:CustomOnInitialize()
self.SquadSound = false	
if math.random(1,5) == 1 then self.IsMedicSNPC = true end
self:SetCollisionBounds(Vector(13, 13, 72), -Vector(13, 13, 2))
self:SetBodygroup(2,1)
self:SetBodygroup(11,1)
self:SetBodygroup(12,1)
self.tok = true
end
--------------------------------------------------------------------------------------
 function ENT:CustomOnTakeDamage_AfterDamage(dmginfo,hitgroup)
				local Rand = math.random(1,100)
				if Rand == 10 then 
					self:SetLocalVelocity(self:GetRight()*-500 + self:GetUp()*255)
					self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,1)
				elseif Rand == 20 then 
					self:SetLocalVelocity(self:GetRight()*500 + self:GetUp()*255)
					self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,1)
				elseif Rand == 30 then 	
					self:SetLocalVelocity(self:GetRight()*-500 + self:GetUp()*150)
					self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,0.5)
				elseif Rand == 40 then 
					self:SetLocalVelocity(self:GetRight()*500 + self:GetUp()*150)
					self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,0.5)					
				end
 end

function ENT:CustomRangeAttackCode()

end
function ENT:CustomOnLeapAttack_AfterStartTimer() 
		 		local dm = math.random(1,3)
				if ( dm == 1 ) then
	local ene = self:GetEnemy()
	if ene:GetPos():Distance(self:GetPos()) <= 750 then
	self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,0.2)
	self:VJ_ACT_PLAYACTIVITY("range_knife_1",true,0.3,false,0.25,{SequenceDuration=self.DeathFlinchTime})
	self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,1.5,false,0.55,{SequenceDuration=self.DeathFlinchTime})
	self.LeapAttackVelocityForward = -620 
self.LeapAttackVelocityUp = 350
		timer.Create("attack",0.5,1,function()

			local Back = ents.Create("obj_vj_fear_grenade")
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
	self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,0.2)
	self:VJ_ACT_PLAYACTIVITY("range_knife_1",true,0.3,false,0.25,{SequenceDuration=self.DeathFlinchTime})
	self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,1.5,false,0.55,{SequenceDuration=self.DeathFlinchTime})
	self.LeapAttackVelocityForward = -620 
self.LeapAttackVelocityUp = 350
		timer.Create("attack",0.5,1,function()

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
	self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,0.2)
	self:VJ_ACT_PLAYACTIVITY("range_knife_1",true,0.3,false,0.25,{SequenceDuration=self.DeathFlinchTime})
	self:VJ_ACT_PLAYACTIVITY("jump_holding_jump",true,1.5,false,0.55,{SequenceDuration=self.DeathFlinchTime})
	self.LeapAttackVelocityForward = -620 
self.LeapAttackVelocityUp = 350
		timer.Create("attack",0.5,1,function()

			local Back = ents.Create("obj_vj_fear_grenade")
		Back:SetPos(self:WorldSpaceCenter()+(self:GetUp()*60)+(self:GetForward()*55)+self:GetRight()*15)
		Back:Spawn()
		Back:SetOwner(self)
		self.m_hProjectile = Back
		Back:GetPhysicsObject():Wake()
		local vPos1 = self:WorldSpaceCenter()+Vector(160,80,60)+self:GetForward()*70
		local vPos2 = self:GetEnemy():WorldSpaceCenter()
		Back:SetAngles(Angle((vPos2-vPos1):Angle().p,(vPos2-vPos1):Angle().y,(vPos2-vPos1):Angle().r))
		Back:GetPhysicsObject():SetVelocity(Back:GetForward() * vPos1:Distance(vPos2) * 2.86)
	
			local Back2 = ents.Create("obj_vj_fear_grenade")
		Back2:SetPos(self:WorldSpaceCenter()+(self:GetUp()*60)+(self:GetForward()*55)+self:GetRight()*0)
		Back2:Spawn()
		Back2:SetOwner(self)
		self.m_hProjectile = Back2
		Back2:GetPhysicsObject():Wake()
		local vPos1 = self:WorldSpaceCenter()+Vector(0,0,60)+self:GetForward()*70
		local vPos2 = self:GetEnemy():WorldSpaceCenter()
		Back2:SetAngles(Angle((vPos2-vPos1):Angle().p,(vPos2-vPos1):Angle().y,(vPos2-vPos1):Angle().r))
		Back2:GetPhysicsObject():SetVelocity(Back2:GetForward() * vPos1:Distance(vPos2) * 2.86)
		
			local Back3 = ents.Create("obj_vj_fear_grenade")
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
	


	end
	local ene = self:GetEnemy()
	if ene:GetPos():Distance(self:GetPos()) > 751 then
	self.LeapAttackVelocityForward = 300 
self.LeapAttackVelocityUp = 350
	end

end

function ENT:CustomOnRemove()
timer.Remove( "timer_leap_start" )
timer.Remove( "attack" )
end

function ENT:CustomOnThink_AIEnabled()
if self.NEXT2 == false then
		 		local dm2 = math.random(1,30)
				if ( dm2 == 15 ) then
	if self:GetEnemy() != nil && self.NEXT == false then
   if ((self:GetPos( ):Distance( self:GetEnemy():GetPos( ) ) <= 1850 ) and (self:GetPos( ):Distance( self:GetEnemy():GetPos( ) ) >= 351 )) then
self:SetMaterial("models/shadertest/predator")
self:DrawShadow(false)
self.tok = false

	if self.ATTACK == false then
	if CurTime() > self.ATTACKT then
	local Poser = self:GetEnemy()
	self.ATTACK = true
	self:EmitSound("fear/assassin/leap_"..math.random(1,2)..".wav",100,100)	
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 1)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 2)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 3)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 4)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 5)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 6)
ParticleEffectAttach("electrical_arc_01_parent", PATTACH_POINT_FOLLOW, self, 7)
timer.Simple(0.2,function() if IsValid(self) then 
self:SetPos(self:GetPos() + self:GetForward()*9999) 
end 
end)
	timer.Simple(1,function() if IsValid(self) && IsValid(Poser) then
	self:SetPos(Poser:GetPos() + Poser:GetForward()*math.random(500,555) + Poser:GetRight()*math.random(-500,500))
self:EmitSound("fear/assassin/lunge_1"..math.random(1,4)..".wav",100,100)	
	timer.Simple(8.2,function()
	self.ATTACK = false
	end)
	self.ATTACKT = CurTime() + math.random(7.1,12.2)
	end end)
	
end
end
else

end

end	
end
end
end
