AddCSLuaFile("shared.lua")
include("shared.lua")
local Patrol = include("vj_gfl/dropship_patrol.lua")

--ENT.Model = {"models/gfl2v/transportplaneg01a/transportplaneg01a.mdl"}
ENT.Model = {"models/gfl2otherprops/s_slg_transportplane_g01a.mdl"}
ENT.StartHealth = 2000

ENT.VJ_NPC_Class = {"CLASS_SF"}
ENT.Behavior = VJ_BEHAVIOR_PASSIVE

ENT.HasMeleeAttack = false
ENT.HasRangeAttack = false
ENT.HasDeathAnimation = false
ENT.HasAnimations = false

ENT.MovementType = VJ_MOVETYPE_AERIAL

-- Отключаем лишнюю VJ-логику
ENT.DisableWandering = true
ENT.DisableChasingEnemy = true
ENT.DisableFindEnemy = true
ENT.DisableCallForHelp = true
ENT.DisableMakingSelfEnemyToNPCs = true
ENT.DisableAlertingOthers = true
ENT.DisableIdleSounds = true

-- =========================
-- НАСТРОЙКИ
-- =========================
ENT.FlySpeed = 5000
ENT.DropDistance = 500

ENT.SpawnDistance = 4500
ENT.ExitDistance = 5500

-- Persistent patrol settings (seconds and Source units).
ENT.DropInterval = 180
ENT.PatrolSpeed = 700
ENT.PatrolRadius = 1400
ENT.PatrolScanInterval = 5

ENT.Height = 900

ENT.DropOffType = "tank"

ENT.DropTankClasses = {
    {class = "npc_vj_sf_jaguar_tank",    weight = 30},
    {class = "npc_vj_sf_jaguarb_tank",   weight = 20},
    {class = "npc_vj_sf_deichgrafe_tank",   weight = 15},
    {class = "npc_vj_sf_deichgrafb_tank",   weight = 15},
    {class = "npc_vj_sf_deichgraf_tank", weight = 20}
}

ENT.DropDroneClass = "npc_vj_sf_scout_drone"
ENT.DropDroneCount = 2

-- =========================
-- ЗВУКИ
-- =========================
ENT.FlyLoopSound = "npc/combine_gunship/dropship_engine_distant_loop1.wav"
ENT.FlyLoopPitch = 115
ENT.FlyLoopLevel = 88

ENT.FlyBySound = "npc/attack_helicopter/aheli_rotor_loop1.wav"
ENT.DropOpenSound = "vehicles/apc/apc_open.wav"
ENT.DropCloseSound = "vehicles/apc/apc_shutdown.wav"
ENT.CrashStartSound = "npc/combine_gunship/gunship_pain.wav"
ENT.CrashExplodeSound = "npc/combine_gunship/gunship_explode2.wav"

ENT.Destroyed = false
ENT.HasDropped = false
ENT.FlightPhase = "approach"
ENT.CrashVelocity = Vector(0, 0, -250)
ENT.NextMoveT = 0
ENT.IsBeingRemoved = false

-- =========================
-- ИНИЦИАЛИЗАЦИЯ
-- =========================
function ENT:CustomOnInitialize()
    if self.GFLPatrolInitialized then return end
    local ang = self:GetAngles()
    ang.p = 0
    ang.r = 0
    self:SetAngles(ang)

    self.DropPos = self:GetPos()

    local forward = self:GetForward()
    forward.z = 0
    forward:Normalize()

    if forward:Length() <= 0 then
        forward = Vector(1,0,0)
    end


    self.FlightDir = forward
    self.Destroyed = false
    self.HasDropped = false
    self.FlightPhase = "approach"
    self.IsBeingRemoved = false

    Patrol.Initialize(self)

    self.FlyLoop = CreateSound(self, self.FlyLoopSound)
    if self.FlyLoop then
        self.FlyLoop:PlayEx(1, self.FlyLoopPitch)
    end

    -- Одноразовый звук пролёта при появлении
    self:EmitSound(self.FlyBySound, 85, 92)
end

