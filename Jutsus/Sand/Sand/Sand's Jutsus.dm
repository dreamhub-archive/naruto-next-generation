mob/proc
	sandshuriken()
		if(!jutsutoggle)
			jutsutoggle=1
			usr<<output("You now throw sand shurikens.","infobox")
		else
			jutsutoggle=0
			usr<<output("You now throw regular shurikens.","infobox")
	sandshell()
		prejutsu()
		if(cha<3||swim||paralysed||dead||addled||imitated||resting||caught||seals)return
		if(busy=="shield")
			shelloff()
			return
		if(busy==null)
			sandshield=1
			busy="shield"
			new/obj/sandbarrier(loc)
			shellchakra()
	shukakusspear()
		prejutsu()
		if(cdelay5||swim||paralysed||dead||resting||addled||busy||freeze||moving)return
		handseals(20,50,1)
		if(!sealpass)return
		jutsulevelup(4,clanskill5,3)
		var/BL=clanskill5
		clanskill5+=variable
		if(BL<200&&clanskill5>=200)src<<output("<font size=2><b><font color=lime>Your Shukaku's Spear is now level 2! You can now throw it much faster!","infobox")
		if(BL<300&&clanskill5>=300)
			clanskill5=1000
			src<<output("<font size=2><b><font color=lime>You have mastered Shukaku's Spear! You now throw the spear nearly instantly. The spear does more damage and pierces until it kills!","infobox")
		cdelay5=1
		freeze=1
		for(var/obj/jutsu/sandc/Shukakus_Spear/M in src)M.overlays+='timer.dmi'
		icon_state="spear"
		var/L
		if(clanskill5<300)L=new/obj/shukakusspear(loc)
		else L=new/obj/shukakusspearp(loc)
		L:owner=src
		L:dir=dir
		//
		var/q=new/obj/shukakus/tip(loc)
		var/r=new/obj/shukakus/end(loc)
		if(dir==SOUTH)
			q:pixel_y=-32
			q:pixel_x=2
			r:pixel_y=32
		if(dir==NORTH)
			q:pixel_y=32
			q:pixel_x=-6
			r:pixel_y=-32
		if(dir==EAST)
			q:pixel_x=32
			q:pixel_y=2
			r:pixel_x=-32
		if(dir==WEST)
			q:pixel_x=-32
			r:pixel_x=32
			q:pixel_y=2
		q:dir=dir
		r:dir=dir
		L:overlays+=q
		L:overlays+=r
		//
		var/wait=10
		if(clanskill5>=200)wait-=5
		if(clanskill5>=400)wait-=3
		spawn(wait)
			freeze=0
			icon_state=""
			L:layer=10
			flick("attack",src)
			walk(L,dir)
		var/sdelay=200
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/sandc/Shukakus_Spear/M in src)M.overlays-='timer.dmi'
			cdelay5=0
	sandcoffin()
		prejutsu()
		if(swim||paralysed||cdelay3||dead||addled||teleport||resting||caught||seals||busy||!cha||imitated)return
		handseals(35,80)
		if(!sealpass)return
		jutsulevelup(3,clanskill3,3)
		var/BL=clanskill3
		clanskill3+=variable
		if(BL<200&&clanskill3>=200)src<<output("<font size=2><b><font color=lime>Your Sand Coffin is now level 2! You can now throw is much faster!","infobox")
		if(BL<300&&clanskill3>=300)
			clanskill3=1000
			src<<output("<font size=2><b><font color=lime>You have mastered Sand Coffin! You now throw the spear nearly instantly. The spear does more damage and pierces until it kills!","infobox")
		cdelay3=1
		for(var/obj/jutsu/sandc/Sand_Coffin/M2 in src)M2.overlays+='timer.dmi'
		var/sdelay=500
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/sandc/Sand_Coffin/M2 in src)M2.overlays-='timer.dmi'
			cdelay3=0
		busy="coffin"
		view(8)<<"<font color='#E0A175'>[usr]: Sand Coffin!"
		freeze=1
		icon_state="jutsu"
		sleep(15)
		var/K=new/obj/coffinmove(loc)
		K:owner=usr
		K:dir=dir
		K:shadowstep=K:dir
		if(!K)return
		step(K,dir)
		for(var/obj/coffinmovetrail/M in loc)
			M.icon_state="begin"
			if(dir==NORTH)layer=2
			step(M,dir)
		sleep(2)
		if(!K)return
		var/N=32
		var/iview=0
		loop
			if(N>0||!iview)
				N--
				iview=0
				if(K)
					step(K,K:dir)
					if(K in oview(src,12))iview=1
					spawn(1)goto loop
			else
				for(var/obj/coffinmove/M in world)if(M.owner==src)flick("fall",M)
				for(var/obj/coffinmovetrail/M in world)if(M.owner==src)flick("fall",M)
				spawn(10)
					coffinoff()
					del K
	sandburial()
		prejutsu()
		if(swim||cdelay4||dead||caught||seals||busy||imitated)return
		cdelay4=1
		spawn(50)cdelay4=0
		var/T=0
		for(var/mob/M in oview(8))if(M.coffined&&M.coffinby==src)T=1
		if(T)
			var/W=0
			for(var/mob/M in oview(8))if(M.coffinby==src)W=1
			if(!W)return
			if(clanskill4<200)handseals(90,60)
			else handseals(70,60)
			if(!sealpass)return
			jutsulevelup(5,clanskill4,2)
			var/BL=clanskill4
			clanskill4+=variable
			if(BL<200&&clanskill4>=200)
				clanskill4=1000
				src<<output("<font size=2><b><font color=lime>You have mastered Sand Burial! It now costs less chakra!","infobox")
			view(8)<<"<b><font color='#E0A175'>[usr]: Sand Burial!"
			for(var/mob/M in oview(8))
				if(M.coffined==1&&M.coffinby==src)
					M.overlays-=/obj/sandcoffin/center
					M.overlays-=/obj/sandcoffin/one
					M.overlays-=/obj/sandcoffin/two
					M.overlays-=/obj/sandcoffin/three
					M.overlays-=/obj/sandcoffin/four
					M.overlays-=/obj/sandcoffin/five
					M.overlays-=/obj/sandcoffin/six
					M.overlays-=/obj/sandcoffin/seven
					M.overlays-=/obj/sandcoffin/nine
					var/A=new/obj/sandcoffinb/center(M.loc)
					var/A1=new/obj/sandcoffinb/one(M.loc)
					var/A2=new/obj/sandcoffinb/two(M.loc)
					var/A3=new/obj/sandcoffinb/three(M.loc)
					var/A4=new/obj/sandcoffinb/four(M.loc)
					var/A5=new/obj/sandcoffinb/five(M.loc)
					var/A6=new/obj/sandcoffinb/six(M.loc)
					var/A7=new/obj/sandcoffinb/seven(M.loc)
					var/A8=new/obj/sandcoffinb/nine(M.loc)
					flick("8",A)
					flick("1",A1)
					flick("2",A2)
					flick("3",A3)
					flick("4",A4)
					flick("5",A5)
					flick("6",A6)
					flick("7",A7)
					flick("9",A8)
					var/damage=round(pow*3-M.def/3)
					M.clothingboosts(src)
					damage=(damage*M.variable)+M.variable2
					if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
					M.hp-=damage
					new/obj/hit(M.loc)
					M.death(src)
					spawn(20)if(M)M.freeze=0
					M.busy=null
				if(M.coffined==2&&M.coffinby==src&&M.headgear!=/obj/hokagehat&&M.headgear!=/obj/kazekagehat)
					M.hp=0
					oview(src)<<output("<b><font color=red>[src] OHKOed [M].","infobox")
					M.death(src,1)
	sandtsunami()
		prejutsu()
		if(cdelay6||swim||paralysed||dead||addled||caught||seals||busy||z==1)return
		handseals(200,135)
		if(!sealpass)return
		cdelay6=1
		for(var/obj/jutsu/sandc/Sand_Tsunami/M in src)M.overlays+='timer.dmi'
		view(8)<<output("<b><font color='#E0A175'>[usr]: Sand....","infobox")
		buttonjam=1
		busy="addled"
		sleep(15)
		view(8)<<"<b><font color='#E0A175'>[usr]: TSUNAMI!"
		buttonjam=0
		busy=null
		var/A=new/obj/Tsunami_Creation(loc)
		var/B=new/obj/Tsunami_Creation(loc)
		var/C=new/obj/Tsunami_Creation(loc)
		var/D=new/obj/Tsunami_Creation(loc)
		var/E=new/obj/Tsunami_Creation(loc)
		var/F=new/obj/Tsunami_Creation(loc)
		var/G=new/obj/Tsunami_Creation(loc)
		for(var/obj/Tsunami_Creation/M in loc)M.owner=usr
		A:loc=loc
		if(dir==NORTH||dir==SOUTH)
			B:loc=locate(x+1,y,z)
			C:loc=locate(x-1,y,z)
			D:loc=locate(x+2,y,z)
			E:loc=locate(x-2,y,z)
			F:loc=locate(x+3,y,z)
			G:loc=locate(x-3,y,z)
		if(dir==EAST||dir==WEST)
			B:loc=locate(x,y+1,z)
			C:loc=locate(x,y-1,z)
			D:loc=locate(x,y+2,z)
			E:loc=locate(x,y-2,z)
			F:loc=locate(x,y-3,z)
			G:loc=locate(x,y+3,z)
		if(con>=240)
			var/H=new/obj/Tsunami_Creation(loc)
			var/I=new/obj/Tsunami_Creation(loc)
			for(var/obj/Tsunami_Creation/M in loc)M.owner=usr
			if(dir==NORTH||dir==SOUTH)
				H:loc=locate(x+4,y,z)
				I:loc=locate(x-4,y,z)
			if(dir==EAST||dir==WEST)
				H:loc=locate(x,y+4,z)
				I:loc=locate(x,y-4,z)
		for(var/obj/Tsunami_Creation/M in oview(4))if(M.owner==usr)
			M.dir=dir
			walk(M,dir)
		var/sdelay=1200
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/sandc/Sand_Tsunami/M in src)M.overlays-='timer.dmi'
			cdelay6=0
