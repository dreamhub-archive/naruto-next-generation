obj
	firebomb
		name="Fire Bomb"
		icon='firebomb.dmi'
		rundelay=0
		density=1
		var/moved=0
		New()
			..()
			spawn(10)del src
		Bump()
			del src
		Move()
			..()
			if(moved>=8)del src
			moved++
			pixel_y-=rand(1,2)
		Del()
			burnbomb(owner)
			loc=locate(0,0,0)
			spawn(500)..()
	blazebomb
		name="Blaze Bomb"
		icon='firebomb.dmi'
		rundelay=0
		density=1
		var/moved=0
		New()
			..()
			spawn(10)del src
		Bump()
			del src
		Move()
			..()
			for(var/obj/beehive in view(2))del src
			if(moved>=8)del src
			moved++
			pixel_y-=rand(1,2)
		Del()
			burnharmless(owner)
			loc=locate(0,0,0)
			spawn(500)..()
	weaponscroll
		name="Scroll"
		icon='weaponscroll.dmi'
		rundelay=0
		New()
			sleep()
			new/obj/smoke(loc)
		Del()
			new/obj/smoke(loc)
			..()
	fireballcharge
		name="Flames"
		icon='fireball.dmi'
		icon_state="charge"
		layer=5
		New()
			pixel_x=rand(-14,14)
			pixel_y=rand(-14,14)
			spawn(5)del src
	fireb
		name="Fireball Jutsu"
		density=1
		layer=15
		rundelay=0
		sfireball2
			icon='fireball.dmi'
			Bump(M)
				..()
				burn2(owner)
		sfireball3
			icon='fireball.dmi'
			icon_state="middle"
			New()
				overlays+=/obj/fireball/topright
				overlays+=/obj/fireball/top
				overlays+=/obj/fireball/topleft
				overlays+=/obj/fireball/left
				overlays+=/obj/fireball/right
				overlays+=/obj/fireball/bottomright
				overlays+=/obj/fireball/bottom
				overlays+=/obj/fireball/bottomleft
			Move()
				for(var/atom/M in oview(src,1))
					if(M==owner)goto skip
					if(M.density)burn3(owner)
					skip
				..()
		sfireball4
			icon='fireball.dmi'
			icon_state="middle"
			New()
				overlays+=/obj/fireball/topright
				overlays+=/obj/fireball/top
				overlays+=/obj/fireball/topleft
				overlays+=/obj/fireball/left
				overlays+=/obj/fireball/right
				overlays+=/obj/fireball/bottomright
				overlays+=/obj/fireball/bottom
				overlays+=/obj/fireball/bottomleft
			Move()
				for(var/atom/M in oview(src,1))
					if(M==owner)goto skip
					if(M.density)burn4(owner)
					skip
				..()
		sfireball5
			icon='fireballlarge.dmi'
			icon_state="middle"
			New()
				src.overlays+=/obj/fireballl/topright
				src.overlays+=/obj/fireballl/top
				src.overlays+=/obj/fireballl/topleft
				src.overlays+=/obj/fireballl/left
				src.overlays+=/obj/fireballl/right
				src.overlays+=/obj/fireballl/bottomright
				src.overlays+=/obj/fireballl/bottom
				src.overlays+=/obj/fireballl/bottomleft
			Move()
				for(var/atom/M in oview(src,1))
					if(M==owner)goto skip
					if(M.density)burn5(owner)
					skip
				..()
	greatdragonflames
		icon='greatdragonflames.dmi'
		icon_state="middle"
		layer=15
		density=1
		rundelay=0
		New()
			overlays+=/obj/firedragonl/topright
			overlays+=/obj/firedragonl/top
			overlays+=/obj/firedragonl/topleft
			overlays+=/obj/firedragonl/left
			overlays+=/obj/firedragonl/right
			overlays+=/obj/firedragonl/bottomright
			overlays+=/obj/firedragonl/bottom
			overlays+=/obj/firedragonl/bottomleft
		Move()
			for(var/atom/M in oview(src,2))
				if(M==owner)goto skip
				if(M.density)burngreat(owner)
				skip
			..()
	chargefireball
		icon='fireball.dmi'
		icon_state="middle"
		layer=15
		New()
			overlays+=/obj/fireball/topright
			overlays+=/obj/fireball/topright
			overlays+=/obj/fireball/top
			overlays+=/obj/fireball/topleft
			overlays+=/obj/fireball/left
			overlays+=/obj/fireball/right
			overlays+=/obj/fireball/bottomright
			overlays+=/obj/fireball/bottom
			overlays+=/obj/fireball/bottomleft
