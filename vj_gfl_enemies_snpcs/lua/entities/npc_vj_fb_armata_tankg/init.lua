AddCSLuaFile("shared.lua")
include('shared.lua')

ENT.Model = {"models/gflvj/fb/fb_armata_tank_turret.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want

ENT.VJ_NPC_Class = {"CLASS_FB"}

	-- ====== Sound File Paths ====== --
ENT.SoundTbl_Alert = {
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/288.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/294.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/295.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/296.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/297.wav"}



ENT.SoundTbl_CombatIdle = {
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/impossibility_to_execute_an_order/v2/302.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/executing_an_order/v2/298.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/executing_an_order/v2/299.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/executing_an_order/v2/300.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/executing_an_order/v2/301.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/294.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/295.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/296.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/297.wav"}


ENT.SoundTbl_Suppressing = {
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/impossibility_to_execute_an_order/v2/302.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/executing_an_order/v2/298.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/executing_an_order/v2/299.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/executing_an_order/v2/300.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/executing_an_order/v2/301.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/294.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/295.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/296.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/297.wav"}

ENT.SoundTbl_DangerSight = {
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/288.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/294.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/295.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/296.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/297.wav"}

ENT.SoundTbl_WeaponReload = {
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/292.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/in_action/v2/293.wav"}


ENT.SoundTbl_KilledEnemy = {
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/executing_an_order/v2/301.wav"}


ENT.SoundTbl_Pain = {
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/burning/v2/291.wav"}

ENT.SoundTbl_Death = {
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/burning/v2/289.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/burning/v2/290.wav",
"vj_killzone2/snpcs/helghast/fb_units_russian/fb_tank/burning/v2/291.wav"}

ENT.MainSoundPitch = VJ.SET(100, 100) -- Can be a number or VJ.SET
ENT.MainSoundPitchStatic = true -- Should it decide a number on spawn and use it as the main pitch?

ENT.Tank_Shell_SpawnPos = Vector(250,0,80)
ENT.Tank_Shell_DynamicLightPos = Vector(250,0,80)
ENT.Tank_Shell_MuzzleFlashPos = Vector(250,0,80)
ENT.Tank_Shell_ParticlePos = Vector(250,0,80)
ENT.Tank_AngleDiffuseNumber = 0
ENT.Tank_UseNegativeAngleDiffuseNumber = false
ENT.Tank_AngleDiffuseGeneralNumber = 2.5
ENT.Tank_UsesRightAngles = false
ENT.Tank_NotFacingTargetShootPos = 100

util.AddNetworkString("vj_fb_armata_tank_shooteffects")

function ENT:StartShootEffects()
	net.Start("vj_fb_armata_tank_shooteffects")
	net.WriteEntity(self)
	net.Broadcast()
end

function ENT:FireGun() 


	local Bullet = {}
	Bullet.Num = 1 
	Bullet.Spread = Vector(math.random(-20, 20), math.random(-20, 20), math.random(-20, 20))
	Bullet.Damage = 8
	Bullet.Force = 5
	Bullet.AmmoType = "SMG1"
	Bullet.Tracer = 1
	Bullet.TracerName = "vj_underhell_heavytracer"
	Bullet.Src = self:GetAttachment(1).Pos
	Bullet.Dir = (self:GetEnemy():GetPos()+self:GetEnemy():OBBCenter())-self:GetAttachment(1).Pos
	self:FireBullets(Bullet)
	VJ_EmitSound(self, "vj_underhell/snpc/pmc_sentry_gun/shoot1.wav", 90, self:VJ_DecideSoundPitch(100, 110))
	
	ParticleEffectAttach("vj_bms_turret_full",PATTACH_POINT_FOLLOW,self,1)
	timer.Simple(0.3,function() if IsValid(self) then self:StopParticles() end end)

	local muzzlelight = ents.Create("light_dynamic")
	muzzlelight:SetKeyValue("brightness","4")
	muzzlelight:SetKeyValue("distance","120")
	muzzlelight:Fire("Color","255 200 60")
	muzzlelight:SetPos(self:GetAttachment(1).Pos)
	muzzlelight:SetLocalAngles(self:GetAngles())
	muzzlelight:Spawn()
	muzzlelight:Activate()
	muzzlelight:SetParent(self)
	muzzlelight:Fire("TurnOn","",0)
	muzzlelight:Fire("Kill","",0.07)
	self:DeleteOnRemove(muzzlelight)
	
end

function ENT:CustomAttack()
	if IsValid(self:GetEnemy()) && !self.VJ_IsBeingControlled then
		local enemyDistance = self:GetEnemy():GetPos():Distance(self:GetPos())
		if self.Tank_FacingTarget && enemyDistance <= 3000 then
			self:FireGun()
		end
	end
end



-- All functions and variables are located inside the base files. It can be found in the GitHub Repository: https://github.com/DrVrej/VJ-Base