AddCSLuaFile("shared.lua")
include('shared.lua')

ENT.Model = {"models/ultilife_enforcer_male_pm.mdl"} -- The game will pick a random model from the table when the SNPC is spawned | Add as many as you want
ENT.StartHealth = 350
ENT.HullType = HULL_HUMAN
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.VJ_NPC_Class = {"CLASS_ultilife"} 

ENT.BloodColor = "Red" 
ENT.SightDistance = 8000 -- How far it can see
ENT.HasMeleeAttack = true
ENT.UsePlayerModelMovement  = true

ENT.ShootDistance = 2750
ENT.MeleeAttackDamage = 32
ENT.SquadName = "vj_ultilife" -- Squad name, console error will happen if two groups that are enemy and try to squad!
ENT.FootStepTimeRun = 0.4 -- Next foot step sound when it is running
ENT.FootStepTimeWalk = 0.5 -- Next foot step sound when it is walking
ENT.HasGrenadeAttack = false -- Should the SNPC have a grenade attack
ENT.CallForHelp = true -- Does the SNPC call for help
ENT.CallForHelpDistance = 600 -- -- How far away the SNPC's call for help goes | Counted in World Units
ENT.HasCallForHelpAnimation = true -- if true, it will play the call for help animation
ENT.AnimTbl_CallForHelp = {ACT_SIGNAL_ADVANCE,ACT_SIGNAL_FORWARD,ACT_SIGNAL_GROUP} -- Call For Help Animations
ENT.NextCallForHelpTime = 10 -- Time until it calls for help again
ENT.WaitForEnemyToComeOutTime1 = 2 -- How much time should it wait until it starts chasing the enemy | First number in math.random
ENT.WaitForEnemyToComeOutTime2 = 3 -- How much time should it wait until it starts chasing the enemy | Second number in math.random
ENT.AnimTbl_Flinch = {ACT_FLINCH_PHYSICS} -- If it uses normal based animation, use this
ENT.OnlyDoKillFriendlyWhenClear = true
ENT.HasOnKilledFriendlySound = true

	-- ====== Sound File Paths ====== --