obj/lightningspear
	name="Lightning Spear"
	icon='lightningspear.dmi'
	density=1
	invisibility=3
	animate_movement=2
	rundelay=0
	proc/aim()
		loop
			spawn(1)
				var/odir=dir
				for(var/mob/M in oview(src,8))
					if(M!=owner)
						if(dir==SOUTH||dir==NORTH)
							if(M.x>x)
								step(src,EAST)
								goto here
							if(M.x<x)
								step(src,WEST)
								goto here
						if(dir==EAST||dir==WEST)
							if(M.y>y)
								step(src,NORTH)
								goto here
							if(M.y<y)
								step(src,SOUTH)
								goto here
				here
				dir=odir
				spawn(2)goto loop
	Bump(A)
		..()
		if(ismob(A))
			if(owner==A)
				loc=A:loc
				return
			lightningspearhit(A)
			if(A:client)A:npc=0
			A:hp=0
			projectile(owner,A,1)
		if(istype(A,/turf/))del(src)
		if(istype(A,/obj/))del(src)
	Del()
		for(var/obj/M in oview(3))if(M.owner==src)del M
		new/obj/lightningspread(loc)
		..()
	Move()
		var/K=new/obj/lightningspeartrail(loc)
		K:dir=dir
		..()
obj/proc/lightningspearhit(var/mob/M)
	var/K=new/obj/collision
	K:icon='lightningkill.dmi'
	K:name="Lightning Spear"
	K:owner=M
	K:loc=M.loc
	var/q=new/obj/lightningspearend/hitmid()
	var/r=new/obj/lightningspearend/hittip()
	K:overlays+=q
	K:overlays+=r
obj/lightningspearend
	layer=10
	tip/icon_state="1"
	end/icon_state="2"
	hitmid
	hittip
		pixel_y=32
		icon_state="2"
obj/lightningspeartrail
	layer=10
	icon='lightningtrail.dmi'
	New()
		spawn(rand(0,3))del src
obj/shukakusspear
	name="Shukaku's Spear"
	icon='shukakuspear.dmi'
	density=1
	invisibility=3
	rundelay=0
	Bump(A)
		..()
		if(ismob(A))
			projectile(owner,A,round(round(owner:pow*1.2)-(round(A:def/3))+rand(10,30)))
		if(istype(A,/turf/))del(src)
		if(istype(A,/obj/))del(src)
	Del()
		for(var/obj/M in oview(3))if(M.owner==src)del M
		..()
obj/proc/shukakuhit(var/mob/M)
	var/K=new/obj/collision
	K:icon='shukakuhit.dmi'
	K:name="Shukaku's Spear"
	K:dir=dir
	K:owner=M
	K:loc=M.loc
	var/q=new/obj/shukakus/tip(loc)
	var/r=new/obj/shukakus/end(loc)
	if(dir==SOUTH)
		q:pixel_y=-32
		r:pixel_y=32
	if(dir==NORTH)
		q:pixel_y=32
		r:pixel_y=-32
	if(dir==EAST)
		q:pixel_x=32
		r:pixel_x=-32
	if(dir==WEST)
		q:pixel_x=-32
		r:pixel_x=32
	q:dir=dir
	r:dir=dir
	K:overlays+=q
	K:overlays+=r
obj/proc/shukakuhitd(var/mob/M)
	var/K=new/obj/collision
	K:icon='shukakuground.dmi'
	K:name="Shukaku's Spear"
	K:owner=M
	K:loc=M.loc
	var/q=new/obj/shukakus/hit1()
	var/r=new/obj/shukakus/hit2()
	var/s=new/obj/shukakus/hit3()
	var/t=new/obj/shukakus/hit4()
	K:overlays+=q
	K:overlays+=r
	K:overlays+=s
	K:overlays+=t
	del src
