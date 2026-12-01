AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include( "shared.lua" )
AddCSLuaFile () 

local WORKS_UNDERWATER = true -- Can it explode underwater? If false, it will refuse to detonate while in water
local BREAKS_CONTRAPTIONS = true -- If true, the IED will unfreeze props, break welds/constraints, and detatch wheels

ENT.Volatile = false --Define this here just to be sure the client and server know what's up

local DOOR_NAMES = { --Anything that can be blasted open
"prop_door",
"prop_door_rotating"
}

local EXPLOSION_SOUNDS = {
	"ambient/fire/ignite.wav",
	"weapons/mortar/mortar_explode1.wav",
	"ambient/explosions/explode_1.wav" ,
	"ambient/explosions/exp2.wav",
	"ambient/levels/labs/electric_explosion4.wav",
	"ambient/explosions/explode_9.wav"
}

function ENT:SpawnFunction( ply, tr, fear_planted )
	if not ( !tr.Hit ) then return end
	
	local size = math.random ( 24, 24)
	
	local ent = ents.Create( "fear_planted" )
	ent:SetPos( tr.HitPos + tr.HitNormal * 24 )
	ent:Spawn()
	ent:Activate()
	ent.Owner = ply -- It shouldn't be spawned from the menu...
	return ent
end

function ENT:Initialize()
	self:SetModel( "models/weapons/fear/w_bomb.mdl" )
	self:PhysicsInit( SOLID_VPHYSICS )
	self:SetHealth( 999910000 )
	self.Volatile = false --Will explode from shock unless held!
	
	for k, v in pairs ( EXPLOSION_SOUNDS ) do
		util.PrecacheSound( v )
	end

	util.PrecacheSound( "buttons/button17.wav" )
	util.PrecacheSound( "buttons/button18.wav" )
	util.PrecacheSound( "npc/turret_floor/click1.wav" )
	util.PrecacheSound( "UI/buttonclick.wav" )

	util.PrecacheModel( "models/weapons/fear/w_bomb.mdl" )

	util.PrecacheModel( "models/props_junk/CinderBlock01a.mdl" )
	util.PrecacheModel( "models/props_junk/PropaneCanister001a.mdl" )
	util.PrecacheModel( "models/props_junk/TrashBin01a.mdl" )
end

function ENT:DetonateSignal( chain, owner, entity )
	--chain: was this a chain reaction? skip some processes
	if ( chain == false ) and (( self.NextDetonate == false ) or ( self.NextDetonate > CurTime() )) then return end
		
	if ( chain == false ) and (( owner:IsValid() == true ) and ( owner:GetWeapon( "fear_bomb" ) )) then
		owner:EmitSound( "ui/buttonclick.wav", 100, 100 )
		local wep = owner:GetWeapon( "fear_bomb" )
		wep:SendWeaponAnim( ACT_SLAM_DETONATOR_DETONATE )
		timer.Simple( 0.20, function() wep:SendWeaponAnim(ACT_SLAM_DETONATOR_IDLE) end )
		--Try to detonate...but
	end
	
	if ( chain == false ) and ( self:WaterLevel() > 2 ) and ( WORKS_UNDERWATER == false ) then
		--Bzzt.
		v:EmitSound("buttons/button18.wav",x,y,1) -- WorldSound( "buttons/button18.wav", x, y )
		self.NextDetonate = CurTime() + 0.35
		return
	end
	
	if ( chain == false ) then
		entity = self


		timer.Simple( 0.5, function() StartDetonation( chain, owner, entity) end ) --Approx. length of ringtone
		--timer.Simple( 2.874, self.Ignite, self, 8, 0 )
	elseif ( chain == true ) then
		self:EmitSound( "npc/turret_floor/click1.wav", 100, 100 )
		timer.Simple( 0.5, Detonate, chain, owner, entity )
		--timer.Simple( 0.4, self.Ignite, self, 8, 0 )
	end
	
	self.NextDetonate = false
end

function StartDetonation( chain, owner, entity )
	Detonate( chain, owner, entity )
	if ( owner ) and ( owner:GetActiveWeapon() == entity.LinkedWep ) then
		owner:StripWeapon( "fear_bomb" )
		owner:DrawViewModel( true )
	end -- Remove it from the player's inventory.	
