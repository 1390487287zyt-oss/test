AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.Model                      = {"models/gfl2_losos_npc.mdl"}
ENT.StartHealth                = 5000
ENT.VJ_NPC_Class               = {"CLASS_ultilife"}
ENT.BloodColor                 = "oil"

ENT.CallForHelpDistance        = 10000
ENT.InvestigateSoundDistance   = 18

ENT.CanFlinch                  = 1
ENT.FlinchChance               = 4

ENT.FootStepTimeRun            = 0.3
ENT.FootStepTimeWalk           = 0.5

ENT.HasItemDropsOnDeath        = false
ENT.ItemDropsOnDeathChance     = 2
ENT.ItemDropsOnDeath_EntityList = {
    "item_ammo_smg1_grenade",
    "item_battery",
    "item_healthvial",
    "weapon_frag",
}

ENT.Soldier_SniperSpread       = 0.75
ENT.Soldier_WeaponSpread       = 1.5

ENT.HasGrenadeAttack           = false
ENT.GrenadeAttackEntity        = "obj_vj_grenade"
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
ENT.DodgeCooldown = { min = 1.5, max = 5 }
ENT.TeleportJumpRange = 350 -- max distance for a single blink

-- Reactive dodge settings (dodge incoming bullets/projectiles)
ENT.DodgeCharges      = 6      -- max dodges per window
ENT.DodgeWindow        = 7      -- seconds before charges fully refill
ENT.DodgeChance        = 0.75   -- chance to attempt dodge per hit (0-1)
ENT.DodgeDistance      = { min = 30, max = 60 } -- short sideways dodge range
ENT.DodgeVulnerableDuration = 5 -- seconds locked out after all dodges spent

-- Sound level settings omitted for brevity…

local str1111 = "11111111"
local str1    = "1"
local Nodegraph = nil

local TELEPORT_GROUND_CHECK_DEPTH = 180
local TELEPORT_WORLD_SAMPLE_HEIGHT = 24

