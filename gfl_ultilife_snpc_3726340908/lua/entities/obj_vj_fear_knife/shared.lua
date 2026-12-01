ENT.Type 			= "anim"
ENT.Base 			= "obj_vj_projectile_base"
ENT.PrintName		= "Knife"
ENT.Author 			= "Comrade Communist"
ENT.Contact 		= ""
ENT.Information		= "To make projectiles."
ENT.Category	= "VJ Bases"

if (CLIENT) then
	local Name = "Knife"
	local LangName = "obj_vj_fear_knife"
	language.Add(LangName, Name)
	killicon.Add(LangName,"HUD/killicons/default",Color(255,80,0,255))
	language.Add("#"..LangName, Name)
	killicon.Add("#"..LangName,"HUD/killicons/default",Color(255,80,0,255))
end
