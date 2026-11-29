-- Shared, server-side flight controller for the two SF dropships.
-- Original unit lists and crash effects remain in each entity's init.lua.
local Patrol = {}

local function CopyVector(v)
    return Vector(v.x, v.y, v.z)
end

local function TraceFlight(ship, from, to)
    return util.TraceHull({
        start = from, endpos = to, filter = ship, mask = MASK_NPCSOLID,
        mins = ship.PatrolHullMins, maxs = ship.PatrolHullMaxs
    })
end

function Patrol.ClearPoint(ship, pos)
    if not util.IsInWorld(pos) then return false end
    local tr = TraceFlight(ship, pos, pos)
    return not tr.Hit and not tr.StartSolid and not tr.AllSolid
end

local function ClearRoute(ship, from, to)
    if not Patrol.ClearPoint(ship, to) then return false end
    local tr = TraceFlight(ship, from, to)
    return not tr.Hit and not tr.StartSolid and not tr.AllSolid
end

local function AirPoint(ship, ground)
    -- Try lower/higher cruise levels when terrain or a ceiling blocks the default.
    for _, scale in ipairs({1, 0.75, 1.25, 0.5, 0.3}) do
        local pos = ground + Vector(0, 0, ship.Height * scale)
        if Patrol.ClearPoint(ship, pos) then return pos end
    end
end

function Patrol.IsEnemy(ship, ent)
    if not IsValid(ent) or ent == ship or ent == ship:GetOwner() then return false end
    if not (ent:IsNPC() or ent:IsPlayer() or ent:IsNextBot()) then return false end
    if ent:Health() <= 0 or ent.Dead or ent.Destroyed then return false end
    if ent:IsPlayer() then
        if not ent:Alive() then return false end
        local ignore = GetConVar("ai_ignoreplayers")
        local allied = GetConVar("vj_gfl_allysf")
        if (ignore and ignore:GetBool()) or (allied and allied:GetBool()) then return false end
        if ship.PlayerFriendly then return false end
    end
    -- Newly spawned allies can precede the base's next relationship update.
    local ourClasses = istable(ship.VJ_NPC_Class) and ship.VJ_NPC_Class or {}
    local theirClasses = istable(ent.VJ_NPC_Class) and ent.VJ_NPC_Class or {}
    for _, ours in ipairs(ourClasses) do
        for _, theirs in ipairs(theirClasses) do
            if ours == theirs then return false end
        end
    end
    local disposition
    if ship.CheckRelationship then disposition = ship:CheckRelationship(ent) end
    if disposition == nil then disposition = ship:Disposition(ent) end
    if disposition == D_LI then return false end
    return disposition == D_HT or ship:GetEnemy() == ent
end

function Patrol.UpdateEnemy(ship, now)
    if now < ship.NextPatrolScanT then return end
    ship.NextPatrolScanT = now + ship.PatrolScanInterval
    local best, bestDistance
    for _, ent in ipairs(ents.GetAll()) do
        if Patrol.IsEnemy(ship, ent) then
            local dist = ship:GetPos():DistToSqr(ent:GetPos())
            -- Hysteresis avoids switching back and forth between nearby enemies.
            if ent == ship.PatrolEnemy then dist = dist * 0.75 end
            if not bestDistance or dist < bestDistance then
                best, bestDistance = ent, dist
            end
        end
    end
    ship.PatrolEnemy = best
    if IsValid(best) then
        local center = CopyVector(best:GetPos())
        if center:DistToSqr(ship.PatrolCenter) > 400 * 400 then ship.PatrolWaypoint = nil end
        ship.PatrolCenter = center
    end
    -- Keep this target separate from VJ's attack/flee schedules. With no enemy,
    -- retain the last patrol area (initial drop zone if none has been found).
end

function Patrol.PickWaypoint(ship)
    local current = ship:GetPos()
    local center = ship.PatrolCenter
    local angle = (current - center):Angle().y
    for _, scale in ipairs({1, 0.65, 0.35}) do
        for _, offset in ipairs({50, 90, 140, 180, 230, 280, 330}) do
            local rad = math.rad(angle + offset * ship.PatrolOrbitSign)
            local ground = center + Vector(math.cos(rad), math.sin(rad), 0) * ship.PatrolRadius * scale
            local pos = AirPoint(ship, ground)
            if pos and ClearRoute(ship, current, pos) then return pos end
        end
    end
    -- Local detours when the enemy's area cannot be reached on a straight segment.
    local yaw = ship:GetAngles().y
    for _, rise in ipairs({0, 250, -150}) do
        for _, offset in ipairs({45, -45, 90, -90, 135, -135, 180, 0}) do
            local rad = math.rad(yaw + offset)
            local pos = current + Vector(math.cos(rad) * 700, math.sin(rad) * 700, rise)
            if ClearRoute(ship, current, pos) then return pos end
        end
    end
    -- No safe route: hold position and retry; never teleport through the wall.