----------------------------------------------------------------
function ENT:CustomOnInitialize()
    self.NextTeleport = CurTime()
    self:Give("weapon_vj_ar3")

    -- Initialize VJ Base nodegraph (once, shared across all instances)
    if not Nodegraph then
        Nodegraph = vj_ai_nodegraph.New()
    end

    -- Dodge charge tracking
    self.DodgeChargesLeft = self.DodgeCharges
    self.DodgeWindowStart = CurTime()
    self.DodgeVulnerable = false
    self.VulnerableUntil = 0
    self.IsDashing = false

    -- Voice lines from synth_soldier vo folder
    local vo = "npc/synth_soldier/vo/"
    self.SoundTbl_Idle = {
        vo.."reportallpositionsclear.wav", vo.."reportallradialsfree.wav", vo.."reportingclear.wav",
        vo.."sectorissecurenovison.wav", vo.."sightlineisclear.wav", vo.."stayalert.wav",
        vo.."stayalertreportsightlines.wav", vo.."teamdeployedandscanning.wav", vo.."hasnegativemovement.wav",
        vo.."noviscon.wav", vo.."standingby].wav", vo.."secure.wav",
    }
    self.SoundTbl_Alert = {
        vo.."alert1.wav", vo.."contact.wav", vo.."contactconfim.wav", vo.."prepforcontact.wav",
        vo.."weaponsoffsafeprepforcontact.wav", vo.."readyweapons.wav", vo.."readyweaponshostilesinbound.wav",
        vo.."goactiveintercept.wav", vo.."fullactive.wav", vo.."viscon.wav",
    }
    self.SoundTbl_CombinedIdle = {
        vo.."affirmative.wav", vo.."affirmative2.wav", vo.."copythat.wav", vo.."copy.wav",
        vo.."bodypackholding.wav", vo.."stabilizationteamholding.wav", vo.."stabilizationteamhassector.wav",
        vo.."containmentproceeding.wav",
    }
    self.SoundTbl_Investigate = {
        vo.."motioncheckallradials.wav", vo.."confirmsectornotsterile.wav",
        vo.."sectorisnotsecure.wav", vo.."overwatchreportspossiblehostiles.wav",
    }
    self.SoundTbl_LostEnemy = {
        vo.."lostcontact.wav", vo.."targetblackout.wav", vo.."targetineffective.wav",
        vo.."skyshieldreportslostcontact.wav", vo.."noviscon.wav",
    }
    self.SoundTbl_OnKilledEnemy = {
        vo.."contained.wav", vo.."onecontained.wav", vo.."onedown.wav", vo.."cleaned.wav",
        vo.."delivered.wav", vo.."overwatchtargetcontained.wav", vo.."overwatchtarget1sterilized.wav",
        vo.."thatsitwrapitup.wav", vo.."engagedincleanup.wav",
    }
    self.SoundTbl_AllyDeath = {
        vo.."onedutyvacated.wav", vo.."overwatchteamisdown.wav", vo.."isfinalteamunitbackup.wav",
        vo.."ripcord.wav", vo.."ripcordripcord.wav", vo.."coverhurt.wav",
    }
    self.SoundTbl_Pain = {
        vo.."coverhurt.wav", vo.."requestmedical.wav", vo.."requeststimdose.wav",
        vo.."heavyresistance.wav", vo.."flaredown.wav",
    }
    self.SoundTbl_OnGrenadeSight = {
        vo.."readycharges.wav", vo.."cover.wav", vo.."flaredown.wav",
    }
    self.SoundTbl_CallForHelp = {
        vo.."overwatchrequestreinforcement.wav", vo.."overwatchrequestreserveactivation.wav",
        vo.."isfinalteamunitbackup.wav", vo.."coverme.wav",
    }
    self.SoundTbl_WeaponReload = {
        vo.."coverme.wav", vo.."cover.wav",
    }
    self.SoundTbl_BeforeMeleeAttack = {
        vo.."closing.wav", vo.."closing2.wav", vo.."movein.wav", vo.."engaging.wav",
    }
    self.SoundTbl_GrenadeAttack = {
        vo.."readyextractors.wav", vo.."extractoraway.wav", vo.."extractorislive.wav",
    }
    self.SoundTbl_OnReceiveOrder = {
        vo.."affirmative.wav", vo.."affirmative2.wav", vo.."affirmativewegothimnow.wav",
        vo.."copythat.wav", vo.."copy.wav",
    }
    self.SoundTbl_FootStep = {
        "npc/combine_soldier/gear1.wav", "npc/combine_soldier/gear2.wav",
        "npc/combine_soldier/gear3.wav", "npc/combine_soldier/gear4.wav",
        "npc/combine_soldier/gear5.wav", "npc/combine_soldier/gear6.wav",
    }
    self.SoundTbl_RadioOn = { vo.."on1.wav", vo.."on2.wav" }
    self.SoundTbl_RadioOff = { vo.."off1.wav", vo.."off2.wav", vo.."off3.wav" }
    self.SoundTbl_Death = {"npc/synth_soldier/die1.wav","npc/synth_soldier/die2.wav", "npc/synth_soldier/die3.wav"}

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
-- Verify a position is inside world bounds, has floor support, and fits this NPC hull.
function ENT:IsTeleportSpotSafe(pos)
    if not pos then return false end

    local samplePos = pos + Vector(0, 0, TELEPORT_WORLD_SAMPLE_HEIGHT)
    if not util.IsInWorld(samplePos) then return false end

    -- Use the full NPC hull (do NOT shrink) so the fit check matches the actual collision bounds.
    local mins = self:OBBMins()
    local maxs = self:OBBMaxs()
    local hullHeight = math.max(maxs.z - mins.z, 64)

    -- Reject obviously-solid sample points up front so we never trace from inside geometry.
    if bit.band(util.PointContents(samplePos), CONTENTS_SOLID) ~= 0 then return false end

    -- Trace from well above the requested point down to find the actual floor.
    -- StartSolid means the start point itself was buried; that result cannot be trusted.
    local traceStart = pos + Vector(0, 0, math.max(hullHeight, 64))
    if not util.IsInWorld(traceStart) then
        traceStart = pos + Vector(0, 0, 16)
    end

    local ground = util.TraceHull({
        start  = traceStart,
        endpos = pos - Vector(0, 0, TELEPORT_GROUND_CHECK_DEPTH),
        mins   = Vector(mins.x, mins.y, 0),
        maxs   = Vector(maxs.x, maxs.y, 1),
        filter = self,
        mask   = MASK_NPCSOLID_BRUSHONLY
    })
    if not ground.Hit or ground.HitSky or ground.StartSolid or ground.AllSolid then
        return false
    end

    local groundedPos = ground.HitPos
    if not util.IsInWorld(groundedPos + Vector(0, 0, TELEPORT_WORLD_SAMPLE_HEIGHT)) then
        return false
    end

    -- Reject if the standing origin would be in solid (catches thin floors / interpenetration).
    if bit.band(util.PointContents(groundedPos + Vector(0, 0, 2)), CONTENTS_SOLID) ~= 0 then
        return false
    end

    -- Hull fit check at the grounded position using the full collision bounds.
    local fit = util.TraceHull({
        start  = groundedPos + Vector(0, 0, 1),
        endpos = groundedPos + Vector(0, 0, 1),
        mins   = mins,
        maxs   = maxs,
        filter = self,
        mask   = MASK_NPCSOLID
    })
    if fit.StartSolid or fit.AllSolid or fit.Hit then return false end

    -- Ceiling/headroom check: make sure we can actually rise into the standing hull from the floor.
    local headroom = util.TraceHull({
        start  = groundedPos + Vector(0, 0, 1),
        endpos = groundedPos + Vector(0, 0, maxs.z),
        mins   = Vector(mins.x, mins.y, 0),
        maxs   = Vector(maxs.x, maxs.y, 1),
        filter = self,
        mask   = MASK_NPCSOLID_BRUSHONLY
    })
    if headroom.Hit or headroom.StartSolid then return false end

    return true, groundedPos