end

function ENT:OnRemove()
	for k, v in pairs ( ents.FindByClass( "fear_bomb" ) ) do
		if ( v.Owner == self.Owner ) and ( v == self.LinkedWep ) then
			v.Owner:StripWeapon( "fear_bomb" ) -- If IED is removed, also remove the owner's SWEP (sorry!)
		end
	end
end

function ENT:OnTakeDamage( info )
	local dmgtype = info:GetDamageType()
	--Msg( dmgtype .. "\n" )
	if ( info:IsExplosionDamage() == true ) then
		local inflictor = info:GetInflictor():GetClass()
		if ( info:GetDamage() >= 30 ) and ( inflictor != "fear_planted" ) and ( inflictor != "env_explosion" ) then
			--Msg( info:GetInflictor():GetClass() .. "\n" )
			Detonate( false, self.Owner, self ) --Detonate if nearby RPGs, grenades, etc go off - but NOT other IEDs! That's handled separately
		end		
	elseif ( dmgtype == DMG_BULLET + DMG_NEVERGIB ) or ( dmgtype == DMG_BULLET + DMG_ALWAYSGIB ) or ( dmgtype == DMG_SLASH ) or ( dmgtype == DMG_BUCKSHOT + DMG_NEVERGIB ) or ( dmgtype == DMG_BUCKSHOT + DMG_ALWAYSGIB ) or ( dmgtype == DMG_AIRBOAT ) or ( dmgtype == DMG_CLUB )  then
		--Do not include DMG_BLAST, that's handled above
		local newhp = ( self:Health() - info:GetDamage() )
		self:SetHealth( newhp )
		if ( newhp <= 0 ) then
			Detonate( false, self.Owner, self )
		end
	end
end

function CreateShrapnel( ent, amount, model, displacement, spread, angoffset, mass )
	
	--local face = ent:GetUp() -- Stick with the global "up"
	local face = Vector( 0, 0, 1 ) -- But not perfectly straight up...
	--local face = Vector( math.Rand( -0.1, 0.1 ), math.Rand( -0.1, 0.1 ), math.Rand( 0.950, 1.000 ) ) --Vertical axis gets tilted a little
	--Msg( "Launch angle: " .. tostring( face ) .. "\n" )
	
	local ang = Angle( 0, 0, 0 )
	local center = nil
	
	for k = 1, ( 2 * amount ), 1 do --The first pass (k through amount) spawns debris above center, the second pass (amount through 2*amount) spawns debris below
	
		ang:RotateAroundAxis( face, ( 360 / ( amount * math.Rand( 0.8, 1.2 ) ) ) + angoffset ) --Randomly modify angle separation just slightly
		
		if ( k <= amount ) then
			center = ent:GetPos() + ( face * displacement ) --Up
		elseif ( k > amount ) then
			center = ent:GetPos() - ( face * displacement ) --Down
		end

		local newpos = center + ( ang:Forward() * spread )
		local contents = util.PointContents( newpos )
		local trdata = {}
		
		trdata.start = center
		trdata.endpos = newpos
		
		local res = util.TraceLine( trdata )
		--Msg( "Hit a " .. tostring(res.Hit) .. " with pos " .. tostring(center) .. " to " .. tostring( newpos ) .. " \n")
		

	end	
end


