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
ENT.HoverHeight         = 200           -- hover height above landing spot
ENT.SpawnHeight         = 8000          -- starting altitude
ENT.ExcludeAngle        = 60            -- cone above landing to exclude
ENT.DecelDistance       = 2000          -- distance to start decelerating

-- Soldier rappel/config
ENT.SoldierCount        = 5
ENT.SpawnRadius         = 100           -- radius around landing spot
ENT.SoldierClass        = "npc_vj_night_commando"
ENT.SoldierWeapon       = "weapon_vj_laser_fear"
ENT.RappelMaxDistance   = 1200          -- max distance for ground trace
ENT.RappelMinDistance   = 20            -- min distance for ground trace

-- Timing
ENT.LingerTime          = 10            -- time to wait before departure
ENT.FadeOutTime         = 5             -- seconds to fade away

if SERVER then

  ------------------------
  -- Rappel Helper APIs --
  ------------------------

  local function GetGroundDistance(startPos, maxDistance, filter)
    local endPos = startPos - Vector(0, 0, maxDistance)
    local tr = util.TraceHull({
      start  = startPos,
      endpos = endPos,
      mins   = Vector(-10, -10, 0),
      maxs   = Vector(10, 10, 10),
      mask   = MASK_SOLID,
      filter = filter
    })
    if tr.Hit then
      return (startPos - tr.HitPos):Length(), tr.HitPos
    end
    return maxDistance, endPos
  end

  local function wblAnimateRappel(npc)
    -- 1) choose one of Rappel_b → Rappel_f
    local choices = {"Rappel_b","Rappel_c","Rappel_d","Rappel_e","Rappel_f"}
    local animName = choices[math.random(#choices)]
    local seq = npc:LookupSequence(animName)
    if seq < 0 then 
      return 0 
    end
  
    -- 2) play it at normal speed
    npc:ResetSequence(seq)
    npc:SetCycle(0)
    npc:SetPlaybackRate(1)
  
    -- 3) return how long it runs
    return npc:SequenceDuration(seq)
  end

  local function wblSmoothMove(npc, time, from, to)
    local start = CurTime()
    local hookName = "RappelMove_"..npc:EntIndex()
    hook.Add("Think", hookName, function()
      if not IsValid(npc) then hook.Remove("Think", hookName) return end
      local t = math.Clamp((CurTime()-start)/time,0,1)
      npc:SetPos(LerpVector(t*t, from, to))
      if t>=1 then hook.Remove("Think", hookName) end
    end)
  end

  local function wblBounceMove(npc, time, from, to)
    local start = CurTime()
    local hookName = "RappelBounce_"..npc:EntIndex()
    local fwd = npc:GetForward()*10
    hook.Add("Think", hookName, function()
      if not IsValid(npc) then hook.Remove("Think", hookName) return end
      local t = math.Clamp((CurTime()-start)/time,0,1)
      local base = LerpVector(t*t, from, to)
      local bounce = math.sin(t*math.pi*2)*(1-t)*5
      npc:SetPos(base + fwd*bounce)
      if t>=1 then hook.Remove("Think", hookName) end
    end)
  end

  local function wblSpawnRappelRope(npc, anchorPos, ropeLength, cleanupTime)
    -- Anchor at ship hull
    local anchor = ents.Create("prop_physics")
    anchor:SetModel("models/props_junk/PopCan01a.mdl")
    anchor:SetPos(anchorPos)
    anchor:Spawn()
    anchor:PhysicsInit(SOLID_VPHYSICS)
    local physA = anchor:GetPhysicsObject()
    if IsValid(physA) then physA:EnableMotion(false) end
    anchor:SetNoDraw(true)

    -- Attachment on NPC
    local attach = ents.Create("prop_physics")
    attach:SetModel("models/props_junk/PopCan01a.mdl")
    attach:SetPos(npc:GetPos() + Vector(0,0,40))
    attach:Spawn()
    attach:SetParent(npc)
    attach:SetNoDraw(true)

    -- Fixed-length rope (no upward spring)
    constraint.Rope(
      anchor, attach,
      0, 0,
      vector_origin, vector_origin,
      ropeLength, 0,
      "cable/rope", 2
    )

    -- Cleanup
    timer.Simple(cleanupTime, function()
      if IsValid(anchor) then anchor:Remove() end
      if IsValid(attach) then attach:Remove() end
    end)
  end

  function ENT:SpawnAndRappelSoldier(offset)
    -- 1) compute ship‐anchor point
    local anchor = self:LocalToWorld(Vector(offset.x, offset.y, -20))
  
    -- 2) spawn the NPC up on the dropship
    local npc = ents.Create(self.SoldierClass)
    if not IsValid(npc) then return end
    if npc.SetKeyValue then
      npc:SetKeyValue("additionalequipment", self.SoldierWeapon)
    end
    npc:SetPos(anchor)
    npc:Spawn()
    npc:Activate()
  
    -- 3) PARENT & DISABLE COLLISIONS to lock it in place
    npc:SetParent(self)
    npc:SetLocalPos(Vector(offset.x, offset.y, -20))
    npc:SetMoveType(MOVETYPE_NONE)
    npc:SetSolid(SOLID_NONE)
    npc:DrawShadow(false)
    npc:SetNPCState(NPC_STATE_SCRIPT)
  
    -- 4) trace down for how far to rappel
    local dist, ground = GetGroundDistance(anchor, self.RappelMaxDistance, {self, npc})
    if dist < self.RappelMinDistance then
      dist = self.RappelMinDistance
      ground = anchor - Vector(0, 0, self.RappelMinDistance)
    end
  
    -- 5) play your rappel anim + spawn a rope
    local dur = wblAnimateRappel(npc)
    wblSpawnRappelRope(npc, anchor, dist, dur + 1)
  
    -- 6) UNPARENT & SCRIPT the descent
    timer.Simple(0, function()
      if not IsValid(npc) then return end
      npc:SetParent(nil)
      npc:SetMoveType(MOVETYPE_NONE)
      npc:SetSolid(SOLID_BBOX)
      -- tiny initial drop
      wblSmoothMove(npc, 0.3, anchor, anchor - Vector(0,0,50))
    end)
    timer.Simple(0.5, function()
      if not IsValid(npc) then return end
      -- bounce onto ground
      wblBounceMove(npc, dur - 0.5,
        anchor - Vector(0,0,50),
        ground + Vector(0,0,5)
      )
    end)
  
    -- 7) restore normal physics & AI when done
    timer.Simple(dur + 0.1, function()
      if not IsValid(npc) then return end
      local phys = npc:GetPhysicsObject()
      if IsValid(phys) then
        phys:EnableMotion(true)
        phys:EnableGravity(true)
      end
      npc:SetMoveType(MOVETYPE_STEP)
      npc:DrawShadow(true)
      npc:SetNPCState(NPC_STATE_IDLE)
    end)
  end
  

  ---------------------------
  -- Original Dropship Code --
  ---------------------------

  function ENT:Initialize()
    -- basic setup and path computation
    self:SetModel(self.DropshipModel)
    self:DrawShadow(false)
    self:SetRenderMode(RENDERMODE_TRANSALPHA)
    self:SetColor(Color(255,255,255,0))

    self.Origin      = self:GetPos()
    self.LandingSpot = self:PickLandingSpot()
    if not self.LandingSpot then return SafeRemoveEntity(self) end

    -- spawn & ingress control points
    local mapcenter = navmesh.GetNavAreaCount()>0 and navmesh.GetAllNavAreas()[1]:GetCenter() or self.Origin
    local edgeDir   = (mapcenter - self.Origin):GetNormalized() * -1
    local edgePos3  = self.Origin + edgeDir * self.SpawnHeight
    local raw2D     = Vector(self.Origin.x, self.Origin.y, 0)
    if self.Origin:DistToSqr(edgePos3) <= (self.SpawnHeight^2) then
      raw2D = Vector(edgePos3.x, edgePos3.y, 0)
    end
    local land2D     = Vector(self.LandingSpot.x, self.LandingSpot.y, 0)
    local toLanding2 = raw2D - land2D
    local minHoriz   = math.tan(math.rad(self.ExcludeAngle)) * self.SpawnHeight
    if toLanding2:Length() < minHoriz then
      toLanding2:Normalize()
      raw2D = land2D + toLanding2 * minHoriz
    end
    self.SpawnPos = Vector(raw2D.x, raw2D.y, self.SpawnHeight)
    self:SetPos(self.SpawnPos)

      local dirToLand = (self.LandingSpot - self.SpawnPos):GetNormalized()
  local angToLand = dirToLand:Angle()
  -- Zero out pitch/roll so it only yaws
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
  end

  function ENT:PickLandingSpot()
    local origin = self.Origin or self:GetPos()
    local halfReq = 100
    for rad=200,2000,200 do
      for ang=0,2*math.pi,math.pi/4 do
        local test = origin + Vector(math.cos(ang)*rad, math.sin(ang)*rad, 0)
        local tr = util.TraceLine({ start = test + Vector(0,0,2000), endpos = test - Vector(0,0,2000), mask = MASK_NPCWORLDSTATIC })
        if not tr.Hit then continue end
        local gp = tr.HitPos
        local hull = util.TraceHull({ start = gp + Vector(0,0,self.HoverHeight+100), endpos = gp, mins = Vector(-halfReq,-halfReq,0), maxs = Vector(halfReq,halfReq,self.HoverHeight+100), mask = MASK_SOLID_BRUSHONLY })
        if hull.Hit then continue end
        local sky = util.TraceLine({ start = gp + Vector(0,0,self.HoverHeight+50), endpos = gp + Vector(0,0,5000), mask = MASK_SOLID_BRUSHONLY })
        if sky.Hit then continue end
        return gp
      end
    end
    return nil
  end

  function ENT:ComputeBezierPath(p0,p1,p2,key)
    local tries = 0
    local name  = key .. "PathPoints"
    local hullSize = (key == "Depart") and 100 or 30
    while tries < 5 do
      self[name] = {}
      local dist  = p0:Distance(p2)
      local steps = math.max(10, math.ceil(dist/100))
      for i=0,steps do
        local t = i/steps
        self[name][i+1] = p0*(1-t)*(1-t) + p1*(2*(1-t)*t) + p2*(t*t)
      end
      local blocked = false
      for i=1,#self[name]-1 do
        local tr = util.TraceHull({ start = self[name][i], endpos = self[name][i+1], mins = Vector(-hullSize,-hullSize,-hullSize), maxs = Vector(hullSize,hullSize,hullSize), mask = MASK_NPCWORLDSTATIC })
        if tr.Hit then
          p1 = p1 + (p2-p0):GetNormalized() * Vector(50,50,300)
          blocked = true
          break
        end
      end
      if not blocked then break end
      tries = tries + 1
    end
  end

  function ENT:OnLanded()
    self.State = "hovering"
    local seq = self:LookupSequence("cargo_hover")
    self:ResetSequence(seq)
    self:SetCycle(0)
    self:SetPlaybackRate(1)
    for i=1,self.SoldierCount do
      timer.Simple(0.3*(i-1), function()
        if IsValid(self) then
          local ang = math.rad((i-1)/self.SoldierCount*360)
          local offs = Vector(math.cos(ang), math.sin(ang), 0) * self.SpawnRadius
          self:SpawnAndRappelSoldier(offs)
        end
      end)
    end
    timer.Simple(self.LingerTime, function() if IsValid(self) then self:BeginDeparture() end end)
  end

  function ENT:BeginDeparture()
    if self.State ~= "hovering" then return end
    self.State = "departing"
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
      local y2 = Lerp(dt * 0.5, ang2.y, tgtAng2.y)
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

end
