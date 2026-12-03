player_manager.AddValidModel("Angie Yonaga (OLD)", "models/dro/player/characters3/char15/char15_old.mdl")
player_manager.AddValidHands("Angie Yonaga (OLD)", "models/dro/player/characters3/char15/c_arms/char15_old_arms.mdl", 0, "00000000")

if game.IsDedicated() then return end

--[[
-- akane_owari.lua
--]]

player_manager.AddValidModel("Akane Owari", "models/dro/player/characters2/char11/char11.mdl")
player_manager.AddValidHands("Akane Owari", "models/dro/player/characters2/char11/c_arms/char11_arms.mdl", 0, "00000000")

--[[
-- angie_yonaga_default.lua
--]]

player_manager.AddValidModel("Angie Yonaga", "models/dro/player/characters3/char15/char15.mdl")
player_manager.AddValidHands("Angie Yonaga", "models/dro/player/characters3/char15/c_arms/arms.mdl", 0, "00000000")

--[[
-- aoi.lua
--]]

player_manager.AddValidModel("Aoi Asahina (DR)", "models/dro/player/characters1/char11/char11.mdl")
player_manager.AddValidHands("Aoi Asahina (DR)", "models/dro/player/characters1/char11/c_arms/char11_arms.mdl", 0, "00000000")

--[[
-- byakuya_togami_dr2.lua
--]]

player_manager.AddValidModel("Byakuya Togami (DR2)", "models/dro/player/characters2/char13/char13.mdl")
player_manager.AddValidHands("Byakuya Togami (DR2)", "models/dro/player/characters2/char13/c_arms/char13_arms.mdl", 0, "00000000")

if CLIENT then
    hook.Add("PostDrawViewModel", "byakuya_togami2", function(vm, ply, weapon)
        if ply:GetModel() == "models/dro/player/characters2/char13/char13.mdl" then
            local skin = ply:GetSkin()
            local hands = ply:GetHands()

            if weapon.UseHands or not weapon:IsScripted() and IsValid(hands) then
                hands:DrawModel()
                hands:SetSkin(skin)
            end
        end
    end)
end

--[[
-- celestia_ludenberg_default.lua
--]]

player_manager.AddValidModel("Celestia Ludenberg", "models/dro/player/characters1/char8/char8.mdl")
player_manager.AddValidHands("Celestia Ludenberg", "models/dro/player/characters1/char8/c_arms/char8_arms.mdl", 0, "00000000")
--[[
-- chiaki_nanami_default.lua
--]]

player_manager.AddValidModel("Chiaki Nanami", "models/dro/player/characters2/char7/char7.mdl")
player_manager.AddValidHands("Chiaki Nanami", "models/dro/player/characters2/char7/c_arms/char7_arms.mdl", 0, "00000000")

--[[
-- chihiro_default.lua
--]]

player_manager.AddValidModel("Chihiro", "models/dro/player/characters1/char5/char5.mdl")
player_manager.AddValidHands("Chihiro", "models/dro/player/characters1/char5/c_arms/char5_arms.mdl", 0, "00000000")

--[[
-- chisa_dangaronpa.lua
--]]

player_manager.AddValidModel("Chisa Yukizome", "models/pacagma/dangaronpa/chisa/chisa_player.mdl")
player_manager.AddValidHands("Chisa Yukizome", "models/pacagma/dangaronpa/chisa/chisa_arms.mdl", 0, "00000000")

--[[
-- danganronpa_monokuma.lua
--]]

player_manager.AddValidModel("Danganronpa - Monokuma", "models/dro/player/characters10/char1/char1.mdl")
player_manager.AddValidHands("Danganronpa - Monokuma", "models/dro/player/characters10/char1/c_arms/char1_arms.mdl", 0, "00000000")

--[[
-- danganronpa_mukuro_ikusaba.lua
--]]

player_manager.AddValidModel("Mukuro Ikusaba", "models/dro/player/characters1/char16/char16.mdl")
player_manager.AddValidHands("Mukuro Ikusaba", "models/dro/player/characters1/char16/c_arms/char16_arms.mdl", 0, "00000000")