obj/sandcoffin
	layer=35
	name="Sand Coffin"
	icon='sandcoffin.dmi'
	center
		icon_state="8"
		pixel_y=-11
	one
		icon_state="1"
		pixel_x=-32
		pixel_y=53
	two
		icon_state="2"
		pixel_y=53
	three
		icon_state="3"
		pixel_x=32
		pixel_y=53
	four
		icon_state="4"
		pixel_x=-32
		pixel_y=21
	five
		icon_state="5"
		pixel_y=21
	six
		icon_state="6"
		pixel_x=32
		pixel_y=21
	seven
		icon_state="7"
		pixel_x=-32
		pixel_y=-11
	nine
		icon_state="9"
		pixel_x=32
		pixel_y=-11
obj/sandcoffinb
	layer=35
	name="Sand Coffin"
	icon='sandfuneral.dmi'
	New()
		..()
		spawn(13)del src
	center/pixel_y=-11
	one
		pixel_x=-32
		pixel_y=53
	two/pixel_y=53
	three
		pixel_x=32
		pixel_y=53
	four
		pixel_x=-32
		pixel_y=21
	five/pixel_y=21
	six
		pixel_x=32
		pixel_y=21
	seven
		pixel_x=-32
		pixel_y=-11
	nine
		pixel_x=32
		pixel_y=-11
