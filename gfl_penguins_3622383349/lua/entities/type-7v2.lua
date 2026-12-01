

AddCSLuaFile()
ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.Spawnable = false

function ENT:Draw()
	self:DrawModel()
	
    local dlight = DynamicLight(self:EntIndex())	
	

end

if CLIENT then return end

function ENT:Initialize()
	self:SetMoveType(MOVETYPE_VPHYSICS)
	self:SetSolid(SOLID_CUSTOM)
	self:PhysicsInit(SOLID_CUSTOM)
	self:SetMaterial("models/effects/vol_light001")

	
	timer.Create("effe35dfs" .. self:EntIndex(), 0.01, 0, function()
		if not IsValid(self) then timer.Stop("effedfs" .. self:EntIndex()) return end
		
		local ef = EffectData()
		ef:SetOrigin(self:GetPos())
		ef:SetAttachment(1)

	end)
end

function ENT:Think()
	if self:WaterLevel() == 3 then self:Remove() end
end

function ENT:Damage(data, physobj)
	local ind = math.random(1,100)
	local models = {
		"models/comrade/bones.mdl"
	}

	local dmg = DamageInfo()
	
	local owner = self:GetOwner()
	if not IsValid(owner) then owner = self end
	
	dmg:SetAttacker(owner)
	dmg:SetInflictor(self)
	
	if ind >= 50 and ind <= 100 then	
	
		if data.HitEntity:IsNPC() and data.HitEntity.SquadName == "vj_replica_hight" then

		elseif data.HitEntity:IsNPC() and (data.HitEntity.SquadName == "vj_replica_recon" or data.HitEntity.SquadName == "vj_replica_desert" or data.HitEntity.SquadName == "vj_replica_elite" or data.HitEntity.SquadName == "vj_replica_tactical" or data.HitEntity.SquadName == "vj_replica_urban") then


		elseif data.HitEntity:IsRagdoll() then
			data.HitEntity:Remove()

			local prop13 = ents.Create("prop_ragdoll")
			prop13:SetModel(models[math.random(1,#models)])
			prop13:SetPos(data.HitPos + Vector(0,0,-10))
			prop13:Spawn()
		
		end
		

	end
	

end

function ENT:PhysicsCollide(data, physobj)	
	local ef = EffectData()
	ef:SetOrigin(self:GetPos())
	ef:SetAttachment(1)

	
	self:Damage(data, physobj)
	
	
	self:Remove()
end