player_manager.AddValidModel("Mukuro Ikusaba 2", "models/dro/player/characters1/char16/char16_uniformhp.mdl")
player_manager.AddValidHands("Mukuro Ikusaba 2", "models/dro/player/characters1/char16/c_arms/char16_arms.mdl", 0, "00000000")

--[[
-- danganronpa_yasuhiro_hagakure.lua
--]]

player_manager.AddValidModel("Yasuhiro Hagakure (Danganronpa)", "models/dro/player/characters1/char15/char15.mdl")
player_manager.AddValidHands("Yasuhiro Hagakure (Danganronpa)", "models/dro/player/characters1/char15/c_arms/char15_arms.mdl", 0, "00000000")

if CLIENT then
    hook.Add("PostDrawViewModel", "danganronpa_yasuhiro_hagakure", function(vm, ply, weapon)
        if ply:GetModel() == "models/dro/player/characters1/char15/char15.mdl" then
            local skin = ply:GetSkin()
            local hands = ply:GetHands()
            local hand_acc = ply:GetBodygroup(4)

            if weapon.UseHands or not weapon:IsScripted() and IsValid(hands) then
                hands:DrawModel()
                hands:SetSkin(skin)
                hands:SetBodygroup(1, hand_acc)
            end
        end
    end)
end

--[[
-- dro_heishi.lua
--]]

player_manager.AddValidModel("Danganronpa Heishi", "models/heishi/danganronpa_online/rstar/heishi/heishi.mdl")
player_manager.AddValidHands("Danganronpa Heishi", "models/heishi/danganronpa_online/rstar/heishi/arms/heishi_arms.mdl", 0, "00000000")

--[[
-- dro_reiko.lua
--]]

player_manager.AddValidModel("Reiko", "models/Reiko/Danganronpa_Online_OC/rstar/Reiko/Reiko.mdl")
player_manager.AddValidHands("Reiko", "models/Reiko/Danganronpa_Online_OC/rstar/Reiko/arms/Reiko_arms.mdl", 0, "00000000")


--[[
-- fuyuhiko_default.lua
--]]

player_manager.AddValidModel("Fuyuhiko Kuzuryu", "models/dro/player/characters2/char4/char4.mdl")
player_manager.AddValidHands("Fuyuhiko Kuzuryu", "models/dro/player/characters2/char4/c_arms/char4_arms.mdl", 0, "00000000")

--[[
-- gonta_gokuhara_default.lua
--]]

player_manager.AddValidModel("Gonta Gokuhara", "models/dro/player/characters3/char7/char7.mdl")
player_manager.AddValidHands("Gonta Gokuhara", "models/dro/player/characters3/char7/c_arms/char7_arms.mdl", 0, "00000000")
--[[
-- gundam_tanaka_default.lua
--]]

player_manager.AddValidModel("Gundam Tanaka", "models/dro/player/characters2/char3/char3.mdl")
player_manager.AddValidHands("Gundam Tanaka", "models/dro/player/characters2/char3/c_arms/char3_arms.mdl", 0, "00000000")

--[[
-- hajime_hinata_danganronpa.lua
--]]

player_manager.AddValidModel("Hajime Hinata", "models/dro/player/characters2/char1/char1.mdl")
player_manager.AddValidHands("Hajime Hinata", "models/dro/player/characters2/char1/c_arms/char1_arms.mdl", 0, "00000000")

--[[
-- hifumi_yamada.lua
--]]

player_manager.AddValidModel("Hifumi Yamada", "models/dro/player/characters1/char13/char13.mdl")
player_manager.AddValidHands("Hifumi Yamada", "models/dro/player/characters1/char13/c_arms/char13_arms.mdl", 0, "00000000")

--[[
-- himiko_yumeno_default.lua
--]]

player_manager.AddValidModel("Himiko Yumeno", "models/dro/player/characters3/char12/char12.mdl")
player_manager.AddValidHands("Himiko Yumeno", "models/dro/player/characters3/char12/c_arms/char12_arms.mdl", 0, "00000000")

--[[
-- ibuki_mioda_default.lua
--]]

player_manager.AddValidModel("Ibuki Mioda", "models/dro/player/characters2/char5/char5.mdl")
player_manager.AddValidHands("Ibuki Mioda", "models/dro/player/characters2/char5/c_arms/char5_arms.mdl", 0, "00000000")


--[[
-- junko_enoshima_default.lua
--]]

