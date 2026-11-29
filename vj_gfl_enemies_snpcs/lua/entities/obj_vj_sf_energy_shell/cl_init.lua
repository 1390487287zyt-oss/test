include("shared.lua")

local matCore = Material("sprites/light_glow02_add")
local matGlow = Material("sprites/blueflare1")

function ENT:Draw()
	-- ничего не рисуем стандартного
end

function ENT:DrawTranslucent()
	local pos = self:GetPos()

	-- ЯДРО (яркое)
	render.SetMaterial(matCore)
	render.DrawSprite(pos, 24, 24, Color(80, 220, 255))

	-- СВЕЧЕНИЕ (мягкое)
	render.SetMaterial(matGlow)
	render.DrawSprite(pos, 60, 60, Color(80, 220, 255, 180))
end

function ENT:Think()
	local dlight = DynamicLight(self:EntIndex())
	if dlight then
		dlight.Pos = self:GetPos()
		dlight.r = 80
		dlight.g = 220
		dlight.b = 255
		dlight.Brightness = 3
		dlight.Decay = 400
		dlight.Size = 180
		dlight.DieTime = CurTime() + 0.1
	end
end
-- All functions and variables are located inside the base files. It can be found in the GitHub Repository: https://github.com/DrVrej/VJ-Base