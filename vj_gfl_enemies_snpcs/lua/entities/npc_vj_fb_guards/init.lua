AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_Guard_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
ENT.StartHealth = 220
ENT.VJ_NPC_Class = {"CLASS_FB"} -- NPCs with the same class with be allied to each other


	-- ====== Sound File Paths ====== --
ENT.SoundTbl_Alert = {"npc/bandit2/enemy_1.ogg","npc/bandit2/enemy_2.ogg","npc/bandit2/enemy_3.ogg","npc/bandit2/enemy_4.ogg","npc/bandit2/enemy_5.ogg","npc/bandit2/enemy_6.ogg","npc/bandit2/enemy_7.ogg","npc/bandit2/enemy_8.ogg","npc/bandit2/enemy_9.ogg","npc/bandit2/enemy_10.ogg","npc/bandit2/enemy_11.ogg","npc/bandit2/enemy_12.ogg"}
ENT.SoundTbl_Death = {"npc/bandit2/death_1.ogg","npc/bandit2/death_2.ogg","npc/bandit2/death_3.ogg","npc/bandit2/death_4.ogg","npc/bandit2/death_5.ogg","npc/bandit2/death_6.ogg","npc/bandit2/death_7.ogg"}
ENT.SoundTbl_Pain = {"npc/bandit2/hit_1.ogg","npc/bandit2/hit_2.ogg","npc/bandit2/hit_3.ogg","npc/bandit2/hit_4.ogg","npc/bandit2/hit_5.ogg","npc/bandit2/hit_6.ogg","npc/bandit2/hit_7.ogg"}
ENT.SoundTbl_CombatIdle = {"npc/bandit2/attack_1.ogg","npc/bandit2/attack_2.ogg","npc/bandit2/attack_3.ogg","npc/bandit2/attack_4.ogg","npc/bandit2/attack_5.ogg","npc/bandit2/attack_6.ogg","npc/bandit2/attack_7.ogg","npc/bandit2/attack_8.ogg","npc/bandit2/attack_9.ogg","npc/bandit2/attack_10.ogg","npc/bandit2/attack_11.ogg","npc/bandit2/attack_12.ogg","npc/bandit2/attack_13.ogg","npc/bandit2/attack_14.ogg","npc/bandit2/attack_15.ogg","npc/bandit2/detour_1.ogg","npc/bandit2/detour_2.ogg","npc/bandit2/detour_3.ogg","npc/bandit2/detour_4.ogg","npc/bandit2/detour_5.ogg","npc/bandit2/detour_6.ogg","npc/bandit2/detour_7.ogg","npc/bandit2/detour_8.ogg","npc/bandit2/detour_9.ogg","npc/bandit2/detour_10.ogg"}
ENT.SoundTbl_OnGrenadeSight = {"npc/bandit2/grenade_1.ogg","npc/bandit2/grenade_2.ogg","npc/bandit2/grenade_3.ogg"} 
ENT.SoundTbl_OnKilledEnemy = {"npc/bandit2/backup_1.ogg","npc/bandit2/backup_2.ogg","npc/bandit2/backup_3.ogg","npc/bandit2/backup_4.ogg","npc/bandit2/backup_5.ogg","npc/bandit2/backup_6.ogg"}
ENT.SoundTbl_Idle = {"npc/bandit2/idle_1.ogg","npc/bandit2/idle_2.ogg","npc/bandit2/idle_3.ogg","npc/bandit2/idle_4.ogg","npc/bandit2/idle_5.ogg","npc/bandit2/idle_6.ogg","npc/bandit2/idle_7.ogg","npc/bandit2/idle_8.ogg","npc/bandit2/idle_9.ogg","npc/bandit2/idle_10.ogg","npc/bandit2/idle_11.ogg","npc/bandit2/idle_12.ogg","npc/bandit2/idle_13.ogg","npc/bandit2/idle_14.ogg","npc/bandit2/idle_15.ogg","npc/bandit2/idle_16.ogg","npc/bandit2/idle_17.ogg","npc/bandit2/idle_18.ogg","npc/bandit2/idle_19.ogg","npc/bandit2/idle_20.ogg","npc/bandit2/idle_21.ogg","npc/bandit2/idle_22.ogg","npc/bandit2/idle_23.ogg","npc/bandit2/idle_24.ogg","npc/bandit2/idle_25.ogg","npc/bandit2/idle_26.ogg","npc/bandit2/idle_27.ogg","npc/bandit2/idle_28.ogg","npc/bandit2/idle_29.ogg","npc/bandit2/idle_30.ogg","npc/bandit2/idle_31.ogg","npc/bandit2/idle_32.ogg"}
ENT.SoundTbl_OnPlayerSights = {"npc/bandit2/meet_general_start_1.ogg","npc/bandit2/meet_general_start_2.ogg","npc/bandit2/meet_general_start_3.ogg"}
ENT.SoundTbl_OnPlayerSight2 = {"npc/bandit2/meet_general_stop_1.ogg","npc/bandit2/meet_general_stop_2.ogg","npc/bandit2/meet_general_stop_3.ogg","npc/bandit2/meet_general_wait_1.ogg","npc/bandit2/meet_general_wait_2.ogg","npc/bandit2/meet_general_wait_3.ogg","npc/bandit2/meet_general_wait_4.ogg","npc/bandit2/meet_general_wait_5.ogg"}
ENT.SoundTbl_OnPlayerSight3 = {"npc/bandit2/meet_general_stop_1.ogg","npc/bandit2/meet_general_stop_2.ogg","npc/bandit2/meet_general_stop_3.ogg"}
ENT.SoundTbl_Help = {"npc/bandit2/help_1.ogg","npc/bandit2/help_2.ogg","npc/bandit2/help_3.ogg","npc/bandit2/help_4.ogg","npc/bandit2/help_5.ogg","npc/bandit2/help_6.ogg","npc/bandit2/help_7.ogg"}
ENT.SoundTbl_GrenadeAttack = {"npc/bandit2/grenade_ready_1.ogg","npc/bandit2/grenade_ready_2.ogg","npc/bandit2/grenade_ready_3.ogg","npc/bandit2/grenade_ready_4.ogg","stalkerv2/grenade_ready_5.ogg","npc/bandit2/grenade_ready_6.ogg","npc/bandit2/grenade_ready_7.ogg"}
ENT.SoundTbl_AllyDeath = {"npc/bandit2/tolls_1.ogg","npc/bandit2/tolls_2.ogg","npc/bandit2/tolls_3.ogg","npc/bandit2/tolls_4.ogg","npc/bandit2/tolls_5.ogg"}
ENT.SoundTbl_LostEnemy = {"npc/bandit2/search_1.ogg","npc/bandit2/search_2.ogg","npc/bandit2/search_3.ogg","npc/bandit2/search_4.ogg","npc/bandit2/search_5.ogg","npc/bandit2/search_6.ogg","npc/bandit2/search_7.ogg","npc/bandit2/search_8.ogg","npc/bandit2/search_9.ogg","npc/bandit2/search_10.ogg","npc/bandit2/search_11.ogg","npc/bandit2/search_12.ogg","npc/bandit2/search_13.ogg","npc/bandit2/search_14.ogg","npc/bandit2/search_15.ogg","npc/bandit2/search_16.ogg","npc/bandit2/search_17.ogg","npc/bandit2/search_18.ogg","npc/bandit2/wait_1.ogg","npc/bandit2/wait_2.ogg","npc/bandit2/wait_3.ogg","npc/bandit2/wait_4.ogg","npc/bandit2/wait_5.ogg"}
ENT.SoundTbl_Investigate = {"npc/bandit2/relax_1.ogg","npc/bandit2/relax_2.ogg","npc/bandit2/relax_3.ogg"}
ENT.SoundTbl_WeaponReload = {
"npc/bandit2/attack_7.ogg"}



