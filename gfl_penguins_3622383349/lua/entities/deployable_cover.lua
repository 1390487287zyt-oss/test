AddCSLuaFile()

util.PrecacheModel("models/hunter/tubes/tube4x4x1c.mdl")

if CLIENT then
    surface.CreateFont("OvR_Load_HUD_Holo_1", {
        font = "Kenney Future Square", -- name of font
        size = 60,
        weight = 500,
        blursize = 2,
        scanlines = 2,
        antialias = true,
        underline = false,
        italic = false,
        strikeout = false,
        symbol = false,
        rotary = false,
        shadow = true,
        additive = true,
        outline = false
    })
end

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.Author = "Trench"
ENT.Purpose = "deployable force shield for blocking incoming small arms fire – has HP then is destroyed"
ENT.PrintName = "Energy Cover Large"
ENT.Category = "Cover System"
ENT.Spawnable = true
ENT.RenderGroup = RENDERGROUP_TRANSLUCENT

ENT.spawnTime = 0
ENT.totalLifeTime = 12000
ENT.hp = 500
ENT.mmRHAe = 10000 -- Controls penetration resistance for ArcCW weapons

ENT.CoverRequestQueue = {}
ENT.CoverPointGroup1 = {}
ENT.CoverPointGroup2 = {}
ENT.ServeQueueTimer = 0
ENT.EntType = "Cover"
ENT.Group1SafeClass = nil
ENT.Group2SafeClass = nil

local forceShieldImpactSounds = {
    [1] = "weapons/physcannon/superphys_small_zap1.wav",
    [2] = "weapons/physcannon/superphys_small_zap2.wav",
    [3] = "weapons/physcannon/superphys_small_zap3.wav",
    [4] = "weapons/physcannon/superphys_small_zap4.wav"
}

PrecacheParticleSystem("vortigaunt_hand_glow")
util.PrecacheSound("ambient/machines/combine_shield_touch_loop1.wav")
util.PrecacheSound("ambient/levels/labs/electric_explosion5.wav")
util.PrecacheSound("weapons/stunstick/alyx_stunner1.wav")

for _, soundPath in ipairs(forceShieldImpactSounds) do
    util.PrecacheSound(soundPath)
end

-----------------------------------------------------------
-----------------------------------------------------------

-- Flicker mode variables:
-- When Flicker() is called, we enable flicker mode for 0.48 seconds,
-- toggling every 0.02 seconds.
function ENT:Flicker()
    self.FlickerActive = true
    self.FlickerEndTime = CurTime() + 0.48
    self.LastFlickerToggle = nil
end

-- Instead of using a timer for a delayed model-scale update,
-- schedule it via a timestamp.
-- self.ScaleSetTime will be set to the desired update time,
-- and self.ScaleSet is used to ensure it happens only once.

-----------------------------------------------------------
-- Utility Functions
-----------------------------------------------------------
function ENT:bulletImpactEffect(impactPoint, impactNormal)
    local effectdata = EffectData()
    effectdata:SetNormal(impactNormal)
    effectdata:SetOrigin(impactPoint)
    util.Effect("AR2Impact", effectdata)
    util.Effect("selection_ring", effectdata)
end

-----------------------------------------------------------
-----------------------------------------------------------
function ENT:OnTakeDamage(dmginfo)
    local damage = dmginfo:GetDamage()
    
    self:EmitSound(forceShieldImpactSounds[math.random(1, 4)], 85)
    self:bulletImpactEffect(dmginfo:GetDamagePosition(), self:GetForward())
    self.hp = self.hp - damage

    -- Schedule a model scale reset in 0.05 seconds.
    self.ScaleSetTime = CurTime() + 0.05
    self.ScaleSet = false

    if self.hp <= 0 then
        self:Flicker()
        self:EmitSound("ambient/levels/labs/electric_explosion5.wav", 100)
        self:StopSound("ambient/machines/combine_shield_touch_loop1.wav")
        -- Schedule removal in 0.48 seconds.
        self.RemovalTime = CurTime() + 0.48
    end

    -- Schedule decal removal in 0.1 seconds.
    self.DecalRemovalTime = CurTime() + 0.1
end

-----------------------------------------------------------
-- DataTables
-----------------------------------------------------------
function ENT:SetupDataTables()
    self:NetworkVar("Float", 0, "spawnTime")
    if SERVER then
        self:SetspawnTime(CurTime())
    end
end

-----------------------------------------------------------
-- Drawing (Client & Server)
-----------------------------------------------------------
function ENT:Draw()
    self:DrawModel()
    local shieldPos = self:GetPos()
    shieldPos.z = shieldPos.z + 96
    local shieldAngle = self:GetAngles()
    shieldAngle = Angle(0, shieldAngle.y, 90)
    -- Additional HUD or effects drawing can be done here.
end

-----------------------------------------------------------
-- Cover Request Functions
-----------------------------------------------------------
function ENT:RequestCover(requestingEnt)
    for _, queuedEnt in pairs(self.CoverRequestQueue) do
        if queuedEnt == requestingEnt then return end
    end
    table.insert(self.CoverRequestQueue, requestingEnt)
end

function ENT:CheckCoverPointStatus()
    for _, cp in pairs(self.CoverPointGroup1) do
        if cp.Occupied == true then
            return
        end
    end
    self.Group1SafeClass = nil
end