-- =========================
-- СТОП ЗВУКА
-- =========================
function ENT:StopFlightSounds()
    if self.FlyLoop then
        self.FlyLoop:Stop()
        self.FlyLoop = nil
    end

    if self.FlyLoopSound then
        self:StopSound(self.FlyLoopSound)
    end

    if self.FlyBySound then
        self:StopSound(self.FlyBySound)
    end
end

-- =========================
-- УДАЛЕНИЕ / ЧИСТКА
-- =========================
function ENT:OnRemove()
    self:StopFlightSounds()
end

function ENT:SafeSelfDestruct()
    if self.IsBeingRemoved then return end
    self.IsBeingRemoved = true

    self:StopFlightSounds()

    self:SetNoDraw(true)
    self:SetNotSolid(true)
    self:DrawShadow(false)

    self.Destroyed = true
    self.HasDropped = true
    self.FlightPhase = "done"

    timer.Simple(0, function()
        if IsValid(self) then
            self:StopFlightSounds()
            SafeRemoveEntity(self)
        end
    end)
end

-- =========================
-- ВЫБОР ТАНКА
-- =========================
function ENT:GetWeightedTank()
    local total = 0

    for _, v in ipairs(self.DropTankClasses) do
        total = total + (tonumber(v.weight) or 0)
    end

    local rnd = math.Rand(0, total)
    local cur = 0

    for _, v in ipairs(self.DropTankClasses) do
        cur = cur + (tonumber(v.weight) or 0)
        if rnd <= cur then
            return v.class
        end
    end

    return self.DropTankClasses[1].class
end

-- =========================
-- СПАВН ТАНКА
-- =========================
function ENT:SpawnTank()
    local pos = self.DropPositions and self.DropPositions[1]
    if not pos then return false end
    local ang = self:GetAngles()
    ang.p, ang.r = 0, 0
    local tank = Patrol.SpawnPayload(self, self:GetWeightedTank(), pos, ang,
        self.PatrolEnemy or self:GetEnemy(), self:GetForward() * 180)
    return IsValid(tank)
end

-- =========================
-- СПАВН ДРОНОВ
-- =========================
function ENT:SpawnDrones()
    if self.Destroyed or self.IsBeingRemoved then return 0 end
    local spawned = 0
    for i = 1, self.DropDroneCount do
        local side = (i % 2 == 0) and 110 or -110
        local pos = self:GetPos() + self:GetRight() * side + self:GetForward() * 120
        local drone = Patrol.SpawnPayload(self, self.DropDroneClass, pos, self:GetAngles(),
            self.PatrolEnemy or self:GetEnemy(), self:GetForward() * 260 + Vector(0,0,-80))
        if IsValid(drone) then spawned = spawned + 1 end
    end
    return spawned
end

-- =========================
-- ВЫСАДКА
-- =========================
function ENT:DoDrop()
    if self.HasDropped or self.Dropping or self.Destroyed or self.IsBeingRemoved then return end
    if CurTime() < (self.NextDropRetryT or 0) then return end
    if self.DropOffType ~= "drone" then
        self.DropPositions = Patrol.PlanDrop(self, 1, 110, 180)
        if not self.DropPositions then
            Patrol.FailDrop(self, "No ground below aircraft; will retry in patrol mode")
            return
        end
    end
    local dropped = 0
    if self.DropOffType == "tank" or self.DropOffType == "mixed" then
        dropped = self:SpawnTank() and 1 or 0
    elseif self.DropOffType == "drone" then
        dropped = self:SpawnDrones()
    end
    if dropped == 0 then
        Patrol.FailDrop(self, self.LastDropError or "No payload was created")
        return
    end
    self:EmitSound(self.DropOpenSound, 85, 105)
    if self.DropOffType == "mixed" then
        timer.Simple(0.08, function()
            if IsValid(self) and not self.Destroyed and not self.IsBeingRemoved then
                self.LastDropCount = (self.LastDropCount or 0) + self:SpawnDrones()
            end
        end)
    end
    timer.Simple(0.18, function()
        if IsValid(self) and not self.Destroyed and not self.IsBeingRemoved then
            self:EmitSound(self.DropCloseSound, 82, 110)
        end
    end)
    Patrol.CompleteDrop(self, dropped)
