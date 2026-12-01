AddCSLuaFile("shared.lua")
include('shared.lua')

ENT.StartHealth = 100
ENT.VJ_IsHugeMonster = true
ENT.MovementType = VJ_MOVETYPE_STATIONARY
ENT.BodyBase = nil

ENT.Model = {"models/props_combine/combine_mortar01a.mdl"}
ENT.SightDistance = 13500
ENT.SightAngle = 180
ENT.CanTurnWhileStationary = false
ENT.Stationary_UseNoneMoveType = true
ENT.CanOpenDoors = false
ENT.VJ_NPC_Class = {"CLASS_RUSSIAN_ULTRANATIONALIST","CLASS_CIS","CLASS_GIRLS_FRONTLINE_Paradeus"}

ENT.Cooldown = false
ENT.Delay = 5

ENT.SoundTbl_Alert = {"npc/attack_helicopter/aheli_megabomb_siren1.wav"}
ENT.SoundTbl_Pain = {"npc/attack_helicopter/aheli_damaged_alarm1.wav"}
ENT.AlertSoundLevel = 95
ENT.PainSoundLevel = 95

ENT.CallForHelp = false
ENT.CombatFaceEnemy = false
ENT.CanInvestigate = false
ENT.AttackProps = false
ENT.PushProps = false

ENT.FindEnemy_UseSphere = true
ENT.FindEnemy_CanSeeThroughWalls = true
ENT.Bleeds = false

ENT.HasDeathRagdoll = false
ENT.DeathCorpseModel = {"models/props_combine/combine_mortar01b.mdl"}
--ENT.AllowedToGib = false
ENT.HasItemDropsOnDeath = false
ENT.Medic_CanBeHealed = true

ENT.HasMeleeAttack = false

function ENT:FireShell(target)
	if !IsValid(target) then return end
    local pos = target:GetPos()
    local tr = util.TraceLine( {
        start = pos,
        endpos = pos+Vector(0,0,99999),
        filter = function(target) return ( target:GetClass() == "prop_static" ) end,
    } )

    if not tr.HitSky then return end

    local height = math.Clamp(tr.HitPos:Distance(pos)-256, 512, 4096)

    local airm = ents.Create("prop_dynamic")
    airm:SetModel("models/props_borealis/bluebarrel001.mdl")
    airm:SetPos(pos+Vector(0,0,height))
    airm:SetAngles(Angle(0,math.random(0,360), 0))
    airm:SetNoDraw(true)
	airm:SetNotSolid(true)
    airm:Spawn()
	self:EmitSound("npc/env_headcrabcanister/launch.wav", 500, math.random(95,105), 1, CHAN_STATIC)
    
    ParticleEffect("vj_explosion1", self:GetPos()+Vector(0,0,150), Angle(0,0,0), self)
    ParticleEffect("smoke_exhaust_01a", self:GetPos()+Vector(0,0,150), Angle(0,0,0), self)
	ParticleEffect("smoke_exhaust_01a", self:GetPos()+Vector(0,0,150), Angle(0,0,0), self)
	ParticleEffect("smoke_exhaust_01a", self:GetPos()+Vector(0,0,150), Angle(0,0,0), self)
    timer.Simple(5, function() if IsValid(self) then self:StopParticles() end end)
	
	timer.Simple(3, function()
        if !IsValid(airm) then return end
        airm:EmitSound("npc/env_headcrabcanister/incoming.wav", 500, math.random(95,105), 1, CHAN_STATIC)
    end)

    timer.Simple(4, function()
		if !IsValid(airm) then return end
		if IsValid(ent) then
			local pos2 = ent:GetPos()

			local tr = util.TraceLine( {
				start = pos2,
				endpos = pos2+Vector(0,0,99999),
				filter = function( ent ) return ( ent:GetClass() == "prop_static" ) end,
			} )

			if tr.HitSky then
				pos = pos2
			end
		end
		local pos2 = pos + Vector(math.random(-300,300), math.random(-300,300),0)

		local entItem = ents.Create ("info_target")
		entItem:SetKeyValue("targetname", "entItemTar" .. self:EntIndex())
		entItem:Fire("kill", "", 0.25)
		entItem:SetPos(pos2)
		entItem:Spawn()
		airm:DeleteOnRemove(entItem)

		local beam = ents.Create("env_laser")
		beam:SetKeyValue("renderamt", "128")
		beam:SetKeyValue("rendercolor", "255 160 100")
		beam:SetKeyValue("texture", "sprites/lgtning.spr")
		beam:SetKeyValue("TextureScroll", "25")
		beam:SetKeyValue("damage", "200")
		beam:SetKeyValue("targetname", "beam" .. self:EntIndex())
		beam:SetKeyValue("renderfx", "2")
		beam:SetKeyValue("width", "6")
		beam:SetKeyValue("life", "1")
		beam:SetKeyValue("dissolvetype", "None")
		beam:SetKeyValue("EndSprite", "")
		beam:SetKeyValue("LaserTarget", "entItemTar" .. self:EntIndex())
		beam:SetKeyValue("TouchType", "-1")
		beam:SetKeyValue("NoiseAmplitude", "0")
		beam:Spawn()
		beam:Fire("TurnOn", "", 0.01)
		beam:Fire("kill", "", 0.5)
		beam:SetPos(airm:GetPos())
		airm:DeleteOnRemove(beam)

		airm:EmitSound("weapons/debris"..math.random(1,4)..".wav", 130)
        airm:EmitSound("weapons/explode"..math.random(3,5)..".wav", 130)
        airm:EmitSound("npc/env_headcrabcanister/explosion.wav", 130)
		local effectdata = EffectData()
		effectdata:SetOrigin(pos2)
        ParticleEffect("vj_explosion1", pos2, Angle(0,0,0), nil)
		util.Effect("helicoptermegabomb", effectdata, true, true)
		util.Effect("explosion", effectdata, true, true)
		util.ScreenShake(pos2, 10, 5, 5, 1500)
        util.VJ_SphereDamage(airm,airm,pos,550,550,DMG_BLAST,true,true,false,false)
	end)

    timer.Simple(10, function()
        if !IsValid(airm) then return end
        airm:Remove()
    end)
end

function ENT:CustomOnThink_AIEnabled()
    local enemy = self:GetEnemy()
    local enemyexists = IsValid(enemy)

    if enemyexists and !self.Cooldown then
        self.Cooldown = true
        self:FireShell(enemy)
        timer.Simple(self.Delay, function() self.Cooldown = false end)
    end
end

function ENT:CustomOnDeath_AfterCorpseSpawned()
    self:EmitSound("NPC_CombineGunship.Explode", 120, 100)
    self:EmitSound( "Explo.ww2bomb", 130, 100)
    local effectdata = EffectData()
    effectdata:SetOrigin(self:GetPos())
    effectdata:SetScale(500)
    util.Effect("Explosion", effectdata)

    ParticleEffect("vj_explosion1", self:GetPos(), Angle(0,0,0), nil)
    ParticleEffect("striderbuster_explode_dummy_core", self:GetPos(), self:GetAngles())
end