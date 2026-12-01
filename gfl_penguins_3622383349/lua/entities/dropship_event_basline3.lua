-- lua/entities/sent_dropship_event.lua
AddCSLuaFile()
ENT.Type                = "anim"
ENT.Base                = "base_anim"
ENT.PrintName           = "Dropship Event Controller"

-- Dropship movement/config
ENT.DropshipModel       = "models/gfl2otherprops/s_slg_transportplane_g01a.mdl"
ENT.DropshipSpeed       = 2800          -- units/sec
ENT.MinSpeed            = 200           -- units/sec when decelerating or departing
ENT.FadeInTime          = 3             -- seconds to fade in
ENT.HoverHeight         = 300           -- hover height above landing spot
ENT.SpawnHeight         = 8000          -- starting altitude
ENT.ExcludeAngle        = 60            -- cone above landing to exclude
ENT.DecelDistance       = 2000          -- distance to start decelerating
ENT.LandingSpot         = nil
ENT.EntHealth           = 100000
ENT.VJ_NPC_Class        = {"CLASS_RUSSIAN_ULTRANATIONALIST","CLASS_CIS"}

-- Soldier spawn/config (rappelling removed)
ENT.SoldierCount        = 5
ENT.SoldierClasses      = {
  "npc_vj_night_soldier1",
  "npc_vj_night_soldier1",
  "npc_vj_night_soldier1",
}

-- Timing
ENT.LingerTime          = 10            -- time to wait before departure
ENT.FadeOutTime         = 5             -- seconds to fade away

ENT.SmokeSys = nil

-- how long between each NPC spawn
ENT.spawnInterval = 1

-- five exact offsets (in ship-local space) you want:
ENT.fixedOffsets = {
  Vector(160,   0,   0),  -- dead center front
  Vector(135, 35,   0),  -- front-right
  Vector(135, -35,  0),  -- front-left
  Vector(95,  35,   0),  -- mid-right
  Vector(95, -35,   0),  -- mid-left
}

ENT.EngineSound = nil
ENT.EnginePhase = nil

