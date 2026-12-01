function EFFECT:Init(data)
	self.Position = data:GetOrigin()
	self.WeaponEnt = data:GetEntity()
	self.Attachment = data:GetAttachment()	
	local pos = self:GetTracerShootPos(self.Position, self.WeaponEnt, self.Attachment)
	

	
	self:SetRenderBoundsWS(pos, self.Position)

	if !cvars.Bool("doom3_firelight") then return end
	local dynlight = DynamicLight(self:EntIndex())
		dynlight.Pos = pos
		dynlight.Size = 208
		dynlight.Decay = 2048
		dynlight.R = 255
		dynlight.G = 0
		dynlight.B = 0
		dynlight.Brightness = 2
		dynlight.DieTime = CurTime()+.05
end

function EFFECT:Think()
	return false
end

function EFFECT:Render()
end