function Detonate( chain, owner, ent )
	
	-- Physics effects first
	if ( ent:IsValid() == false ) then return end 
	if ( ent.Ringtone ) then ent.Ringtone:Stop() end
	
	local pos = ent:GetPos()
	
	--Spawn some shrapnel

	--CreateShrapnel( ent, 12, "models/props_junk/Shoe001a.mdl", 25, 6, 11.25, 16 )
	--CreateShrapnel( ent, 6, "models/props_lab/huladoll.mdl", 25, 6, 0, 25 )
	--CreateShrapnel( ent, 8, "models/props_lab/jar01a.mdl", 25, 6, 0, 1 )
	
	local nearby = ents.FindInSphere( pos, 200 )
	
	for k, v in pairs ( nearby ) do
	
		if ( v:GetPhysicsObject():IsValid() == true ) and ( BREAKS_CONTRAPTIONS == true ) then
			v:GetPhysicsObject():EnableMotion( true ) -- Unfreeze all objects
			constraint.RemoveAll( v ) -- Break constraints
			--Wheels are very hard to break, so just replace them with an identical prop_physics
			--This code is what the "Magnetize" STOOL does

		end
		
		local class = v:GetClass()
		for l, m in ipairs ( DOOR_NAMES ) do
			if ( class == m ) then
				v:Fire( "Unlock" )
				v:Fire( "Open" ) --Here's Johnny
			end
		end
		
		if ( class == "func_breakable" ) then
			v:Fire( "break" ) --Bye window
		end
	end

	--Explosion
	local ex = ents.Create( "env_explosion" )
	ex:SetKeyValue( "iMagnitude", 170 )

	ex:SetPos( pos )
	ex:SetOwner( owner )
	ex:Spawn()
	ex:Activate()
	local physex = ents.Create( "env_physexplosion" )
	physex:SetKeyValue( "magnitude", 170 )
	physex:SetPos( pos )
	physex:SetOwner( owner )
	physex:SetKeyValue( "spawnflags", "11" )
	physex:Spawn()
	physex:Activate()
	local ar2exp = ents.Create( "env_ar2explosion" )
	ar2exp:SetPos( pos )
	ar2exp:Spawn()
	ar2exp:Activate()
	--ar2exp:SetKeyValue("material", "Sprites/tp_beam001")
	ar2exp:SetKeyValue("material", "Effects/fire_cloud2")
	local ar3exp = ents.Create( "env_ar2explosion" )
	ar3exp:SetPos( pos )
	ar3exp:Spawn()
	ar3exp:Activate()
	--ar3exp:SetKeyValue("material", "Sprites/tp_beam001")	
	local quake = ents.Create( "env_shake" )
	quake:SetKeyValue( "amplitude", 4 )
	quake:SetKeyValue( "radius", 50 )
	quake:SetKeyValue( "duration", 8 )
	quake:SetKeyValue( "frequency", 128 )
	quake:SetKeyValue( "spawnflags", "28" ) --Shake objects in the air, physics, and ropes
	--[[
	local fire = ents.Create( "env_fire" )
	fire:SetKeyValue( "health", 8 )
	fire:SetKeyValue( "firesize", 10 ) --Height of fire?
	fire:SetKeyValue( "fireattack", 0 )
	fire:SetKeyValue( "spawnflags", "136" ) --Delete when out, start full
	]]
	local spark = ents.Create( "env_spark" )
	spark:SetPos( pos )
	spark:SetKeyValue( "Magnitude", 8 )
	spark:SetKeyValue( "TrailLength", 2 )
	
	spark:SetKeyValue( "spawnflags", "512" ) -- Directional
	spark:Activate()
	spark:Spawn()
	
	local efdata = EffectData()
	efdata:SetOrigin( pos )
	efdata:SetStart( pos )
	efdata:SetScale( 5 )
	util.Effect( "HelicopterMegaBomb", efdata )
	util.Effect( "cball_explode", efdata )
	
	ar2exp:Fire( "explode" )
	ar3exp:Fire( "explode" )
	physex:Fire( "explode" )
	ex:Fire( "explode" )
	quake:Fire( "StartShake" )
	spark:Fire( "SparkOnce" )
	--fire:Fire( "StartFire" ) -- Not stable
	
	
	--timer.Simple( 8, ex.Remove, ex ) -- env_explosion entities seem to clean themselves up
	
	
	--timer.Simple( 8, fire.Remove, fire )

	--Todo
	--Trails! Debris doesn't need to catch on fire if manual trails are added...maybe even extinguish?
	--Compatibility with other prop protection systems
	--Timer error if IED detonates itself less than 0.2 seconds after clicking
	
	--Maybe todo
	--Replace sound filenames with script names
	--Add some sort of flare or large light?
	
	--DONE Fix material lighting bumpmap problems with IED
	--DONE When attached to NPCs, don't offset position
	--DONE Shockproof when host entities are gravgun/physgun held
	--DONE Bullet/physics damage?
	--DONE Check for displacement with trace on ied plant entry
	--DONE Spawn icon
	--DONE Undo replacement for magnetized wheels
	--DONE Remember "linked weapon" to only remove the specific swep that planted a specific ied
	--DONE Spawn a little out from world to prevent displacement screwups
	--DONE Precache shrapnel models
	--DONE Timer errors on 8-sec post detonate
	--DONE Angle variance (not shoot straight up)
	--DONE Reduce debris lifetime	
	--DONE Remove all of these explosion entities?
	--DONE Launch shrapnel projectiles
	--DONE Semi-random detonation time (not exactly 3sec)
	--DONE Wheels aren't getting removed by ied
	--DONE Take physics damage: EXPLODE!
	--DONE Simple prop protection: owner should be "world"?
	--DONE Isn't getting removed when...player changes state after detonation? Vehicle entrance?
	--DONE Resources for client downloads
	--DONE Invisible held after planted (or replace with phone?)
	--DONE Sort out holdtypes - why aren't they working?
	--DONE Spawn IED facing the player
	--DONE RE-SHOW VIEWMODEL IF IED IS DELETED!!
	--DONE Add velocity: thrown away from player
	--DONE DETONATION ANIMATION
	--DONE Click multiple times = timer errors!
	--DONE Investigate working/broken explosion effects - weld breaks, doors open, breakables etc
	--DONE Cut off ringtone if detonated early from shock?
	--DONE Ringtone ringer
	--DONE fix super lag if you're on fire
	--DONE gamemode hooks: disable shock explosions when held by physgun or gravgun
	--DONE CLEAN UP TIMERS ON PLAYER DEATH!
	--DONE Blast open nearby doors
	--DONE Prevent switch while planting
	--DONE explode on high physics impact
	--DONE New SWEP for detonator?
	--DONE Entity.PointAtEntity!	
		
	for k, v in pairs ( nearby ) do
		if ( v != ent ) and ( v:GetClass() == "fear_planted" ) then
			--Found a nearby IED? Set it off! (Chain reaction)
			v:DetonateSignal( true, v.Owner, v )
		elseif ( v:GetClass() != "fear_planted" ) and ( v:GetClass() != "player" ) and ( v:GetPhysicsObject():IsValid() ) then
			--Set everything nearby on fire, except players and the things they carried
			--Must have a valid phys obj to catch fire
			v:Ignite( 8, 0 )
		end
	end
		

	
	for k, v in pairs ( EXPLOSION_SOUNDS ) do
		ent:EmitSound(v,140,100,1) -- WorldSound( "buttons/button18.wav", x, y )
		--WorldSound is better at handling soundlevels than EmitSound
	end
	
	ent:Remove() -- Clean up the bomb.