if SERVER then

  function ENT:SpawnSoldier(offset)
    -- compute a horizontal origin for this soldier
    local baseXY = Vector(self.LandingSpot.x + offset.x,
                          self.LandingSpot.y + offset.y,
                          self.LandingSpot.z + offset.z + 50)

    -- 1) Trace down from high above that XY to find the real ground
    -- Define a hull roughly the size of a Combine soldier
    local hullMins = Vector(-20, -20,   0)
    local hullMaxs = Vector( 20,  20,  72)

    -- Trace from high above straight down
    local traceStart = baseXY 
    local traceEnd   = baseXY - Vector(0, 0, 20000)

    local trGround = util.TraceHull({
        start   = traceStart,
        endpos  = traceEnd,
        mins    = hullMins,
        maxs    = hullMaxs,
        mask    = MASK_NPCWORLDSTATIC,
        filter  = self,            -- ignore the dropship itself
    })
    local groundPos = trGround.Hit and trGround.HitPos + Vector(0,0,10)
                         or (baseXY + Vector(0,0,5))  -- fallback

    -- 2) anchor at the dropship's Z but same XY
    local anchorPos = Vector(baseXY.x, baseXY.y, self:GetPos().z)

    -- now face the real ground point
    local faceAng = (groundPos - anchorPos):Angle()
    faceAng.p, faceAng.r = 0, 0

    -- 3) spawn & setup NPC as before
    local class = self.SoldierClasses[math.random(#self.SoldierClasses)]
    local npc   = ents.Create(class)
    if not IsValid(npc) then return end

    npc:SetPos(anchorPos)
    npc:SetAngles(faceAng)
    npc:Spawn()
    npc:Activate()

    -- 3) Give their default VJ weapon
    local defaultWeapons = {
      ["npc_vj_night_soldier1"]       = "weapon_vj_smg_fear",
      ["npc_vj_night_soldier1"] = "weapon_vj_smg_fear",
      ["npc_vj_night_soldier1"]    = "weapon_vj_smg_fear",
    }
    local wep = defaultWeapons[class]
    if wep then npc:Give(wep) end

    -- 4) Freeze them in place & keep collisions enabled
    npc:SetMoveType(MOVETYPE_NONE)
    npc:SetSolid(SOLID_BBOX)                    -- or SOLID_VPHYSICS
    npc:SetCollisionGroup(COLLISION_GROUP_NPC) -- ensures NPC-like collision rules
    npc:DrawShadow(false)
    npc:SetNPCState(NPC_STATE_SCRIPT)

    npc:SetState(VJ_STATE_ONLY_ANIMATION_NOATTACK)
    npc:SetEnemy(nil)

    -- freeze their physics object so they stay exactly where you put them
    local phys0 = npc:GetPhysicsObject()
    if IsValid(phys0) then
      phys0:EnableMotion(false)
    end

    -- 5) Play a one-off “Rappel_X” anim, capture its duration
    local choices = {"Rappel_b","Rappel_c","Rappel_d","Rappel_e","Rappel_f"}
    local _, animDuration = npc:PlayAnim(choices, true, false, false, 0)

    -- Calculate how long we actually want the descent to take:
    -- Use, e.g., 90% of the anim length so we finish early.
    local rappelTime   = math.max(0.01, animDuration * 0.9)
    local startTime    = CurTime()

    -- 6) Create the rope anchor (dropship side)
    local anchorEnt = ents.Create("prop_physics")
    anchorEnt:SetModel("models/props_junk/PopCan01a.mdl")
    anchorEnt:SetPos(anchorPos)
    anchorEnt:Spawn()
    anchorEnt:PhysicsInit(SOLID_VPHYSICS)
    local phA = anchorEnt:GetPhysicsObject()
    if IsValid(phA) then phA:EnableMotion(false) end
    anchorEnt:SetNoDraw(true)

    -- 7) Create the rope attach ent (will be moved each frame)
    local attachEnt = ents.Create("prop_physics")
    attachEnt:SetModel("models/props_junk/PopCan01a.mdl")
    attachEnt:SetPos(anchorPos)
    attachEnt:Spawn()
    attachEnt:PhysicsInit(SOLID_VPHYSICS)
    attachEnt:SetMoveType(MOVETYPE_NONE)
    attachEnt:SetNoDraw(true)

    -- Grab the attachment ID once
    local attID = npc:LookupAttachment("anim_attachment_LH") or 0

    -- 8) Build a full-length rope between anchorEnt and attachEnt
    local ropeLen = anchorPos:Distance(groundPos)
    constraint.Rope(
      anchorEnt, attachEnt,
      0, 0,
      vector_origin, vector_origin,
      ropeLen, 0,
      "cable/rope", 2
    )

    -- 9) Clean up rope props shortly after the anim ends
    timer.Simple(animDuration + 0.1, function()
      if IsValid(anchorEnt) then anchorEnt:Remove() end
      if IsValid(attachEnt) then attachEnt:Remove() end
    end)

    -- 10) Think hook: move NPC down **over rappelTime** instead of animDuration
    local hookName = "RappelMove_" .. npc:EntIndex()
    hook.Add("Think", hookName, function()
      if not IsValid(npc) then
        hook.Remove("Think", hookName)
        return
      end

      local elapsed = CurTime() - startTime
      -- normalize by our shorter rappelTime
      local t = math.Clamp(elapsed / rappelTime, 0, 1)

      -- move NPC straight down
      npc:SetPos(LerpVector(t, anchorPos, groundPos))
      npc:SetEnemy(nil)

      -- update rope attach point
      local att = npc:GetAttachment(attID)
      if att and att.Pos then
        attachEnt:SetPos(att.Pos)
        attachEnt:SetAngles(att.Ang)
      end

      if t >= 1 then
        -- they’ve reached the ground before the anim ends
        hook.Remove("Think", hookName)
        -- restore physics/AI
        local phys = npc:GetPhysicsObject()
        if IsValid(phys) then
          phys:EnableMotion(true)
          phys:EnableGravity(true)
        end
        npc:SetMoveType(MOVETYPE_STEP)
        npc:SetSolid(SOLID_BBOX)
        npc:DrawShadow(true)
        npc:SetNPCState(NPC_STATE_ALERT)
        npc:SetState(VJ_STATE_NONE)
      end
    end)

    -- 9') Tidy up the rope a little sooner as well
    timer.Simple(rappelTime + 0.1, function()
      if IsValid(anchorEnt) then anchorEnt:Remove() end
      if IsValid(attachEnt) then attachEnt:Remove() end
    end)