player_manager.AddValidModel("Junko Enoshima (Default)", "models/dro/player/characters1/char9/char9.mdl")
player_manager.AddValidHands("Junko Enoshima (Default)", "models/dro/player/characters1/char9/c_arms/char9_arms.mdl", 0, "00000000")

if CLIENT then
    hook.Add("PostDrawViewModel", "danganronpa_junko_enoshima", function(vm, ply, weapon)
        if ply:GetModel() == "models/dro/player/characters1/char9/char9.mdl" then
            local skin = ply:GetSkin()
            local hands = ply:GetHands()

            if (weapon.UseHands or not weapon:IsScripted()) and IsValid(hands) then
                hands:SetSkin(skin)
            end
        end
    end)
end

--[[
-- kaede_akamatsu_danganronpa.lua
--]]

player_manager.AddValidModel("Kaede Akamatsu", "models/dro/player/characters3/char8/char8.mdl")
player_manager.AddValidHands("Kaede Akamatsu", "models/dro/player/characters3/char8/c_arms/char8_arms.mdl", 0, "00000000")

--[[
-- kaesar_theservant.lua
--]]

player_manager.AddValidModel("The Servant", "models/kaesar/danganronpa/theservant/theservant.mdl")
list.Set("PlayerOptionsModel",  "The Servant", "models/kaesar/danganronpa/theservant/theservant.mdl")
player_manager.AddValidHands("The Servant", "models/kaesar/danganronpa/theservant/c_arms_theservant.mdl", 0, "00000000")


--[[
-- kaito_momota_danganronpa.lua
--]]

player_manager.AddValidModel("Kaito Momota", "models/dro/player/characters3/char4/char4.mdl")
player_manager.AddValidHands("Kaito Momota", "models/dro/player/characters3/char4/c_arms/char4_arms.mdl", 0, "00000000")

--[[
-- kazuichi_soda.lua
--]]

player_manager.AddValidModel("Kazuichi Soda 2", "models/dro/player/characters2/char16/char16.mdl")
player_manager.AddValidHands("Kazuichi Soda 2", "models/dro/player/characters2/char16/c_arms/char16_arms.mdl", 0, "00000000")

--[[
-- keebo_danganronpa.lua
--]]

player_manager.AddValidModel("Keebo", "models/dro/player/characters3/char3/char3.mdl")
player_manager.AddValidHands("Keebo", "models/dro/player/characters3/char3/c_arms/char3_arms.mdl", 0, "00000000")

--[[
-- kirumi_danganronpa.lua
--]]

player_manager.AddValidModel("Kirumi Tojo", "models/dro/player/characters3/char13/char13.mdl")
player_manager.AddValidHands("Kirumi Tojo", "models/dro/player/characters3/char13/c_arms/char13_arms.mdl", 0, "00000000")

--[[
-- kiyotaka_ishimaru_default.lua
--]]

player_manager.AddValidModel("Kiyotaka Ishimaru", "models/dro/player/characters1/char3/char3.mdl")
player_manager.AddValidHands("Kiyotaka Ishimaru", "models/dro/player/characters1/char3/c_arms/char3_arms.mdl", 0, "00000000")

if CLIENT then
    hook.Add("PostDrawViewModel", "kiyotaka_ishimaru", function(vm, ply, weapon)
        if ply:GetModel() == "models/dro/player/characters1/char3/char3.mdl" then
            local skin = ply:GetSkin()
            local body = ply:GetBodygroup(3)
            local hands = ply:GetHands()

            if weapon.UseHands or not weapon:IsScripted() and IsValid(hands) then
                hands:DrawModel()
                hands:SetSkin(skin)
                hands:SetBodygroup(0, body)
            end
        end
    end)
end

--[[
-- koichi_kizakura_default.lua
--]]

player_manager.AddValidModel("Koichi Kizakura", "models/player/dewobedil/danganronpa/koichi_kizakura/default_p.mdl")
player_manager.AddValidHands("Koichi Kizakura", "models/player/dewobedil/danganronpa/koichi_kizakura/c_arms/default_p.mdl", 0, "00000000")

