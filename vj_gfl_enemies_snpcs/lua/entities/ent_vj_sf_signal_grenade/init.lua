AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "SF Signal Grenade"
ENT.Spawnable = false
ENT.AdminOnly = false

function ENT:Initialize()
    self:SetModel("models/Items/grenadeAmmo.mdl")

    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)

    self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)
    self:SetTrigger(false)

    self.SpawnChance = self.SpawnChance or 35
    self.DropShipClass = self.DropShipClass or "npc_vj_sf_infantry_drop"
    self.DropShipHeightOffset = self.DropShipHeightOffset or 0
    local owner = self:GetOwner()
    local callerClass = IsValid(owner) and owner:GetClass() or ""
    self.SinglePassDropship = self.SinglePassDropship == true
        or callerClass == "npc_vj_sf_jaeger" or callerClass == "npc_vj_sf_striker"
    self.SignalUsed = false
    self.DieTime = CurTime() + 10

    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
        phys:Wake()
        phys:SetMass(2)
    end
end

function ENT:Think()
    if self.SignalUsed then return end

    if CurTime() >= self.DieTime then
        self:TriggerSignal()
        return
    end

    self:NextThink(CurTime())
    return true
end

function ENT:PhysicsCollide(data, physobj)
    if self.SignalUsed then return end

    if data.Speed > 60 then
        self:EmitSound("WeaponFrag.Roll")
    end

    self:TriggerSignal()
end

function ENT:TriggerSignal()
    if self.SignalUsed then return end
    self.SignalUsed = true

    local pos = self:GetPos()

    local tr = util.TraceLine({
        start = pos + Vector(0, 0, 128),
        endpos = pos - Vector(0, 0, 5000),
        filter = self
    })

    local hitPos = tr.Hit and tr.HitPos or pos

    local fx = EffectData()
    fx:SetOrigin(hitPos + Vector(0, 0, 8))
    util.Effect("cball_explode", fx, true, true)

    self:EmitSound("items/suitchargeok1.wav", 80, 120)

    if math.random(1, 100) <= self.SpawnChance then
        local owner = self:GetOwner()
        local drop = ents.Create(self.DropShipClass)
        if IsValid(drop) then
            -- Set before Spawn(): the flight controller reads this during Init.
            drop.GFLDropSinglePass = self.SinglePassDropship == true
            drop:SetPos(hitPos + Vector(0, 0, self.DropShipHeightOffset))
            drop:SetAngles(Angle(0, self:GetAngles().y, 0))

            if IsValid(owner) and drop.SetOwner then
                drop:SetOwner(owner)
            end

            drop:Spawn()
            drop:Activate()

            if IsValid(owner) and owner.GetEnemy then
                local enemy = owner:GetEnemy()
                if IsValid(enemy) and drop.SetEnemy then
                    drop:SetEnemy(enemy)
                end
            end
        end
    else
        self:EmitSound("buttons/button10.wav", 75, 95)
    end

    SafeRemoveEntityDelayed(self, 0)
end