mob/proc
	coffined(var/mob/M)
		var/T=60
		if(M.clanskill3>200)T+=20
		if(M.clanskill3>300)T+=50
		spawn(T)
			overlays-=/obj/sandcoffin/center
			overlays-=/obj/sandcoffin/one
			overlays-=/obj/sandcoffin/two
			overlays-=/obj/sandcoffin/three
			overlays-=/obj/sandcoffin/four
			overlays-=/obj/sandcoffin/five
			overlays-=/obj/sandcoffin/six
			overlays-=/obj/sandcoffin/seven
			overlays-=/obj/sandcoffin/nine
			busy=null
			freeze=0
			coffined=0
			coffinby=null
	sandwave(var/mob/M)
		sandwave++
		if(sandwave==1)
			overlays+=/obj/burybegin
			spawn(100)overlays-=/obj/burybegin
		if(sandwave==2)pixel_y=-6
		if(sandwave==3)
			pixel_y=0
			busy="coffined"
			freeze=1
			coffined=2
			coffinby=M
			layer=0
			overlay()
			spawn(150)
				if(coffined==2)
					layer=3
					overlay()
					busy=null
					freeze=0
					coffined=0
					coffinby=null
obj
	coffinmove
		icon = 'sandcoffinshoot.dmi'
		name="Sand Snake"
		animate_movement=0
		density=1
		invisibility=3
		rundelay=0
		var/oldtrack=null
		New()
			..()
			spawn(50)del src
		Bump(A)
			..()
			if(ismob(A))
				if(A:clone)
					del A
					return
				if(A==owner||A:village==owner:village&&owner:village!="None"&&!A:pktoggle&&!owner:pktoggle)
					loc=A:loc
					return
				range(owner,8)<<output("<b>[A] has been caught by [owner]'s Sand Coffin!","infobox")
				A:breakresting()
				owner:busy=null
				A:freeze=1
				A:busy="coffined"
				A:coffined=1
				A:coffinby=owner
				A:overlays+=/obj/sandcoffin/center
				A:overlays+=/obj/sandcoffin/one
				A:overlays+=/obj/sandcoffin/two
				A:overlays+=/obj/sandcoffin/three
				A:overlays+=/obj/sandcoffin/four
				A:overlays+=/obj/sandcoffin/five
				A:overlays+=/obj/sandcoffin/six
				A:overlays+=/obj/sandcoffin/seven
				A:overlays+=/obj/sandcoffin/nine
				owner:icon_state=""
				A:coffined(owner)
				del src
			if(istype(A,/turf/))
				owner:coffinoff()
				del src
		Move()
			if(!moving)
				var/K=new/obj/coffinmovetrail(loc)
				sleep(-1)
				K:dir=dir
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
				owner:busy=null
			for(var/obj/coffinmovetrail/M in world)if(M.owner==owner)del M
			..()
	coffinmovetrail
		name=""
		icon = 'sandcoffinshoot.dmi'
		icon_state="trail"
		invisibility=3
		rundelay=0
		animate_movement=2
		Move()
			..()
			dir=shadowstep
mob/var
	tmp/coffined=0
	tmp/coffinby=null