end

-- =========================
-- ДВИЖЕНИЕ
-- =========================
function ENT:MoveTo(pos)
    if self.GFLDropSinglePass then return Patrol.MoveSinglePass(self, pos) end
    return Patrol.MoveTo(self, pos, self.PatrolSpeed, FrameTime())
end

-- =========================
-- ПАДЕНИЕ ПОСЛЕ УНИЧТОЖЕНИЯ
-- =========================
function ENT:CrashThink()
    local cur = self:GetPos()

    self.CrashVelocity = self.CrashVelocity + Vector(0, 0, -700) * FrameTime()
    local newPos = cur + self.CrashVelocity * FrameTime()

    self:SetPos(newPos)

    local ang = self:GetAngles()
    ang.r = ang.r + FrameTime() * 150
    ang.p = math.Clamp(ang.p + FrameTime() * 55, -20, 55)
    self:SetAngles(ang)

    local tr = util.TraceLine({
        start = self:GetPos(),
        endpos = self:GetPos() - Vector(0,0,120),
        filter = self
    })

    if tr.Hit then
        self:ExplodeCrash()
    end
end

function ENT:ExplodeCrash()
    if not IsValid(self) or self.IsBeingRemoved then return end

    local pos = self:GetPos()

    local ed1 = EffectData()
    ed1:SetOrigin(pos)
    util.Effect("HelicopterMegaBomb", ed1, true, true)

    local ed2 = EffectData()
    ed2:SetOrigin(pos)
    util.Effect("Explosion", ed2, true, true)

    self:EmitSound(self.CrashExplodeSound, 95, 100)
    self:EmitSound("BaseExplosionEffect.Sound", 95, 100)

    util.BlastDamage(self, self, pos, 320, 140)

    self:SafeSelfDestruct()
end

-- =========================
-- УНИЧТОЖЕНИЕ
-- =========================
function ENT:StartCrash()
    if self.Destroyed or self.IsBeingRemoved then return end
    self.Destroyed = true

    self:StopFlightSounds()

    self:Ignite(8, 20)
    self:EmitSound(self.CrashStartSound, 92, 100)
    self:EmitSound(self.CrashExplodeSound, 90, 95)

    self.FlightPhase = "crash"
    self.CrashVelocity = self.FlightDir * 260 + Vector(0, 0, -260)
end

-- =========================
-- ОБРАБОТКА УРОНА
-- =========================
function ENT:CustomOnTakeDamage_BeforeDamage(dmginfo, hitgroup)
    if self.Destroyed or self.IsBeingRemoved then
        dmginfo:SetDamage(0)
        return
    end

    local newHealth = self:Health() - dmginfo:GetDamage()
    if newHealth <= 0 then
        dmginfo:SetDamage(0)
        self:SetHealth(1)
        self:StartCrash()
    end
end

function ENT:CustomOnTakeDamage_AfterDamage(dmginfo, hitgroup)
end

function ENT:CustomOnPriorToKilled(dmginfo, hitgroup)
    return true
end

-- =========================
-- THINK
-- =========================
function ENT:CustomOnThink()
    if not IsValid(self) or not self.GFLPatrolInitialized then return end
    if self.IsBeingRemoved or self.FlightPhase == "done" then return end
    if CurTime() < self.NextMoveT then return end
    self.NextMoveT = CurTime() + 0.01

    if self.Destroyed or self.FlightPhase == "crash" then
        self:CrashThink()
        return
    end
    Patrol.Think(self)
end

-- Current VJ callback names, with the original hooks retained for older bases.
-- Initialization/think guards prevent double execution in compatibility layers.
function ENT:Init()
    self:CustomOnInitialize()
end

function ENT:OnThink()
    self:CustomOnThink()
end

function ENT:OnDamaged(dmginfo, hitgroup, status)
    if status == "PreDamage" then
        self:CustomOnTakeDamage_BeforeDamage(dmginfo, hitgroup)
    end
end
