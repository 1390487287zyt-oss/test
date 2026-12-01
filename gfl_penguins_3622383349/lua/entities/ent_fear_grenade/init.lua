AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')


function ENT:Initialize()

	self.Owner = self.Entity.Owner
	
	self.Entity:SetModel("models/comrade/weapons/fear/w_grenade.mdl")
	
	self.Entity:PhysicsInit( SOLID_VPHYSICS )
	self.Entity:SetMoveType( MOVETYPE_VPHYSICS )
	self.Entity:SetSolid( SOLID_VPHYSICS )
	self.Entity:DrawShadow( false )
	self.Entity:SetCollisionGroup( COLLISION_GROUP_PROJECTILE )
	
	local phys = self.Entity:GetPhysicsObject()
	if (phys:IsValid()) then
	phys:Wake()
	        phys:AddGameFlag( FVPHYSICS_NO_IMPACT_DMG )
        phys:AddGameFlag( FVPHYSICS_NO_NPC_IMPACT_DMG )
	phys:SetMass(6.5)
	end

	self.timeleft = CurTime() + 1 
	self:Think()
end

function ENT:Think()
	
	if self.timeleft < CurTime() then
		self:Explosion()	
	end

	self.Entity:NextThink( CurTime() )

	
		for k,v in pairs(ents.FindInSphere(self:GetPos(),10)) do
	if SERVER and IsValid(self) and (v:IsNPC() or type( v ) == "NextBot" ) and v != self and v != self.nowner then
	self:Explosion()
	break
	end
	end
		return true
end

function ENT:Explosion()

	local effectdata = EffectData()
		effectdata:SetOrigin(self.Entity:GetPos())
	util.Effect("HelicopterMegaBomb", effectdata)

	       util.Effect( "fearmine_light", effectdata )
			util.Effect("gdcw_backblast", effectdata)
util.Effect("fear_exp", effectdata)
		util.Effect("fear_exp1", effectdata)

		

	util.BlastDamage(self.Entity, self:OwnerCheck(), self.Entity:GetPos(), 280, 185)
	
	local shake = ents.Create("env_shake")
		shake:SetOwner(self.Owner)
		shake:SetPos(self.Entity:GetPos())
		shake:SetKeyValue("amplitude", "1000")	// Power of the shake
		shake:SetKeyValue("radius", "750")		// Radius of the shake
		shake:SetKeyValue("duration", "2.5")	// Time of shake
		shake:SetKeyValue("frequency", "255")	// How har should the screenshake be
		shake:SetKeyValue("spawnflags", "4")	// Spawnflags(In Air)
		shake:Spawn()
		shake:Activate()
		shake:Fire("StartShake", "", 0)
		
	local explosion = ents.Create("env_explosion")
		explosion:SetKeyValue("spawnflags",461)
		explosion:SetPos(self.Entity:GetPos())
		explosion:Spawn()
		explosion:Fire("explode","",0)

	self.Entity:EmitSound("fear/mine/explode.wav",100,100)

	self.Entity:Remove()
end

function ENT:OwnerCheck()
	if IsValid(self.Owner) then
		return (self.Owner)
	else
		return (self.Entity)
	end
end

/*---------------------------------------------------------
OnTakeDamage
---------------------------------------------------------*/
function ENT:OnTakeDamage( dmginfo )
end


/*---------------------------------------------------------
Use
---------------------------------------------------------*/
function ENT:Use( activator, caller, type, value )
end


/*---------------------------------------------------------
StartTouch
---------------------------------------------------------*/
function ENT:StartTouch( entity )
end


/*---------------------------------------------------------
EndTouch
---------------------------------------------------------*/
function ENT:EndTouch( entity )
end


/*---------------------------------------------------------
Touch
---------------------------------------------------------*/
function ENT:Touch( entity )
end