ENT.SoundTbl_Alert = {"npc/fear_soldier2/21387b.ogg","npc/fear_soldier/vo/fear_allsquadsfallbacktotherallypoint.wav","npc/fear_soldier/vo/fear_anymovement.wav","npc/fear_soldier/vo/fear_contact.wav","npc/fear_soldier/vo/fear_gotavisual.wav","npc/fear_soldier/vo/fear_headsup.wav","npc/fear_soldier/vo/fear_hostile.wav","npc/fear_soldier/vo/fear_huh.wav","npc/fear_soldier/vo/fear_look.wav","npc/fear_soldier/vo/fear_movement2.wav","npc/fear_soldier/vo/fear_ohshit.wav","npc/fear_soldier/vo/fear_overthere.wav","npc/fear_soldier/vo/fear_overthere2.wav","npc/fear_soldier/vo/fear_targetsighted.wav","npc/fear_soldier/vo/fear_thereheis2.wav","npc/fear_soldier/vo/fear_watchit.wav","npc/fear_soldier/vo/fear_wegotcontact.wav","npc/fear_soldier/vo/fear_wegotcontact2.wav","npc/fear_soldier/vo/fear_whatthehell.wav"}
ENT.SoundTbl_Death = {"npc/fear_soldier/fear_die1.wav","npc/fear_soldier/fear_die2.wav","npc/fear_soldier/fear_die3.wav","npc/fear_soldier/fear_die4.wav","npc/fear_soldier/fear_die5.wav","npc/fear_soldier/fear_die6.wav","npc/fear_soldier/fear_die7.wav","npc/fear_soldier/fear_die8.wav","npc/fear_soldier/fear_die9.wav"}
ENT.SoundTbl_Pain = {"npc/fear_soldier2/21356.ogg","npc/fear_soldier2/21300b.ogg","npc/fear_soldier2/21300a.ogg","npc/fear_soldier/vo/fear_coverme.wav","npc/fear_soldier/vo/fear_fuck.wav","npc/fear_soldier/vo/fear_icant.wav","npc/fear_soldier/vo/fear_imhit.wav","npc/fear_soldier/vo/fear_imoutofshot.wav","npc/fear_soldier/vo/fear_shit.wav","npc/fear_soldier/vo/fear_wegotamandown.wav","npc/fear_soldier/vo/fear_whatthehell.wav","npc/fear_soldier/fear_pain1.wav","npc/fear_soldier/fear_pain2.wav","npc/fear_soldier/fear_pain3.wav","npc/fear_soldier/fear_pain4.wav","npc/fear_soldier/fear_pain5.wav","npc/fear_soldier/fear_pain6.wav"}
ENT.SoundTbl_CombatIdle = {"npc/fear_soldier2/21405.ogg","npc/fear_soldier2/21380.ogg","npc/fear_soldier2/21375.ogg","npc/fear_soldier2/21342.ogg","npc/fear_soldier2/21328.ogg","npc/fear_soldier2/21327.ogg","npc/fear_soldier2/21322.ogg","npc/fear_soldier2/21320.ogg","npc/fear_soldier2/21267b.ogg","npc/fear_soldier2/21256.ogg","npc/fear_soldier2/21238.ogg","npc/fear_soldier2/21233.ogg","npc/fear_soldier2/21183.ogg","npc/fear_soldier/vo/fear_advance.wav","npc/fear_soldier/vo/fear_advancing.wav","npc/fear_soldier/vo/fear_behindyou.wav","npc/fear_soldier/vo/fear_checkyourfire.wav","npc/fear_soldier/vo/fear_closein.wav","npc/fear_soldier/vo/fear_comeon.wav","npc/fear_soldier/vo/fear_coverthatentry.wav","npc/fear_soldier/vo/fear_cuthimoff.wav","npc/fear_soldier/vo/fear_destroyit.wav","npc/fear_soldier/vo/fear_dontlethimgetaway.wav","npc/fear_soldier/vo/fear_finishhim.wav","npc/fear_soldier/vo/fear_flushhimout.wav","npc/fear_soldier/vo/fear_followme.wav","npc/fear_soldier/vo/fear_foward.wav","npc/fear_soldier/vo/fear_getagrip.wav","npc/fear_soldier/vo/fear_getawayfromthere.wav","npc/fear_soldier/vo/fear_getitoff.wav","npc/fear_soldier/vo/fear_getoutofhere.wav","npc/fear_soldier/vo/fear_getoutofthere.wav","npc/fear_soldier/vo/fear_getoutoftheway.wav","npc/fear_soldier/vo/fear_go.wav","npc/fear_soldier/vo/fear_gogo.wav","npc/fear_soldier/vo/fear_gogogo.wav","npc/fear_soldier/vo/fear_gogogo2.wav","npc/fear_soldier/vo/fear_gothim.wav","npc/fear_soldier/vo/fear_hegotaway.wav","npc/fear_soldier/vo/fear_helpgetitoff.wav","npc/fear_soldier/vo/fear_hemaytrytocomethisway.wav","npc/fear_soldier/vo/fear_hesclosedin.wav","npc/fear_soldier/vo/fear_hesdown.wav","npc/fear_soldier/vo/fear_hesexposed.wav","npc/fear_soldier/vo/fear_hesfallingback.wav","npc/fear_soldier/vo/fear_hesonthemove.wav","npc/fear_soldier/vo/fear_hesoverthere.wav","npc/fear_soldier/vo/fear_hessightingoutonyour.wav","npc/fear_soldier/vo/fear_hestryingtoflank.wav","npc/fear_soldier/vo/fear_imtrying.wav","npc/fear_soldier/vo/fear_justmove.wav","npc/fear_soldier/vo/fear_killhim.wav","npc/fear_soldier/vo/fear_securethearea.wav","npc/fear_soldier/vo/fear_somebodyhelpme.wav","npc/fear_soldier/vo/fear_staydown.wav","npc/fear_soldier/vo/fear_stopwastingammo.wav","npc/fear_soldier/vo/fear_wecantstophim.wav"}
ENT.SoundTbl_OnGrenadeSight = {"npc/fear_soldier/vo/fear_clearout.wav","npc/fear_soldier/vo/fear_fireinthehole.wav","npc/fear_soldier/vo/fear_fuck.wav","npc/fear_soldier/vo/fear_getdowngetdown.wav","npc/fear_soldier/vo/fear_grenade.wav","npc/fear_soldier/vo/fear_grenadegetdown.wav","npc/fear_soldier/vo/fear_grenadeout.wav","npc/fear_soldier/vo/fear_lookoutgrenade.wav","npc/fear_soldier/vo/fear_watchoutgrenade.wav"} 
ENT.SoundTbl_OnKilledEnemy = {"npc/fear_soldier2/21362b.ogg","npc/fear_soldier/vo/fear_didwegethim.wav","npc/fear_soldier/vo/fear_diemotherfucker.wav","npc/fear_soldier/vo/fear_enemyneutralized.wav","npc/fear_soldier/vo/fear_ishedead.wav","npc/fear_soldier/vo/fear_isitclear.wav","npc/fear_soldier/vo/fear_ithinkhesdown.wav","npc/fear_soldier/vo/fear_mandown.wav","npc/fear_soldier/vo/fear_mandown2.wav","npc/fear_soldier/vo/fear_shitithinkhesdown.wav","npc/fear_soldier/vo/fear_threatneutralized2.wav"}
ENT.SoundTbl_Idle = {"npc/fear_soldier2/21366.ogg","npc/fear_soldier2/21365b.ogg","npc/fear_soldier2/21236.ogg","npc/fear_soldier/vo/fear_becareful.wav","npc/fear_soldier/vo/fear_calmdown.wav","npc/fear_soldier/vo/fear_cantconfirm.wav","npc/fear_soldier/vo/fear_careful.wav","npc/fear_soldier/vo/fear_checkin.wav","npc/fear_soldier/vo/fear_checkin2.wav","npc/fear_soldier/vo/fear_checkyoursix.wav","npc/fear_soldier/vo/fear_closeing.wav","npc/fear_soldier/vo/fear_commandtargetisdown.wav","npc/fear_soldier/vo/fear_commandtheresnosignofenemyactivity.wav","npc/fear_soldier/vo/fear_commandthisisechosevenshouldweinvestigate.wav","npc/fear_soldier/vo/fear_copy.wav","npc/fear_soldier/vo/fear_dontletuponhim.wav","npc/fear_soldier/vo/fear_doyouneedbackup.wav","npc/fear_soldier/vo/fear_echoninersightsarecold.wav","npc/fear_soldier/vo/fear_echoseveninposition.wav","npc/fear_soldier/vo/fear_echosixinposition.wav","npc/fear_soldier/vo/fear_echozeroalltargetsaredown.wav","npc/fear_soldier/vo/fear_echozeroreport.wav","npc/fear_soldier/vo/fear_getawayfromhim.wav","npc/fear_soldier/vo/fear_getback.wav","npc/fear_soldier/vo/fear_getbacktoyourpost.wav","npc/fear_soldier/vo/fear_gladtohearit.wav","npc/fear_soldier/vo/fear_inposition.wav","npc/fear_soldier/vo/fear_inposition2.wav","npc/fear_soldier/vo/fear_iseesomething.wav","npc/fear_soldier/vo/fear_keepyourmouthshut.wav","npc/fear_soldier/vo/fear_moveup.wav","npc/fear_soldier/vo/fear_nothinginreport.wav","npc/fear_soldier/vo/fear_notsure.wav","npc/fear_soldier/vo/fear_noway.wav","npc/fear_soldier/vo/fear_report.wav","npc/fear_soldier/vo/fear_report2.wav","npc/fear_soldier/vo/fear_resumepatrol.wav","npc/fear_soldier/vo/fear_roger.wav","npc/fear_soldier/vo/fear_roger2.wav","npc/fear_soldier/vo/fear_roger3.wav","npc/fear_soldier/vo/fear_threatsighted.wav","npc/fear_soldier/vo/fear_understood.wav","npc/fear_soldier/vo/fear_understood2.wav","npc/fear_soldier/vo/fear_understood3.wav","npc/fear_soldier/vo/fear_watchyourstep.wav","npc/fear_soldier/vo/fear_whereshouldigo.wav","npc/fear_soldier/vo/fear_yessir2.wav","npc/fear_soldier2/14175.ogg","npc/fear_soldier2/14179.ogg","npc/fear_soldier2/14181.ogg","npc/fear_soldier2/14288.ogg","npc/fear_soldier2/14289.ogg","npc/fear_soldier2/14320.ogg","npc/fear_soldier2/14347.ogg","npc/fear_soldier2/14348.ogg","npc/fear_soldier2/14349.ogg","npc/fear_soldier2/14354.ogg","npc/fear_soldier2/14371.ogg","npc/fear_soldier2/14489.ogg","npc/fear_soldier2/14492.ogg","npc/fear_soldier2/14494.ogg","npc/fear_soldier2/14561.ogg","npc/fear_soldier2/14678.ogg","npc/fear_soldier2/14679.ogg","npc/fear_soldier2/14794.ogg"}
ENT.SoundTbl_OnReceiveOrder = {"npc/fear_soldier/vo/fear_affirmative.wav","npc/fear_soldier/vo/fear_affirmative2.wav","npc/fear_soldier/vo/fear_copythat.wav"}
ENT.SoundTbl_BecomeEnemyToPlayer = {"npc/fear_soldier/vo/fear_getbehindme.wav"}
ENT.SoundTbl_WeaponReload = {"npc/fear_soldier2/21404.ogg","npc/fear_soldier2/21403.ogg","npc/fear_soldier2/21402.ogg","npc/fear_soldier2/21401.ogg","npc/fear_soldier2/21399i.ogg","npc/fear_soldier2/21399e.ogg","npc/fear_soldier/vo/fear_allteamsconvergeonmyposition.wav","npc/fear_soldier/vo/fear_back.wav","npc/fear_soldier/vo/fear_ceasefire.wav","npc/fear_soldier/vo/fear_fallback!.wav","npc/fear_soldier/vo/fear_fallback1.wav","npc/fear_soldier/vo/fear_icantgetashot.wav","npc/fear_soldier/vo/fear_idle1.wav","npc/fear_soldier/vo/fear_idle2.wav"}
ENT.SoundTbl_CallForHelp = {"npc/fear_soldier/vo/fear_help.wav","npc/fear_soldier/vo/fear_ineedbackup.wav","npc/fear_soldier/vo/fear_ineedhelp.wav"}
ENT.SoundTbl_MedicReceiveHeal = {"npc/fear_soldier/vo/fear_imalright.wav","npc/fear_soldier/vo/fear_imgood.wav"}
ENT.SoundTbl_Suppressing = {"npc/fear_soldier/vo/fear_copythatinposition.wav","npc/fear_soldier/vo/fear_givemecoverfire.wav","npc/fear_soldier/vo/fear_givemesupressingfire.wav","npc/fear_soldier/vo/fear_holdpositionhere.wav","npc/fear_soldier/vo/fear_holdposition2.wav","npc/fear_soldier/vo/fear_holdup2.wav","npc/fear_soldier/vo/fear_igotyoucovered.wav"}
ENT.SoundTbl_MedicBeforeHeal = {"npc/fear_soldier/vo/fear_youalright.wav"}

