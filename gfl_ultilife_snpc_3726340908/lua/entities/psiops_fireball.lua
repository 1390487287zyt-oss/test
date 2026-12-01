AddCSLuaFile()

ENT.Type        = "anim"
ENT.Base        = "base_gmodentity"
ENT.PrintName   = "Psi-Ops Fireball"
ENT.Author      = "lil_gomer"
ENT.Purpose     = "A flaming projectile that ignites targets on impact"
ENT.Spawnable   = false
ENT.AdminOnly   = false

-- Precache fire effects
game.AddParticles("particles/fire/fire_fx.pcf")
PrecacheParticleSystem("fire_medium_03")
PrecacheParticleSystem("fire_jet_01")

if SERVER then
    function ENT:Initialize()
        -- Model setup (you can swap this for any sphere or grenade you like)
        self:SetModel("models/Combine_Helicopter/helicopter_bomb01.mdl")
        self:SetMaterial("invisible")
        self:SetModelScale(0.5, 0)
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)

        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
            phys:EnableDrag(false)
            phys:EnableGravity(false)
            phys:SetBuoyancyRatio(0)
        end

        -- Attach a continuous flame trail
        ParticleEffectAttach("fire_jet_01", PATTACH_ABSORIGIN_FOLLOW, self, 0)
        --util.SpriteTrail(
        --    self, 
        --    0, 
        --    Color(255,150,0),  -- bright orange
        --    false, 
        --    15, 0, 1, 
        --    1/(15+0)*0.5, 
        --    "trails/flame.vmt"
        --)

        -- customization knobs
        self.IgniteRadius   = 150    -- how far the fire spreads
        self.IgniteDuration = 5      -- seconds each target burns
        self.Damage         = 20     -- blast damage
    end

    function ENT:PhysicsCollide(data, phys)
        if self.Exploded then return end
        self.Exploded = true

        local pos = self:GetPos()
        -- big fire explosion effect
        --ParticleEffect("fire_medium_03", pos, Angle(0,0,0), nil)
        self:EmitSound("ambient/fire/ignite.wav", 100, 100)
        
        local firepool = ents.Create("psiops_ground_firepool")
        firepool:SetPos(self:GetPos() + self:GetForward() * -10 + self:GetUp() * 56)
        firepool:SetAngles(self:GetAngles() + Angle(0, 90, 0))
        firepool:Spawn()

        -- blast damage
        local attacker = self
        if IsValid(self:GetOwner()) then attacker = self:GetOwner() end
        util.BlastDamage(self, attacker, pos, self.IgniteRadius, self.Damage)

        -- ignite every NPC/player in range
        for _, ent in ipairs(ents.FindInSphere(pos, self.IgniteRadius)) do
            if (ent:IsPlayer() or ent:IsNPC()) and not ent:IsOnFire() then
                ent:Ignite(self.IgniteDuration, 0)
            end
        end

        -- remove the fireball
        self:Remove()
    end
end

-- While flying, ignite anything that gets too close
function ENT:Think()
    if SERVER and not self.Exploded then
        local pos = self:GetPos()
        local radius = self.IgniteRadius * 0.5
        for _, ent in ipairs(ents.FindInSphere(pos, radius)) do
            if (ent:IsPlayer() or ent:IsNPC()) and ent:GetClass() != "npc_vj_psiops_mp2pyro" and not ent:IsOnFire() then
                ent:Ignite(1, 0)
            end
        end
        self:NextThink(CurTime())
        return true
    end
end