obj/shukakusspearp
	name="Shukaku's Spear"
	icon='shukakuspear.dmi'
	density=1
	invisibility=3
	rundelay=0
	Bump(A)
		..()
		if(ismob(A))
			projectilep(owner,A,round(round(owner:pow*1.5)-(round(A:def/3))+rand(20,30)))
			if(A:hp<=0)shukakuhitd(A)
		if(istype(A,/turf/))del(src)
		if(istype(A,/obj/))del(src)
	Del()
		for(var/obj/M in oview(3))if(M.owner==src)del M
		..()
obj/ironspear
	name="Iron Sand Spear"
	icon='ironspear.dmi'
	density=1
	invisibility=3
	rundelay=0
	Bump(A)
		..()
		if(ismob(A))projectile(owner,A,round(round(owner:pow*1.3)-(round(A:def/3))+rand(1,20)))
		if(istype(A,/turf/))del(src)
		if(istype(A,/obj/))del(src)
	Del()
		for(var/obj/M in oview(3))if(M.owner==src)del M
		..()

obj/shukakus
	layer=10
	tip/icon_state="1"
	end/icon_state="2"
	hit1
		icon='shukakuground.dmi'
		icon_state="1"
	hit2
		icon='shukakuground.dmi'
		icon_state="2"
		pixel_y=32
	hit3
		icon='shukakuground.dmi'
		icon_state="3"
		pixel_y=64
	hit4
		icon='shukakuground.dmi'
		icon_state="4"
		pixel_y=96
obj/ironspear
	layer=10
	tip/icon_state="1"
	end/icon_state="2"
obj/amaterasu
	New()
		..()
		spawn(250)del src
		spawn(1)
		loop
			var/list/T=list()
			var/V3=0
			for(var/mob/M in oview(8,owner))
				if(M==owner||M.village==owner:village&&!M.pktoggle&&!owner:pktoggle&&M.village!="None")continue
				T.Add(M)
				V3=1
			if(!V3)
				if(z==owner:z)step_to(src,owner)
				else loc=owner:loc
				goto skip
			else
				var/S=pick(T)
				step_to(src,S)
			if(prob(35))
				new/obj/blackfire(loc)
				var/V=new/obj/blackfdmg(loc)
				V:owner=owner
			if(prob(35))
				var/V2=new/obj/blackfdmg(loc)
				V2:owner=owner
				var/R1=pick(NORTH,SOUTH,EAST,WEST,NORTHWEST,NORTHEAST,SOUTHWEST,SOUTHEAST)
				step(V2,R1)
				new/obj/blackfire(V2:loc)
			if(prob(35))
				new/obj/blackfire(loc)
				var/V4=new/obj/blackfdmg(loc)
				V4:owner=owner
				var/R1=pick(NORTH,SOUTH,EAST,WEST,NORTHWEST,NORTHEAST,SOUTHWEST,SOUTHEAST)
				step(V4,R1)
				step(V4,R1)
				new/obj/blackfire(V4:loc)
			skip
			spawn(rand(2,3))goto loop
obj/fireball
	layer=10
	name="Fireball"
	icon='fireball.dmi'
	topright
		icon_state="top right"
		pixel_x=32
		pixel_y=32
	top
		icon_state="top"
		pixel_y=32
	topleft
		icon_state="top left"
		pixel_x=-32
		pixel_y=32
	left
		icon_state="left"
		pixel_x=-32
	right
		icon_state="right"
		pixel_x=32
	bottomright
		icon_state="bottom right"
		pixel_x=32
		pixel_y=-32
	bottom
		icon_state="bottom"
		pixel_y=-32
	bottomleft
		icon_state="bottom left"
		pixel_x=-32
		pixel_y=-32
