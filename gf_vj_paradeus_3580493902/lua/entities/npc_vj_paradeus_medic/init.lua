AddCSLuaFile("shared.lua")
include('shared.lua')

---------------------------------------------------------------------------------------------------------------------------------------------
-----|  |--|  |------|  \  |  |--------------------------------------------------------------------------------------------------------------
-----|  |--|  |------|   \-|  |--------------------------------------------------------------------------------------------------------------
-----|  |--|  |------|    \|  |--------------------------------------------------------------------------------------------------------------
-----|  |--|  |------|        |--------------------------------------------------------------------------------------------------------------
-----|  |--|  |------|  |\    |----- Medic --------------------------------------------------------------------------------------------------
-----|  |--|  |------|  |-\   |--------------------------------------------------------------------------------------------------------------
-----|  |--|  |------|  |--\  |--------------------------------------------------------------------------------------------------------------
-----|  |--|  |-|  |-|  |--|  |-|  |---------------------------------------------------------------------------------------------------------
-----|        |-|  |-|  |--|  |-|  |---------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.AnimTbl_MeleeAttack = {"swing"}
ENT.AnimTbl_GrenadeAttack = {"grenadethrow"}
ENT.AnimTbl_Medic_GiveHealth = {"pushplayer"}
ENT.AnimTbl_CallForHelp = {"point"}
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.IsMedicSNPC = true
ENT.Medic_DisableAnimation = false
ENT.Medic_TimeUntilHeal = false
ENT.Medic_CheckDistance = 600
ENT.Medic_HealDistance = 100
ENT.Medic_HealthAmount = 50
ENT.Medic_NextHealTime = VJ_Set(10, 15)
ENT.Medic_SpawnPropOnHeal = true
ENT.Medic_SpawnPropOnHealModel = "models/small_first_aid_kit.mdl"
ENT.Medic_SpawnPropOnHealAttachment = "anim_attachment_LH"
---------------------------------------------------------------------------------------------------------------------------------------------
local sdPsiOps_OnFire = {"worker/burning1.wav","worker/burning2.wav","worker/burning3.wav"}
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnInitialize()
    self.Healing = false
    self.LastHealTime = 0
	self:SetBodygroup(5,1)
end
---------------------------------------------------------------------------------------------------------------------------------------------
local FireActivityCooldown = 3

function ENT:CustomOnThink_AIEnabled()
    local currentTime = CurTime()

    if self:IsOnFire() then
		self.HasDeathSounds = false
		self.HasPainSounds = false
		self.HasIdleSounds = false
		self.HasCombatIdleSounds = false
		
        if currentTime - self.LastFireActionTime >= FireActivityCooldown then
            self:VJ_ACT_PLAYACTIVITY("moveonfire", true, false, true)
            VJ_EmitSound(self, sdPsiOps_OnFire)

            self.LastFireActionTime = currentTime
        end
	
	elseif !self:IsOnFire() then
		self.HasDeathSounds = true
		self.HasPainSounds = true
		self.HasIdleSounds = true
		self.HasCombatIdleSounds = true
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnTakeDamage_AfterDamage(dmginfo, hitgroup)
    local currentTime = CurTime()
	
    if self:Health() < 30 and not self.Healing and (currentTime - self.LastHealTime) >= 30 then
        self.Healing = true
        self.LastHealTime = currentTime
        self:VJ_ACT_PLAYACTIVITY("vjseq_Stand_Standtocrouchhide", true, false, true)
        
        local prop = ents.Create("prop_physics")
		
        if IsValid(prop) then
            prop:SetModel("models/small_first_aid_kit.mdl")
            prop:SetPos(self:GetAttachment(self:LookupAttachment("anim_attachment_LH")).Pos)
            prop:SetParent(self)
            prop:Fire("SetParentAttachment", "anim_attachment_LH", 0)
            prop:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
            prop:Spawn()
        end
        
        timer.Simple(1, function()
            if IsValid(self) then
                self:EmitSound("medkithealth.wav", 75, 100)
                
                local newHealth = math.min(self:Health() + 50, self:GetMaxHealth())
                self:SetHealth(newHealth)
                
                if IsValid(prop) then
                    prop:Remove()
                end
				
                self.Healing = false
            end
        end)
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------