ENT.MainSoundPitch = VJ.SET(100, 100) -- Can be a number or VJ.SET
ENT.MainSoundPitchStatic = true -- Should it decide a number on spawn and use it as the main pitch?

function ENT:Init()

    self:Give("weapon_vj_fb_gps")

    -- Felagi-Defensiv: separate pistol + left-hand shield.
    self.IsFelagiDefensiv = true
    self.DefensivStabilityMax = 250
    self.DefensivStability = 250
    self.DefensivStabilityBroken = false
    self.DefensivBreakUntil = 0
    self.DefensivShieldModel = "models/fbweaponsprops/cw_FB_Guard01_WL.mdl"
    self.DefensivShieldBone = "ValveBiped.Bip01_L_Hand"
    self.DefensivShieldDamageScale = 0.30
    self.DefensivFrontDot = 0.20
    self.DefensivOverloadRadius = 200
    self.DefensivOverloadDamage = 16
    self.DefensivShield = nil

    if GetConVar("vj_gfl_allyfb"):GetInt() > 0 then
        self.PlayerFriendly = true
        self.FollowPlayer = true
    else
        self.PlayerFriendly = false
        self.FollowPlayer = false
    end

    if GetConVar("vj_gfl_disabledeathainms"):GetInt() > 0 then
        self.HasDeathAnimation = false
    else
        self.HasDeathAnimation = true
    end
end