end

local function FindAirspace(ship)
    local target = AirPoint(ship, ship.DropPos)
    -- A marker may be close to the map edge: fit the whole aircraft nearby.
    if not target then
        for _, distance in ipairs({300, 650, 1200, 2000}) do
            for i = 0, 7 do
                local rad = i * math.pi / 4
                target = AirPoint(ship, ship.DropPos + Vector(math.cos(rad), math.sin(rad), 0) * distance)
                if target then break end
            end
            if target then break end
        end
    end
    return target
end

local function PlaceAircraft(ship)
    local target = FindAirspace(ship)
    if not target and not ship.ReducedFlightHull then
        -- Animated bounds can include the full wing sweep. Do not let oversized
        -- visual bounds disable payloads. Still trace a compact navigation hull.
        ship.PatrolHullMins = Vector(-48, -48, -24)
        ship.PatrolHullMaxs = Vector(48, 48, 64)
        ship.ReducedFlightHull = true
        target = FindAirspace(ship)
    end
    ship.WaitingForAirspace = not target
    ship.NextAirspaceRetryT = CurTime() + 2
    if target then
        ship.FlightPhase = ship.HasDropped and "patrol" or "approach"
        ship.ApproachPoint = target
        local requestedStart = target - ship.FlightDir * ship.SpawnDistance
        local tr = TraceFlight(ship, target, requestedStart)
        local start = requestedStart
        if tr.Hit then start = tr.HitPos + ship.FlightDir * 40 end
        if not Patrol.ClearPoint(ship, start) then start = target end
        ship:SetPos(start)
    else
        ship.FlightPhase = "patrol"
        if not ship.HasDropped then ship.NextDropT = CurTime() end
    end
end

function Patrol.Initialize(ship)
    ship.PatrolCenter = CopyVector(ship.DropPos)
    ship.PatrolEnemy = nil
    ship.NextPatrolScanT = 0
    ship.NextPatrolWaypointT = 0
    ship.NextDropT = math.huge
    ship.NextDropRetryT = 0
    ship.LastFlightT = CurTime()
    ship.Dropping = false
    ship.CompletedDrops = 0
    ship.LastDropCount = 0
    if ship.GFLDropSinglePass then
        ship.ApproachPoint = ship.DropPos + Vector(0, 0, ship.Height)
        ship.StartPos = ship.ApproachPoint - ship.FlightDir * ship.SpawnDistance
        ship.EndPos = ship.ApproachPoint + ship.FlightDir * ship.ExitDistance
        ship.FlightPhase = "approach"
        ship:SetPos(ship.StartPos)
    else
        ship.PatrolOrbitSign = math.random(0, 1) == 0 and -1 or 1
        local mins, maxs = ship:GetModelBounds()
        local x = math.max(math.abs(mins.x), math.abs(maxs.x))
        local y = math.max(math.abs(mins.y), math.abs(maxs.y))
        local radius = math.max(40, math.sqrt(x * x + y * y)) + 12
        ship.PatrolHullMins = Vector(-radius, -radius, mins.z - 12)
        ship.PatrolHullMaxs = Vector(radius, radius, maxs.z + 12)
        PlaceAircraft(ship)
    end
    ship.GFLPatrolInitialized = true
end

function Patrol.MoveTo(ship, pos, speed, dt)
    local current = ship:GetPos()
    local delta = pos - current
    local dist = delta:Length()
    if dist <= 1 then return true end
    local desired = delta / dist
    local direction = desired
    if ship.FlightPhase == "patrol" and dist > 160 then
        direction = LerpVector(math.min(1, dt * 3), ship.FlightDir, desired)
        direction:Normalize()
    end
    local step = math.min(speed * dt, dist)
    local nextPos = current + direction * step
    if not ClearRoute(ship, current, nextPos) then return false end
    ship:SetPos(nextPos)
    ship.FlightDir = direction
    local ang = direction:Angle()
    ang.p, ang.r = 0, 0
    ship:SetAngles(ang)
    return true
end

