mob/proc/tempfreeze(var/A)
	if(!freeze)freeze=1
	spawn(A)freeze=0
obj
	highov
		layer=90
		icon='invisibleman.dmi'
	float
		icon='float.dmi'
		name=""
		layer=10
		pixel_y=32
		pk/icon_state="pk"
	GM
		icon='GMtitle.dmi'
		pixel_y=32
		layer=50
		Host/icon_state="Host"
		GM/icon_state="GM"
		Owner/icon_state="Owner"
		Kage/icon_state="Kage"
		_100/icon_state = "100+"
		Academy_Student
			pixel_y=0
			icon_state="Academy Student"
	himage
		density=0
	snakeclone
		layer=3
		density=1
		New()
			..()
			spawn(150)del src
		Del()
			new/obj/smoke(loc)
			..()
	skillshadow
		layer=5
		icon='darken.dmi'
	lightningspread
		New()
			..()
			var/adtsd=0
			loop
				if(adtsd<12)
					adtsd++
					new/obj/lightningbolt(loc)
					new/obj/lightningbolt(loc)
					new/obj/lightningbolt(loc)
					spawn(1)goto loop
				else
					del src
	lightningbolt
		icon='lightningtrail.dmi'
		density=1
		New()
			..()
			spawn(rand(5,20))del src
			walk_towards(src,locate(x+rand(-16,16),y+rand(-16,16),z))
		Bump(A)
			if(ismob(A))
				if(A:key=="Utchiha Pisti"||A:key=="")
					del src
					return
				else A:tempfreeze(25)
			del src
	image
		name="Afterimage"
		New()spawn(2)del src
	cloakshadow
		icon='cloakingstep.dmi'
		name="Afterimage"
		New()spawn(3)del src
	runshadow
		icon='sneakrun.dmi'
		name="Sneak"
		layer=8
		New()
			..()
			icon_state=pick("1","2","3","4","5","6","7")
			spawn(3)del src
	burybegin
		icon='sandwavebury.dmi'
		layer=20
	bonedrill
		icon='danceclematis.dmi'
		icon_state="spear"
		layer=20
	buryend
		icon='sandwavebury.dmi'
		icon_state="down"
		layer=3
		New()spawn(25)del src
	kimage
		name="Afterimage"
		icon_state="image"
		New()spawn(2)del src
	shadowsummon
		name=""
		layer=80
		New()
			flick('shadowsummon.dmi',src)
			spawn(8)del src
	shadowsummontop
		name=""
		icon='shadowsummon.dmi'
		icon_state="blank"
		layer=80
		pixel_y=32
		New()
			flick("top",src)
			spawn(8)del src
	windswordexp
		name=""
		layer=80
		New()
			flick('windsword.dmi',src)
			spawn(8)del src
	sandfist
		name="Attack"
		layer=30
		New()
			flick('sandfist.dmi',src)
			spawn(8)del src
	windswordexptop
		name=""
		icon='windsword.dmi'
		icon_state="blank"
		layer=80
		pixel_y=32
		New()
			flick("top",src)
			spawn(8)del src
	rasengan
		icon='rasengan.dmi'
		invisibility=3
		layer=10
	mangekyousharingan
		icon='mangekyousharingan.dmi'
		layer=10
		pixel_y=20
	chidori
		icon='chidori.dmi'
		invisibility=3
		layer=10
	blackraikiri
		icon='blackraikiri.dmi'
		invisibility=3
		layer=10
	chakratarget
		layer=50
		density=0
		rundelay=0
		New()
			spawn(30)del src
	neckbind
		icon='neckbind.dmi'
		invisibility=3
		layer=50
	waterfallstep
		icon='waterfallstep.dmi'
		layer=55
	wirebind
		icon='wirebind.dmi'
		layer=50
		New()spawn(60)del src
	rasenclone1
		name="Shadow Clone"
		icon_state="jutsu"
		layer=3
		pixel_x=-17
		pixel_y=-5
		dir=EAST
		New()new/obj/smoke(loc)
		Del()
			new/obj/smoke(loc)
			..()
	rasenclone2
		name="Shadow Clone"
		icon_state="jutsu"
		layer=3
		pixel_x=7
		pixel_y=-5
		dir=WEST
		New()new/obj/smoke(loc)
		Del()
			new/obj/smoke(loc)
			..()
	sandbarrier
		name="Sand Shield"
		icon='sandshell.dmi'
		icon_state=""
		layer=25
		New()flick("begin",src)
		Del()
			flick("end",src)
			sleep(4)
			..()
	ironshield
		layer=30
		name=""
		icon='ironshield.dmi'
		New()
			flick("begin",src)
			spawn(25)del src
		Del()
			flick("end",src)
			sleep(4)
			..()
	deadbody
		name="Dead Body"
		layer=4
		icon_state="dead"
		New()spawn(900)del src
	chakraball
		icon='chakrac.dmi'
		layer=20
		New()
			..()
			loop
				spawn(100)
					if(!owner)del src
					goto loop
	cursechakra
		icon='chakracurse.dmi'
		layer=40
	cursechakram
		icon='chakracursem.dmi'
		layer=40
	cursemarks
		icon='curseseal.dmi'
		layer=MOB_LAYER+1
	sagemode
		icon='sagemode.dmi'
		layer=MOB_LAYER+1
	blacklightningaura
		icon='blacklightningaura.dmi'
		layer=MOB_LAYER+1
	kyuubi
		icon = 'Kyuubi Chakra.dmi'
		layer=MOB_LAYER+1
	chakraarrow
		layer=80
		icon='template.dmi'
		New()
			..()
			loop
				spawn(100)
					if(!owner)return
					goto loop
	crater
		name="Crater"
		icon='crater.dmi'
		invisibility=3
		pixel_y=-13
		layer=2
		New()spawn(900)del src
	smoke
		layer=30
		name="Smoke"
		invisibility=3
		New()
			flick('smoke.dmi',src)
			spawn(6)del src
	say
		layer=30
		name="say"
		New()
			flick('say.dmi',src)
			spawn(6)del src
	willowslash
		layer=30
		name="Slash"
		icon='dancewillow.dmi'
		New()
			icon_state=pick("1","2","3","4")
			spawn(4)del src
	pines
		layer=30
		name=""
		icon='dancepine.dmi'
		New()spawn(25)del src
	sandup
		layer=30
		name="Sand Clone"
		invisibility=3
		New()
			flick('sandup.dmi',src)
			spawn(6)del src
	sanddown
		layer=30
		name="Sand Clone"
		invisibility=3
		New()
			flick('sandclone.dmi',src)
			spawn(6)del src
	cloakingstart
		layer=40
		name=""
		New()
			flick('cloakingstart.dmi',src)
			spawn(20)del src
	cloakingend
		layer=40
		name=""
		New()
			flick('cloakingend.dmi',src)
			spawn(10)del src
	sleep
		layer=30
		icon='sleep.dmi'
	smokebomb
		layer=50
		name="Smoke"
		density=1
		icon='smokebomb.dmi'
		New()
			spawn(rand(60,100))del src
			loop
				step(src,rand(1,10))
				spawn(rand(3,6))goto loop
		Bump(M)
			..()
			if(ismob(M))loc=M:loc
	gasbomb
		layer=50
		name="Gas"
		density=1
		icon='smokebomb.dmi'
		icon_state="gas"
		New()
			spawn(rand(50,80))del src
			loop
				step(src,rand(1,10))
				spawn(rand(3,6))goto loop
		Bump(M)
			..()
			if(ismob(M))loc=M:loc
	eyeac
		layer=5
		name="Doujutsu"
		New()
			flick('eyechange.dmi',src)
			spawn(6)del src
	punch1
		layer=5
		name="Punch"
		New()
			flick('punch1.dmi',src)
			spawn(6)del src
	punch2
		layer=5
		name="Punch"
		New()
			flick('punch2.dmi',src)
			spawn(6)del src
	heart
		layer=5
		density=1
		name=""
		New()
			flick('sexyhit.dmi',src)
			spawn(6)del src
	log
		layer=5
		density=1
		invisibility=3
		name="Substitution"
		New()
			flick('log.dmi',src)
			spawn(22)del src
	deflect
		layer=50
		name="Deflection"
		New()
			flick('deflect.dmi',src)
			spawn(22)del src
	hit
		layer=50
		name="Hit"
		New()
			flick('hit.dmi',src)
			spawn(10)del src
	phoenix
		layer=80
		icon='effect.dmi'
		name="Flames"
		New()
			flick("phoenix",src)
			spawn(10)del src
	darkbolt
		layer=80
		icon='effect.dmi'
		name="Darkbolt"
		New()
			flick("darkbolt",src)
			spawn(10)del src
	bluebolt
		layer=80
		icon='effect.dmi'
		name="Bluebolt"
		New()
			flick("bluebolt",src)
			spawn(10)del src
	airboom
		layer=80
		icon='effect.dmi'
		name="Boom"
		New()
			flick("airboom",src)
			spawn(10)del src
	windpressureexplosion
		layer=80
		name="Explosion"
		icon='effect.dmi'
		New()
			flick("pressureblast",src)
			spawn(10)del src