local function DefensivHasClass(ent, cls)
    if not IsValid(ent) then return false end
    return istable(ent.VJ_NPC_Class) and table.HasValue(ent.VJ_NPC_Class, cls)
end

local function DefensivEnemy(owner, ent)
    if not IsValid(ent) or ent == owner then return false end
    if ent:IsPlayer() then return ent:Alive() and not owner.PlayerFriendly end
    if ent:IsNPC() then return not DefensivHasClass(ent, "CLASS_FB") end
    return false
end

function ENT:DefensivCreateShield()
    if IsValid(self.DefensivShield) or self.DefensivStabilityBroken then return end
    local p = ents.Create("prop_dynamic")
    if not IsValid(p) then return end
    p:SetModel(self.DefensivShieldModel)
    p:SetPos(self:GetPos())
    p:SetAngles(self:GetAngles())
    p:SetOwner(self)
    p:SetSolid(SOLID_NONE)
    p:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
    p:Spawn()
    p:Activate()

    local bone = self:LookupBone(self.DefensivShieldBone)
    if bone then
        p:FollowBone(self, bone)
        p:SetLocalPos(Vector(10,-10,-30))
        p:SetLocalAngles(Angle(0,0,0))
    else
        p:SetParent(self)
    end
    self.DefensivShield = p
end

function ENT:DefensivRemoveShield()
    if IsValid(self.DefensivShield) then self.DefensivShield:Remove() end
    self.DefensivShield = nil
end

function ENT:DefensivHitFromFront(dmginfo)
    local src = dmginfo:GetAttacker()
    if IsValid(src) and src:IsWeapon() and IsValid(src:GetOwner()) then src=src:GetOwner() end
    if not IsValid(src) then src=dmginfo:GetInflictor() end
    if not IsValid(src) or src==self then return false end
    local v=src:WorldSpaceCenter()-self:WorldSpaceCenter()
    v.z=0
    if v:LengthSqr()<=1 then return true end
    v:Normalize()
    local f=self:GetForward(); f.z=0; f:Normalize()
    return f:Dot(v)>=(self.DefensivFrontDot or 0.20)
end

function ENT:DefensivOverload()
    local c=self:WorldSpaceCenter()
    local ed=EffectData()
    ed:SetOrigin(c); ed:SetEntity(self); ed:SetMagnitude(2)
    util.Effect("TeslaHitBoxes",ed,true,true)
    self:EmitSound("ambient/energy/zap3.wav",82,92,0.75)

    for _,e in ipairs(ents.FindInSphere(c,self.DefensivOverloadRadius or 200)) do
        if DefensivEnemy(self,e) then
            local d=DamageInfo()
            d:SetDamage(self.DefensivOverloadDamage or 16)
            d:SetDamageType(DMG_SHOCK)
            d:SetAttacker(self); d:SetInflictor(self)
            d:SetDamagePosition(e:WorldSpaceCenter())
            e:TakeDamageInfo(d)
            local dir=e:WorldSpaceCenter()-c
            if dir:LengthSqr()>0 then
                dir:Normalize()
                e:SetVelocity(dir*220+Vector(0,0,80))
            end
        end
    end
end

function ENT:DefensivBreakStability()
    if self.DefensivStabilityBroken then return end
    self.DefensivStability=0
    self.DefensivStabilityBroken=true
    self.DefensivBreakUntil=CurTime()+3
    self:DefensivOverload()
    self:DefensivRemoveShield()
end

function ENT:CustomOnThink_AIEnabled()
    if not self.DefensivStabilityBroken and not IsValid(self.DefensivShield) then
        self:DefensivCreateShield()
    end
end

function ENT:OnRemove()
    self:DefensivRemoveShield()
end

if SERVER and not _G.GFL_DefensivHookInstalled then
    _G.GFL_DefensivHookInstalled=true
    hook.Add("EntityTakeDamage","GFL_FelagiDefensivShield",function(target,dmginfo)
        if not IsValid(target) or not target.IsFelagiDefensiv then return end
        local raw=dmginfo:GetDamage()

        if target.DefensivStabilityBroken then
            if CurTime()<(target.DefensivBreakUntil or 0) then dmginfo:ScaleDamage(1.15) end
            return
        end

        -- Stability: 60% reduction.
        dmginfo:ScaleDamage(0.40)

        -- Shield protects only the front.
        if IsValid(target.DefensivShield) and target:DefensivHitFromFront(dmginfo) then
            dmginfo:ScaleDamage(target.DefensivShieldDamageScale or 0.30)
        end

        target.DefensivStability=math.max(0,(target.DefensivStability or 0)-raw)
        if target.DefensivStability<=0 then target:DefensivBreakStability() end
    end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/