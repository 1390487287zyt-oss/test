AddCSLuaFile("shared.lua")
include("shared.lua")
local Patrol = include("vj_gfl/dropship_patrol.lua")

ENT.Model = {"models/gfl2otherprops/Drone_a_01_tpansport.mdl"}
ENT.StartHealth = 1600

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
-- ПОЛЁТ
-- =========================
ENT.FlySpeed = 3550
ENT.DropDistance = 320
ENT.SpawnDistance = 4200
ENT.ExitDistance = 5200
-- Persistent patrol settings (seconds and Source units).
ENT.DropInterval = 180
ENT.PatrolSpeed = 600
ENT.PatrolRadius = 1400
ENT.PatrolScanInterval = 5

ENT.Height = 850

-- =========================
-- ПЕХОТА
-- =========================
ENT.SquadMin = 5
ENT.SquadMax = 8

ENT.InfantryPool = {
    {class = "npc_vj_sf_guard",          weight = 22},
    {class = "npc_vj_sf_jaeger",         weight = 16},
    {class = "npc_vj_sf_ripper",         weight = 18},
    {class = "npc_vj_sf_ripper_support", weight = 12},
    {class = "npc_vj_sf_striker",        weight = 16},
    {class = "npc_vj_sf_vespid",         weight = 16}
}

-- =========================
-- ЗВУКИ
-- =========================
ENT.FlyLoopSound = "npc/combine_gunship/dropship_engine_distant_loop1.wav"
ENT.FlyLoopPitch = 120

ENT.DropOpenSound = "vehicles/apc/apc_open.wav"
ENT.DropCloseSound = "vehicles/apc/apc_shutdown.wav"

ENT.CrashStartSound = "npc/combine_gunship/gunship_pain.wav"
ENT.CrashExplodeSound = "npc/combine_gunship/gunship_explode2.wav"

-- =========================
-- СОСТОЯНИЕ
-- =========================
ENT.Destroyed = false
ENT.HasDropped = false
ENT.FlightPhase = "approach"
ENT.CrashVelocity = Vector(0, 0, -240)
ENT.NextMoveT = 0
ENT.IsBeingRemoved = false

-- =========================
-- VJ TURN FIX
-- =========================
function ENT:EnsureTurnData()
    if not istable(self.TurnData) then
        self.TurnData = {
            HasReached = true,
            IsTurning = false,
            Type = 0,
            Angle = Angle(0, 0, 0),
            FacePos = nil,
            FaceEnt = nil,
        }
    end
end

function ENT:SetTurnTarget(ent)
    self:EnsureTurnData()
    self.TurnTarget = ent
    self.TurnData.FaceEnt = ent
    self.TurnData.IsTurning = false
    self.TurnData.HasReached = true
end

function ENT:ResetTurnTarget()
    self:EnsureTurnData()
    self.TurnTarget = nil
    self.TurnData.FaceEnt = nil
    self.TurnData.FacePos = nil
    self.TurnData.IsTurning = false
    self.TurnData.HasReached = true
end

function ENT:StopTurning()
    self:EnsureTurnData()
    self.TurnTarget = nil
    self.TurnData.FaceEnt = nil
    self.TurnData.FacePos = nil
    self.TurnData.IsTurning = false
    self.TurnData.HasReached = true
end

-- =========================
-- ИНИЦИАЛИЗАЦИЯ
-- =========================
function ENT:CustomOnInitialize()
    if self.GFLPatrolInitialized then return end
    self.DisableWandering = true
    self.DisableChasingEnemy = true
    self.DisableFindEnemy = true
    self.DisableCallForHelp = true
    self.DisableMakingSelfEnemyToNPCs = true
    self.DisableAlertingOthers = true
    self.DisableIdleSounds = true

    self:EnsureTurnData()
    self:ResetTurnTarget()
    self:SetEnemy(NULL)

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
end

function ENT:OnRemove()
    self:ResetTurnTarget()
    self:StopTurning()
    self:StopFlightSounds()
end

-- =========================
-- БЕЗОПАСНОЕ УДАЛЕНИЕ
-- =========================
function ENT:SafeSelfDestruct()
    if self.IsBeingRemoved then return end
    self.IsBeingRemoved = true

    self:ResetTurnTarget()
    self:StopTurning()
    self:StopFlightSounds()

    self:SetEnemy(NULL)
    self:SetNoDraw(true)
    self:SetNotSolid(true)
    self:DrawShadow(false)

    self.Destroyed = true
    self.HasDropped = true
    self.FlightPhase = "done"

    timer.Simple(0, function()
        if IsValid(self) then
            self:ResetTurnTarget()
            self:StopTurning()
            self:StopFlightSounds()
            SafeRemoveEntity(self)
        end
    end)