obj/fireballl
	layer=10
	name="Fireball"
	icon='fireballlarge.dmi'
	topright
		icon_state="top right"
		pixel_x=32
		pixel_y=32
	top
		icon_state="top"
		pixel_y=32
	topleft
		icon_state="top left"
		pixel_x=-32
		pixel_y=32
	left
		icon_state="left"
		pixel_x=-32
	right
		icon_state="right"
		pixel_x=32
	bottomright
		icon_state="bottom right"
		pixel_x=32
		pixel_y=-32
	bottom
		icon_state="bottom"
		layer=10
		pixel_y=-32
	bottomleft
		icon_state="bottom left"
		pixel_x=-32
		pixel_y=-32
obj/firedragonl
	layer=10
	name="Great Dragon Flames"
	icon='greatdragonflames.dmi'
	topright
		icon_state="top right"
		pixel_x=32
		pixel_y=32
	top
		icon_state="top"
		pixel_y=32
	topleft
		icon_state="top left"
		pixel_x=-32
		pixel_y=32
	left
		icon_state="left"
		pixel_x=-32
	right
		icon_state="right"
		pixel_x=32
	bottomright
		icon_state="bottom right"
		pixel_x=32
		pixel_y=-32
	bottom
		icon_state="bottom"
		layer=10
		pixel_y=-32
	bottomleft
		icon_state="bottom left"
		pixel_x=-32
		pixel_y=-32
