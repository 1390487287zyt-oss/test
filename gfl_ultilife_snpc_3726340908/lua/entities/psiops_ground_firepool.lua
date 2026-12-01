-- lua/entities/static_fireball.lua
AddCSLuaFile()

ENT.Type        = "anim"
ENT.Base        = "base_gmodentity"
ENT.PrintName   = "Psi-Ops Firepool"
ENT.Author      = "lil_gomer"
ENT.Purpose     = "A static fire effect on the ground"
ENT.Spawnable   = false
ENT.AdminOnly   = false

ENT.IgniteRadius   = 50    -- how far the fire spreads

-- Precache your particle systems
game.AddParticles("particles/fire/fire_fx.pcf")
PrecacheParticleSystem("fire_medium_03")

if SERVER then
    function ENT:Initialize()
        -- Model is invisible; we only care about the particle
        self:SetModel("models/Combine_Helicopter/helicopter_bomb01.mdl")
        self:SetMaterial("invisible")
        self:SetModelScale(0.5, 0)
        self:DrawShadow(false)

        -- Disable all movement & collision
        self:PhysicsInit(SOLID_NONE)
        self:SetMoveType(MOVETYPE_NONE)
        self:SetSolid(SOLID_NONE)
        self:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)

        -- Snap to the ground directly beneath spawn point
        local down = util.TraceLine({
            start  = self:GetPos(),
            endpos = self:GetPos() - Vector(0, 0, 500),
            mask   = MASK_SOLID_BRUSHONLY
        })
        if down.Hit then
            -- lift it up a hair so it isn’t clipping into the floor
            self:SetPos(down.HitPos + Vector(0, 0, 1))
        end

        -- Attach a looping fire effect
        ParticleEffectAttach("fire_medium_03", PATTACH_ABSORIGIN_FOLLOW, self, 0)

        -- Remove after 5 seconds
        timer.Simple(5, function()
            if IsValid(self) then
                self:Remove()
            end
        end)
    end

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
end

-- No PhysicsCollide or Think needed; it simply sits and burns