-- Prefer clear separated positions; fall back to the original ground-trace
-- placement if conservative hulls reject them. Never cancel an entire squad
-- solely because one slot is obstructed.
function Patrol.PlanDrop(ship, count, radius, height)
    local positions, fallback = {}, {}
    local origin = ship:GetPos() + ship:GetForward() * 180
    local spacing = radius * 2 + 32
    for ring = 0, 4 do
        local samples = ring == 0 and 1 or ring * 8
        for i = 1, samples do
            local rad = i / samples * math.pi * 2
            local air = origin + Vector(math.cos(rad), math.sin(rad), 0) * spacing * ring
            local tr = util.TraceLine({start = air, endpos = air - Vector(0, 0, 5000),
                filter = ship, mask = MASK_NPCSOLID})
            if tr.Hit and not tr.HitSky and not tr.StartSolid then
                local ground = tr.HitPos + Vector(0, 0, 10)
                local free = util.IsInWorld(ground)
                for _, other in ipairs(positions) do
                    if other:DistToSqr(ground) < spacing * spacing * 0.95 then free = false; break end
                end
                if free then
                    fallback[#fallback + 1] = ground
                    local hull = util.TraceHull({start = ground, endpos = ground, filter = ship,
                        mask = MASK_NPCSOLID, mins = Vector(-radius, -radius, 0),
                        maxs = Vector(radius, radius, height)})
                    if not hull.Hit and not hull.StartSolid and not hull.AllSolid then
                        positions[#positions + 1] = ground
                        if #positions == count then return positions end
                    end
                end
            end
        end
    end
    for _, ground in ipairs(fallback) do
        local free = true
        for _, other in ipairs(positions) do
            if other:DistToSqr(ground) < spacing * spacing * 0.95 then free = false; break end
        end
        if free then
            positions[#positions + 1] = ground
            if #positions == count then return positions end
        end
    end
    if #positions > 0 then return positions end
end

function Patrol.ReportFailure(ship, reason)
    ship.LastDropError = reason
    if CurTime() < (ship.NextDropWarningT or 0) then return end
    ship.NextDropWarningT = CurTime() + 30
    ErrorNoHalt("[SF Dropships r3] " .. ship:GetClass() .. ": " .. tostring(reason) .. "\n")
end

function Patrol.FailDrop(ship, reason)
    ship.Dropping = false
    ship.HasDropped = false
    ship.LastDropCount = 0
    ship.NextDropRetryT = CurTime() + 5
    Patrol.ReportFailure(ship, reason)
    if ship.GFLDropSinglePass then
        ship.FlightPhase = "exit"
        ship.NextDropT = math.huge
    end
end

function Patrol.SpawnPayload(ship, class, pos, ang, enemy, velocity)
    local ent = ents.Create(class)
    if not IsValid(ent) then
        Patrol.ReportFailure(ship, "ents.Create failed: " .. tostring(class))
        return nil
    end
    local success, err = pcall(function()
        ent:SetPos(pos)
        ent:SetAngles(ang)
        ent:Spawn()
        if IsValid(ent) then ent:Activate() end
    end)
    if not success or not IsValid(ent) then
        if IsValid(ent) then SafeRemoveEntity(ent) end
        Patrol.ReportFailure(ship, "Spawn failed: " .. tostring(class) .. " / " .. tostring(err or "entity removed during Spawn"))
        return nil
    end
    if IsValid(enemy) and ent.SetEnemy then ent:SetEnemy(enemy) end
    if velocity and ent.SetVelocity then ent:SetVelocity(velocity) end
    return ent
end

function Patrol.CompleteDrop(ship, count)
    ship.Dropping = false
    ship.HasDropped = true
    ship.LastDropCount = count
    ship.CompletedDrops = (ship.CompletedDrops or 0) + 1
    ship.LastDropError = nil
    if ship.GFLDropSinglePass then
        ship.FlightPhase = "exit"
        ship.NextDropT = math.huge
        ship.NextDropRetryT = 0
        return
    end
    ship.FlightPhase = "patrol"
    ship.NextDropT = CurTime() + ship.DropInterval
    ship.NextDropRetryT = 0
    ship.PatrolWaypoint = nil
    ship.NextPatrolWaypointT = 0
end

function Patrol.MoveSinglePass(ship, pos)
    local current = ship:GetPos()
    local delta = pos - current
    local distance = delta:Length()
    if distance <= 1 then return end
    local direction = delta / distance
    ship:SetPos(current + direction * math.min(ship.FlySpeed * FrameTime(), distance))
    local ang = direction:Angle()
    ang.p, ang.r = 0, 0
    ship:SetAngles(ang)
end

function Patrol.SinglePassThink(ship)
    if ship.FlightPhase == "approach" then
        Patrol.MoveSinglePass(ship, ship.ApproachPoint)
        if ship:GetPos():Distance(ship.ApproachPoint) <= ship.DropDistance then
            ship:DoDrop()
        end
    elseif ship.FlightPhase == "exit" then
        Patrol.MoveSinglePass(ship, ship.EndPos)
        if ship:GetPos():Distance(ship.DropPos) > ship.ExitDistance then
            ship:SafeSelfDestruct()
        end
    end
end

function Patrol.Think(ship)
    if ship.GFLDropSinglePass then
        Patrol.SinglePassThink(ship)
        return
    end
    local now = CurTime()
    if ship.WaitingForAirspace then
        -- Navigation failure must not disable payloads or reset their clock.
        if not ship.Dropping and now >= ship.NextDropT and now >= ship.NextDropRetryT then
            ship.HasDropped = false
            ship:DoDrop()
        end
        if now >= ship.NextAirspaceRetryT then PlaceAircraft(ship) end
        ship.LastFlightT = now
        return
    end
    local dt = math.Clamp(now - ship.LastFlightT, 0, 0.1)
    ship.LastFlightT = now
    if ship.FlightPhase == "approach" and ship.ApproachPoint then
        local moved = Patrol.MoveTo(ship, ship.ApproachPoint, ship.FlySpeed, dt)
        if ship:GetPos():Distance(ship.ApproachPoint) <= ship.DropDistance then
            ship:DoDrop()
            if not ship.HasDropped then
                ship.FlightPhase = "patrol"
                ship.NextDropT = now
            end
        elseif not moved then
            ship.FlightPhase = "patrol"
            ship.NextDropT = now
        end
        return
    end
    if not ship.Dropping and now >= ship.NextDropT and now >= ship.NextDropRetryT then
        ship.HasDropped = false
        ship:DoDrop()
        if not ship.HasDropped and not ship.Dropping then ship.NextDropRetryT = now + 5 end
    end
    Patrol.UpdateEnemy(ship, now)
    local waypoint = ship.PatrolWaypoint
    if waypoint and ship:GetPos():Distance(waypoint) < 150 then
        ship.PatrolWaypoint = nil
        ship.NextPatrolWaypointT = 0
    end
    if not ship.PatrolWaypoint and now >= ship.NextPatrolWaypointT then
        ship.PatrolWaypoint = Patrol.PickWaypoint(ship)
        ship.NextPatrolWaypointT = now + 2
    end
    if ship.PatrolWaypoint then
        if not Patrol.MoveTo(ship, ship.PatrolWaypoint, ship.PatrolSpeed, dt) then
            ship.PatrolWaypoint = nil
            ship.NextPatrolWaypointT = now + 0.5
        end
    end
end

if concommand and concommand.Add then
    concommand.Add("sf_dropship_status", function(ply)
        if IsValid(ply) and not ply:IsAdmin() then return end
        local function Output(line)
            if IsValid(ply) then ply:PrintMessage(HUD_PRINTCONSOLE, line .. "\n")
            else print(line) end
        end
        Output("[SF Dropships r3] loaded; reporting aircraft state")
        local found = 0
        for _, ship in ipairs(ents.GetAll()) do
            local class = ship:GetClass()
            if class == "npc_vj_sf_transport_drop" or class == "npc_vj_sf_infantry_drop" then
                found = found + 1
                local due = ship.NextDropT
                local seconds = due and due ~= math.huge and math.max(0, math.ceil(due - CurTime())) or "none"
                Output(class .. " mode=" .. (ship.GFLDropSinglePass and "single-pass" or "patrol")
                    .. " initialized=" .. tostring(ship.GFLPatrolInitialized)
                    .. " phase=" .. tostring(ship.FlightPhase)
                    .. " dropping=" .. tostring(ship.Dropping)
                    .. " waves=" .. tostring(ship.CompletedDrops or 0)
                    .. " last_units=" .. tostring(ship.LastDropCount or 0)
                    .. " next_seconds=" .. tostring(seconds)
                    .. " waiting_airspace=" .. tostring(ship.WaitingForAirspace)
                    .. " last_error=" .. tostring(ship.LastDropError or "none"))
            end
        end
        if found == 0 then Output("No Transport Drop / Infantry Drop entities found.") end
    end)
end

return Patrol