obj/breakable
	New()
		..()
		spawn(25)
			walk(src,0)
			flick("break",src)
			density=0
			freeze=1
			spawn(30)del src
	Bump(A)
		if(isobj(A))
			if(A:deflectable)
				freeze=1
				A:freeze=1
				loc=A:loc
				flick("break",src)
				flick("break",A)
				density=0
				A:density=0
				spawn(40)
					del(src)
					del(A)
			else
				del src
		..()
	Shuriken
		invisibility=3
		icon='shuriken.dmi'
		density=1
		rundelay=0
		Bump(A)
			..()
			if(ismob(A))
				collision(A,"shuriken",6,4,4,4)
				if(owner:skillweapmast)projectile(owner,A,round(round(owner:str/1.5)-(round(A:def/3))+rand(7,11)))
				else projectile(owner,A,round(round(owner:str/3)-(round(A:def/3))+rand(4,9)))
			if(istype(A,/turf/))del(src)
	Sand_Shuriken
		icon='sshuriken.dmi'
		density=1
		rundelay=0
		invisibility=3
		New()
			..()
			spawn(50)del src
		Bump(A)
			..()
			if(ismob(A))
				collision(A,"sand shuriken",6,4,4,4)
				projectile(owner,A,round((owner:pow/3)-(A:def/6)+(rand(6,11))))
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
	Lightning_Shuriken
		icon='lightningshuriken.dmi'
		density=1
		rundelay=0
		invisibility=3
		New()
			..()
			spawn(50)del src
		Bump(A)
			..()
			if(ismob(A))
				collision(A,"lightning shuriken",6,4,4,4)
				projectile(owner,A,round((owner:pow/4)-(A:def/6)+(rand(6,11))))
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
	Golden_Spider_Kunai
		icon='spiderkunai.dmi'
		density=1
		invisibility=3
		rundelay=0
		Bump(A)
			..()
			if(ismob(A))
				collision(A,"spider kunai",6,4,4,4)
				if(owner:clanskill2>=300)projectile(owner,A,round((owner:pow/2.5)-(A:def/3)+rand(9,15)))
				else projectile(owner,A,round((owner:pow/3)-(A:def/3)+rand(7,11)))
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
	Kunai
		icon='kunai.dmi'
		density=1
		invisibility=3
		rundelay=0
		deflectable=1
		Bump(A)
			..()
			if(ismob(A))
				collision(A,"kunai",6,4,4,4)
				if(owner:skillweapmast)projectile(owner,A,round(round(owner:str/1.4)-(round(A:def/3))+rand(7,11)))
				else projectile(owner,A,round(round(owner:str/2.8)-(round(A:def/3))+rand(7,11)))
			if(istype(A,/turf/))del(src)
	Golden_Spider_Spike
		icon='spiderspike.dmi'
		density=1
		animate_movement=2
		invisibility=3
		rundelay=0
		New()
			..()
			spawn(50)del src
		Bump(A)
			..()
			if(ismob(A))
				if(A==owner)del src
				if(owner:clanskill3<300)
					projectile(owner,A,round(round(owner:pow/1.2)-(round(A:def/3))+rand(12,18)))
				else projectilep(owner,A,round(round(owner:pow/1.2)-(round(A:def/3))+rand(12,18)))
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
obj
	strikingsnake
		name="Striking Snake"
		icon='strikingshadow.dmi'
		icon_state="head"
		density=1
		invisibility=3
		rundelay=0
		animate_movement=0
		layer=15
		var/moved=0
		New()
			..()
			spawn(200)del src
		Bump(A)
			..()
			if(ismob(A))
				if(owner:inchunin!=4)if(A==owner||owner:village==A:village&&owner:village!="None"&&!owner:pktoggle&&!A:pktoggle)
					loc=A:loc
					return
				if(A:isiron)
					loc=A:loc
					return
				if(owner:villskill1<200)A:constrict(src,owner,10,0)
				else
					if(owner:villskill1>=300)A:constrict(src,owner,30,1)
					else A:constrict(src,owner,30,0)
				loc=A:loc
				icon_state="bind"
				density=0
				walk(src,0)
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
		Move()
			var/T=new/obj/strikesnaketrail(loc)
			T:dir=dir
			T:owner=owner
			..()
			moved++
			if(moved>=10)del src
		Del()
			if(owner:villskill1<400)
				owner:busy=null
				owner:icon_state=""
				owner:buttonjam=0
			else for(var/obj/snakeclone/M in world)if(M.owner==owner)del M
			for(var/obj/strikesnaketrail/M in world)if(M.owner==owner)del M
			..()
	strikesnaketrail
		name="Striking Snake"
		icon='strikingshadow.dmi'
		invisibility=3
		rundelay=0
		layer=15
		New()
			..()
			spawn(100)del src
	bonewhip
		name="Bone Whip"
		icon='danceclematis.dmi'
		density=1
		invisibility=3
		rundelay=0
		animate_movement=0
		layer=15
		var/moved=0
		New()
			..()
			spawn(200)del src
		Bump(A)
			..()
			if(ismob(A))
				if(owner:inchunin!=4)if(A==owner||owner:village==A:village&&owner:village!="None"&&!owner:pktoggle&&!A:pktoggle)
					loc=A:loc
					return
				if(A:isiron)
					loc=A:loc
					return
				A:bonewhipped(src,owner)
				loc=A:loc
				density=0
				icon_state="bind"
				walk(src,0)
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))loc=A:loc
		Move()
			var/T=new/obj/bonewhiptrail(loc)
			T:dir=dir
			T:owner=owner
			..()
			moved++
			if(moved>=10)del src
		Del()
			owner:busy=null
			owner:icon_state=""
			owner:buttonjam=0
			for(var/obj/bonewhiptrail/M in world)if(M.owner==owner)del M
			..()
	bonewhiptrail
		name="Bone Whip"
		icon='danceclematis.dmi'
		invisibility=3
		rundelay=0
		layer=15
		New()
			..()
			spawn(100)del src
	cursesnake
		name="Curse Snake"
		icon='bitesnake.dmi'
		icon_state="head"
		density=1
		invisibility=3
		rundelay=0
		animate_movement=0
		layer=15
		var/moved=0
		New()
			..()
			spawn(200)del src
		Bump(A)
			..()
			if(ismob(A))
				loc=A:loc
				icon_state="bind"
				walk(src,0)
				density=0
				A:bittencurse(src,owner)
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
		Move()
			var/T=new/obj/cursesnaketrail(loc)
			T:dir=dir
			T:owner=owner
			..()
			moved++
			if(moved>=10)del src
		Del()
			owner:busy=null
			owner:icon_state=""
			owner:buttonjam=0
			for(var/obj/cursesnaketrail/M in world)if(M.owner==owner)del M
			..()
	cursesnaketrail
		name="Curse Snake"
		icon='bitesnake.dmi'
		invisibility=3
		rundelay=0
		layer=15
		New()
			..()
			spawn(100)del src
	bonebullet
		name="Bone Bullets"
		icon='fingerbullet.dmi'
		density=1
		invisibility=3
		rundelay=0
		Bump(A)
			..()
			collision(A,"bone bullets",6,4,4,4)
			if(ismob(A))projectile(owner,A,round(round(owner:str/1.5)-(round(A:def/3))+rand(5,11)))
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
	bonebullet2
		name="Bone Bullets"
		icon='fingerbullet.dmi'
		density=1
		invisibility=3
		rundelay=0
		Bump(A)
			..()
			collision(A,"bone bullets",6,4,4,4)
			if(ismob(A))projectilep(owner,A,round(round(owner:str)-(round(A:def/3))+rand(13,18)))
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
	dragonfire
		name="Dragon Flame Jutsu"
		icon='dragonflames.dmi'
		density=1
		invisibility=3
		layer=15
		rundelay=0
		animate_movement=0
		var/first=0
		Bump(A)
			if(ismob(A))projectilep(owner,A,round(round(owner:pow)-(round(A:def/3))+rand(10,22)))
			burndragonfire(owner)
			del src
		Move()
			var/K=new/obj/dragonfiretrail(loc)
			K:owner=src
			K:dir=dir
			if(!first)
				invisibility=3
				first=1
				K:icon_state="blast"
			..()
		Del()
			owner:freeze=0
			owner:icon_state=""
			for(var/obj/dragonfiretrail/G in world)if(G.owner==src)del G
			..()
	Vibrating_Sound_Drill
		density=1
		rundelay=2
		var/first=0
		New()
			spawn(150)del src
		Bump(A)
			if(ismob(A))
				var/T=60
				if(owner:clanskill3>=200)T+=40
				if(owner:clanskill3>=300)T+=30
				if(owner:clanskill3>=400)T+=30
				A:confusion(T)
				if(ismob(A))projectilep(owner,A,round(round(owner:pow)-(round(A:def/3))+25))
			else
				del src
		Move()
			new/obj/vibrato(loc)
			..()
	Death_Viewing
		density=1
		rundelay=2
		var/first=0
		New()
			spawn(150)del src
		Bump(A)
			if(ismob(A))
				loc=A:loc
				var/tz=25
				if(owner:villskill2>=200)tz=50
				A:deathview(tz)
			else
				del src
		Move()
			if(owner:villskill2<300)new/obj/tremolo(loc)
			..()
	vibrato
		name="Vibrating Sound Drill"
		icon='vibratingsounddrill.dmi'
		invisibility=3
		layer=15
		New()spawn(5)del src
	tremolo
		name="Death Viewing"
		icon='deathview.dmi'
		invisibility=3
		layer=15
		New()spawn(5)del src
	dragonfiretrail
		name="Dragon Flame Jutsu"
		icon='dragonflames.dmi'
		icon_state="trail"
		invisibility=3
		layer=15
		New()spawn(100)del src
	ironrain
		name="Iron Sand Rain"
		icon='ironrain.dmi'
		invisibility=3
		layer=45
		New()
			spawn(100)del src
			loop
				spawn(5)
					for(var/mob/M in loc)
						if(M==owner||owner:village==M.village&&owner:village!="None"&&!owner:pktoggle)continue
						var/damage=owner:pow/2-(round(M.def/3))+rand(10,20)
						M.clothingboosts(owner)
						damage=(damage*M.variable)+M.variable2
						if(owner:village=="Leaf"&&leafpriority=="Aggressiveness"||owner:village=="Sand"&&sandpriority=="Aggressiveness"||owner:village=="Sound"&&soundpriority=="Aggressiveness"||owner:village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
						if(owner:skillpowplus)damage=round(damage*(1.11+(0.03*(owner:skillpowplus-1))))
						if(damage<1)damage=1
						M.hp-=damage
						new/obj/hit(M.loc)
						M.death(owner)
					goto loop
	amaterassu
		name="Amaterasu"
		icon='amaterasu.dmi'
		invisibility=3
		layer=45
		New()
			spawn(100)del src
			loop
				spawn(5)
					for(var/mob/M in loc)
						if(M==owner||owner:village==M.village&&owner:village!="None"&&!owner:pktoggle)continue
						var/damage=owner:pow*1.55-(round(M.def/3))+rand(10,20)
						M.clothingboosts(owner)
						damage=(damage*M.variable)+M.variable2
						if(owner:village=="Leaf"&&leafpriority=="Aggressiveness"||owner:village=="Sand"&&sandpriority=="Aggressiveness"||owner:village=="Sound"&&soundpriority=="Aggressiveness"||owner:village=="Mist"&&mistpriority=="Aggressiveness"||owner:village=="Snow"&&snowpriority=="Aggressiveness")damage=round(damage*1.15)
						if(owner:skillpowplus)damage=round(damage*(1.11+(0.03*(owner:skillpowplus-1))))
						if(damage<1)damage=1
						M.hp-=damage
						new/obj/hit(M.loc)
						M.death(owner)
					goto loop
	ironspikes
		name="Iron Sand Spike"
		density=1
		invisibility=4
		layer=15
		rundelay=0
		animate_movement=0
		var/first=0
		var/moveamount=0
		Bump(A)
			if(ismob(A))
				loc=A:loc
				projectilep(owner,A,round(round(owner:pow/1.5)-(round(A:def/3))+rand(10,14)))
				spawn(2)if(A)projectilep(owner,A,round(round(owner:pow/1.5)-(round(A:def/3))+rand(10,14)))
			if(isobj(A))del src
			if(isturf(A))del src
		Move()
			moveamount++
			if(moveamount>15)del src
			..()
			new/obj/ironspiketrail(loc)
	ironspiketrail
		name="Iron Sand Spike"
		invisibility=3
		layer=15
		New()
			flick('spike.dmi',src)
			spawn(9)del src
	eKunai
		name="Kunai"
		icon='kunai.dmi'
		density=1
		rundelay=0
		invisibility=3
		Bump(A)
			..()
			if(ismob(A))del src
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/projectiletrainingacad))
				collision(A,"kunai",6,4,4,4)
				owner:geninkunaihit++
				owner<<output("<b>You hit the target! You have hit it [owner:geninkunaihit] times!","infobox")
				if(owner:geninkunaihit>=3)owner:ingenin=5
				del(src)
	fflower
		name="Phoenix Flower Jutsu"
		icon='firephoenix.dmi'
		density=1
		rundelay=0
		layer=5
		invisibility=3
		New()
			..()
			spawn(1)if(owner:clanskill2>=400)icon='firephoenixbig.dmi'
			spawn(20)del src
		Bump(A)
			..()
			if(ismob(A))
				loc=A:loc
				if(owner:clanskill2<400)projectile(owner,A,round(owner:pow/2.5-A:def/3)+rand(5,9))
				else projectile(owner,A,round(owner:pow/1.5-A:def/3)+rand(9,13))
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
		Del()
			new/obj/phoenix(loc)
			..()
	blackboltbomb
		name="Black Bolt Bomb Jutsu"
		icon='blackboltbomb.dmi'
		density=1
		rundelay=0
		layer=5
		invisibility=3
		New()
			..()
			spawn(1)if(owner:clanskill2>=400)icon='blackboltbomb.dmi'
			spawn(20)del src
		Bump(A)
			..()
			if(ismob(A))
				loc=A:loc
				if(owner:clanskill2<100)projectile(owner,A,round(owner:pow/3.5-A:def/3)+rand(5,9))
				else projectile(owner,A,round(owner:pow/3.5-A:def/3)+rand(9,13))
				if(owner:clanskill2<200)projectile(owner,A,round(owner:pow/2.5-A:def/3)+rand(5,9))
				else projectile(owner,A,round(owner:pow/2.5-A:def/3)+rand(9,13))
				if(owner:clanskill2<300)projectile(owner,A,round(owner:pow/1.5-A:def/3)+rand(5,9))
				else projectile(owner,A,round(owner:pow/1.5-A:def/3)+rand(9,13))
				if(owner:clanskill2<400)projectile(owner,A,round(owner:pow/0.5-A:def/3)+rand(5,9))
				else projectile(owner,A,round(owner:pow/0.5-A:def/3)+rand(9,13))
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
		Del()
			new/obj/(loc)
			..()
	shadowfist
		name="Shadow Fist"
		icon='shadowpunch.dmi'
		density=1
		invisibility=3
		rundelay=0
		New()
			..()
			spawn(10)del src
		Bump(A)
			..()
			if(ismob(A))
				if(owner:clanskill3>=2)projectilef(owner,A,round(round(owner:pow)-(round(A:def/3))+rand(8,20)))
				else projectile(owner,A,round(round(owner:pow/1.5)-(round(A:def/3))+rand(8,12)))
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
	ShurikenF
		name="Fuuma Shuriken"
		icon='fuumashuriken.dmi'
		density=1
		layer=5
		invisibility=3
		rundelay=0
		New()
			..()
			spawn(35)del src
		Bump(A)
			..()
			if(ismob(A))
				collision(A,"fuuma",6,10,10,10)
				projectile(owner,A,round(owner:str-A:def/3)+12)
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
	Bone_Creation
		density=1
		rundelay=1
		boner=0
		New()
			..()
			spawn(100)del src
		Bump(A)
			..()
			if(ismob(A))loc=A:loc
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))loc=A:loc
			if(istype(A,/obj/tree))del src
	bonespike
		name="Dance of the Seedling Ferns"
		layer=20
		density=1
		icon='seedlingferns.dmi'
		invisibility=3
		Click()if(usr==owner)usr.loc=loc
		New()
			var/J=new/obj/bonespike2(loc)
			J:owner=src
			flick("grow",src)
			spawn(0)
			for(var/mob/M in loc)
				if(M==owner||owner:village==M.village&&owner:village!="None"&&!owner:pktoggle)return
				var/damage=owner:str*2-(round(M.def/3))+rand(1,50)
				M.clothingboosts(owner)
				damage=(damage*M.variable)+M.variable2
				if(owner:village=="Leaf"&&leafpriority=="Aggressiveness"||owner:village=="Sand"&&sandpriority=="Aggressiveness"||owner:village=="Sound"&&soundpriority=="Aggressiveness"||owner:village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(owner:skillstrplus)damage=round(damage*(1.11+(0.03*(owner:skillstrplus-1))))
				if(damage<1)damage=1
				M.hp-=damage
				new/obj/hit(M.loc)
				M.death(owner)
			spawn(100)del src
		Del()
			for(var/obj/bonespike2/J in loc)if(J.owner==src)del J
			..()
	Tsunami_Creation
		density=1
		icon='sandwave.dmi'
		rundelay=1
		firstsand=1
		icon_state="begin"
		New()
			..()
			spawn(100)del src
		Bump(A)
			..()
			if(ismob(A))
				loc=A:loc
				A:sandwave(owner)
			if(istype(A,/turf/))del(src)
			if(isobj(A))loc=A:loc
	sandwave
		name="Sand Tsunami"
		icon='sandwave.dmi'
		invisibility=3
		New()
			..()
			spawn(100)
				if(owner&&owner:clanskill6>300)spawn(50)del src
				else del src
		Del()
			for(var/mob/M in loc)if(M.coffined==2)
				M.layer=3
				M.busy=null
				M.freeze=0
				M.coffined=0
				M.coffinby=null
			icon_state="end"
			spawn(1)..()
	bonespike2
		name="Dance of the Seedling Ferns"
		layer=20
		icon='seedlingfernscopy.dmi'
		icon_state="2"
		pixel_y=18
		invisibility=3
		Click()if(usr==owner:owner)usr.loc=loc
		New()
			flick("grow",src)
	rashoumonshield
		density=1
		New()spawn(100)if(src)del src
mob/var/tmp/sandwave=0