if CLIENT then
    hook.Add("PostDrawViewModel", "koichi_kizakura", function(vm, ply, weapon)
        if ply:GetModel() == "models/player/dewobedil/danganronpa/koichi_kizakura/default_p.mdl" then
            local skin = ply:GetSkin()
            local clothes = ply:GetBodygroup(6)
            local hands = ply:GetHands()

            if weapon.UseHands or not weapon:IsScripted() and IsValid(hands) then
                hands:DrawModel()
                hands:SetSkin(skin)
                hands:SetBodygroup(1 , clothes)
            end
        end
    end)
end

--[[
-- korekiyo_shinguji_default.lua
--]]

player_manager.AddValidModel("Korekiyo Shinguji", "models/dro/player/characters3/char6/char6.mdl")
player_manager.AddValidHands("Korekiyo Shinguji", "models/dro/player/characters3/char6/c_arms/char6_arms.mdl", 0, "00000000")

--[[
-- kyouko_kirigiri_default.lua
--]]

player_manager.AddValidModel("Kyoko Kirigiri", "models/dro/player/characters1/char6/char6.mdl")
player_manager.AddValidHands("Kyoko Kirigiri", "models/dro/player/characters1/char6/c_arms/char6_arms.mdl", 0, "00000000")

--[[
-- leon_kuwata.lua
--]]

player_manager.AddValidModel("Leon Kuwata", "models/dro/player/characters1/char14/char14.mdl")
player_manager.AddValidHands("Leon Kuwata", "models/dro/player/characters1/char14/c_arms/char14_arms.mdl", 0, "00000000")

--[[
-- mahiru_koizumi_default.lua
--]]

player_manager.AddValidModel("Mahiru Koizumi", "models/dro/player/characters2/char10/char10.mdl")
player_manager.AddValidHands("Mahiru Koizumi", "models/dro/player/characters2/char10/c_arms/char10_arms.mdl", 0, "00000000")

--[[
-- maki_harukawa_danganronpa.lua
--]]

player_manager.AddValidModel("Maki Harukawa", "models/dro/player/characters3/char9/char9.mdl")
player_manager.AddValidHands("Maki Harukawa", "models/dro/player/characters3/char9/c_arms/char9_arms.mdl", 0, "00000000")
--[[
-- makoto_naegi_default.lua
--]]

player_manager.AddValidModel("Makoto Naegi", "models/dro/player/characters1/char1/char1.mdl")
player_manager.AddValidHands("Makoto Naegi", "models/dro/player/characters1/char1/c_arms/char1_arms.mdl", 0, "00000000")

--[[
-- mikan_tsumiki_default.lua
--]]

player_manager.AddValidModel("Mikan Tsumiki", "models/dro/player/characters2/char8/char8.mdl")
player_manager.AddValidHands("Mikan Tsumiki", "models/dro/player/characters2/char8/c_arms/char8_arms.mdl", 0, "00000000")

--[[
-- miu_iruma_default.lua
--]]

player_manager.AddValidModel("Miu Iruma", "models/dro/player/characters3/char11/char11.mdl")
player_manager.AddValidHands("Miu Iruma", "models/dro/player/characters3/char11/c_arms/char11_arms.mdl", 0, "00000000")

--[[
-- mondo_owada_default.lua
--]]

player_manager.AddValidModel("Mondo Owada", "models/dro/player/characters1/char4/char4.mdl")
player_manager.AddValidHands("Mondo Owada", "models/dro/player/characters1/char4/c_arms/char4_arms.mdl", 0, "00000000")

--[[
-- mondo_owada_white.lua
--]]

player_manager.AddValidModel("Mondo Owada (White)", "models/dro/player/characters1/char4/char4_white.mdl")
player_manager.AddValidHands("Mondo Owada (White)", "models/dro/player/characters1/char4/c_arms/char4_arms.mdl", 0, "00000000")

--[[
-- monokubs_monodam.lua
--]]

player_manager.AddValidModel("Monokubs (Monodam)", "models/dro/player/characters10/char5/char5.mdl")
player_manager.AddValidHands("Monokubs (Monodam)", "models/dro/player/characters10/char5/c_arms/char5_big_arms.mdl", 0, "00000000")

--[[
-- monokubs_monofunny.lua
--]]

player_manager.AddValidModel("Monokubs (Monofunny)", "models/dro/player/characters10/char4/char4.mdl")
player_manager.AddValidHands("Monokubs (Monofunny)", "models/dro/player/characters10/char4/c_arms/char4_big_arms.mdl", 0, "00000000")