ENT.DefaultSoundTbl_MeleeAttack = {"physics/body/body_medium_impact_hard1.wav","physics/body/body_medium_impact_hard2.wav","physics/body/body_medium_impact_hard3.wav","physics/body/body_medium_impact_hard4.wav","physics/body/body_medium_impact_hard5.wav","physics/body/body_medium_impact_hard6.wav"}
ENT.DefaultSoundTbl_MeleeAttackMiss = {"npc/zombie/claw_miss1.wav","npc/zombie/claw_miss2.wav"}
ENT.DefaultSoundTbl_Impact = {"physics/flesh/flesh_impact_bullet1.wav","physics/flesh/flesh_impact_bullet2.wav","physics/flesh/flesh_impact_bullet3.wav","physics/flesh/flesh_impact_bullet4.wav","physics/flesh/flesh_impact_bullet5.wav"}
ENT.DefaultSoundTbl_MedicAfterHeal = {"items/smallmedkit1.wav"}

--21397 pnv

ENT.SoundTbl_FootStep = {"npc/fear_soldier/gear1.wav","npc/fear_soldier/gear2.wav","npc/fear_soldier/gear3.wav","npc/fear_soldier/gear4.wav","npc/fear_soldier/gear5.wav","npc/fear_soldier/gear6.wav","npc/fear_soldier/gear7.wav","npc/fear_soldier/gear8.wav","npc/fear_soldier/gear9.wav","npc/fear_soldier/gear10.wav"}
ENT.FootStepPitch1 = 100
ENT.FootStepPitch2 = 100
ENT.FootStepSoundLevel = 55