end

----------------------------------------------------------------
-- Pick a teleport destination using the VJ Base nodegraph (connected ground nodes only)
function ENT:FindTeleportDestination()
    local enemy = self:GetEnemy()
    if not IsValid(enemy) then return end

    local myPos       = self:GetPos()
    local enemyPos    = enemy:GetPos()
    local myForward   = self:GetForward()
    local distToEnemy = myPos:Distance(enemyPos)
    local jumpRangeSqr = (self.TeleportJumpRange or 350) ^ 2
    local candidates  = {}

    -- Try nodegraph first: BFS from nearest node to find reachable ground nodes
    if Nodegraph and Nodegraph:Exists() then
        local startNode = Nodegraph:GetNearestNode(myPos, Nodegraph.NODE_TYPE_GROUND)
        if startNode then
            -- BFS through connected ground nodes
            local visited = {}
            local queue = { startNode.id }
            visited[startNode.id] = true
            local maxNodes = 200 -- cap traversal to avoid lag
            local checked = 0

            while #queue > 0 and checked < maxNodes do
                local nodeID = table.remove(queue, 1)
                checked = checked + 1
                local node = Nodegraph:GetNode(nodeID)
                if not node then continue end

                -- Only consider connected ground nodes
                if node.type == Nodegraph.NODE_TYPE_GROUND then
                    -- Check if it's within useful range of the enemy and visible
                    local distToEnemySqr = node.pos:DistToSqr(enemyPos)
                    local distToMeSqr = node.pos:DistToSqr(myPos)
                    if distToEnemySqr <= 500 * 500 and distToMeSqr <= jumpRangeSqr then
                        local safe, safePos = self:IsTeleportSpotSafe(node.pos)
                        if safe and self:IsPosVisible(safePos + Vector(0, 0, 20)) then
                            table.insert(candidates, safePos)
                        end
                    end

                    -- Enqueue connected nodes
                    for _, linkID in ipairs(node.linkIDs or {}) do
                        local link = Nodegraph:GetLink(linkID)
                        if link then
                            local neighborID = (link.srcNodeID == nodeID) and link.distNodeID or link.srcNodeID
                            if not visited[neighborID] then
                                visited[neighborID] = true
                                table.insert(queue, neighborID)
                            end
                        end
                    end
                end
            end
        end
    end

    -- Fallback to eight-direction hull checks if nodegraph yielded nothing
    if #candidates == 0 then
        local spots = self:VJ_CheckAllEightSides(
            math.Rand(150, 250), true, str1111
        )
        for _, p in ipairs(spots) do
            local safe, safePos = self:IsTeleportSpotSafe(p)
            if p ~= myPos and safe and safePos:DistToSqr(myPos) <= jumpRangeSqr and self:IsPosVisible(safePos + Vector(0, 0, 20)) then
                table.insert(candidates, safePos)
            end
        end
    end

    if #candidates == 0 then return nil end

    -- Score each candidate and pick the best
    local best, bestScore = nil, -math.huge
    for _, p in ipairs(candidates) do
        local toCandidate = (p - myPos)
        toCandidate.z = 0
        local dir = toCandidate:GetNormalized()

        local forwardDot = myForward:Dot(dir)
        local newDist = p:Distance(enemyPos)
        local closingFactor = (distToEnemy - newDist) / math.max(distToEnemy, 1)

        local score = forwardDot * 2 + closingFactor * 1.5 + math.Rand(-0.5, 0.5)

        if score > bestScore then
            bestScore = score
            best = p
        end
    end

    return best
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
-- Spawn a frozen afterimage ghost at the given position
function ENT:SpawnGhost(pos, ang, alpha, seq, cycle)
    local ghost = ents.Create("prop_dynamic_override")
    if not IsValid(ghost) then return end
    ghost:SetModel(self:GetModel())
    ghost:SetPos(pos)
    ghost:SetAngles(ang)
    ghost:SetSkin(self:GetSkin())
    ghost:Spawn()
    ghost:Activate()
    ghost:SetSequence(seq)
    ghost:SetCycle(cycle)
    ghost:SetPlaybackRate(0)
    ghost:SetSolid(SOLID_NONE)
    ghost:SetMoveType(MOVETYPE_NONE)
    ghost:SetRenderMode(RENDERMODE_TRANSALPHA)
    ghost:SetColor(Color(80, 160, 255, alpha))
    SafeRemoveEntityDelayed(ghost, 0.25)
