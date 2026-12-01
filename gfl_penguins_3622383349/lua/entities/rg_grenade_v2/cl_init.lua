include("shared.lua")

killicon.Add( "rg_grenade", "hud/fear_rg", Color( 255, 255, 255, 255 ) )
function ENT:Draw()
	self.Entity:DrawModel()
end

function ENT:IsTranslucent()
	return true
end

function ENT:OnRemove()
	local effectdata = EffectData()
	effectdata:SetStart(self:GetPos())
	effectdata:SetOrigin(self:GetPos())
	util.Effect("gdcw_backblast", effectdata)
		util.Effect("fear_exp1", effectdata)
		util.Effect("fear_50mp_exp", effectdata)
		util.Effect("fear_50mp_exp1", effectdata)
end