ENT.SoundTbl_GrenadeAttack = {"npc/fear_soldier2/21065a.ogg","npc/fear_soldier/vo/fear_getdown.wav","npc/fear_soldier/vo/fear_getdown2.wav","npc/fear_soldier/vo/fear_getdown3.wav","npc/fear_soldier/vo/fear_trytoflank.wav"}
ENT.SoundTbl_AllyDeath = {"npc/fear_soldier2/21359e.ogg","npc/fear_soldier2/21034c.ogg","npc/fear_soldier2/21027.ogg","npc/fear_soldier/vo/fear_hellyeah.wav","npc/fear_soldier/vo/fear_hewipedoutthewholesquad.wav","npc/fear_soldier/vo/fear_ishedead.wav","npc/fear_soldier/vo/fear_needbackupnow.wav","npc/fear_soldier/vo/fear_welostaman.wav"}
ENT.SoundTbl_LostEnemy = {"npc/fear_soldier2/21180a.ogg","npc/fear_soldier2/21095c.ogg","npc/fear_soldier/vo/fear_anyoneseehim.wav","npc/fear_soldier/vo/fear_areasecure.wav","npc/fear_soldier/vo/fear_canyouseeanything.wav","npc/fear_soldier/vo/fear_checkitout.wav","npc/fear_soldier/vo/fear_checkitout2.wav","npc/fear_soldier/vo/fear_didyouseethat.wav","npc/fear_soldier/vo/fear_doyouseehim.wav","npc/fear_soldier/vo/fear_findhim.wav","npc/fear_soldier/vo/fear_hesnothere.wav","npc/fear_soldier/vo/fear_icantsee1.wav","npc/fear_soldier/vo/fear_icantseeshit.wav","npc/fear_soldier/vo/fear_ilosthim.wav","npc/fear_soldier/vo/fear_imgoingtopatrolthearea.wav","npc/fear_soldier/vo/fear_lostcontact.wav","npc/fear_soldier/vo/fear_negativestayput.wav","npc/fear_soldier/vo/fear_no.wav","npc/fear_soldier/vo/fear_nofuckingway.wav","npc/fear_soldier/vo/fear_nosignofhim.wav","npc/fear_soldier/vo/fear_nowyourclear.wav","npc/fear_soldier/vo/fear_recon.wav","npc/fear_soldier/vo/fear_searchtheentirearea.wav","npc/fear_soldier/vo/fear_serching.wav","npc/fear_soldier/vo/fear_wheredhego.wav","npc/fear_soldier/vo/fear_whereishe.wav"}
ENT.SoundTbl_Investigate = {"npc/fear_soldier/vo/fear_allclear.wav","npc/fear_soldier/vo/fear_allclear2.wav","npc/fear_soldier/vo/fear_allclear3.wav","npc/fear_soldier/vo/fear_clear1.wav"}
ENT.AllyDeathSoundChance = 1