end

----------------------------------------------------------------
-- Spawn a line of afterimage ghosts between two points
function ENT:SpawnAfterimages(startPos, endPos, ang, seq, cycle, count)
    count = count or 7
    for i = 1, count do
        local frac = i / (count + 1)
        local pos = LerpVector(frac, startPos, endPos)
        local alpha = math.floor(180 * (1 - frac * 0.5))
        self:SpawnGhost(pos, ang, alpha, seq, cycle)
    end
end

----------------------------------------------------------------
-- Cue: NPC is out of dodges and vulnerable
function ENT:OnDodgesExhausted()
    self.DodgeVulnerable = true
    self.VulnerableUntil = CurTime() + self.DodgeVulnerableDuration
    self.NextVulnVent = 0

    -- Stagger/overload sound
    self:EmitSound("npc/turret_floor/die.wav", 80, 120)

    -- Initial burst of steam venting
    local pos = self:GetPos() + Vector(0, 0, 40)
    for i = 1, 5 do
        timer.Simple(i * 0.1, function()
            if not IsValid(self) then return end
            local ed = EffectData()
            ed:SetOrigin(pos + VectorRand() * 12)
            ed:SetNormal(VectorRand():GetNormalized())
            ed:SetMagnitude(3)
            ed:SetScale(1.5)
            util.Effect("ElectricSpark", ed)

            local steam = EffectData()
            steam:SetOrigin(pos + VectorRand() * 8)
            steam:SetNormal(Vector(0, 0, 1))
            steam:SetScale(15)
            util.Effect("Steam", steam)
        end)
    end

    -- Play a big flinch/stun animation (delayed so dodge anims don't block it)
    timer.Simple(0.3, function()
        if IsValid(self) and self.DodgeVulnerable then
            self:VJ_ACT_PLAYACTIVITY("cower", true, true, true)
        end
    end)
end
function ENT:OnDodgesRecharged()
    self.DodgeVulnerable = false

    -- Power-up sound (louder)
    self:EmitSound("items/battery_pickup.wav", 90, 110)
    self:EmitSound("npc/scanner/combat_scan5.wav", 85, 140)

    -- Blue flash to signal shields are back
    local ed = EffectData()
    ed:SetOrigin(self:GetPos() + Vector(0, 0, 40))
    ed:SetNormal(Vector(0, 0, 1))
    ed:SetMagnitude(4)
    ed:SetScale(3)
    util.Effect("ElectricSpark", ed)
end

----------------------------------------------------------------
-- Dodge animations to cycle through on each dash hop
ENT.DashDodgeAnims = {
    "leanwall_right_exit",
    "leanwall_Left_exit",
}

-- Single hop: teleport to a position with full effects
function ENT:DoSingleDash(startPos, finalPos, hopIndex)
    local safe, safePos = self:IsTeleportSpotSafe(finalPos)
    if not safe then return false end
    finalPos = safePos

    -- Re-confirm immediately before SetPos in case world state shifted.
    local recheck, rechecked = self:IsTeleportSpotSafe(finalPos)
    if not recheck then return false end
    finalPos = rechecked

    hopIndex = hopIndex or 1
    local startAng = self:GetAngles()
    local seq = self:GetSequence()
    local cycle = self:GetCycle()

    -- Departure sparks + whoosh
    local ed = EffectData()
    ed:SetOrigin(startPos + Vector(0, 0, 30))
    ed:SetNormal(Vector(0, 0, 1))
    ed:SetMagnitude(2)
    ed:SetScale(1)
    util.Effect("ElectricSpark", ed)
    self:EmitSound("npc/scanner/scanner_nearmiss1.wav", 80, math.random(95, 130))

    -- Afterimage ghosts along the dash path (fewer for hops)
    self:SpawnAfterimages(startPos, finalPos, startAng, seq, cycle, 3)

    -- Spark trail along the path
    local dir = (finalPos - startPos):GetNormalized()
    for i = 1, 4 do
        local frac = i / 5
        local sparkPos = LerpVector(frac, startPos, finalPos) + Vector(0, 0, 30)
        timer.Simple(frac * 0.08, function()
            local te = EffectData()
            te:SetOrigin(sparkPos)
            te:SetNormal(dir)
            te:SetMagnitude(1)
            te:SetScale(0.5)
            util.Effect("ElectricSpark", te)
        end)
    end

    -- Set final position
    self:SetPos(finalPos)
    self:FaceEnemy()

    -- Arrival sparks
    local ed2 = EffectData()
    ed2:SetOrigin(finalPos + Vector(0, 0, 20))
    ed2:SetNormal(Vector(0, 0, 1))
    ed2:SetMagnitude(3)
    ed2:SetScale(1.5)
    util.Effect("ElectricSpark", ed2)

    -- Ground dust on landing
    local ed3 = EffectData()
    ed3:SetOrigin(finalPos)
    ed3:SetScale(8)
    util.Effect("ThumperDust", ed3)

    -- Screen shake for nearby players
    util.ScreenShake(finalPos, 3, 10, 0.2, 250)

    -- Landing whoosh
    self:EmitSound("npc/scanner/scanner_nearmiss2.wav", 70, math.random(80, 100))

    -- Play a dodge animation, cycling through the list based on hop index
    local anims = self.DashDodgeAnims
    local animIdx = ((hopIndex - 1) % #anims) + 1
    self:VJ_ACT_PLAYACTIVITY(anims[animIdx], true, false, false)

    return true
end

----------------------------------------------------------------
-- Ground-snap a position
function ENT:SnapToGround(pos)
    local safe, safePos = self:IsTeleportSpotSafe(pos)
    if safe then return safePos end

    local offsets = {
        Vector(24, 0, 0), Vector(-24, 0, 0), Vector(0, 24, 0), Vector(0, -24, 0),
        Vector(24, 24, 0), Vector(24, -24, 0), Vector(-24, 24, 0), Vector(-24, -24, 0),
        Vector(48, 0, 0), Vector(-48, 0, 0), Vector(0, 48, 0), Vector(0, -48, 0),
    }

    for _, offset in ipairs(offsets) do
        local ok, adjusted = self:IsTeleportSpotSafe(pos + offset)
        if ok then
            return adjusted
        end
    end

    return nil
end

----------------------------------------------------------------
-- Perform a blink-dash only if destination is inside jump range
function ENT:DoTeleport()
    if CurTime() < self.NextTeleport then return end
    if self.DodgeVulnerable then return end
    if self.IsDashing then return end
    self.NextTeleport = CurTime() + math.Rand(self.DodgeCooldown.min, self.DodgeCooldown.max)

    timer.Simple(0.05, function()
        if not IsValid(self) then return end
        local dest = self:FindTeleportDestination()
        if not dest then return end

        local finalPos = self:SnapToGround(dest)
        if not finalPos then return end
        local startPos = self:GetPos()
        local totalDist = startPos:Distance(finalPos)
        local maxHopDist = self.TeleportJumpRange or 350

        if totalDist > maxHopDist then return end

        self:DoSingleDash(startPos, finalPos, 1)
    end)
end

----------------------------------------------------------------
-- Find a short-range sideways dodge position away from the damage source
function ENT:FindDodgeDestination(dmgPos)
    local myPos = self:GetPos()
    local toAttacker = (dmgPos - myPos)
    toAttacker.z = 0
    toAttacker:Normalize()

    -- Perpendicular directions (left and right of incoming fire)
    local right = Vector(-toAttacker.y, toAttacker.x, 0)
    local left  = Vector(toAttacker.y, -toAttacker.x, 0)

    -- Also allow dodging backward-diagonals
    local backRight = (-toAttacker + right):GetNormalized()
    local backLeft  = (-toAttacker + left):GetNormalized()

    local dirs = { right, left, backRight, backLeft }

    -- Shuffle so dodge direction varies
    for i = #dirs, 2, -1 do
        local j = math.random(i)
        dirs[i], dirs[j] = dirs[j], dirs[i]
    end

    local dist = math.Rand(self.DodgeDistance.min, self.DodgeDistance.max)
    local myCenter = myPos + self:OBBCenter()
    local hullMins = self:OBBMins()
    local hullMaxs = self:OBBMaxs()

    for _, dir in ipairs(dirs) do
        -- Check if path is clear using the actual NPC hull
        local tr = util.TraceHull({
            start  = myCenter,
            endpos = myCenter + dir * dist,
            mins   = Vector(hullMins.x, hullMins.y, hullMins.z - self:OBBCenter().z),
            maxs   = Vector(hullMaxs.x, hullMaxs.y, hullMaxs.z - self:OBBCenter().z),
            filter = self,
            mask   = MASK_NPCSOLID
        })
        if not tr.StartSolid and (not tr.Hit or tr.Fraction > 0.8) then
            local candidate = myPos + dir * (dist * tr.Fraction)
            -- Reject candidates whose origin is inside solid before tracing for ground.
            if bit.band(util.PointContents(candidate + Vector(0, 0, 4)), CONTENTS_SOLID) == 0 then
                -- Ground snap
                local ground = util.TraceHull({
                    start  = candidate + Vector(0, 0, 50),
                    endpos = candidate - Vector(0, 0, 300),
                    mins   = Vector(hullMins.x, hullMins.y, 0),
                    maxs   = Vector(hullMaxs.x, hullMaxs.y, 1),
                    filter = self,
                    mask   = MASK_NPCSOLID_BRUSHONLY
                })
                if ground.Hit and not ground.StartSolid and not ground.HitSky then
                    local safe, safePos = self:IsTeleportSpotSafe(ground.HitPos)
                    if safe then
                        return safePos
                    end
                end
            end
        end
    end

    return nil
end

----------------------------------------------------------------
-- Perform a reactive dodge with the same speed effects
function ENT:DoDodge(dmgPos, freeCharge)
    -- Cannot dodge while in vulnerable lockout
    if self.DodgeVulnerable then return false end

    -- Refresh charges if the dodge window has elapsed (still has charges left)
    if CurTime() - self.DodgeWindowStart >= self.DodgeWindow then
        self.DodgeChargesLeft = self.DodgeCharges
        self.DodgeWindowStart = CurTime()
    end

    if self.DodgeChargesLeft <= 0 then return false end

    local dest = self:FindDodgeDestination(dmgPos)
    if not dest then return false end

    local safeDest = self:SnapToGround(dest)
    if not safeDest then return false end
    dest = safeDest

    -- Final re-check immediately before applying SetPos.
    local recheck, rechecked = self:IsTeleportSpotSafe(dest)
    if not recheck then return false end
    dest = rechecked

    -- Only consume a charge if this isn't a free dodge
    if not freeCharge then
        self.DodgeChargesLeft = self.DodgeChargesLeft - 1

        -- Signal vulnerability when last charge is spent
        if self.DodgeChargesLeft <= 0 then
            self:OnDodgesExhausted()
        end
    end

    local startPos = self:GetPos()
    local startAng = self:GetAngles()
    local seq = self:GetSequence()
    local cycle = self:GetCycle()

    -- Departure sparks
    local ed = EffectData()
    ed:SetOrigin(startPos + Vector(0, 0, 30))
    ed:SetNormal(Vector(0, 0, 1))
    ed:SetMagnitude(2)
    ed:SetScale(1)
    util.Effect("ElectricSpark", ed)

    self:EmitSound("npc/scanner/scanner_nearmiss1.wav", 75, math.random(110, 140))

    -- Afterimage ghosts along the dodge path
    self:SpawnAfterimages(startPos, dest, startAng, seq, cycle)

    -- Spark trail along the dodge path
    local dir = (dest - startPos):GetNormalized()
    for i = 1, 2 do
        local frac = i / 3
        local sparkPos = LerpVector(frac, startPos, dest) + Vector(0, 0, 30)
        timer.Simple(frac * 0.05, function()
            local te = EffectData()
            te:SetOrigin(sparkPos)
            te:SetNormal(dir)
            te:SetMagnitude(1)
            te:SetScale(0.5)
            util.Effect("ElectricSpark", te)
        end)
    end

    -- Move instantly
    self:SetPos(dest)
    self:FaceEnemy()

    -- Play lean-wall exit animation matching dodge direction
    local dodgeDir = (dest - startPos):GetNormalized()
    local rightDot = self:GetRight():Dot(dodgeDir)
    if rightDot >= 0 then
        local rightAnims = {
            "leanwall_right_exit",
            "leanwall_CrouchLeft_A_exit",
            "leanwall_CrouchLeft_B_exit",
            "leanwall_CrouchLeft_C_exit",
            "leanwall_Left_exit",
            "leanwall_Left_B_exit"
        }
        self:VJ_ACT_PLAYACTIVITY(rightAnims[math.random(#rightAnims)], true, false, false)
    else
        local leftAnims = {
            "leanwall_right_exit",
            "leanwall_CrouchLeft_A_exit",
            "leanwall_CrouchLeft_B_exit",
            "leanwall_CrouchLeft_C_exit",
            "leanwall_Left_exit",
            "leanwall_Left_B_exit"
        }
        self:VJ_ACT_PLAYACTIVITY(leftAnims[math.random(#leftAnims)], true, false, false)
    end

    -- Arrival sparks
    local ed2 = EffectData()
    ed2:SetOrigin(dest + Vector(0, 0, 20))
    ed2:SetNormal(Vector(0, 0, 1))
    ed2:SetMagnitude(2)
    ed2:SetScale(1)
    util.Effect("ElectricSpark", ed2)

    return true
end

----------------------------------------------------------------
-- React to incoming damage: dodge bullets & projectiles, not explosions
function ENT:CustomOnTakeDamage_BeforeDamage(dmginfo, hitgroup)
    -- Never dodge explosions
    if dmginfo:IsDamageType(DMG_BLAST) or dmginfo:IsDamageType(DMG_BURN) then return end

    -- Only dodge bullets and projectile-type damage
    local validDmg = dmginfo:IsDamageType(DMG_BULLET)
        or dmginfo:IsDamageType(DMG_BUCKSHOT)
        or dmginfo:IsDamageType(DMG_SNIPER)
        or dmginfo:IsDamageType(DMG_AIRBOAT)
        or (IsValid(dmginfo:GetInflictor()) and dmginfo:GetInflictor():GetClass() == "crossbow_bolt")
    if not validDmg then return end

    -- Roll the dodge chance
    if math.random() > self.DodgeChance then return end

    -- Determine where the attack came from
    local attacker = dmginfo:GetAttacker()
    local dmgPos = IsValid(attacker) and attacker:GetPos() or dmginfo:GetDamagePosition()

    -- NPC attackers have a 75% chance to not consume a dodge charge
    local freeCharge = false
    if IsValid(attacker) and attacker:IsNPC() and math.random() < 0.75 then
        freeCharge = true
    end

    if self:DoDodge(dmgPos, freeCharge) then
        -- Nullify the damage on successful dodge
        dmginfo:SetDamage(0)
        dmginfo:ScaleDamage(0)
        return true
    end
end

----------------------------------------------------------------
-- Throttled blink-dodge in your think
function ENT:SoldierThink()
    -- Stuck-in-geometry check: if our center is inside solid, escape to a valid node
    if not self.NextStuckCheck or CurTime() >= self.NextStuckCheck then
        self.NextStuckCheck = CurTime() + 0.5
        local center = self:GetPos() + self:OBBCenter()
        if util.IsInWorld(center) == false or bit.band(util.PointContents(center), CONTENTS_SOLID) ~= 0 then
            local rescuePos = nil

            -- Try nodegraph: find nearest walkable ground node
            if Nodegraph and Nodegraph:Exists() then
                local nearNode = Nodegraph:GetNearestNode(self:GetPos(), Nodegraph.NODE_TYPE_GROUND)
                if nearNode then
                    rescuePos = self:SnapToGround(nearNode.pos)
                end
            end

            -- Fallback: trace straight down from high above
            if not rescuePos then
                local tr = util.TraceHull({
                    start  = self:GetPos() + Vector(0, 0, 500),
                    endpos = self:GetPos() - Vector(0, 0, 2000),
                    mins   = Vector(-16, -16, 0),
                    maxs   = Vector(16, 16, 64),
                    filter = self,
                    mask   = MASK_NPCSOLID_BRUSHONLY
                })
                if tr.Hit then rescuePos = self:SnapToGround(tr.HitPos) end
            end

            if rescuePos then
                self:SetPos(rescuePos)
            end
        end
    end

    -- Vulnerability recovery and venting run regardless of enemy state
    if self.DodgeVulnerable then
        -- Check if vulnerability period has ended
        if CurTime() >= self.VulnerableUntil then
            self.DodgeChargesLeft = self.DodgeCharges
            self.DodgeWindowStart = CurTime()
            self:OnDodgesRecharged()
        end

        -- Continuous venting while vulnerable: steam + sparks
        if self.DodgeVulnerable and CurTime() >= (self.NextVulnVent or 0) then
            self.NextVulnVent = CurTime() + 0.25
            local pos = self:GetPos() + self:OBBCenter()

            -- Big steam plume venting upward
            local steam = EffectData()
            steam:SetOrigin(pos + VectorRand() * 10)
            steam:SetNormal(Vector(0, 0, 1))
            steam:SetScale(12)
            util.Effect("Steam", steam)

            -- Side steam jets
            local sideDir = (math.random() > 0.5) and self:GetRight() or -self:GetRight()
            local sideSteam = EffectData()
            sideSteam:SetOrigin(pos + sideDir * 10)
            sideSteam:SetNormal(sideDir)
            sideSteam:SetScale(8)
            util.Effect("Steam", sideSteam)

            -- Sparks every other vent
            if math.random() > 0.4 then
                local spark = EffectData()
                spark:SetOrigin(pos + VectorRand() * 12)
                spark:SetNormal(VectorRand():GetNormalized())
                spark:SetMagnitude(2)
                spark:SetScale(1)
                util.Effect("ElectricSpark", spark)
            end
        end
    end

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
