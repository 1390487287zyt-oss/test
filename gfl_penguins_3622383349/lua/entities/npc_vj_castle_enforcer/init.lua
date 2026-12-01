AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.Model                      = {"models/fear3/phasecomm.mdl"}
ENT.StartHealth                = 1000

ENT.CustomSkin = 1
ENT.VJ_NPC_Class               = {"CLASS_RUSSIAN_ULTRANATIONALIST","CLASS_CIS"}
ENT.AlliedWithPlayerAllies     = true
ENT.BloodColor                 = "Red"
ENT.IsReloading = false
ENT.CallForHelpDistance        = 10000
ENT.InvestigateSoundDistance   = 18

ENT.wep = "weapon_vj_ves"

ENT.CanFlinch                  = 1
ENT.FlinchChance               = 4

ENT.FootStepTimeRun            = 0.3
ENT.FootStepTimeWalk           = 0.5

ENT.HasItemDropsOnDeath        = true
ENT.ItemDropsOnDeathChance     = 2
ENT.ItemDropsOnDeath_EntityList = {
    "item_ammo_smg1_grenade",
    "item_battery",
    "item_healthvial",
    "weapon_frag",
}

ENT.Soldier_SniperSpread       = 0.75
ENT.Soldier_WeaponSpread       = 1.5

ENT.HasGrenadeAttack           = true
ENT.GrenadeAttackEntity        = "obj_vj_fear_grenade3"
ENT.ThrowGrenadeChance         = 2
ENT.NextThrowGrenadeTime       = VJ_Set(3, 7)
ENT.GrenadeAttackThrowDistance = 4000
ENT.GrenadeAttackThrowDistanceClose = 10
ENT.TimeUntilGrenadeIsReleased = 0.72
ENT.GrenadeAttackAnimationStopAttacks = true
ENT.GrenadeAttackAnimationStopAttacksTime = false
ENT.GrenadeAttackFussTime      = 1

ENT.Passive_RunOnDamage        = false
ENT.WeaponReload_FindCover     = false

ENT.MoveRandomlyWhenShooting   = true
ENT.NextMoveRandomlyWhenShootingTime1 = 1
ENT.NextMoveRandomlyWhenShootingTime2 = 3

-- Dodge/teleport cooldown
ENT.DodgeCooldown = { min = 0.5, max = 3 }

ENT.Panicked = false
ENT.Exploding = false


-- Sound level settings omitted for brevity…

local str1111 = "1111"
local str1    = "1"
--local Nodegraph = nil

----------------------------------------------------------------
function ENT:CustomOnInitialize()
    self.NextTeleport = CurTime()
	if self.CustomBodyGroups then
        for groupID, value in pairs(self.CustomBodyGroups) do
            self:SetBodygroup(groupID, value)
        end
    end
	if self.CustomSkin then
        self:SetSkin(self.CustomSkin)
    end
    -- Make sure the Nodegraph module is available
    local VJNodegraph = vj_ai_nodegraph

    -- Create (and cache) a single Nodegraph instance
    -- We do this once, instead of inside the function every call, to avoid lag.
    if not Nodegraph then
        Nodegraph = VJNodegraph.New()
    end

    --self:Give(self.wep)
    
    self.SoundTbl_FootStep = {"npc/metropolice/gear1.wav","npc/metropolice/gear2.wav","npc/metropolice/gear3.wav","npc/metropolice/gear4.wav","npc/metropolice/gear5.wav","npc/metropolice/gear6.wav"}
    self.SoundTbl_Idle = {"castlevoice/idle.wav","castlevoice/idle2.wav", "castlevoice/idle3.wav"}
    self.SoundTbl_FollowPlayer = {"vo/npc/male01/hi01.wav","vo/npc/male01/hi02.wav"}
    self.SoundTbl_UnFollowPlayer = {"vo/npc/male01/busy02.wav"}
    self.SoundTbl_MoveOutOfPlayersWay = {"vo/npc/male01/excuseme01.wav","vo/npc/male01/excuseme02.wav"}
    self.SoundTbl_MedicBeforeHeal = {"vo/npc/male01/health01.wav","vo/npc/male01/health02.wav","vo/npc/male01/health03.wav","vo/npc/male01/health04.wav","vo/npc/male01/health05.wav"}
    self.SoundTbl_MedicAfterHeal = {"medkit_1.wav","medkit_2.wav","medkit_3.wav","mdekit_4.wav","medkit_5.wav"}
    self.SoundTbl_Investigate = {"castlevoice/comehere.wav", "castlevoice/invest1.wav", "castlevoice/invest.wav"}
    self.SoundTbl_Alert = {"castlevoice/comehere.wav", "castlevoice/invest1.wav", "castlevoice/invest.wav"}
    self.SoundTbl_BecomeEnemyToPlayer = {"vo/npc/male01/stopitfm.wav","vo/npc/male01/heretohelp01.wav","vo/npc/male01/heretohelp02.wav"}
    self.SoundTbl_WeaponReload = {"castlevoice/reload.wav","castlevoice/reload1.wav", "castlevoice/reload2.wav"}
    self.SoundTbl_OnGrenadeSight = {"vo/npc/male01/getdown02.wav","vo/npc/male01/gethellout.wav","vo/npc/male01/goodgod.wav"}
    self.SoundTbl_OnKilledEnemy = {"castlevoice/kill.wav","castlevoice/kill1.wav","castlevoice/kill2.wav","castlevoice/kill3.wav"}
    self.SoundTbl_AllyDeath = {"castlevoice/death.wav"}
    self.SoundTbl_Pain = {"castlevoice/pain1.wav","castlevoice/pain2.wav", "castlevoice/pain3.wav"}
    self.SoundTbl_DamageByPlayer = {"npc/metropolice/pain1.wav","npc/metropolice/pain2.wav","npc/metropolice/pain4.wav"}
    self.SoundTbl_Death = {"castlevoice/death.wav"}

    self.SoundTbl_RadioOn = {
    "npc/combine_soldier/episodic_vo/on1.wav",
    "npc/combine_soldier/episodic_vo/on2.wav",
    }

    self.SoundTbl_RadioOff = {
    "npc/combine_soldier/episodic_vo/off1.wav",
    "npc/combine_soldier/episodic_vo/off2.wav",
    "npc/combine_soldier/episodic_vo/off2.wav",
    }

    --if math.random(1, 4) == 1 && self.CanBeMedic then
    --    self.IsMedicSNPC = true -- Is this SNPC a medic? Does it heal other friendly friendly SNPCs, and players(If friendly)
    --end