ENT.HasGrenadeAttack = true -- Should the SNPC have a grenade attack
ENT.GrenadeAttackEntity = "obj_vj_fear_grenade" -- The entity that the SNPC throws | Half Life 2 Grenade: "npc_grenade_frag"
ENT.GrenadeAttackModel = "models/comrade/weapons/fear/w_grenade.mdl" -- The model for the grenade entity
ENT.AnimTbl_GrenadeAttack = {"grenThrow"} -- Grenade Attack Animations
ENT.GrenadeAttackAnimationDelay = 0 -- It will wait certain amount of time before playing the animation
ENT.GrenadeAttackAnimationFaceEnemy = true -- Should it face the enemy while playing the grenade attack animation
ENT.NextThrowGrenadeTime1 = 8 -- Time until it runs the throw grenade code again | The first # in math.random
ENT.NextThrowGrenadeTime2 = 14 -- Time until it runs the throw grenade code again | The second # in math.random
ENT.ThrowGrenadeChance = 2 -- Chance that it will throw the grenade | Set to 1 to throw all the time
ENT.GrenadeAttackThrowDistance = 890 -- How far it can throw grenades
ENT.GrenadeAttackThrowDistanceClose = 400 -- How close until it stops throwing grenades
ENT.IdleSoundChance = 2
ENT.AllyDeathSoundChance = 1
ENT.SuppressingSoundChance = 1
ENT.NextSoundTime_Idle1 = 10
ENT.NextSoundTime_Idle2 = 15