--[[
-- monokubs_monokid.lua
--]]

player_manager.AddValidModel("Monokubs (Monokid)", "models/dro/player/characters10/char6/char6.mdl")
player_manager.AddValidHands("Monokubs (Monokid)", "models/dro/player/characters10/char6/c_arms/char6_big_arms.mdl", 0, "00000000")

--[[
-- monokubs_monosuke.lua
--]]

player_manager.AddValidModel("Monokubs (Monosuke)", "models/dro/player/characters10/char3/char3.mdl")
player_manager.AddValidHands("Monokubs (Monosuke)", "models/dro/player/characters10/char3/c_arms/char3_arms.mdl", 0, "00000000")

--[[
-- monokubs_monotaro.lua
--]]

player_manager.AddValidModel("Monokubs (Monotaro)", "models/dro/player/characters10/char7/char7.mdl")
player_manager.AddValidHands("Monokubs (Monotaro)", "models/dro/player/characters10/char7/c_arms/char7_big_arms.mdl", 0, "00000000")

--[[
-- monokuma.lua
--]]

player_manager.AddValidModel("Monokuma","models/dro/player/characters10/char1/char1.mdl")
player_manager.AddValidHands("Monokuma", "models/dro/player/characters10/char1/c_arms/char1_arms.mdl", 0, "00000000")

--[[
-- nagito_komaeda_default.lua
--]]

player_manager.AddValidModel("Nagito Komaeda", "models/dro/player/characters2/char2/char2.mdl")
player_manager.AddValidHands("Nagito Komaeda", "models/dro/player/characters2/char2/c_arms/char2_arms.mdl", 0, "00000000")

--[[
-- nekomaru.lua
--]]

player_manager.AddValidModel("Nekomaru", "models/dro/player/characters2/char14/char14.mdl")
player_manager.AddValidHands("Nekomaru", "models/dro/player/characters2/char14/c_arms/char14_arms.mdl", 0, "00000000")
list.Set("PlayerOptionsModel", "Nekomaru", "models/dro/player/characters2/char14/char14.mdl")

--[[
-- peko_pekoyama_default.lua
--]]

player_manager.AddValidModel("Peko Pekoyama", "models/dro/player/characters2/char9/char9.mdl")
player_manager.AddValidHands("Peko Pekoyama", "models/dro/player/characters2/char9/c_arms/char9_arms.mdl", 0, "00000000")

--[[
-- persona_hiyoko_saionji_default.lua
--]]

player_manager.AddValidModel("Hiyoko Saionji (Danganronpa)", "models/dro/player/characters2/char12/char12.mdl")
player_manager.AddValidHands("Hiyoko Saionji (Danganronpa)", "models/dro/player/characters2/char12/c_arms/char12_arms.mdl", 0, "00000000")

if CLIENT then
    hook.Add("PostDrawViewModel", "hiyoko_saionji_danganronpa", function(vm, ply, weapon)
        if ply:GetModel() == "models/dro/player/characters2/char12/char12.mdl" then
            local skin = ply:GetSkin()
            local hands = ply:GetHands()

            if weapon.UseHands or not weapon:IsScripted() and IsValid(hands) then
                hands:DrawModel()
                hands:SetSkin(skin)
            end
        end
    end)
end

--[[
-- persona_ryota_mitarai_default.lua
--]]

player_manager.AddValidModel("Ryota Mitarai (Danganronpa)", "models/player/dewobedil/danganronpa/ryota_mitarai/default_p.mdl")
player_manager.AddValidHands("Ryota Mitarai (Danganronpa)", "models/player/dewobedil/danganronpa/ryota_mitarai/c_arms/default_p.mdl", 0, "00000000")

if CLIENT then
    hook.Add("PostDrawViewModel", "ryota_mitarai_danganronpa", function(vm, ply, weapon)
        if ply:GetModel() == "models/player/dewobedil/danganronpa/ryota_mitarai/default_p.mdl" then
            local skin = ply:GetSkin()
            local hands = ply:GetHands()

            if weapon.UseHands or not weapon:IsScripted() and IsValid(hands) then
                hands:DrawModel()
                hands:SetSkin(skin)
            end
        end
    end)