end


  ---------------------------
  -- Original Dropship Code --
  ---------------------------

  function ENT:Initialize()
    -- 1) Dropship model + physics
    self:SetModel(self.DropshipModel)
    self:DrawShadow(false)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_BBOX)
    -- tweak these vectors until they fit the ship’s shape:
    self:SetCollisionBounds( Vector(-200,-200,-50), Vector(200,200,200) )

    -- 2) invisible fade-in setup (unchanged)
    self:SetRenderMode( RENDERMODE_TRANSALPHA )
    self:SetColor( Color(255,255,255,0) )

    -- Continue original initialization
    self.Origin      = self:GetPos()
    if not self.LandingSpot then return SafeRemoveEntity(self) end

    --self.LandingSpot = self.LandingSpot - self:GetForward()*600

    local mapcenter = navmesh.GetNavAreaCount()>0 and navmesh.GetAllNavAreas()[1]:GetCenter() or self.Origin
    local edgeDir   = (mapcenter - self.Origin):GetNormalized() * -1
    local edgePos3  = self.Origin + edgeDir * self.SpawnHeight
    local raw2D     = Vector(self.Origin.x, self.Origin.y, 0)
    if self.Origin:DistToSqr(edgePos3) <= (self.SpawnHeight^2) then
      raw2D = Vector(edgePos3.x, edgePos3.y, 0)
    end
    local land2D    = Vector(self.LandingSpot.x, self.LandingSpot.y, 0)
    local toLanding2 = raw2D - land2D
    local minHoriz   = math.tan(math.rad(self.ExcludeAngle)) * self.SpawnHeight
    if toLanding2:Length() < minHoriz then
      toLanding2:Normalize()
      raw2D = land2D + toLanding2 * minHoriz
    end
    self.SpawnPos = Vector(raw2D.x, raw2D.y, self.SpawnHeight)
    self:SetPos(self.SpawnPos)

    local dir = (self.LandingSpot - self.SpawnPos)
    dir.z = 0        -- zero vertical so we only yaw
    if dir:Length() > 0 then
        local yawOnly = dir:Angle()
        self:SetAngles(Angle(0, yawOnly.y, 0))
    end

    local dirToLand = (self.LandingSpot - self.SpawnPos):GetNormalized()
    local angToLand = dirToLand:Angle()
    self:SetAngles(Angle(0, angToLand.y, 0))

    local p2      = self.LandingSpot + Vector(0,0,self.HoverHeight)
    local mid     = (self.SpawnPos + p2) * 0.5
    local sideDir = Vector(math.random(-1,1), math.random(-1,1), 0)
    if sideDir:Length()==0 then sideDir=Vector(1,0,0) end; sideDir:Normalize()
    local sideOff = sideDir * math.Rand(300,600) + Vector(0,0,math.Rand(200,500))
    self.IngCtrl = mid + sideOff

    self:ComputeBezierPath(self.SpawnPos, self.IngCtrl, p2, "Ingress")
    self.PathIndex        = 1
    self.PitchVelocity    = 0
    self.HoverAnimStarted = false
    self.StartTime        = CurTime()
    self.State            = "fading_in"

    -- start distant engine loop on spawn
    self:EmitSound("npc/combine_gunship/dropship_engine_distant_loop1.wav", 110, math.random(85, 115))
    
    self.EnginePhase = "approach"

    -- 3) now spawn your container
    local container = ents.Create("base_anim")
    if IsValid(container) then
        container:SetModel("models/hunter/plates/plate.mdl")
        container:PhysicsInit( SOLID_VPHYSICS )
        container:SetMoveType( MOVETYPE_NONE )
        container:SetSolid( SOLID_VPHYSICS )
        container:Spawn()

        local att = self:GetAttachment(6)
        if att then
            container:SetPos(att.Pos)
            container:SetAngles(att.Ang)
        end
        container:SetParent(self, 6)
        self.Container = container
    end

  end

  function ENT:ComputeBezierPath(p0, p1, p2, key)
    local name      = key .. "PathPoints"
    local mask      = MASK_NPCWORLDSTATIC
    local hullMins  = Vector(-200, -200, -50)
    local hullMaxs  = Vector( 200,  200,  200)

    -- 1) helper: sample a quadratic Bézier [p0→cp→p2]
    local function sampleBezier(cp)
        local pts = {}
        local dist  = p0:Distance(p2)
        local steps = math.max(10, math.ceil(dist / 200))
        for i = 0, steps do
            local t = i / steps
            local u = 1 - t
            local pos = p0 * (u*u)
                      + cp * (2*u*t)
                      + p2 * (t*t)
            pts[#pts+1] = pos
        end
        return pts
    end

    -- 2) helper: check a polyline for collisions
    local function isBlocked(pts)
        for i = 1, #pts-1 do
            local tr = util.TraceHull({
                start  = pts[i],
                endpos = pts[i+1],
                mins   = hullMins,
                maxs   = hullMaxs,
                mask   = mask,
            })
            -- if we hit anything other than sky, it’s blocked
            if tr.Hit and not tr.HitSky then
                return true
            end
        end
        return false
    end

    -- 3) build a list of control-point candidates
    local candidates = {}
    table.insert(candidates, p1)  -- your original control

    local mid      = (p0 + p2) * 0.5
    local apexZ    = math.max(p0.z, p1.z, p2.z) + 200
    local radial   = 300
    for ang = 0, 315, 45 do
        local dir = Angle(0, ang, 0):Forward()
        local cp  = mid + dir * radial
        cp.z = apexZ
        table.insert(candidates, cp)
    end

    -- 4) test each candidate, pick the first collision-free path
    local bestPath = nil
    for _, cp in ipairs(candidates) do
        local pts = sampleBezier(cp)
        if not isBlocked(pts) then
            bestPath = pts
            break
        end
    end

    -- 5) fallback: if *all* were blocked, use the straight-up original
    if not bestPath then
        bestPath = sampleBezier(p1)
    end

    -- 5b) enforce initial heading
    local straightDir = (p2 - p0):GetNormalized()
    local stepSize   = p0:Distance(p2) / math.max(1, math.ceil(p0:Distance(p2)/200))
    if #bestPath >= 2 then
      bestPath[2] = p0 + straightDir * stepSize
    end

    -- 6) store the result
    self[name] = bestPath
