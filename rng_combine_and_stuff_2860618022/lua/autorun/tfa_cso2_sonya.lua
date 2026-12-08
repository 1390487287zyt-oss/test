if SERVER then
	AddCSLuaFile()
end

player_manager.AddValidModel("TFA-CSO2-Sonya", "models/player/tfa_cso2/tr_sonya.mdl")
player_manager.AddValidHands("TFA-CSO2-Sonya", "models/weapons/tfa_cso2/arms/tr_sonya.mdl", 0, "0000")

local BGT = {
	["TFA-CSO2-Sonya"] = {
	[2] = {
		["key"] = 1,
		[0] = 0,
		[1] = 1,
		[2] = 1
	}
}
}

hook.Add("PlayerSpawn","Manage_Hands_BGT_CSO2_Sonya", function(ply)
	timer.Simple(0, function()
		if not IsValid(ply) then return end
		local hands = ply:GetHands()
		if not IsValid(hands) then return end
		local pm = player_manager.TranslateToPlayerModelName( ply:GetModel() )
		if BGT[pm] then
			local t = BGT[pm]
			for k,v in pairs(t) do
				local bg = ply:GetBodygroup( k )
				hands:SetBodygroup( v.key, v[bg or 0] or 0)
			end
		end
	end)
end)