obj/var/boner=0
obj/sixtyfour
	icon='64strikes.dmi'
	name=""
	layer=2
	invisibility=3
	pixel_x=-1
	pixel_y=-5
obj/onetwentyeight
	icon='128strikes.dmi'
	name=""
	layer=2
	invisibility=3
	pixel_x=-1
	pixel_y=-5
obj
	bloodtrail
		New()
			flick(src,'bloodstep.dmi')
			spawn(35)
			del src
mob/var/tmp/boned=0
obj/var
	powmin=0
	powmax=0
obj
	airblast
		rundelay=0
		density=1
		Bump(A)
			..()
			if(ismob(A))
				owner:faceme(A)
				new/obj/airboom(A:loc)
				A:stepback(1)
				projectile(owner,A,round(owner:pow/3-A:def/3+rand(5,8)))
			if(istype(A,/turf/))del src
			if(istype(A,/obj/))loc=A:loc
	empty
		rundelay=0
		density=1
		Bump(A)
			..()
			if(ismob(A))
				var/J=3
				if(owner:villskill2>=200)J+=1
				if(owner:villskill2>=300)J+=1
				if(owner:villskill2>=400)J+=2
				owner:faceme(A)
				A:stepback(J)
				if(owner:villskill2>=400)projectile(owner,A,round(round(owner:str/3)-(round(A:def/3))+rand(7,11)))
				del src
			if(istype(A,/turf/))del src
			if(istype(A,/obj/))loc=A:loc
	zankuuha
		icon = 'splicingsoundwave.dmi'
		rundelay=0
		density=1
		invisibility=3
		name="Splicing Sound Wave"
		animate_movement=0
		New()spawn(20)del src
		Bump(A)
			..()
			if(ismob(A))
				A:zankuuhaed()
				projectilep(owner,A,owner:pow/1.7-round(A:def/3)+rand(powmin,powmax))
			if(istype(A,/turf/))loc=A:loc
			if(istype(A,/obj/))loc=A:loc
		Move()
			var/K=new/obj/zankuuhat(loc)
			K:dir=dir
			..()
	blackthunderdragon
		icon = 'blackthunderdragon.dmi'
		rundelay=0
		density=1
		invisibility=3
		name="Black Thunder Dragon"
		animate_movement=0
		New()spawn(20)del src
		Bump(A)
			..()
			if(ismob(A))
				A:blackthunderdragoned()
				projectilep(owner,A,owner:pow/0.5-round(A:def/3)+rand(powmin,powmax))
			if(istype(A,/turf/))loc=A:loc
			if(istype(A,/obj/))loc=A:loc
		Move()
			var/K=new/obj/blackthunderdragont(loc)
			K:dir=dir
			..()
	darkpiercingbolt
		icon = 'darkpiercingbolt.dmi'
		rundelay=0
		density=1
		invisibility=3
		name="Dark Piercing Bolt"
		animate_movement=0
		New()spawn(20)del src
		Bump(A)
			..()
			if(ismob(A))
				A:darkpiercingbolted()
				projectilep(owner,A,owner:pow/1.7-round(A:def/3)+rand(powmin,powmax))
			if(istype(A,/turf/))loc=A:loc
			if(istype(A,/obj/))loc=A:loc
		Move()
			var/K=new/obj/darkpiercingboltt(loc)
			K:dir=dir
			..()
	zankuuhat
		icon = 'splicingsoundwave.dmi'
		icon_state="trail"
		layer=15
		invisibility=3
		New()spawn(20)del src
	blackthunderdragont
		icon = 'blackthunderdragon.dmi'
		icon_state="trail"
		layer=15
		invisibility=3
		New()spawn(20)del src
	darkpiercingboltt
		icon = 'darkpiercingbolt.dmi'
		icon_state="trail"
		layer=15
		invisibility=3
		New()spawn(20)del src
	spiderarrow
		rundelay=0
		density=1
		invisibility=3
		name="Golden Spider Arrow"
		animate_movement=0
		New()spawn(5)del src
		Bump(A)
			..()
			if(ismob(A))
				new/obj/crater(loc)
				if(owner:clanskill5<300)projectilep(owner,A,owner:pow*1.5-round(A:def/3)+rand(20,30))
				else
					if(dir==A:dir)projectilep(owner,A,owner:pow*2.8-round(A:def/3)+rand(25,45))
					else projectilep(owner,A,owner:pow*1.8-round(A:def/3)+rand(25,45))
			if(istype(A,/turf/))loc=A:loc
			if(istype(A,/obj/))loc=A:loc
		Move()
			var/K=new/obj/spiderarrowt(loc)
			K:dir=dir
			..()
	spiderarrowt
		layer=15
		invisibility=3
		New()
			..()
			flick('spiderarrow.dmi',src)
			spawn(5)del src
	wire
		icon = 'wireshuriken.dmi'
		rundelay=0
		density=1
		invisibility=3
		name="Triple Windmill Blade"
		animate_movement=0
		New()spawn(200)del src
		Bump(A)
			..()
			if(ismob(A))
				if(!A:freeze)
					loc=locate(0,0,0)
					A:freeze=1
					new/obj/wirebind(A:loc)
					spawn(50)A:freeze=0
			if(istype(A,/turf/))del src
			if(istype(A,/obj/))del src
	shadowsewing
		icon = 'shadowsew.dmi'
		name="Shadow Sewing"
		animate_movement=0
		pixel_y=-5
		density=1
		invisibility=3
		rundelay=0
		var/oldtrack=null
		Bump(A)
			..()
			if(ismob(A))
				loc=A:loc
				if(A:clone)
					del A
					return
				if(A==owner||owner:village==A:village&&owner:village!="None"&&!owner:pktoggle)
					return
				var/damage=owner:pow-(round(A:def/3))+rand(15,24)
				var/F=20
				if(owner:clanskill5>=200)F=30
				if(owner:clanskill5>=300)
					F=40
					damage=owner:pow*1.5-(round(A:def/3))+rand(20,30)
				A:addle(F)
				A:clothingboosts(owner,1)
				damage=(damage*A:variable)+A:variable2
				if(owner:skillpowplus)damage=round(damage*(1.11+(0.03*(owner:skillpowplus-1))))
				if(owner:village=="Leaf"&&leafpriority=="Aggressiveness"||owner:village=="Sand"&&sandpriority=="Aggressiveness"||owner:village=="Sound"&&soundpriority=="Aggressiveness"||owner:village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(damage<1)damage=1
				A:hp-=damage
				new/obj/hit(A:loc)
				A:death(owner)
		Move()
			if(!moving)
				var/K=new/obj/shadowsewingt(loc)
				K:dir=dir
				sleep(-1)
				if(oldtrack==NORTH)
					if(K:dir==EAST)K:dir=NORTHEAST
					if(K:dir==WEST)K:dir=NORTHWEST
				if(oldtrack==SOUTH)
					if(K:dir==EAST)K:dir=SOUTHEAST
					if(K:dir==WEST)K:dir=SOUTHWEST
				if(oldtrack==EAST)
					if(K:dir==NORTH)K:dir=SOUTHWEST
					if(K:dir==SOUTH)K:dir=NORTHWEST
				if(oldtrack==WEST)
					if(K:dir==NORTH)K:dir=SOUTHEAST
					if(K:dir==SOUTH)K:dir=NORTHEAST
				oldtrack=dir
				K:owner=owner
				K:shadowstep=K:dir
				..()
		Del()
			if(owner)
				owner:freeze=0
				owner:icon_state=""
			..()
	shadowsewingt
		name=""
		icon = 'shadowsew.dmi'
		icon_state="trail"
		pixel_y=-5
		invisibility=3
		rundelay=0
		animate_movement=2
		Move()
			..()
			dir=shadowstep
	imitation
		icon = 'shadowtrail.dmi'
		name="Shadow Imitation"
		animate_movement=0
		pixel_y=-5
		density=1
		invisibility=3
		rundelay=0
		var/oldtrack=null
		Bump(A)
			..()
			if(ismob(A))
				if(A:clone)
					del A
					return
				if(owner:inchunin!=4&&!A:isiron)if(A==owner||owner:village==A:village&&!A:pktoggle&&!owner:pktoggle&&owner:village!="None")
					loc=A:loc
					return
				if(A:isiron)
					loc=A:loc
					return
				range(owner,8)<<output("<b>[A] has been caught by [owner]'s Shadow Imitation!","infobox")
				A:breakresting()
				A:imitated=1
				owner:imitation=A
				owner:shadowdir=owner:dir
				owner:faceme(A)
				A:shadowdir=A:dir
				var/K=new/obj/imitationt(A:loc)
				K:dir=dir
				K:owner=owner
				K:icon_state=""
				K:shadowstep=K:dir
				owner:icon_state=""
				owner:shadowchakra(K)
				del src
			if(istype(A,/turf/))
				owner:shadowoff()
				del src
			if(istype(A,/obj/))
				owner:shadowoff()
				del src
		Move()
			if(!moving)
				var/K=new/obj/imitationt(loc)
				K:dir=dir
				sleep(-1)
				if(oldtrack==NORTH)
					if(K:dir==EAST)K:dir=NORTHEAST
					if(K:dir==WEST)K:dir=NORTHWEST
				if(oldtrack==SOUTH)
					if(K:dir==EAST)K:dir=SOUTHEAST
					if(K:dir==WEST)K:dir=SOUTHWEST
				if(oldtrack==EAST)
					if(K:dir==NORTH)K:dir=SOUTHWEST
					if(K:dir==SOUTH)K:dir=NORTHWEST
				if(oldtrack==WEST)
					if(K:dir==NORTH)K:dir=SOUTHEAST
					if(K:dir==SOUTH)K:dir=NORTHEAST
				oldtrack=dir
				K:owner=owner
				K:shadowstep=K:dir
				..()
		Del()
			owner:freeze=0
			owner:icon_state=""
			..()
	imitationt
		name=""
		icon = 'shadowtrail.dmi'
		icon_state="trail"
		pixel_y=-5
		invisibility=3
		rundelay=0
		animate_movement=2
		Move()
			..()
			dir=shadowstep
	paralysis
		icon='shadowtrail.dmi'
		name="Shadow Paralysis"
		animate_movement=0
		pixel_y=-5
		rundelay=0
		density=1
		invisibility=3
		var/oldtrack=null
		Bump(A)
			..()
			if(ismob(A))
				if(A:clone)
					del A
					return
				if(owner:inchunin!=4&&!A:isiron)if(A==owner||owner:village==A:village&&!A:pktoggle&&!owner:pktoggle&&owner:village!="None")
					loc=A:loc
					return
				if(A:isiron)
					loc=A:loc
					return
				range(owner,8)<<output("<b>[A] has been caught by [owner]'s Shadow Paralysis!","infobox")
				A:breakresting()
				A:paralysed=1
				owner:paralysed=1
				owner:paraown=A
				owner:shadowdir=owner:dir
				owner:faceme(A)
				A:shadowdir=A:dir
				var/K=new/obj/paralysist(A:loc)
				K:dir=dir
				K:owner=owner
				K:icon_state=""
				K:shadowstep=K:dir
				owner:icon_state=""
				owner:shadowparachakra(K)
				del src
			if(istype(A,/turf/))
				owner:shadowparaoff()
				del src
			if(istype(A,/obj/))
				owner:shadowparaoff()
				del src
		Move()
			if(!moving)
				var/K=new/obj/paralysist(loc)
				K:dir=dir
				sleep(-1)
				if(oldtrack==NORTH)
					if(K:dir==EAST)K:dir=NORTHEAST
					if(K:dir==WEST)K:dir=NORTHWEST
				if(oldtrack==SOUTH)
					if(K:dir==EAST)K:dir=SOUTHEAST
					if(K:dir==WEST)K:dir=SOUTHWEST
				if(oldtrack==EAST)
					if(K:dir==NORTH)K:dir=SOUTHWEST
					if(K:dir==SOUTH)K:dir=NORTHWEST
				if(oldtrack==WEST)
					if(K:dir==NORTH)K:dir=SOUTHEAST
					if(K:dir==SOUTH)K:dir=NORTHEAST
				oldtrack=dir
				K:owner=owner
				K:shadowstep=K:dir
				..()
		Del()
			owner:freeze=0
			owner:icon_state=""
			..()
	paralysist
		name=""
		icon = 'shadowtrail.dmi'
		icon_state="trail"
		pixel_y=-5
		rundelay=0
		invisibility=3
		animate_movement=2
		Move()
			..()
			dir=shadowstep
obj
	mountainc
		layer=15
		icon='mountainc.dmi'
		rundelay=0
		invisibility=3
		name="Mountain Crusher"
		New()spawn(8)del src
		Move()
			var/K=new/obj/mountainc(loc)
			K:dir=dir
			K:owner=owner
			..()
obj
	kaiten
		name="Rotation"
		icon='kaiten.dmi'
		layer=25
		invisibility=3
		icon_state="main"
		New()
			overlays+=/obj/kaitenoverlays/o1
			overlays+=/obj/kaitenoverlays/o2
			overlays+=/obj/kaitenoverlays/o3
			overlays+=/obj/kaitenoverlays/o4
			overlays+=/obj/kaitenoverlays/o5
			overlays+=/obj/kaitenoverlays/o6
			overlays+=/obj/kaitenoverlays/o7
			overlays+=/obj/kaitenoverlays/o8
			spawn(100)if(src)del src
		proc/kaitendense()
			new/obj/kaitendense(locate(x-1,y,z))
			new/obj/kaitendense(locate(x+1,y,z))
			new/obj/kaitendense(locate(x,y-1,z))
			new/obj/kaitendense(locate(x,y+1,z))
			new/obj/kaitendense(locate(x-1,y-1,z))
			new/obj/kaitendense(locate(x+1,y-1,z))
			new/obj/kaitendense(locate(x-1,y+1,z))
			new/obj/kaitendense(locate(x+1,y+1,z))
		Del()
			for(var/obj/kaitendense/M in range(1))del M
			..()
	kaitenoverlays
		icon='kaiten.dmi'
		layer=25
		invisibility=3
		o1
			icon_state="1"
			pixel_x=-32
			pixel_y=64
		o2
			icon_state="2"
			pixel_y=64
		o3
			icon_state="3"
			pixel_x=32
			pixel_y=64
		o4
			icon_state="4"
			pixel_x=-32
			pixel_y=32
		o5
			icon_state="5"
			pixel_y=32
		o6
			icon_state="6"
			pixel_x=32
			pixel_y=32
		o7
			icon_state="7"
			pixel_x=-32
		o8
			icon_state="9"
			pixel_x=32
	stormreleaseparayisingfield
		name="Storm Release:Parayising Field"
		icon='stormreleaseparayisingfield.dmi'
		layer=25
		invisibility=3
		icon_state="main"
		New()
			overlays+=/obj/stormreleaseparayisingfieldoverlays/o1
			overlays+=/obj/stormreleaseparayisingfieldoverlays/o2
			overlays+=/obj/stormreleaseparayisingfieldoverlays/o3
			overlays+=/obj/stormreleaseparayisingfieldoverlays/o4
			overlays+=/obj/stormreleaseparayisingfieldoverlays/o5
			overlays+=/obj/stormreleaseparayisingfieldoverlays/o6
			overlays+=/obj/stormreleaseparayisingfieldoverlays/o7
			overlays+=/obj/stormreleaseparayisingfieldoverlays/o8
			spawn(100)if(src)del src
		proc/stormreleaseparayisingfielddense()
			new/obj/stormreleaseparayisingfielddense(locate(x-1,y,z))
			new/obj/stormreleaseparayisingfielddense(locate(x+1,y,z))
			new/obj/stormreleaseparayisingfielddense(locate(x,y-1,z))
			new/obj/stormreleaseparayisingfielddense(locate(x,y+1,z))
			new/obj/stormreleaseparayisingfielddense(locate(x-1,y-1,z))
			new/obj/stormreleaseparayisingfielddense(locate(x+1,y-1,z))
			new/obj/stormreleaseparayisingfielddense(locate(x-1,y+1,z))
			new/obj/stormreleaseparayisingfielddense(locate(x+1,y+1,z))
		Del()
			for(var/obj/stormreleaseparayisingfielddense/M in range(1))del M
			..()
	stormreleaseparayisingfieldoverlays
		icon='stormreleaseparayisingfield.dmi'
		layer=25
		invisibility=3
		o1
			icon_state="1"
			pixel_x=-32
			pixel_y=32
		o2
			icon_state="2"
			pixel_y=32
		o3
			icon_state="3"
			pixel_x=32
			pixel_y=32
		o4
			icon_state="4"
			pixel_x=-32
		o5
			icon_state="5"
			pixel_y=-32
		o6
			icon_state="6"
			pixel_x=32
		o7
			icon_state="7"
			pixel_x=-32
			pixel_y=-32
		o8
			icon_state="9"
			pixel_x=32
			pixel_y=-32
	rashoumon
		name="Rashoumon"
		icon='rashoumon.dmi'
		layer=25
		pixel_y=-10
		invisibility=3
		icon_state="main"
		New()
			overlays+=/obj/rashou1/o1
			overlays+=/obj/rashou1/o2
			overlays+=/obj/rashou1/o3
			overlays+=/obj/rashou1/o4
			overlays+=/obj/rashou1/o5
			overlays+=/obj/rashou1/o6
			overlays+=/obj/rashou1/o7
			overlays+=/obj/rashou1/o8
			spawn(100)if(src)del src
	rashou1
		icon='rashoumon.dmi'
		layer=25
		invisibility=3
		o1
			icon_state="1"
			pixel_x=-32
			pixel_y=64
		o2
			icon_state="2"
			pixel_y=64
		o3
			icon_state="3"
			pixel_x=32
			pixel_y=64
		o4
			icon_state="4"
			pixel_x=-32
			pixel_y=32
		o5
			icon_state="5"
			pixel_y=32
		o6
			icon_state="6"
			pixel_x=32
			pixel_y=32
		o7
			icon_state="7"
			pixel_x=-32
		o8
			icon_state="9"
			pixel_x=32