end

--[[
-- playerbyakuya.lua
--]]

player_manager.AddValidModel("Byakuya Togami","models/dro/player/characters1/char2/char2.mdl")
player_manager.AddValidHands("Byakuya Togami", "models/dro/player/characters1/char2/c_arms/char2_arms.mdl", 0, "00000000")

--[[
-- playeryukikiibo.lua
--]]

player_manager.AddValidModel("K1-B0","models/dro/player/characters3/char3/char3.mdl")
player_manager.AddValidHands("K1-B0", "models/dro/player/characters3/char3/c_arms/char3_arms.mdl", 0, "00000000")

--[[
-- playeryukiouma.lua
--]]

player_manager.AddValidModel("Kokichi Oma School Uniform","models/dro/player/characters3/char2/char2_uniform.mdl")
player_manager.AddValidHands("Kokichi Oma School Uniform", "models/dro/player/characters3/char2/c_arms/char2_school_arms.mdl", 0, "00000000")

player_manager.AddValidModel("Kokichi Oma Ulimate Uniform","models/dro/player/characters3/char2/char2.mdl")
player_manager.AddValidHands("Kokichi Oma Ulimate Uniform", "models/dro/player/characters3/char2/c_arms/char2_arms.mdl", 0, "00000000")

player_manager.AddValidModel("Kokichi Oma Beta Uniform","models/dro/player/characters3/char2/char2_beta.mdl")
player_manager.AddValidHands("Kokichi Oma Beta Uniform", "models/dro/player/characters3/char2/c_arms/char2_beta_arms.mdl", 0, "00000000")

--[[
-- rantaro_amami_default.lua
--]]

player_manager.AddValidModel("Rantaro Amami", "models/dro/player/characters3/char5/char5.mdl")
player_manager.AddValidHands("Rantaro Amami", "models/dro/player/characters3/char5/c_arms/char5_arms.mdl", 0, "00000000")

--[[
-- ryoma_hoshi_default.lua
--]]

player_manager.AddValidModel("Ryoma Hoshi", "models/dro/player/characters3/char16/char16.mdl")
player_manager.AddValidHands("Ryoma Hoshi", "models/dro/player/characters3/char16/c_arms/char16_arms.mdl", 0, "00000000")

--[[
-- sakura_ogami.lua
--]]

player_manager.AddValidModel("Sakura Ogami", "models/dro/player/characters1/char12/char12.mdl")
player_manager.AddValidHands("Sakura Ogami", "models/dro/player/characters1/char12/c_arms/char12_arms.mdl", 0, "00000000")

--[[
-- sayaka_maizono_default.lua
--]]

player_manager.AddValidModel("Sayaka Maizono", "models/dro/player/characters1/char7/char7.mdl")
player_manager.AddValidHands("Sayaka Maizono", "models/dro/player/characters1/char7/c_arms/char7_arms.mdl", 0, "00000000")

--[[
-- shuichi_saihara_danganronpa.lua
--]]

player_manager.AddValidModel("Shuichi Saihara", "models/dro/player/characters3/char1/char1.mdl")
player_manager.AddValidHands("Shuichi Saihara", "models/dro/player/characters3/char1/c_arms/char1_arms.mdl", 0, "00000000")

--[[
-- sonia_nevermind_default.lua
--]]

player_manager.AddValidModel("Sonia Nevermind", "models/dro/player/characters2/char6/char6.mdl")
player_manager.AddValidHands("Sonia Nevermind", "models/dro/player/characters2/char6/c_arms/char6_arms.mdl", 0, "00000000")

--[[
-- tenko_chabashira_default.lua
--]]

player_manager.AddValidModel("Tenko Chabashira", "models/dro/player/characters3/char10/char10.mdl")
player_manager.AddValidHands("Tenko Chabashira", "models/dro/player/characters3/char10/c_arms/char10_arms.mdl", 0, "00000000")

--[[
-- teruteru_hanamura.lua
--]]

player_manager.AddValidModel("Teruteru Hanamura", "models/dro/player/characters2/char15/char15.mdl")
player_manager.AddValidHands("Teruteru Hanamura", "models/dro/player/characters2/char15/c_arms/char15_arms.mdl", 0, "00000000")