function ENT:CustomOnThink()
self.SquadName = "vj_replica_elite"
if self.SquadSound == true then
self.SoundTbl_Alert = {"npc/fear_soldier/vo/fear_commandwegothostiles.wav","npc/fear_soldier2/14308.ogg"}
self.SoundTbl_CombatIdle = {"npc/fear_soldier/vo/fear_commandwehavecontactatsectorthree.wav","npc/fear_soldier/vo/fear_negative.wav","npc/fear_soldier/vo/fear_negative2.wav","npc/fear_soldier/vo/fear_nosir.wav","npc/fear_soldier/vo/fear_rogerthat.wav","npc/fear_soldier/vo/fear_spreadout.wav","npc/fear_soldier/vo/fear_spreadout3.wav","npc/fear_soldier/vo/fear_squadmoveup.wav","npc/fear_soldier/vo/fear_wegotenemymovementinthissector.wav"}
self.SoundTbl_OnGrenadeSight = {"npc/fear_soldier/vo/fear_squadgettocover.wav"} 
self.SoundTbl_Idle = {"npc/fear_soldier/vo/fear_commandwelostcontactwiththesearchteam.wav","npc/fear_soldier/vo/fear_commandwhatsthesiprep.wav","npc/fear_soldier/vo/fear_negative.wav","npc/fear_soldier/vo/fear_negative2.wav","npc/fear_soldier/vo/fear_negativeilldispatchasearchteam.wav","npc/fear_soldier/vo/fear_negativestayput2.wav","npc/fear_soldier/vo/fear_nosir.wav","npc/fear_soldier/vo/fear_rogerthat.wav","npc/fear_soldier/vo/fear_squadcheckin.wav","npc/fear_soldier/vo/fear_wait.wav","npc/fear_soldier/vo/fear_waithere2.wav","npc/fear_soldier/vo/fear_yessir3.wav","npc/fear_soldier/vo/fear_zuluandsevennothingtoreport.wav","npc/fear_soldier2/14107.ogg","npc/fear_soldier2/14112.ogg","npc/fear_soldier2/14115.ogg","npc/fear_soldier2/14170.ogg","npc/fear_soldier2/14172.ogg","npc/fear_soldier2/14173.ogg","npc/fear_soldier2/14175.ogg","npc/fear_soldier2/14201.ogg","npc/fear_soldier2/14206.ogg","npc/fear_soldier2/14250.ogg","npc/fear_soldier2/14279.ogg","npc/fear_soldier2/14319.ogg","npc/fear_soldier2/14628.ogg","npc/fear_soldier2/14634.ogg","npc/fear_soldier2/15432.ogg","npc/fear_soldier2/15442.ogg"}
self.SoundTbl_AllyDeath = {"npc/fear_soldier/vo/fear_commandwecouldusesomereinfocements.wav","npc/fear_soldier/vo/fear_whatisit.wav","npc/fear_soldier2/14178.ogg"}
self.SoundTbl_OnKilledEnemy = {"npc/fear_soldier2/14577.ogg"}
end			
end
--------------------------------------------------------------------------------------------------------------------------------------------
 function ENT:CustomOnInitialize()
