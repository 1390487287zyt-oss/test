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
ENT.MaxHealth           = 100000

-- Soldier spawn/config (rappelling removed)
ENT.SoldierCount        = 5
ENT.SpawnRadius         = 50           -- radius around landing spot
ENT.SoldierClasses      = {
  "npc_vj_night_soldier1",
  "npc_vj_night_soldier2",
  "npc_vj_night_commando",
}
ENT.SoldierWeapon       = "weapon_vj_laser_fear"

-- Timing
ENT.LingerTime          = 10            -- time to wait before departure
ENT.FadeOutTime         = 5             -- seconds to fade away

ENT.SmokeSys = nil

-- how long between each NPC spawn
ENT.spawnInterval = 1

-- five exact offsets (in ship-local space) you want:
ENT.fixedOffsets = {
  Vector(135,   0,   0),  -- dead center front
  Vector(115, 35,   0),  -- front-right
  Vector(115, -35,  0),  -- front-left
  Vector(90,  35,   0),  -- mid-right
  Vector(90, -35,   0),  -- mid-left
}

ENT.EngineSound = nil
ENT.EnginePhase = nil

if SERVER then

  function ENT:SpawnSoldier(offset)
    -- 1) Compute the two world positions:
    --    * anchorPos: where they start (under the dropship, above the ground offset)
    --    * groundPos: where they finish (on the ground at the same offset)
    local groundPos = self.LandingSpot + Vector(offset.x, offset.y, 5)
    local anchorPos = Vector(
      self.LandingSpot.x + offset.x,
      self.LandingSpot.y + offset.y,
      self:GetPos().z -- - 20
    )
    local faceAng = (groundPos - anchorPos):Angle()
    faceAng.p, faceAng.r = 0, 0

    -- 2) Spawn the NPC
    local class = self.SoldierClasses[math.random(#self.SoldierClasses)]
    local npc   = ents.Create(class)
    if not IsValid(npc) then return end

    npc:SetPos(anchorPos)
    npc:SetAngles(faceAng)
    npc:Spawn()
    npc:Activate()

    -- 3) Give their default VJ weapon
    local defaultWeapons = {
      ["npc_vj_c_overwatch_shotgunner"]       = "weapon_vj_spas12",
      ["npc_vj_c_overwatch_soldier_standard"] = "weapon_vj_smg1",
      ["npc_vj_c_overwatch_soldier_elite"]    = "weapon_vj_ar2",
    }
    local wep = defaultWeapons[class]
    if wep then npc:Give(wep) end

    -- 4) Freeze them in place & keep collisions enabled
    npc:SetMoveType(MOVETYPE_NONE)
    npc:SetSolid(SOLID_BBOX)                    -- or SOLID_VPHYSICS
    npc:SetCollisionGroup(COLLISION_GROUP_NPC) -- ensures NPC-like collision rules
    npc:DrawShadow(false)
    npc:SetNPCState(NPC_STATE_SCRIPT)

    -- freeze their physics object so they stay exactly where you put them
    local phys0 = npc:GetPhysicsObject()
    if IsValid(phys0) then
      phys0:EnableMotion(false)
    end

    -- 5) Play a one-off “Rappel_X” anim, capture its duration
    local choices = {"Rappel_b","Rappel_c","Rappel_d","Rappel_e","Rappel_f"}
    local _, duration = npc:PlayAnim(choices, true, false, false, 0)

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
    attachEnt:SetModel("")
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
    timer.Simple(duration + 0.1, function()
      if IsValid(anchorEnt) then anchorEnt:Remove() end
      if IsValid(attachEnt) then attachEnt:Remove() end
    end)

    -- 10) Think hook: every frame, 1) move NPC down, 2) snap attachEnt to their left-hand attachment
    local startTime = CurTime()
    local hookName  = "RappelMove_" .. npc:EntIndex()
    hook.Add("Think", hookName, function()
      if not IsValid(npc) then
        hook.Remove("Think", hookName)
        return
      end

      local elapsed = CurTime() - startTime
      local t       = math.Clamp(elapsed / math.max(duration, 0.01), 0, 1)

      -- move NPC straight down
      npc:SetPos(LerpVector(t, anchorPos, groundPos))

      -- update attachEnt to the exact attachment point this frame
      local att = npc:GetAttachment(attID)
      if att and att.Pos then
        attachEnt:SetPos(att.Pos)
        attachEnt:SetAngles(att.Ang)
      end

      -- once finished, tear down hook & restore physics/AI
      if t >= 1 then
        hook.Remove("Think", hookName)
        local phys = npc:GetPhysicsObject()
        if IsValid(phys) then
          phys:EnableMotion(true)
          phys:EnableGravity(true)
        end
        npc:SetMoveType(MOVETYPE_STEP)
        npc:SetSolid(SOLID_BBOX)
        npc:DrawShadow(true)
        npc:SetNPCState(NPC_STATE_ALERT)
      end
    end)
end


  ---------------------------
  -- Original Dropship Code --
  ---------------------------

  function ENT:Initialize()
    -- Set up dropship model
    self:SetModel(self.DropshipModel)
    self:DrawShadow(false)
    self:SetRenderMode(RENDERMODE_TRANSALPHA)
    self:SetColor(Color(255,255,255,0))

    -- Attach the container model at attachment point 1
    local container = ents.Create("prop_dynamic")
    if IsValid(container) then
      self.Container = container
      container:SetModel("models/hunter/plates/plate.mdl")
      -- Snap to attachment point 1 on dropship
      local att = self:GetAttachment(6)
      container:SetPos(att.Pos)
      container:SetAngles(att.Ang)
      container:Spawn()
      -- Parent to our dropship at attachment 1
      container:SetParent(self, 6)
    end

    -- Continue original initialization
    self.Origin      = self:GetPos()
    self.LandingSpot = self:PickLandingSpot()
    if not self.LandingSpot then return SafeRemoveEntity(self) end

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

  function ENT:OnRemove()
      self:StopSound("npc/combine_gunship/dropship_engine_near_loop1.wav")
      self:StopSound("npc/combine_gunship/dropship_onground_loop1.wav")
      self:StopSound("npc/combine_gunship/dropship_engine_distant_loop1.wav")
  end

end
