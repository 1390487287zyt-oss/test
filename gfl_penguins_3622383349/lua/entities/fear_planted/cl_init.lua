AddCSLuaFile () 
include( "shared.lua" )
killicon.Add( "fear_planted", "hud/fear_bomb", Color( 255, 255, 255, 255 ) )
--Not much to see here

function ENT:Initialize()	
end

function ENT:Draw()
	self:DrawModel()
end

function ENT:Think()
	    local selfillum = DynamicLight( self:EntIndex() )
	if ( selfillum1 ) then
		local r, g, b, a = self:GetColor()
		selfillum1.Pos = self:GetPos()
		selfillum1.r = 82
		selfillum1.g = 130
		selfillum1.b = 255
		selfillum1.Brightness = 0
		selfillum1.Size = 300
		selfillum1.Decay = 1
		selfillum1.DieTime = CurTime() + 1.05
	end 
	end