AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/sheepylord/girls_frontline_2/FB_Berserker_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want 
ENT.StartHealth = 1100
ENT.VJ_NPC_Class = {"CLASS_FB"} -- NPCs with the same class with be allied to each other


	-- ====== Sound File Paths ====== --
ENT.SoundTbl_Alert = {
"npc/antlion_guard/angry1.wav"}



ENT.SoundTbl_CombatIdle = {
"npc/antlion_guard/angry1.wav"}

ENT.SoundTbl_Suppressing = {
"npc/antlion_guard/angry1.wav"}


ENT.SoundTbl_GrenadeAttack = {
"npc/antlion_guard/angry1.wav"}


ENT.SoundTbl_GrenadeSight = {
"npc/antlion_guard/angry1.wav"}


ENT.SoundTbl_DangerSight = {
"npc/antlion_guard/angry1.wav"}
ENT.SoundTbl_WeaponReload = {
"npc/antlion_guard/angry1.wav"}

ENT.SoundTbl_KilledEnemy = {
"npc/antlion_guard/angry1.wav"}


ENT.SoundTbl_Pain = {
"npc/antlion_guard/angry1.wav"}

ENT.SoundTbl_Death = {
"npc/antlion_guard/angry1.wav"}



ENT.MainSoundPitch = VJ.SET(100, 100) -- Can be a number or VJ.SET
ENT.MainSoundPitchStatic = true -- Should it decide a number on spawn and use it as the main pitch?

function ENT:Init()

self:Give("weapon_vj_kz2_combatknife")

-- Berserker: melee boss; knife is the visible melee weapon.
self.IsGFLBerserker = true
self.BerserkerStabilityMax = 500
self.BerserkerStability = self.BerserkerStabilityMax
self.BerserkerStabilityBroken = false
self.BerserkerStabilityBreakUntil = 0
self.BerserkerNextRushT = CurTime() + math.Rand(3,5)
self.BerserkerNextRoarT = CurTime() + math.Rand(7,10)
self.BerserkerNextSweepT = CurTime() + math.Rand(5,7)
self.BerserkerNextLeapT = CurTime() + math.Rand(10,13)
self.BerserkerNextRegenT = CurTime() + 4
self.BerserkerEnraged = false

    if GetConVar("vj_gfl_allyfb"):GetInt() > 0 then
	
	self.PlayerFriendly = true -- Makes the SNPC friendly to the player and HL2 Resistance
	self.FollowPlayer = true -- Should the SNPC follow the player when the player presses a certain key?
	
	else
	
	self.PlayerFriendly = false -- Makes the SNPC friendly to the player and HL2 Resistance
	self.FollowPlayer = false -- Should the SNPC follow the player when the player presses a certain key?
	
    end

	if GetConVar("vj_gfl_disabledeathainms"):GetInt() > 0 then	
			self.HasDeathAnimation = false
		else
			self.HasDeathAnimation = true
	end

end

-- To add rest of the SNPC and get full list of the function, you need to decompile VJ Base.


-- =========================================================
-- BERSERKER: MELEE BOSS
-- Knife is only the visible weapon. Boss skills are scripted melee abilities.
-- =========================================================

local function BerserkerEnemy(ent, selfEnt)
    if not IsValid(ent) or ent == selfEnt then return false end
    if not (ent:IsPlayer() or ent:IsNPC()) then return false end
    if ent:IsPlayer() and not ent:Alive() then return false end
    if ent:IsNPC() and istable(ent.VJ_NPC_Class) and table.HasValue(ent.VJ_NPC_Class, "CLASS_FB") then return false end
    return true
end

local function BerserkerFX(pos, scale)
    local ed = EffectData(); ed:SetOrigin(pos); ed:SetScale(scale or 1)
    util.Effect("cball_explode", ed, true, true)
    util.ScreenShake(pos, 5*(scale or 1), 90, 0.35, 500)
end