--[[
-- togami_danganronpa.lua
--]]

player_manager.AddValidModel("Byakuya Togami 2", "models/dro/player/characters1/char2/char2.mdl")
player_manager.AddValidHands("Byakuya Togami 2", "models/dro/player/characters1/char2/c_arms/char2_arms.mdl", 0, "00000000")

--[[
-- toko_fukawa_default.lua
--]]

player_manager.AddValidModel("Toko Fukawa", "models/dro/player/characters1/char10/char10.mdl")
player_manager.AddValidHands("Toko Fukawa", "models/dro/player/characters1/char10/c_arms/arms.mdl", 0, "00000000")

--[[
-- toko_fukawa_genocide.lua
--]]

player_manager.AddValidModel("Toko Fukawa (Genocide)", "models/dro/player/characters1/char10/char10_genocide.mdl")
player_manager.AddValidHands("Toko Fukawa (Genocide)", "models/dro/player/characters1/char10/c_arms/arms.mdl", 0, "00000000")

--[[
-- tsumugi_shirogane_default.lua
--]]

player_manager.AddValidModel("Tsumugi Shirogane", "models/dro/player/characters3/char14/char14.mdl")
player_manager.AddValidHands("Tsumugi Shirogane", "models/dro/player/characters3/char14/c_arms/char14_arms.mdl", 0, "00000000")

--[[
-- tsumugi_shirogane_default.lua
--]]

player_manager.AddValidModel("Disguise", "models/dro/player/disguise.mdl")
player_manager.AddValidHands("Disguise", "models/dro/player/disguise_arms.mdl", 0, "00000000")

player_manager.AddValidModel( "Korekiyo Shinguji New", "models/dro/player/characters3/korekiyo_shinguji/korekiyo_shinguji.mdl" );
player_manager.AddValidHands( "Korekiyo Shinguji New", "models/dro/player/characters3/korekiyo_shinguji/c_arms/korekiyo_shinguji_arms.mdl", 0, "00000000")

player_manager.AddValidModel( "Korekiyo Shinguji Anniversary", "models/dro/player/characters3/korekiyo_shinguji_anniversary/korekiyo_shinguji_anniversary.mdl" );
player_manager.AddValidHands( "Korekiyo Shinguji Anniversary", "models/dro/player/characters3/korekiyo_shinguji_anniversary/c_arms/korekiyo_shinguji_anniversary_arms.mdl", 0, "00000000")

player_manager.AddValidModel( "Korekiyo Shinguji Pregame", "models/dro/player/characters3/korekiyo_shinguji_pregame/korekiyo_shinguji_pregame.mdl" );
player_manager.AddValidHands( "Korekiyo Shinguji Pregame", "models/dro/player/characters3/korekiyo_shinguji_pregame/c_arms/korekiyo_shinguji_pregame_arms.mdl", 0, "00000000")

player_manager.AddValidModel( "Toko Fukawa DRO", "models/dro/player/characters1/toko_fukawa/toko_fukawa.mdl" )
player_manager.AddValidHands( "Toko Fukawa DRO", "models/dro/player/characters1/toko_fukawa/c_arms/toko_fukawa_arms.mdl", 0, "00000000" )

player_manager.AddValidModel( "Toko Jack", "models/dro/player/characters1/toko_fukawa_jack/toko_fukawa_jack.mdl" )
player_manager.AddValidHands( "Toko Jack", "models/dro/player/characters1/toko_fukawa/c_arms/toko_fukawa_arms.mdl", 0, "00000000" )

player_manager.AddValidModel( "Toko Fukawa UDG", "models/dro/player/characters1/toko_fukawa_udg/toko_fukawa_udg.mdl" )
player_manager.AddValidHands( "Toko Fukawa UDG", "models/dro/player/characters1/toko_fukawa_udg/c_arms/toko_fukawa_udg_arms.mdl", 0, "00000000" )

player_manager.AddValidModel( "Toko Jack UDG", "models/dro/player/characters1/toko_fukawa_jack_udg/toko_fukawa_jack_udg.mdl" )
player_manager.AddValidHands( "Toko Jack UDG", "models/dro/player/characters1/toko_fukawa_udg/c_arms/toko_fukawa_udg_arms.mdl", 0, "00000000" )