end


  function ENT:OnLanded()
    self.State = "hovering"
    local seq = self:LookupSequence("cargo_hover")
    self:ResetSequence(seq)
    self:SetCycle(0)
    self:SetPlaybackRate(1)
  
    -- cache forward/right so all offsets are in ship-local space
    local forward  = self:GetForward()*2.5
    local right    = self:GetRight()
    local interval = math.random(1, 2)                          -- seconds between each pair

    -- stop previous loop, start onground loop
    if self.EnginePhase == "decelerating" then
      self:StopSound("npc/combine_gunship/dropship_engine_distant_loop1.wav")
      self:EmitSound("npc/combine_gunship/dropship_onground_loop1.wav", 90, math.random(85, 115))
      self.EnginePhase = "hovering"
    end

    -- SPAWN SMOKE ON ATTACHMENT 13
    -- 1) SPAWN SMOKE TRAIL
    if not IsValid(self.SmokeEnt) and IsValid(self.Container) then
      local att = self.Container:GetAttachment(13)
      if att then
        local smoke = ents.Create("env_smoketrail")
        smoke:SetKeyValue("startsize",    "140")
        smoke:SetKeyValue("endsize",      "140")
        smoke:SetKeyValue("spawnradius",  "140")
        smoke:SetKeyValue("minspeed",     "0")
        smoke:SetKeyValue("maxspeed",     "0")
        smoke:SetKeyValue("startcolor",   "255 255 255")
        smoke:SetKeyValue("endcolor",     "255 255 255")
        smoke:SetKeyValue("opacity",      "10")
        smoke:SetKeyValue("spawnrate",    "50")
        smoke:SetKeyValue("lifetime",     "2")
        smoke:SetPos(att.Pos)
        smoke:SetAngles(att.Ang)
        smoke:Spawn()
        smoke:Activate()
        smoke:SetParent(self.Container, 13)
        self.SmokeEnt = smoke
      end
    end

    -- container goes into “open_idle”
    if IsValid(self.Container) then
      local idx = self.Container:LookupSequence("open_idle") or 0
      self.Container:ResetSequence(idx)
      self.Container:SetCycle(0)
      self.Container:SetPlaybackRate(1)
    end
  
    local forward = self:GetForward()
    local right   = self:GetRight()
    local up      = self:GetUp()

    -- pick a random number of NPCs to spawn
    local numSpawns = math.random(3, 6)

    -- make a temp copy of your offsets to sample uniquely
    local available = table.Copy(self.fixedOffsets)
    local chosenOffsets = {}

    -- pick `numSpawns` offsets
    for i = 1, numSpawns do
      if #available > 0 then
        local ridx = math.random(#available)
        table.insert(chosenOffsets, available[ridx])
        table.remove(available, ridx)
      else
        -- if we ran out of uniques, just pick any at random
        table.insert(chosenOffsets, self.fixedOffsets[math.random(#self.fixedOffsets)])
      end
    end

    -- ➍ spawn at each chosen offset
    for idx, relOff in ipairs(chosenOffsets) do
      timer.Simple(self.spawnInterval * (idx - 1), function()
        if not IsValid(self) then return end
      
        local worldOff = forward * relOff.x
                       + right   * relOff.y
                       + up      * relOff.z
      
        self:SpawnSoldier(worldOff)
      end)
    end

    -- 3) CLEAN UP SMOKE after last NPC spawn
    local finishTime = 2 * (self.SoldierCount - 1)
    timer.Simple(finishTime + 0.1, function()
      if IsValid(self.SmokeEnt) then
        -- stop emitting new smoke
        self.SmokeEnt:Fire("Kill", "", 0)
        -- remove after a short delay so existing particles fade
        timer.Simple(1, function()
          if IsValid(self.SmokeEnt) then
            self.SmokeEnt:Remove()
            self.SmokeEnt = nil
          end
        end)
      end
    end)
  
    -- departure still happens after lingering
    timer.Simple(self.LingerTime, function()
      if IsValid(self) then
        self:BeginDeparture()
      end
    end)
  end

  function ENT:BeginDeparture()
    if self.State ~= "hovering" then return end
    self.State = "departing"

    -- container plays “close”
    if IsValid(self.Container) then
      local idx = self.Container:LookupSequence("close") or 0
      self.Container:ResetSequence(idx)
      self.Container:SetCycle(0)
      self.Container:SetPlaybackRate(1)
    end

    -- stop onground, restart near‐engine loop
    if self.EnginePhase == "hovering" then
      self:StopSound("npc/combine_gunship/dropship_onground_loop1.wav")
      self:EmitSound("npc/combine_gunship/dropship_engine_near_loop1.wav", 90, math.random(85, 115))
      self.EnginePhase = "departing"
    end

    local seq = self:LookupSequence("cargo_idle")
    self:ResetSequence(seq)
    self:SetCycle(0)
    self:SetPlaybackRate(1)
    local start = self:GetPos()
    local center = navmesh.GetNavAreaCount()>0 and navmesh.GetAllNavAreas()[1]:GetCenter() or self.Origin
    local edgeDir = (center - self.LandingSpot):GetNormalized() * -1
    local edge = self.LandingSpot + edgeDir * self.SpawnHeight
    local goal = edge + Vector(0,0,self.SpawnHeight)
    local mid = (start + goal) * 0.5
    local sd = Vector(math.random(-1,1), math.random(-1,1), 0)
    if sd:Length()==0 then sd = Vector(1,0,0) end; sd:Normalize()
    local off = sd * math.Rand(300,600) + Vector(0,0,math.Rand(200,500))
    self:ComputeBezierPath(start, mid+off, goal, "Depart")
    self.PathIndex = 1

    -- after 5 seconds, kick off fade-out
    timer.Simple(5, function()
      if not IsValid(self) then return end
      self.State        = "fading_out"
      self.FadeOutStart = CurTime()
    end)
  end

  function ENT:Think()
    local ct, dt = CurTime(), FrameTime()
    if self.State == "fading_in" then
      local t = math.min((ct - self.StartTime)/self.FadeInTime, 1)
      self:SetColor(Color(255,255,255, t*255))
      if t >= 1 then self.State = "moving_in" end
    elseif self.State == "moving_in" then
      local d = self:GetPos():Distance(self.LandingSpot)
      if d < self.DecelDistance and not self.HoverAnimStarted then
        local seq2 = self:LookupSequence("cargo_hover")
        self:ResetSequence(seq2)
        self:SetCycle(0)
        self:SetPlaybackRate(1)
        self.HoverAnimStarted = true

        if IsValid(self.Container) then
          local idx = self.Container:LookupSequence("open") or 0
          self.Container:ResetSequence(idx)
          self.Container:SetCycle(0)
          self.Container:SetPlaybackRate(1)
        end
        self.ContainerOpened = true

        -- on first deceleration, swap sounds
        if self.EnginePhase == "approach" then
          self:StopSound("npc/combine_gunship/dropship_engine_distant_loop1.wav")
          self:EmitSound("npc/combine_gunship/dropship_engine_near_loop1.wav", 150, math.random(85, 115))
          self.EnginePhase = "decelerating"
        end

      end
      self:FollowPath(dt, self.IngressPathPoints)
    elseif self.State == "hovering" then
      local ang = self:GetAngles()
      local err = 0 - ang.p
      local K, C = 8, 2
      self.PitchVelocity = (self.PitchVelocity + K * err * dt) / (1 + C * dt)
      local smoothPitch = ang.p + self.PitchVelocity * dt
      self:SetAngles(Angle(smoothPitch, ang.y, 0))
    elseif self.State == "departing" then
      self:FollowPath(dt, self.DepartPathPoints, true)
    elseif self.State == "fading_out" then
      -- how far through the fade are we?
      local elapsed = ct - (self.FadeOutStart or ct)
      local t       = math.min(elapsed / self.FadeOutTime, 1)
  
      -- lerp alpha from 255 → 0
      local a = math.floor(255 * (1 - t))
      self:SetColor(Color(255, 255, 255, a))

      self:StopSound("npc/combine_gunship/dropship_engine_near_loop1.wav")
      self:StopSound("npc/combine_gunship/dropship_onground_loop1.wav")
      self:StopSound("npc/combine_gunship/dropship_engine_distant_loop1.wav")
  
      if t >= 1 then
        SafeRemoveEntity(self)
        return
      end
    end

    self:FrameAdvance(dt)
    self:NextThink(ct)
    return true
  end

  function ENT:FollowPath(dt, path, fade)
    local idx = self.PathIndex
    local tgt = path[idx]
    if not tgt then
      if fade then self:Remove() else self:OnLanded() end
      return
    end
    local dir = tgt - self:GetPos()
    local dist = dir:Length()
    local dL = self:GetPos():Distance(self.LandingSpot) 
    local speed = self.DropshipSpeed
    if dL < self.DecelDistance then
      speed = Lerp(dL/self.DecelDistance, self.MinSpeed, self.DropshipSpeed)
    end
    if dist < 10 or dist <= speed * dt then
      self.PathIndex = idx + 1
    else
      self:SetPos(self:GetPos() + dir:GetNormalized() * speed * dt)
      local ang2 = self:GetAngles()
      local tgtAng2 = dir:Angle()
      local y2 = Lerp(dt * 1.5, ang2.y, tgtAng2.y)
      local pitch2 = 0
      if not fade and dL < self.DecelDistance then
        pitch2 = -75 * (dL / self.DecelDistance)
      elseif fade then
        pitch2 = 20
      end
      local err2 = pitch2 - ang2.p
      local K2, C2 = 8, 2
      self.PitchVelocity = (self.PitchVelocity + K2 * err2 * dt) / (1 + C2 * dt)
      local smooth2 = ang2.p + self.PitchVelocity * dt
      self:SetAngles(Angle(smooth2, y2, 0))
    end
  end

  -- Called whenever your dropship takes damage
  function ENT:OnTakeDamage(dmginfo)
    -- Reduce health
    if dmginfo:GetDamageType() == DMG_BLAST then 
      self.EntHealth = self.EntHealth - dmginfo:GetDamage()
    end
    
    if self.EntHealth <= 0 then
      self:ExplodeAndRagdoll(dmginfo)
    end
  end

  -- Perform explosion, damage, spawn ragdoll, remove self
  function ENT:ExplodeAndRagdoll(dmginfo)
    -- Prevent recursion
    if self.Exploded then return end
    self.Exploded = true

    self:StopSound("npc/combine_gunship/dropship_engine_near_loop1.wav")
    self:StopSound("npc/combine_gunship/dropship_onground_loop1.wav")
    self:StopSound("npc/combine_gunship/dropship_engine_distant_loop1.wav")

    local pos  = self:GetPos()
    local ang  = self:GetAngles()
    local vel  = self:GetVelocity()

    self:EmitSound("NPC_CombineGunship.Explode", 120, 100)
    ParticleEffect("vj_explosion1", self:GetPos(), Angle(0,0,0))
    local effectdata = EffectData()
    effectdata:SetOrigin(self:GetPos())
    effectdata:SetScale( 500 )
    util.Effect( "Explosion", effectdata )
    self:EmitSound( "Explo.ww2bomb", 130, 100)
    
    ParticleEffect("vj_explosion1", self.Container:GetPos(), Angle(0,0,0))
    self:CreateGibEntity("obj_vj_gib","models/container_chunk01.mdl",{BloodType = "",Pos = self.Container:GetPos(), CollideSound = {"SolidMetal.ImpactSoft"}})
    self:CreateGibEntity("obj_vj_gib","models/container_chunk02.mdl",{BloodType = "",Pos = self.Container:GetPos(), CollideSound = {"SolidMetal.ImpactSoft"}})
    self:CreateGibEntity("obj_vj_gib","models/container_chunk03.mdl",{BloodType = "",Pos = self.Container:GetPos(), CollideSound = {"SolidMetal.ImpactSoft"}})
    self:CreateGibEntity("obj_vj_gib","models/container_chunk04.mdl",{BloodType = "",Pos = self.Container:GetPos(), CollideSound = {"SolidMetal.ImpactSoft"}})
    self:CreateGibEntity("obj_vj_gib","models/container_chunk05.mdl",{BloodType = "",Pos = self.Container:GetPos(), CollideSound = {"SolidMetal.ImpactSoft"}})
    self:CreateGibEntity("obj_vj_gib","models/container_chunk01.mdl",{BloodType = "",Pos = self.Container:GetPos(), CollideSound = {"SolidMetal.ImpactSoft"}})
    self:CreateGibEntity("obj_vj_gib","models/container_chunk02.mdl",{BloodType = "",Pos = self.Container:GetPos(), CollideSound = {"SolidMetal.ImpactSoft"}})
    self:CreateGibEntity("obj_vj_gib","models/container_chunk03.mdl",{BloodType = "",Pos = self.Container:GetPos(), CollideSound = {"SolidMetal.ImpactSoft"}})
    self:CreateGibEntity("obj_vj_gib","models/container_chunk04.mdl",{BloodType = "",Pos = self.Container:GetPos(), CollideSound = {"SolidMetal.ImpactSoft"}})
    self:CreateGibEntity("obj_vj_gib","models/container_chunk05.mdl",{BloodType = "",Pos = self.Container:GetPos(), CollideSound = {"SolidMetal.ImpactSoft"}})

    -- 3) Spawn a prop_ragdoll with the same model
    local rag = ents.Create("prop_ragdoll")
    if IsValid(rag) then
      rag:SetModel(self.DropshipModel)
      rag:SetPos(pos)
      rag:SetAngles(ang)
      rag:Spawn()

      -- Copy velocity into each bone physics object
      for i=0, rag:GetPhysicsObjectCount()-1 do
        local bonePhys = rag:GetPhysicsObjectNum(i)
        if IsValid(bonePhys) then
          bonePhys:SetVelocity(vel)
        end
      end

      -- now spawn the container as its own physics prop
      if IsValid(self.Container) then
        local cpos, cang = self.Container:GetPos(), self.Container:GetAngles()
        local rag_container = ents.Create("base_anim")
        if IsValid(rag_container) then
          rag_container:SetModel(self.Container:GetModel())
          rag_container:SetPos(cpos)
          rag_container:SetAngles(cang)
          rag_container:Spawn()
          rag_container:PhysicsInit(SOLID_VPHYSICS)
          rag_container:SetMoveType(MOVETYPE_VPHYSICS)
          rag_container:SetSolid(SOLID_VPHYSICS)
          local cphys = rag_container:GetPhysicsObject()
          if IsValid(cphys) then
            cphys:SetVelocity(vel)
          end

          -- weld the container onto the ragdoll so it “rides” every bone
          -- bone 0 = world, so this simply tethers the entire prop to the ragdoll root
          --constraint.Weld(rag, rag_container, 0, 0, 0)
          rag_container:SetParent(rag)
        end
      end

      -- Optionally remove it after 30 seconds
      timer.Simple(30, function() if IsValid(rag) then rag:Remove() end end)
    end

    -- 4) Finally, remove the live dropship
    self:Remove()
  end

  function ENT:CreateGibEntity(class, models, extraOptions, customFunc)
    if !self.CanGib then return end
    local bloodType = false
    if models == "UseAlien_Small" then
      models =  PICK(gib_mdlASmall)
      bloodType = VJ.BLOOD_COLOR_YELLOW
    elseif models == "UseAlien_Big" then
      models =  PICK(gib_mdlABig)
      bloodType = VJ.BLOOD_COLOR_YELLOW
    elseif models == "UseHuman_Small" then
      models =  PICK(gib_mdlHSmall)
      bloodType = VJ.BLOOD_COLOR_RED
    elseif models == "UseHuman_Big" then
      models =  PICK(gib_mdlHBig)
      bloodType = VJ.BLOOD_COLOR_RED
    else -- Custom models
      models = PICK(models)
      if VJ.HasValue(gib_mdlAAll, models) then
        bloodType = VJ.BLOOD_COLOR_YELLOW
      end
    end
    extraOptions = extraOptions or {}
      local vel = extraOptions.Vel or Vector(math.Rand(-100, 100), math.Rand(-100, 100), math.Rand(150, 250))
      if self.SavedDmgInfo then
        local dmgForce = self.SavedDmgInfo.force / 70
        if extraOptions.Vel_ApplyDmgForce != false && extraOptions.Vel != "UseDamageForce" then -- Use both damage force AND given velocity
          vel = vel + dmgForce
        elseif extraOptions.Vel == "UseDamageForce" then -- Use damage force
          vel = dmgForce
        end
      end
      bloodType = (extraOptions.BloodType or bloodType or self.BloodColor) -- Certain entities such as the VJ Gib entity, you can use this to set its gib type
    
    local gib = ents.Create(class or "obj_vj_gib")
    gib:SetModel(models)
    gib:SetPos(extraOptions.Pos or (self:GetPos() + self:OBBCenter()))
    gib:SetAngles(extraOptions.Ang or Angle(math.Rand(-180, 180), math.Rand(-180, 180), math.Rand(-180, 180)))
    if gib:GetClass() == "obj_vj_gib" then
      gib.BloodType = bloodType
      if extraOptions.CollisionDecal != nil then
        gib.CollisionDecal = extraOptions.CollisionDecal
      elseif extraOptions.BloodDecal then -- Backwards compatibility
        gib.CollisionDecal = extraOptions.BloodDecal
      end
      if extraOptions.CollisionSound != nil then
        gib.CollisionSound = extraOptions.CollisionSound
      elseif extraOptions.CollideSound then -- Backwards compatibility
        gib.CollisionSound = extraOptions.CollideSound
      end
      //gib.BloodData = {Color = bloodType, Particle = self.BloodParticle, Decal = self.CollisionDecal} -- For eating system
    end
    gib:Spawn()
    gib:Activate()
    gib.IsVJBaseCorpse_Gib = true
    if vj_npc_gib_collision:GetInt() == 0 then gib:SetCollisionGroup(COLLISION_GROUP_DEBRIS) end
    local phys = gib:GetPhysicsObject()
    if IsValid(phys) then
      phys:AddVelocity(vel)
      phys:AddAngleVelocity(extraOptions.AngVel or Vector(math.Rand(-200, 200), math.Rand(-200, 200), math.Rand(-200, 200)))
    end
    if extraOptions.NoFade != true && vj_npc_gib_fade:GetInt() == 1 then
      if gib:GetClass() == "obj_vj_gib" then timer.Simple(vj_npc_gib_fadetime:GetInt(), function() SafeRemoveEntity(gib) end)
      elseif gib:GetClass() == "prop_ragdoll" then gib:Fire("FadeAndRemove", "", vj_npc_gib_fadetime:GetInt())
      elseif gib:GetClass() == "prop_physics" then gib:Fire("kill", "", vj_npc_gib_fadetime:GetInt()) end
    end
    if removeOnCorpseDelete then //self.Corpse:DeleteOnRemove(extraent)
      if !self.DeathCorpse_ChildEnts then self.DeathCorpse_ChildEnts = {} end -- If it doesn't exist, then create it!
      self.DeathCorpse_ChildEnts[#self.DeathCorpse_ChildEnts + 1] = gib
    end
    if (customFunc) then customFunc(gib) end
  end

end