function ENT:BerserkerBreakStability()
    if self.BerserkerStabilityBroken then return end
    self.BerserkerStability=0; self.BerserkerStabilityBroken=true; self.BerserkerStabilityBreakUntil=CurTime()+4
    local ed=EffectData(); ed:SetOrigin(self:WorldSpaceCenter()); ed:SetEntity(self); ed:SetScale(1.5)
    util.Effect("ManhackSparks",ed,true,true)
    self:EmitSound("ambient/energy/weld2.wav",88,88,1)
end

function ENT:BerserkerAOE(radius, damage, force)
    local center=self:GetPos()
    for _,ent in ipairs(ents.FindInSphere(center,radius)) do
        if BerserkerEnemy(ent,self) then
            local dmg=DamageInfo(); dmg:SetDamage(damage); dmg:SetDamageType(DMG_CLUB); dmg:SetAttacker(self); dmg:SetInflictor(self); dmg:SetDamagePosition(ent:WorldSpaceCenter()); ent:TakeDamageInfo(dmg)
            local dir=ent:GetPos()-center; dir.z=0
            if dir:LengthSqr()>1 then dir:Normalize(); ent:SetVelocity(dir*force+Vector(0,0,force*0.30)) end
        end
    end
end

function ENT:BerserkerTryRoar()
    if CurTime()<(self.BerserkerNextRoarT or 0) then return end
    local enemy=self:GetEnemy(); if not IsValid(enemy) or self:GetPos():Distance(enemy:GetPos())>650 then return end
    self.BerserkerNextRoarT=CurTime()+(self.BerserkerEnraged and math.Rand(8,10) or math.Rand(11,14))
    self:EmitSound("npc/antlion_guard/angry1.wav",94,78,1); BerserkerFX(self:GetPos()+Vector(0,0,35),0.8)
    for _,ent in ipairs(ents.FindInSphere(self:GetPos(),520)) do
        if BerserkerEnemy(ent,self) then local dir=ent:GetPos()-self:GetPos(); dir.z=0; if dir:LengthSqr()>1 then dir:Normalize(); ent:SetVelocity(dir*360+Vector(0,0,110)) end end
    end
end

function ENT:BerserkerTrySweep()
    if CurTime()<(self.BerserkerNextSweepT or 0) then return end
    local enemy=self:GetEnemy(); if not IsValid(enemy) or self:GetPos():Distance(enemy:GetPos())>250 then return end
    self.BerserkerNextSweepT=CurTime()+(self.BerserkerEnraged and math.Rand(3.5,5) or math.Rand(6,8))
    self:EmitSound("npc/zombie/claw_miss1.wav",84,72,0.9)
    timer.Simple(0.28,function() if IsValid(self) then BerserkerFX(self:GetPos()+Vector(0,0,28),0.65); self:BerserkerAOE(235,self.BerserkerEnraged and 48 or 38,330) end end)
end

function ENT:BerserkerTryLeap()
    if CurTime()<(self.BerserkerNextLeapT or 0) or not self:IsOnGround() then return end
    local enemy=self:GetEnemy(); if not IsValid(enemy) then return end
    local delta=enemy:GetPos()-self:GetPos(); local dist=delta:Length(); if dist<360 or dist>1050 then return end
    delta.z=0; if delta:LengthSqr()<=1 then return end; delta:Normalize()
    local tr=util.TraceHull({start=self:GetPos()+Vector(0,0,30),endpos=self:GetPos()+Vector(0,0,30)+delta*240,mins=Vector(-20,-20,0),maxs=Vector(20,20,70),filter=self,mask=MASK_NPCSOLID})
    if tr.Hit then self.BerserkerNextLeapT=CurTime()+2 return end
    self.BerserkerNextLeapT=CurTime()+(self.BerserkerEnraged and math.Rand(7,9) or math.Rand(11,14))
    self:SetVelocity(delta*620+Vector(0,0,240)); self:EmitSound("npc/fast_zombie/leap1.wav",82,78,0.65)
    timer.Simple(0.65,function() if IsValid(self) then BerserkerFX(self:GetPos(),1); self:BerserkerAOE(260,self.BerserkerEnraged and 55 or 42,390) end end)