end

-- =========================
-- ВЫБОР ЮНИТА
-- =========================
function ENT:GetWeightedInfantryClass()
    local total = 0

    for _,v in ipairs(self.InfantryPool) do
        total = total + v.weight
    end

    local rnd = math.Rand(0, total)
    local cur = 0

    for _,v in ipairs(self.InfantryPool) do
        cur = cur + v.weight
        if rnd <= cur then
            return v.class
        end
    end

    return self.InfantryPool[1].class
end

-- =========================
-- СПАВН ПЕХОТЫ
-- =========================
function ENT:SpawnInfantrySquad()
    local positions = self.DropPositions
    if not positions or #positions == 0 then
        Patrol.FailDrop(self, "No infantry landing positions")
        return
    end
    local ang = Angle(0, self:GetAngles().y, 0)
    local forward = ang:Forward()
    local enemy = self.PatrolEnemy or self:GetEnemy()
    local remaining, spawned = #positions, 0
    self.Dropping = true
    for i = 1, #positions do
        local ground = positions[i]
        timer.Simple((i - 1) * 0.05, function()
            if not IsValid(self) or self.Destroyed or self.IsBeingRemoved then return end
            local npc = Patrol.SpawnPayload(self, self:GetWeightedInfantryClass(), ground, ang,
                enemy, forward * 120 + Vector(0,0,-30))
            if IsValid(npc) then spawned = spawned + 1 end
            remaining = remaining - 1
            if remaining == 0 then
                if spawned > 0 then
                    Patrol.CompleteDrop(self, spawned)
                    self:EmitSound(self.DropCloseSound, 82, 110)
                else
                    Patrol.FailDrop(self, self.LastDropError or "No infantry was created")
                end
            end
        end)
    end
end

-- =========================
-- ДРОП
-- =========================
function ENT:DoDrop()
    if self.HasDropped or self.Dropping or self.Destroyed or self.IsBeingRemoved then return end
    if CurTime() < (self.NextDropRetryT or 0) then return end
    local count = math.random(self.SquadMin, self.SquadMax)
    self.DropPositions = Patrol.PlanDrop(self, count, 20, 80)
    if not self.DropPositions then
        Patrol.FailDrop(self, "No ground below aircraft; will retry in patrol mode")
        return
    end
    self:EmitSound(self.DropOpenSound, 85, 105)
    self:SpawnInfantrySquad()
end

-- =========================
-- ДВИЖЕНИЕ
-- =========================
function ENT:MoveTo(pos)
    if self.GFLDropSinglePass then return Patrol.MoveSinglePass(self, pos) end
    return Patrol.MoveTo(self, pos, self.PatrolSpeed, FrameTime())
end

-- =========================
-- ПАДЕНИЕ
-- =========================
function ENT:CrashThink()
    self.CrashVelocity = self.CrashVelocity + Vector(0,0,-700) * FrameTime()
    self:SetPos(self:GetPos() + self.CrashVelocity * FrameTime())

    local ang = self:GetAngles()
    ang.r = ang.r + FrameTime() * 150
    ang.p = ang.p + FrameTime() * 40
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
    util.BlastDamage(self, self, pos, 300, 120)

    self:SafeSelfDestruct()
end

function ENT:StartCrash()
    if self.Destroyed or self.IsBeingRemoved then return end
    self.Destroyed = true

    self:ResetTurnTarget()
    self:StopTurning()
    self:StopFlightSounds()

    self:Ignite(8, 20)
    self:EmitSound(self.CrashStartSound, 90, 100)

    self.FlightPhase = "crash"
    self.CrashVelocity = self.FlightDir * 200 + Vector(0,0,-250)
end

-- =========================
-- УРОН
-- =========================
function ENT:CustomOnTakeDamage_BeforeDamage(dmginfo)
    if self.Destroyed or self.IsBeingRemoved then
        dmginfo:SetDamage(0)
        return
    end

    if self:Health() - dmginfo:GetDamage() <= 0 then
        dmginfo:SetDamage(0)
        self:SetHealth(1)
        self:StartCrash()
    end
end

function ENT:CustomOnPriorToKilled()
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