end

----------------------------------------------------------------
-- helper: line-of-sight check to a world position
function ENT:IsPosVisible(pos)
    local tr = util.TraceLine({
        start  = self:EyePos(),
        endpos = pos,
        filter = self,
        mask   = MASK_SHOT
    })
    return not tr.Hit
end

----------------------------------------------------------------
-- Pick a safe teleport destination near your enemy
function ENT:FindTeleportDestination()
    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return nil end

    local origin = self:GetPos()
    local enemyPos = enemy:GetPos()
    local maxRadius = 500         -- Search within 500 units of the enemy
    local maxRadiusSqr = maxRadius * maxRadius
    local candidates = {}

    -- If the Nodegraph failed to load or contains no nodes, use alternate mthod.
    if not Nodegraph:Exists() then
        -- Fall back to old method if nodes do not work
        -- Try sampling the navmesh
        if navmesh.IsLoaded() then
            for _, area in ipairs(navmesh.Find(origin, 500, 100, 200)) do
                if not area:IsUnderwater() then
                    local p = area:GetRandomPoint()
                    if self:IsPosVisible(p + Vector(0,0,20)) then
                        table.insert(candidates, p)
                    end
                end
            end
        end

        --Final fallback
        if #candidates == 0 then
            local spots = self:VJ_CheckAllFourSides(
                math.Rand(150, 250), true, str1111
            )
            for _, p in ipairs(spots) do
                if p ~= self:GetPos() and self:IsPosVisible(p + Vector(0,0,20)) then
                    table.insert(candidates, p)
                end
            end
        end

        return #candidates > 0 and table.Random(candidates) or nil
    end

    -- Iterate all nodes, filter to “ground” nodes within radius of the enemy:
    for _, nodeData in pairs(Nodegraph.Data.Nodes) do
        if nodeData.type == Nodegraph.NODE_TYPE_GROUND then
            local d2 = nodeData.pos:DistToSqr(enemyPos)
            if d2 <= maxRadiusSqr then
                -- We have a ground node within 500 units of the enemy.
                -- Now check if the NPC can see that spot (so we don't teleport into blind cover).
                -- We raise Z by 20 so the trace comes from NPC eyes to a point slightly above ground.
                local testPos = nodeData.pos + Vector(0, 0, 20)
                if self:IsPosVisible(testPos) then
                    table.insert(candidates, nodeData.pos)
                end
            end
        end
    end

    -- If we found any candidates, pick one at random. Otherwise, return nil.
    if #candidates > 0 then
        return table.Random(candidates)
    end

end
----------------------------------------------------------------
-- Face the enemy on teleport arrival
function ENT:FaceEnemy()
    local e = self:GetEnemy()
    if not IsValid(e) then return end
    local ang = (e:GetPos() - self:GetPos()):Angle()
    self:SetAngles(Angle(0, ang.y, 0))
end

----------------------------------------------------------------
-- Perform the teleport with effects & cleanup
function ENT:DoTeleport()
    if CurTime() < self.NextTeleport then return end
    self.NextTeleport = CurTime() + math.Rand(self.DodgeCooldown.min, self.DodgeCooldown.max)

    -- departure effect
    --ParticleEffect("teleport_start", self:GetPos(), Angle(0,0,0), nil)
    self:EmitSound("ambient/machines/teleport1.wav", 1, 1)

    -- portal cleanup/spawn
     if IsValid(self.portal1) then SafeRemoveEntity(self.portal1) end
     self.portal1 = ents.Create("env_citadel_energy_core")
     self.portal1:SetPos(self:GetPos() + Vector(0,0,40))
     self.portal1:SetOwner(self)
     self.portal1:SetKeyValue("scale","10")
     self.portal1:Spawn()
     self.portal1:Activate()
     self.portal1:Fire("StartCharge", 0.05, 0)
     self.portal1:Fire("Stop","", 0.5)

    -- sprite-trail
    --local trail = util.SpriteTrail(self, 1, Color(255,255,255), true, 70, 1, 1, 1/(70+1)*0.5, "trails/tube")
    --SafeRemoveEntityDelayed(trail, 0.5)

    timer.Create("rebel_find_tele_destination" .. self:EntIndex(),0.1, 1, function()
        if not IsValid(self) then return end
        local dest = self:FindTeleportDestination()
        if not dest then return end

        -- ↓——— GROUND SNAP TRACE ————————————————————————————
        local ground = util.TraceHull({
            start  = dest + Vector(0,0,100),         -- way up above
            endpos = dest - Vector(0,0,2000),         -- way down below
            mins   = Vector(-16, -16, 0),             -- half-width/depth, floor-level
            maxs   = Vector( 16,  16, 64),            -- half-width/depth, headroom
            filter = self,
            mask   = MASK_SOLID_BRUSHONLY
        })
        local finalPos = ground.Hit and ground.HitPos or dest
        -- small upward nudge so you're not stuck in the floor
        self:SetPos(finalPos + Vector(0,0,5))

        self:FaceEnemy()

        -- arrival effect
        --ParticleEffect("teleport_end", self:GetPos(), Angle(0,0,0), nil)
        self:EmitSound("npc/advisor/advisorheadvx04.wav", 65, 100)

        if IsValid(self.portal2) then SafeRemoveEntity(self.portal2) end
        self.portal2 = ents.Create("env_citadel_energy_core")
        self.portal2:SetPos(self:GetPos() + Vector(0,0,40))
        self.portal2:SetOwner(self)
        self.portal2:SetKeyValue("scale","5")
        self.portal2:Spawn()
        self.portal2:Activate()
        self.portal2:Fire("StartCharge", 0.1, 0)
        self.portal2:Fire("Stop","", 0.5)
    end)
end

----------------------------------------------------------------
-- Throttled blink-dodge in your think
function ENT:SoldierThink()
    if GetConVar("ai_disabled"):GetBool() or not IsValid(self:GetEnemy()) then return end
    if not self.VJ_IsBeingControlled and not self:IsBusy() then
        if self:Visible(self:GetEnemy()) then
            self:DoTeleport()
        end
    end
end

----------------------------------------------------------------
-- Your eight-dir helper (unchanged)
function ENT:VJ_CheckAllEightSides(checkDist, returnPos, sides)
    checkDist = checkDist or 200
    sides     = sides or str1111
    local result = returnPos and {} or {
        Forward=false, Backward=false, Right=false, Left=false,
        ForwardRight=false, BackwardRight=false, ForwardLeft=false, BackwardLeft=false
    }
    local myPos    = self:GetPos()
    local myCenter = myPos + self:OBBCenter()
    local dirs = {
        string.sub(sides,1,1)==str1 and self:GetForward() or nil,
        string.sub(sides,2,2)==str1 and -self:GetForward() or nil,
        string.sub(sides,3,3)==str1 and self:GetRight() or nil,
        string.sub(sides,4,4)==str1 and -self:GetRight() or nil,
        string.sub(sides,5,5)==str1 and (self:GetForward()+self:GetRight()) or nil,
        string.sub(sides,6,6)==str1 and (-self:GetForward()+self:GetRight()) or nil,
        string.sub(sides,7,7)==str1 and (-self:GetForward()-self:GetRight()) or nil,
        string.sub(sides,8,8)==str1 and (self:GetForward()-self:GetRight()) or nil,
    }
    local names = {"Forward","Backward","Right","Left","ForwardRight","BackwardRight","ForwardLeft","BackwardLeft"}
    for i, dir in ipairs(dirs) do
        if not dir then continue end
        local tr = util.TraceLine({
            start  = myCenter,
            endpos = myCenter + dir * checkDist,
            filter = self
        })
        local hitPos = tr.HitPos
        if myPos:Distance(hitPos) >= checkDist then
            if returnPos then
                hitPos.z = myPos.z
                table.insert(result, hitPos)
            else
                result[names[i]] = true
            end
        end
    end
    return result
end

----------------------------------------------------------------
-- Hook your main think
function ENT:CustomOnThink()
    self:SoldierThink()
    -- (other think logic: weapon spread, etc.)
end

-------------------------------------------------------------------
function ENT:CustomOnTakeDamage_BeforeDamage(dmginfo, hitgroup)

    if self:Health() - dmginfo:GetDamage() <= 0 and self.Exploding == false and (hitgroup == 2 or dmginfo:GetDamageType() == DMG_BLAST)  then
        self.Panicked = true
        self.Exploding = true

        self:SetHealth(1) 

        self:PlayAnim("idleonfire", true, false, true)
        self:EmitSound("npc/attack_helicopter/aheli_damaged_alarm1.wav", 70, 100)

        local localCenter = self:OBBCenter()
        local localOffset = Vector(0, 0, 17)
        local fullLocal   = localCenter + localOffset

        -- 3) Convert that local-space position to world space:
        local spawnPos = self:LocalToWorld(fullLocal)

        if IsValid(self.portal3) then SafeRemoveEntity(self.portal3) end
        self.portal3 = ents.Create("env_citadel_energy_core")
        self.portal3:SetPos(spawnPos)
        self.portal3:SetOwner(self)
        self.portal3:SetParent(self, 3)
        self.portal3:SetKeyValue("scale","4")
        self.portal3:Spawn()
        self.portal3:Activate()
        self.portal3:Fire("StartCharge", 0.1, 0)
        self.portal3:Fire("Stop","", 2.3)

        timer.Create("rebel_telepanic_voiceline_sound" .. self:EntIndex(), 0.4, 1, function()
            if not IsValid(self) then return end

            local VoiceLines = {
                "castlevoice/ponos.wav",
                "castlevoice/ponos1.wav",

            }
            self:EmitSound(VoiceLines[math.random(#VoiceLines)], 80, 100)
        end)

        timer.Create("rebel_telepanic_explosion_sound" .. self:EntIndex(), 1.5, 1, function()
            if not IsValid(self) then return end
            self:EmitSound("ambient/machines/teleport3.wav", 85, 100)
        end)

        timer.Create("rebel_telepanic_explosion" .. self:EntIndex(), 2.3, 1, function()
            if not IsValid(self) then return end

            self:EmitSound("entities/bf2142_drop_pod/close_explosion_03.wav", 85, 100)
            self.Panicked = false

            local pos = self:GetPos()

            -- 1) Explosion effect at self’s position
            local ed = EffectData()
            ed:SetOrigin(pos)
            --util.Effect("Explosion", ed, true, true)

            -- 2) Damage (50 points, blast + dissolve) to everything within 500 units
            local targets = ents.FindInSphere(pos, 175)
            for _, ent in ipairs(targets) do
                if not IsValid(ent) then continue end

                -- Build a DamageInfo for 50 damage of type BLAST + DISSOLVE
                local dmginfo = DamageInfo()
                dmginfo:SetAttacker(self)
                dmginfo:SetInflictor(self)
                dmginfo:SetDamage(50)
                dmginfo:SetDamageType(bit.bor(DMG_BLAST, DMG_DISSOLVE))
                dmginfo:SetDamagePosition(pos)

                -- Apply the damage
                ent:TakeDamageInfo(dmginfo)
            end

            if IsValid(self.tele_explosion) then SafeRemoveEntity(self.tele_explosion) end
            self.tele_explosion = ents.Create("env_citadel_energy_core")
            self.tele_explosion:SetPos(self:GetPos() + Vector(0,0,40))
            self.tele_explosion:SetOwner(self)
            self.tele_explosion:SetKeyValue("scale","30")
            self.tele_explosion:Spawn()
            self.tele_explosion:Activate()
            self.tele_explosion:Fire("StartCharge", 0.1, 0)
            self.tele_explosion:Fire("Stop","", 0.5)
            -- (Optional) If you want the NPC itself to be removed/dissolved:
            -- self:Remove()
        end)
    end

    if self.Panicked then dmginfo:ScaleDamage(0) end

end