end

function ENT:BerserkerTryRush()
    if CurTime()<(self.BerserkerNextRushT or 0) or not self:IsOnGround() then return end
    local enemy=self:GetEnemy(); if not IsValid(enemy) then return end
    local delta=enemy:GetPos()-self:GetPos(); local dist=delta:Length(); if dist<250 or dist>800 then return end
    delta.z=0; if delta:LengthSqr()<=1 then return end; delta:Normalize()
    self:SetVelocity(delta*(self.BerserkerEnraged and 560 or 470)+Vector(0,0,55))
    self.BerserkerNextRushT=CurTime()+(self.BerserkerEnraged and math.Rand(3,4.5) or math.Rand(5,7))
end

function ENT:BerserkerSurvival()
    if CurTime()<(self.BerserkerNextRegenT or 0) then return end; self.BerserkerNextRegenT=CurTime()+3
    local maxHP=self:GetMaxHealth(); if self:Health()<=0 or self:Health()>maxHP*0.50 then return end
    self:SetHealth(math.min(maxHP,self:Health()+(self.BerserkerEnraged and 18 or 12)))
end

function ENT:BerserkerCheckEnrage()
    if self.BerserkerEnraged or self:Health()>self:GetMaxHealth()*0.35 then return end
    self.BerserkerEnraged=true; self.BerserkerNextRushT=CurTime()+0.5; self.BerserkerNextSweepT=CurTime()+1; self.BerserkerNextRoarT=CurTime()+2
    self:EmitSound("npc/antlion_guard/angry2.wav",98,70,1); BerserkerFX(self:GetPos()+Vector(0,0,35),1.2)
end

function ENT:CustomOnThink_AIEnabled()
    self:BerserkerCheckEnrage(); self:BerserkerSurvival(); self:BerserkerTryRoar(); self:BerserkerTrySweep(); self:BerserkerTryLeap(); self:BerserkerTryRush()
end

if SERVER and not _G.GFL_BerserkerBossDamageHookInstalled then
    _G.GFL_BerserkerBossDamageHookInstalled=true
    hook.Add("EntityTakeDamage","GFL_BerserkerBossDamageSystem",function(target,dmginfo)
        if not IsValid(target) then return end
        if target.IsGFLBerserker then
            local raw=dmginfo:GetDamage()
            if target.BerserkerStabilityBroken then
                if CurTime()<(target.BerserkerStabilityBreakUntil or 0) then dmginfo:ScaleDamage(1.20) end
            else
                dmginfo:ScaleDamage(0.40)
                target.BerserkerStability=math.max(0,(target.BerserkerStability or 0)-raw)
                if target.BerserkerStability<=0 then target:BerserkerBreakStability() end
            end
        end
        local attacker=dmginfo:GetAttacker()
        if IsValid(attacker) and attacker:IsWeapon() and IsValid(attacker:GetOwner()) then attacker=attacker:GetOwner() end
        if not IsValid(attacker) or not attacker.IsGFLBerserker then
            local inf=dmginfo:GetInflictor()
            if IsValid(inf) and inf:IsWeapon() and IsValid(inf:GetOwner()) and inf:GetOwner().IsGFLBerserker then attacker=inf:GetOwner() end
        end
        if IsValid(attacker) and attacker.IsGFLBerserker and target~=attacker and attacker:GetPos():Distance(target:GetPos())<=170 then
            dmginfo:ScaleDamage(attacker.BerserkerEnraged and 1.45 or 1.25)
        end
    end)
end


/*-----------------------------------------------
	*** Copyright (c) 2012-2015 by DrVrej, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/