-----------------------------------------------------------
-- Server-Side Code
-----------------------------------------------------------
if SERVER then
    function ENT:Initialize()
        self:SetModel("models/hunter/tubes/tube4x4x1c.mdl")
        self:SetRenderMode(RENDERMODE_TRANSCOLOR)
        self:SetMoveType(MOVETYPE_NONE)
        self:SetSolid(SOLID_VPHYSICS)
        self:SetCollisionGroup(COLLISION_GROUP_NPC)
        self.spawnTime = CurTime()

        -- Effects
        self:SetMaterial("models/props_combine/com_shield001a")
        self:SetColor(Color(0, 80, 254, 254))
        self:EmitSound("ambient/machines/combine_shield_touch_loop1.wav", 55)
        self:EmitSound("weapons/stunstick/alyx_stunner1.wav", 100)
        self.colorModulate = false
        self:Flicker()

        -- Immediately set scale to 0, then schedule update to 1 after 0.1 seconds.
        self:SetModelScale(0, 0)
        self.ScaleSetTime = CurTime() + 0.1
        self.ScaleSet = false

        -- Create cover point entities and store them for later cleanup.
        self.CoverPoint1 = ents.Create("cover_point")
        self.CoverPoint1:SetPos(self:GetPos() - (self:GetForward() * 20 + self:GetRight() * 45 + self:GetUp() * 20))
        self.CoverPoint1:SetParent(self)
        self.CoverPoint1:Spawn()
        table.insert(self.CoverPointGroup1, self.CoverPoint1)

        self.CoverPoint2 = ents.Create("cover_point")
        self.CoverPoint2:SetPos(self:GetPos() - (self:GetForward() * 20 + self:GetRight() * -45 + self:GetUp() * 20))
        self.CoverPoint2:SetParent(self)
        self.CoverPoint2:Spawn()
        table.insert(self.CoverPointGroup1, self.CoverPoint2)

        self.CoverPoint3 = ents.Create("cover_point")
        self.CoverPoint3:SetPos(self:GetPos() - (self:GetForward() * 150 + self:GetRight() * 45 + self:GetUp() * 20))
        self.CoverPoint3:SetParent(self)
        self.CoverPoint3:Spawn()
        table.insert(self.CoverPointGroup2, self.CoverPoint3)

        self.CoverPoint4 = ents.Create("cover_point")
        self.CoverPoint4:SetPos(self:GetPos() - (self:GetForward() * 150 + self:GetRight() * -45 + self:GetUp() * 20))
        self.CoverPoint4:SetParent(self)
        self.CoverPoint4:Spawn()
        table.insert(self.CoverPointGroup2, self.CoverPoint4)
    end

    -- Our Think function now handles all delayed actions as well as cover-queue processing.
    function ENT:Think()
        local curTime = CurTime()

        -- Process pending model scale update.
        if self.ScaleSetTime and curTime >= self.ScaleSetTime and not self.ScaleSet then
            self:SetModelScale(1, 0.1)
            self.ScaleSet = true
        end

        -- Process pending decal removal.
        if self.DecalRemovalTime and curTime >= self.DecalRemovalTime then
            self:RemoveAllDecals()
            self.DecalRemovalTime = nil
        end

        -- Process scheduled removal.
        if self.RemovalTime and curTime >= self.RemovalTime then
            self:Remove()
            return
        end

        -- Process flicker effect.
        if self.FlickerActive then
            if curTime >= self.FlickerEndTime then
                self.FlickerActive = false
                local color = self:GetColor()
                color.a = 255
                self:SetColor(color)
            else
                if (not self.LastFlickerToggle) or (curTime - self.LastFlickerToggle >= 0.02) then
                    local color = self:GetColor()
                    if self.colorModulate then
                        color.a = math.abs(math.sin(curTime) * 100)
                    else
                        color.a = 255
                    end
                    self:SetColor(color)
                    self.colorModulate = not self.colorModulate
                    self.LastFlickerToggle = curTime
                end
            end
        end

        -- Process cover request queue.
        if self.ServeQueueTimer < curTime and table.Count(self.CoverRequestQueue) > 0 then
            self.ServeQueueTimer = curTime + 1
            local QueueNPC, QueuePosition
            for k, reqEnt in pairs(self.CoverRequestQueue) do
                if IsValid(reqEnt) then
                    QueueNPC = reqEnt
                    QueuePosition = k
                    break
                end
            end

            if QueueNPC and not isnumber(QueueNPC) then
                if self.Group1SafeClass == nil then
                    self.Group1SafeClass = QueueNPC.VJ_NPC_Class[1]
                end

                if self.Group1SafeClass == QueueNPC.VJ_NPC_Class[1] and not IsValid(QueueNPC.ClaimedCoverPoint) then
                    for _, cp in pairs(self.CoverPointGroup1) do
                        if cp.Occupied == false and cp ~= QueueNPC.OldClaimedCoverPoint then
                            cp.Occupied = true
                            cp.OccupierClass = QueueNPC.VJ_NPC_Class[1]
                            QueueNPC.ClaimedCoverPoint = cp
                            QueueNPC.CoverEnt = self
                            table.remove(self.CoverRequestQueue, 1)
                            break
                        end
                    end
                elseif not IsValid(QueueNPC.ClaimedCoverPoint) then
                    for _, cp in pairs(self.CoverPointGroup2) do
                        if cp.Occupied == false then
                            cp.Occupied = true
                            cp.OccupierClass = QueueNPC.VJ_NPC_Class[1]
                            QueueNPC.ClaimedCoverPoint = cp
                            QueueNPC.CoverEnt = self
                            table.remove(self.CoverRequestQueue, 1)
                            break
                        end
                    end
                end
            end
            if QueuePosition then
                table.remove(self.CoverRequestQueue, QueuePosition)
            end
        end

        self:NextThink(curTime)
        return true
    end

    -- Clean up child cover point entities when this entity is removed.
    function ENT:OnRemove()
        for _, cp in ipairs(self.CoverPointGroup1) do
            if IsValid(cp) then cp:Remove() end
        end
        for _, cp in ipairs(self.CoverPointGroup2) do
            if IsValid(cp) then cp:Remove() end
        end
    end
end
