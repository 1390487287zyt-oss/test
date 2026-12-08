player_manager.AddValidModel( "IMRA Assault Force", "models/arty/codmw2r/sp/airbornetroops/assault/assault_a_pm.mdl" )
player_manager.AddValidModel( "IMRA Assault Force - ARC9", "models/arty/codmw2r/sp/airbornetroops/assault/assault_a - arc9_pm.mdl" )
player_manager.AddValidModel( "IMRA Assault Force B", "models/arty/codmw2r/sp/airbornetroops/assault/assault_b_pm.mdl" )
player_manager.AddValidModel( "IMRA Assault Force B - ARC9", "models/arty/codmw2r/sp/airbornetroops/assault/assault_b - arc9_pm.mdl" )

player_manager.AddValidHands( "IMRA Assault Force", "models/arty/codmw2r/sp/airbornetroops/assault - a_vm.mdl", 0, "00" )
player_manager.AddValidHands( "IMRA Assault Force - ARC9", "models/arty/codmw2r/sp/airbornetroops/assault - a_vm.mdl", 0, "00" )
player_manager.AddValidHands( "IMRA Assault Force B", "models/arty/codmw2r/sp/airbornetroops/assault - b_vm.mdl", 0, "00" )
player_manager.AddValidHands( "IMRA Assault Force B - ARC9", "models/arty/codmw2r/sp/airbornetroops/assault - b_vm.mdl", 0, "00" )

local Category = "IMRA" 

local NPC = {   Name = "Assault Force (Hostile)", 
                Class = "npc_combine_s",
                Model = "models/arty/codmw2r/sp/airbornetroops/assault/assault_a_hostile.mdl", 
                Health = "350", 
                Weapons = {"weapon_shotgun","weapon_smg1","weapon_ar2"}, 
                Category = Category }
                               
list.Set( "NPC", "airassault_hostile", NPC )

local NPC = {   Name = "Assault Force (Friendly)", 
                Class = "npc_citizen",
                Model = "models/arty/codmw2r/sp/airbornetroops/assault/assault_a_friendly.mdl", 
                Health = "350", 
                KeyValues = { citizentype = 4 }, 
                Weapons = {"weapon_shotgun","weapon_smg1","weapon_ar2"}, 
                Category = Category }
                               
list.Set( "NPC", "airassault_friendly", NPC )

local NPC = {   Name = "Assault Force B (Hostile)", 
                Class = "npc_combine_s",
                Model = "models/arty/codmw2r/sp/airbornetroops/assault/assault_b_hostile.mdl", 
                Health = "350", 
                Weapons = {"weapon_shotgun","weapon_smg1","weapon_ar2"}, 
                Category = Category }
                               
list.Set( "NPC", "airassaultb_hostile", NPC )

local NPC = {   Name = "Assault Force B (Friendly)", 
                Class = "npc_citizen",
                Model = "models/arty/codmw2r/sp/airbornetroops/assault/assault_b_friendly.mdl", 
                Health = "350", 
                KeyValues = { citizentype = 4 }, 
                Weapons = {"weapon_shotgun","weapon_smg1","weapon_ar2"}, 
                Category = Category }
                               
list.Set( "NPC", "airassaultb_friendly", NPC )