self.SquadSound = false	
if math.random(1,2) == 1  then self.DisableWandering = true end
if math.random(1,5) == 1 then self.IsMedicSNPC = true end
self:SetCollisionBounds(Vector(13, 13, 72), -Vector(13, 13, 2))
self:SetSkin(14)
self:SetBodygroup(7,1)
self:SetBodygroup(11,1)
self:SetBodygroup(12,1)
						local lamp2 = ents.Create("env_sprite")
					lamp2:SetKeyValue("model","vj_base/sprites/vj_glow1.vmt")
					lamp2:SetKeyValue("scale","0.011")
					lamp2:SetKeyValue("rendermode","5")
					lamp2:SetKeyValue("rendercolor","255 150 0")
					lamp2:SetKeyValue("spawnflags","1") -- If animated
					lamp2:SetParent(self)
					lamp2:Fire("SetParentAttachment","eyes3",0)
					lamp2:Spawn()
					lamp2:Activate()

				self:DeleteOnRemove(lamp2)
						local lamp3 = ents.Create("env_sprite")
					lamp3:SetKeyValue("model","vj_base/sprites/vj_glow1.vmt")
					lamp3:SetKeyValue("scale","0.031")
					lamp3:SetKeyValue("rendermode","5")
					lamp3:SetKeyValue("rendercolor","50 25 0")
					lamp3:SetKeyValue("spawnflags","1") -- If animated
					lamp3:SetParent(self)
					lamp3:Fire("SetParentAttachment","eyes1",0)
					lamp3:Spawn()
					lamp3:Activate()

					self:DeleteOnRemove(lamp3)	
						local lamp = ents.Create("env_sprite")
					lamp:SetKeyValue("model","vj_base/sprites/vj_glow1.vmt")
					lamp:SetKeyValue("scale","0.051")
					lamp:SetKeyValue("rendermode","5")
					lamp:SetKeyValue("rendercolor","15 7 0")
					lamp:SetKeyValue("spawnflags","1") -- If animated
					lamp:SetParent(self)
					lamp:Fire("SetParentAttachment","eyes1",0)
					lamp:Spawn()
					lamp:Activate()

					self:DeleteOnRemove(lamp)
					
					
						local lamp4 = ents.Create("env_sprite")
					lamp4:SetKeyValue("model","vj_base/sprites/vj_glow1.vmt")
					lamp4:SetKeyValue("scale","0.011")
					lamp4:SetKeyValue("rendermode","5")
					lamp4:SetKeyValue("rendercolor","255 150 0")
					lamp4:SetKeyValue("spawnflags","1") -- If animated
					lamp4:SetParent(self)
					lamp4:Fire("SetParentAttachment","eyes2",0)
					lamp4:Spawn()
					lamp4:Activate()

				self:DeleteOnRemove(lamp4)
						local lamp5 = ents.Create("env_sprite")
					lamp5:SetKeyValue("model","vj_base/sprites/vj_glow1.vmt")
					lamp5:SetKeyValue("scale","0.031")
					lamp5:SetKeyValue("rendermode","5")
					lamp5:SetKeyValue("rendercolor","50 25 0")
					lamp5:SetKeyValue("spawnflags","1") -- If animated
					lamp5:SetParent(self)
					lamp5:Fire("SetParentAttachment","eyes4",0)
					lamp5:Spawn()
					lamp5:Activate()

					self:DeleteOnRemove(lamp5)	
						local lamp6 = ents.Create("env_sprite")
					lamp6:SetKeyValue("model","vj_base/sprites/vj_glow1.vmt")
					lamp6:SetKeyValue("scale","0.051")
					lamp6:SetKeyValue("rendermode","5")
					lamp6:SetKeyValue("rendercolor","15 7 0")
					lamp6:SetKeyValue("spawnflags","1") -- If animated
					lamp6:SetParent(self)
					lamp6:Fire("SetParentAttachment","eyes4",0)
					lamp6:Spawn()
					lamp6:Activate()

					self:DeleteOnRemove(lamp6)		
