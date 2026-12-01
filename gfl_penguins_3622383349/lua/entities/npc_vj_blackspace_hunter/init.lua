AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.Model = {"models/hunter/gunner.mdl"}
ENT.SightAngle = 100
ENT.VJ_NPC_Class = {"CLASS_RUSSIAN_ULTRANATIONALIST","CLASS_CIS","CLASS_GIRLS_FRONTLINE_Paradeus"}
ENT.StartHealth = 500
ENT.MovementType = VJ_MOVETYPE_AERIAL

ENT.CallForHelp = false
ENT.FollowMinDistance = 300
ENT.CanInvestigate = false
ENT.Bleeds = false
ENT.Immune_AcidPoisonRadiation = true
ENT.CallForBackUpOnDamage = false
ENT.HasDamageByPlayer = false
ENT.BringFriendsOnDeath = false
ENT.HasMeleeAttack = false
ENT.ConstantlyFaceEnemy = true
ENT.DisableChasingEnemy = true

ENT.AA_GroundLimit = 100
ENT.Aerial_FlyingSpeed_Calm = 200
ENT.Aerial_FlyingSpeed_Alerted = 400
ENT.RotorSound = "npc/manhack/mh_engine_loop1.wav"

ENT.propeller1 = nil
ENT.propeller2 = nil
ENT.gun = nil
ENT.gun2 = nil

----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnInitialize()
    self.propeller1 = ents.Create("base_anim")
	self.propeller1:SetModel("models/hunter/propellers/propeller2_3.mdl")
	self.propeller1:SetPos(self:LocalToWorld(Vector(1, 28, 1)))
	self.propeller1:SetAngles(self:GetAngles())
	self.propeller1:Spawn()
	self.propeller1:Activate()
	self.propeller1:SetParent(self)
	self.propeller1:SetNotSolid(true)
	self.propeller1:PhysicsDestroy()

    self.propeller2 = ents.Create("base_anim")
	self.propeller2:SetModel("models/hunter/propellers/propeller2_3.mdl")
	self.propeller2:SetPos(self:LocalToWorld(Vector(1, -28, 1)))
	self.propeller2:SetAngles(self:GetAngles())
	self.propeller2:Spawn()
	self.propeller2:Activate()
	self.propeller2:SetParent(self)
	self.propeller2:SetNotSolid(true)
	self.propeller2:PhysicsDestroy()

    self.gun = ents.Create("base_anim")
    self.gun:SetModel("models/hunter/gun/gun.mdl")
    self.gun:SetPos(self:LocalToWorld(Vector(0, 12, 0)))
    self.gun:SetAngles(self:GetAngles())
    self.gun:Spawn()
    self.gun:Activate()
    self.gun:SetParent(self)
    self.gun:SetNotSolid(true)
    self.gun:PhysicsDestroy()

    self.gun2 = ents.Create("base_anim")
    self.gun2:SetModel("models/hunter/gun/gun.mdl")
    self.gun2:SetPos(self:LocalToWorld(Vector(0, -12, 0)))
    self.gun2:SetAngles(self:GetAngles())
    self.gun2:Spawn()
    self.gun2:Activate()
    self.gun2:SetParent(self)
    self.gun2:SetNotSolid(true)
    self.gun2:PhysicsDestroy()

    self.RotorSoundLoop = CreateSound(self, self.RotorSound)
    self.RotorSoundLoop:SetSoundLevel(60)
    self.RotorSoundLoop:Play()

    timer.Simple(0.01,function() if IsValid(self) then self:SetPos(self:GetPos() + self:GetUp() * 100) end end)
end

function ENT:CustomOnThink()
    local ang = self:GetAngles()
    if not self.NewAngle then self.NewAngle = 0 end
	self.NewAngle = self.NewAngle + 100 * FrameTime() * 70
    ang:RotateAroundAxis(ang:Up(), self.NewAngle)
	self.propeller1:SetAngles(ang)
    self.propeller2:SetAngles(ang)
end

function ENT:FireGun(enemy)
    local bullet_source = self:GetPos()
    local Direction = (enemy:GetPos() - bullet_source):GetNormalized()

    local expLight1 = ents.Create("light_dynamic")
    expLight1:SetKeyValue("brightness", "5")
    expLight1:SetKeyValue("distance", "250")
    expLight1:Fire("Color", "255 255 175")
    expLight1:SetPos(self.gun:GetPos())
    expLight1:Spawn()
    expLight1:SetParent(self)
    expLight1:Fire("TurnOn", "", 0)
    timer.Simple(0.1,function() if IsValid(expLight1) then expLight1:Remove() end end)
    self:DeleteOnRemove(expLight1)
    ParticleEffect("vj_rifle_top_glow", self.gun:GetPos(), self.gun:GetAngles(), self.gun)

    local expLight2 = ents.Create("light_dynamic")
    expLight2:SetKeyValue("brightness", "5")
    expLight2:SetKeyValue("distance", "250")
    expLight2:Fire("Color", "255 255 175")
    expLight2:SetPos(self.gun2:GetPos())
    expLight2:Spawn()
    expLight2:SetParent(self)
    expLight2:Fire("TurnOn", "", 0)
    timer.Simple(0.1,function() if IsValid(expLight2) then expLight2:Remove() end end)
    self:DeleteOnRemove(expLight2)
    ParticleEffect("vj_rifle_top_glow", self.gun2:GetPos(), self.gun2:GetAngles(), self.gun2)

    self:FireBullets({
        Src = bullet_source,
        Dir = Direction,
		Damage = 20,
		Force = 10,
        TracerName = "Tracer",
        Spread = Vector(0.066, 0.066, 0.066),
        Num = 2,
		Callback = function(attacker, tracer)
			util.VJ_SphereDamage(self, self, tracer.HitPos, 20 ,2 , DMG_SONIC, true, false, false, false)
		end,
    })
end

function ENT:CustomOnThink_AIEnabled()
    local enemy = self:GetEnemy()
    local enemyexists = IsValid(enemy)

    if enemyexists then
        local enemydist = self:GetPos():Distance(enemy:GetPos())

        if !self.DisableChasingEnemy && enemydist <= 300 then
            self.DisableChasingEnemy = true
        elseif self.DisableChasingEnemy && enemydist > 300 then
            self.DisableChasingEnemy = false
        end

        --// Guns
        local ang = (enemy:GetPos()+Vector(0,0,40) - self:GetPos()):Angle()
		self.gun:SetAngles(ang)
        self.gun2:SetAngles(ang) 
        self:FireGun(enemy)
    else
        self.gun:SetAngles(self:GetAngles())
        self.gun2:SetAngles(self:GetAngles())
    end
end

function ENT:CustomOnRemove()
    self.RotorSoundLoop:Stop()
end

function ENT:CustomOnDeath_AfterCorpseSpawned()
    self:EmitSound("NPC_CombineGunship.Explode", 100, 60)
    self:EmitSound( "Explo.ww2bomb", 100, 60)
    local effectdata = EffectData()
    effectdata:SetOrigin(self:GetPos())
    effectdata:SetScale(300)
    util.Effect("Explosion", effectdata)

    ParticleEffect("vj_explosion1", self:GetPos(), Angle(0,0,0), nil)
    ParticleEffect("striderbuster_explode_dummy_core", self:GetPos(), self:GetAngles())
end