include("shared.lua")


function ENT:Initialize()
	self.PixVis1 = util.GetPixelVisibleHandle()
	self.PixVis2 = util.GetPixelVisibleHandle()
end

function ENT:GetSpritePos()
	local center = self:GetLightPos()+self:GetForward()
	local right = center - self:GetUp()*0 - self:GetForward()*1 - self:GetRight()*-5
	return right
end

local matGlow = Material("sprites/light_ignorez")
function ENT:Draw()
	self:DrawModel()


	self.Position = data:GetOrigin()
	
	local dlight = DynamicLight()
	dlight.Pos = self.Position + Vector(0,0,16)
	dlight.Size = math.Rand(500,525)
	dlight.DieTime = CurTime() + math.Rand(0.26,0.32)
	dlight.r = 199
	dlight.g =199
	dlight.b = math.Rand(199,255)
	dlight.Brightness = math.Rand(0.4,0.6)
	dlight.Decay = 1000
end