end

 ENT.NextSoundTime_Idle = VJ.SET(10, 15)
ENT.IdleSoundPitch = VJ.SET(100, 100)
ENT.IdleDialogueSoundPitch = VJ.SET(100, 100) -- Controls "self.SoundTbl_IdleDialogue", "self.SoundTbl_IdleDialogueAnswer"
ENT.CombatIdleSoundPitch = VJ.SET(100, 100)
ENT.ReceiveOrderSoundPitch = VJ.SET(100, 100)
ENT.FollowPlayerPitch = VJ.SET(100, 100) -- Controls "self.SoundTbl_FollowPlayer", "self.SoundTbl_UnFollowPlayer"
ENT.YieldToPlayerSoundPitch = VJ.SET(100, 100)
ENT.MedicBeforeHealSoundPitch = VJ.SET(100, 100)
ENT.MedicOnHealSoundPitch = VJ.SET(100, 100)
ENT.MedicReceiveHealSoundPitch = VJ.SET(100, 100)
ENT.OnPlayerSightSoundPitch = VJ.SET(100, 100)
ENT.InvestigateSoundPitch = VJ.SET(100, 100)
ENT.LostEnemySoundPitch = VJ.SET(100, 100)
ENT.AlertSoundPitch = VJ.SET(100, 100)
ENT.CallForHelpSoundPitch = VJ.SET(100, 100)
ENT.BecomeEnemyToPlayerPitch = VJ.SET(100, 100)
ENT.BeforeMeleeAttackSoundPitch = VJ.SET(100, 100)
ENT.MeleeAttackSoundPitch = VJ.SET(100, 100)
ENT.ExtraMeleeSoundPitch = VJ.SET(100, 100)
ENT.MeleeAttackMissSoundPitch = VJ.SET(100, 100)
ENT.SuppressingPitch = VJ.SET(100, 100)
ENT.WeaponReloadSoundPitch = VJ.SET(100, 100)
ENT.GrenadeAttackSoundPitch = VJ.SET(100, 100)
ENT.DangerSightSoundPitch = VJ.SET(100, 100) -- Controls "self.SoundTbl_DangerSight", "self.SoundTbl_GrenadeSight"
ENT.KilledEnemySoundPitch = VJ.SET(100, 100)
ENT.AllyDeathSoundPitch = VJ.SET(100, 100)
ENT.PainSoundPitch = VJ.SET(100, 100)
ENT.ImpactSoundPitch = VJ.SET(100, 100)
ENT.DamageByPlayerPitch = VJ.SET(100, 100)
ENT.DeathSoundPitch = VJ.SET(100, 100)