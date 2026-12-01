local Trace = Material("cable/physbeam")
function EFFECT:Init(data)
	self.Position = data:GetStart()
	self.EndPos = data:GetOrigin()
	self.WeaponEnt = data:GetEntity()
	self.Attachment = data:GetAttachment()
	self.StartPos = self:GetTracerShootPos(self.Position, self.WeaponEnt, self.Attachment)
	self:SetRenderBoundsWS(self.StartPos, self.EndPos)
	self.Dir = (self.EndPos - self.StartPos):GetNormalized()
	self.Dist = self.StartPos:Distance(self.EndPos)
	self.DieT = CurTime() + 0.01
end
function EFFECT:Think()
	if CurTime() + self.DieT > 0.02 then return false end
	return true
end
function EFFECT:Render()
	render.SetMaterial(Trace)
	render.DrawBeam(self.StartPos, self.EndPos, math.Rand(0.1, 5), 0, 20, Color(255, 255, 255, 255))
end