end

function ENT:PhysicsCollide( data, physobj )
	if ( data.Speed >= 400 ) and ( self.Volatile == true ) then
		--IED won't survive a 15ft fall or a gravgun mortar launch
		Detonate( false, self.Owner, self )
	end
end

function ENT:WasPlanted( ply, ent )
	self.Owner = ply --Just a debug artifact
end

--Finally, keep the IED shockproof while held with gravgun/physgun :)
--Or when the host entity is held with the gravgun/physgun

function Prime( player, entity )
	if ( entity:GetClass() == "fear_planted" ) then
		--Msg ( "Primed\n" )
		entity.Volatile = true
	end
	for k, v in pairs ( constraint.GetAllConstrainedEntities( entity ) ) do
		if ( v:GetClass() == "fear_planted" ) then
			v.Volatile = true
		end
	end
end

function Defuse( player, entity )
	if ( entity:GetClass() == "fear_planted" ) then
		--Msg ( "Defused\n" )
		entity.Volatile = false
	end
	for k, v in pairs ( constraint.GetAllConstrainedEntities( entity ) ) do
		if ( v:GetClass() == "fear_planted" ) then
			v.Volatile = false
		end
	end	
end

hook.Add( "GravGunOnDropped", "GravGunPrime", Prime )
hook.Add( "PhysgunDrop", "PhysgunPrime", Prime )
hook.Add( "GravGunOnPickedUp", "GravGunDefuse", Defuse )
hook.Add( "PhysgunPickup", "PhysgunDefuse", Defuse )
