AddCSLuaFile("shared.lua")
include('shared.lua')

ENT.Model = {"models/gflvj/sf/sf_deichgraf_tank_Chassis.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want
ENT.StartHealth = 2500

ENT.VJ_NPC_Class = {"CLASS_SF"}

ENT.Tank_GunnerENT = "npc_vj_sf_deichgraf_tankg"
ENT.Tank_CollisionBoundSize = 90
ENT.Tank_CollisionBoundUp = 100
ENT.Tank_AngleDiffuseNumber = 0
util.AddNetworkString("vj_sf_deichgraf_tank_spawneffects")
util.AddNetworkString("vj_sf_deichgraf_tank_moveeffects")

-- =========================
-- РЕАЛЬНАЯ СКОРОСТЬ ТАНКА
-- =========================
ENT.Tank_DrivingSpeed = 200   -- было 100 → теперь быстрее
ENT.Tank_TurningSpeed = 2.5   -- поворот быстрее

function ENT:StartSpawnEffects()
	net.Start("vj_sf_deichgraf_tank_spawneffects")
	net.WriteEntity(self)
	net.Broadcast()
end

function ENT:StartMoveEffects()
	net.Start("vj_sf_deichgraf_tank_moveeffects")
	net.WriteEntity(self)
	net.Broadcast()
end

function ENT:GetNearDeathSparkPositions()
	local randpos = math.random(1,7)
	if randpos == 1 then return self.Spark1:SetLocalPos(self:GetPos() +self:GetForward()*100 +self:GetUp()*60) else
	if randpos == 2 then return self.Spark1:SetLocalPos(self:GetPos() +self:GetForward()*30 +self:GetUp()*60) end
	--if randpos == 3 then return self.Spark1:SetLocalPos(self.WhiteLight1:GetPos()) end 
	--if randpos == 4 then return self.Spark1:SetLocalPos(self.WhiteLight2:GetPos()) end
	if randpos == 5 then return self.Spark1:SetLocalPos(self:GetPos() +self:GetForward()*10 +self:GetUp()*60 +self:GetRight()*50) end
	if randpos == 6 then return self.Spark1:SetLocalPos(self:GetPos() +self:GetForward()*80 +self:GetUp()*60 +self:GetRight()*-50) end
	if randpos == 7 then return self.Spark1:SetLocalPos(self:GetPos() +self:GetForward()*-20 +self:GetUp()*60 +self:GetRight()*-30) end
	end
end

-- All functions and variables are located inside the base files. It can be found in the GitHub Repository: https://github.com/DrVrej/VJ-Base