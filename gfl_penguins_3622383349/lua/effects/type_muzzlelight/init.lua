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
		dynlight.R = 100
		dynlight.G = 60
		dynlight.B = 255
		dynlight.Brightness = 5
		dynlight.DieTime = CurTime()+.05
end

function EFFECT:Think()
	return false
end

function EFFECT:Render()
end