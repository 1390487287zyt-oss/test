--Add Playermodel
player_manager.AddValidModel( "Mob-Chan - HD", "models/kyo/mob_chan_hd.mdl" )
player_manager.AddValidHands( "Mob-Chan - HD", "models/kyo/c_arms_mob_chan_hd.mdl", 0, "00000000" )

hook.Add("PreDrawPlayerHands", "MobChanHands", function(hands, vm, ply, wpn)
    if IsValid(hands) 
    and hands:GetModel() == "models/kyo/c_arms_mob_chan_hd.mdl" 
    then
        hands:SetSkin(ply:GetSkin())
        hands:SetBodygroup(2, (ply:GetBodygroup(2)) )
        hands:SetBodygroup(1, (ply:GetBodygroup(7))	)
    end
end)


local Category = "Blue Archive" 

local NPC = {   Name = "Mob Chan Friendly", --npc name make it as you like
                Class = "npc_citizen", --this one make it friendly or not if not change it to (npc_combine_s)
                Model = "models/kyo/mob_chan_hd_friendly.mdl", --models directory the mdl you compiled
                Health = "350", --set the health you like
                KeyValues = { citizentype = 1 }, --delete this for combine one  
                Weapons = {"weapon_shotgun","weapon_smg1","weapon_ar2"}, --let this one
                Category = Category } -- very top you can change it its set the folder you want it go in or its gonna make new one automatically
                               
list.Set( "NPC", "mob_chan_hd_friendly", NPC ) --change this as you like so it didnt replace each other

local NPC = {   Name = "Mob Chan Hostile", --npc name make it as you like
                Class = "npc_combine_s", --this one make it friendly or not if not change it to (npc_combine_s)
                Model = "models/kyo/mob_chan_hd_enemy.mdl", --models directory the mdl you compiled
                Health = "350", --set the health you like
                Weapons = {"weapon_shotgun","weapon_smg1","weapon_ar2"}, --let this one
                Category = Category } -- very top you can change it its set the folder you want it go in or its gonna make new one automatically
                               
list.Set( "NPC", "mob_chan_hd_hostile", NPC ) --change this as you like so it didnt replace each other