mob/proc
	ironcontrol()
		prejutsu()
		if(cdelay1||seals||swim||paralysed||dead||resting||addled||busy||cha<10||moving)return
		cdelay1=1
		spawn(2)cdelay1=0
		var/T=0
		for(var/mob/ironsand/M in world)if(M.owner==src)T++
		if(T<round(3+level/7))
			var/Q=new/mob/ironsand(loc)
			Q:owner=src
			var/Q2=new/mob/ironsand(loc)
			Q2:owner=src
	irondissolve()
		var/K=0
		for(var/mob/ironsand/M in world)if(M.owner==src)
			K=1
			break
		if(K)
			src<<"You dissolved your icon sand."
			for(var/mob/ironsand/M in world)if(M.owner==src)del M
	ironworld()
		prejutsu()
		if(cdelay6||seals||swim||paralysed||dead||resting||addled||busy||moving)return
		handseals(100,90)
		if(!sealpass)return
		cdelay6=1
		for(var/obj/jutsu/iron/Iron_Sand_World/M in src)M.overlays+='timer.dmi'
		var/sdelay=450
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/iron/Iron_Sand_World/M in src)M.overlays-='timer.dmi'
			cdelay6=0
		range(8)<<"<b>[src]: Iron Sand..."
		icon_state="rest"
		freeze=1
		sleep(20)
		range(8)<<"<b>[src]: Iron Sand World!"
		spawn(30)
			freeze=0
			icon_state=""
		var/T=48
		loop
			if(T>0)
				T--
				var/L=new/obj/ironspikes(locate(x+rand(-4,4),y+rand(-4,4),z))
				L:owner=usr
				walk(L,pick(NORTH,EAST,WEST,SOUTH,SOUTHWEST,SOUTHEAST,NORTHWEST,NORTHEAST))
				spawn(pick(0,1))goto loop
	ironshield()
		prejutsu()
		if(swim||paralysed||dead||addled||cdelay2||imitated||resting||caught||seals||busy||freeze)return
		handseals(40,0,1)
		if(!sealpass)return
		jutsulevelup(3,clanskill2,3)
		var/BL=clanskill2
		clanskill2+=variable
		if(BL<200&&clanskill2>=200)src<<output("<font size=2><b><font color=lime>Your Iron Shield is now level 2! It now deflects melee!","infobox")
		if(BL<300&&clanskill2>=300)
			clanskill2=1000
			src<<output("<font size=2><b><font color=lime>You have mastered Iron Shield! You now deflects melee at double damage!","infobox")
		cdelay2=1
		busy="shield"
		freeze=1
		pines++
		if(clanskill3>=200)pines++
		if(clanskill3>=300)pines++
		for(var/obj/jutsu/iron/Iron_Shield/M in src)M.overlays+='timer.dmi'
		new/obj/ironshield(loc)
		spawn(25)
			busy=""
			pines=0
			freeze=0
		var/sdelay=50
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/iron/Iron_Shield/M in src)M.overlays-='timer.dmi'
			cdelay2=0
		busy=null
	ironprison()
		prejutsu()
		if(cdelay2||swim||paralysed||dead||resting||addled||seals||busy||freeze||moving)return
		handseals(20,60)
		if(!sealpass)return
		jutsulevelup(4,clanskill2,3)
		var/BL=clanskill2
		clanskill2+=variable
		if(BL<200&&clanskill2>=200)src<<output("<font size=2><b><font color=lime>Your Iron Sand Prison is now level 2! It now lasts longer!","infobox")
		if(BL<300&&clanskill2>=300)
			clanskill2=1000
			src<<output("<font size=2><b><font color=lime>You have mastered Iron Sand Prison! You now imprison at a higher range, it's harder to resist and it lasts longer!","infobox")
		cdelay2=1
		//for(var/obj/jutsu/iron/Iron_Sand_Prison/M in src)M.overlays+='timer.dmi'
		var/wait=30
		if(clanskill2>=200)wait+=10
		if(clanskill2>=300)wait+=10
		if(clanskill2<300)for(var/mob/M in oview(3))
			if(M.con<pow*1.2)
				var/t1=new/obj/ironprison(locate(M.x-1,M.y,M.z))
				var/t2=new/obj/ironprison(locate(M.x+1,M.y,M.z))
				var/t3=new/obj/ironprison(locate(M.x,M.y-1,M.z))
				var/t4=new/obj/ironprison(locate(M.x,M.y+1,M.z))
				spawn(wait)
					del t1
					del t2
					del t3
					del t4
			else range(8)<<"[M] resisted [src]'s prison!"
		else for(var/mob/M in oview(5))if(M.con<pow*1.5)
			var/t1=new/obj/ironprison(locate(M.x-1,M.y,M.z))
			var/t2=new/obj/ironprison(locate(M.x+1,M.y,M.z))
			var/t3=new/obj/ironprison(locate(M.x,M.y-1,M.z))
			var/t4=new/obj/ironprison(locate(M.x,M.y+1,M.z))
			spawn(wait)
				del t1
				del t2
				del t3
				del t4
		var/sdelay=200
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		//spawn(sdelay)
		//	for(var/obj/jutsu/iron/Iron_Sand_Prison/M in src)M.overlays-='timer.dmi'
		//	cdelay2=0
	ironspear()
		prejutsu()
		if(cdelay5||swim||paralysed||dead||resting||addled||seals||busy||freeze||moving)return
		handseals(40,60,1)
		if(!sealpass)return
		//jutsulevelup(3,clanskill5,3)
		//var/BL=clanskill5
		//clanskill5+=variable
		//if(BL<200&&clanskill5>=200)src<<output("<font size=2><b><font color=lime>Your Iron Sand Spear is now level 2! You can now throw is much faster!","infobox")
		//if(BL<300&&clanskill5>=300)
		//	clanskill5=1000
		//	src<<output("<font size=2><b><font color=lime>You have mastered Iron Sand Spear! You now throw the spear nearly instantly. The spear does more damage and pierces until it kills!","infobox")
		cdelay5=1
		freeze=1
		for(var/obj/jutsu/iron/Iron_Sand_Spear/M in src)M.overlays+='timer.dmi'
		icon_state="spear"
		var/L
		if(clanskill5<300)L=new/obj/ironspear(loc)
		else L=new/obj/ironspear(loc)
		L:owner=src
		L:dir=dir
		//
		var/q=new/obj/ironspear/tip()
		var/r=new/obj/ironspear/end()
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
		L:overlays+=q
		L:overlays+=r
		//
		var/wait=5
		if(clanskill5>=200)wait-=3
		if(clanskill5>=400)wait-=2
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
			for(var/obj/jutsu/iron/Iron_Sand_Spear/M in src)M.overlays-='timer.dmi'
			cdelay5=0
	ironspikes()
		prejutsu()
		if(cdelay1||swim||seals||paralysed||dead||resting||addled||busy||moving)return
		handseals(15,30)
		if(!sealpass)return
		jutsulevelup(3,clanskill1,3)
		var/BL=clanskill1
		clanskill1+=variable
		if(BL<200&&clanskill1>=200)src<<output("<font size=2><b><font color=lime>Your Iron Sand Spikes is now level 2! It now shoots diagonal three steps!","infobox")
		if(BL<300&&clanskill2>=300)
			clanskill2=1000
			src<<output("<font size=2><b><font color=lime>You have mastered Iron Sand Spikes! It now shoots diagonal!","infobox")
		cdelay1=1
		for(var/obj/jutsu/iron/Iron_Sand_Spikes/M in src)M.overlays+='timer.dmi'
		var/sdelay=60
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/iron/Iron_Sand_Spikes/M in src)M.overlays-='timer.dmi'
			cdelay1=0
		flick("attack",usr)
		var/L=new/obj/ironspikes(loc)
		L:owner=usr
		walk(L,dir)
		var/dir1=SOUTHWEST
		var/dir2=SOUTHEAST
		if(dir==NORTH)
			dir1=NORTHWEST
			dir2=NORTHEAST
		if(dir==EAST)dir1=NORTHEAST
		if(dir==WEST)dir2=NORTHWEST
		if(clanskill1>=200)
			var/L2=new/obj/ironspikes(loc)
			L2:owner=usr
			walk(L2,dir2)
			var/L3=new/obj/ironspikes(loc)
			L3:owner=usr
			walk(L3,dir1)
			if(clanskill1<300)
				spawn(2)
					if(L2)del L2
					if(L3)del L3
	ironrain()
		prejutsu()
		if(cdelay4||freeze||seals||swim||paralysed||dead||resting||addled||busy||moving)return
		handseals(60,60)
		if(!sealpass)return
		jutsulevelup(4,clanskill4,3)
		var/BL=clanskill4
		clanskill4+=variable
		if(BL<200&&clanskill4>=200)src<<output("<font size=2><b><font color=lime>Your Iron Sand Rain is now level 2! It now lasts longer!","infobox")
		if(BL<300&&clanskill4>=300)
			clanskill4=1000
			src<<output("<font size=2><b><font color=lime>You have mastered Iron Sand Rain! It now affects a wider range and lasts longer!","infobox")
		cdelay4=1
		freeze=1
		for(var/obj/jutsu/iron/Iron_Sand_Rain/M in src)M.overlays+='timer.dmi'
		var/sdelay=200
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/iron/Iron_Sand_Rain/M in src)M.overlays-='timer.dmi'
			cdelay4=0
		var/g=3
		var/t=50
		if(clanskill4<200)t=70
		if(clanskill4>=300)
			t=10
			g=5
		for(var/turf/G in oview(g))
			var/T=new/obj/ironrain(locate(G.x,G.y,G.z))
			T:owner=src
		var/t1=new/obj/ironprison(locate(x-1,y,z))
		var/t2=new/obj/ironprison(locate(x+1,y,z))
		var/t3=new/obj/ironprison(locate(x,y-1,z))
		var/t4=new/obj/ironprison(locate(x,y+1,z))
		t1:pixel_x=10
		t2:pixel_x=-10
		t3:pixel_y=10
		t4:pixel_y=-10
		spawn(t)
			del t1
			del t2
			del t3
			del t4
			for(var/obj/ironrain/G in world)if(G:owner==src)del G
			freeze=0
	amaterassu()
		prejutsu()
		if(cdelay7||freeze||seals||swim||paralysed||dead||resting||addled||busy||moving)return
		if(sharingan<5)
		 src<<"<b>Without a Mangekyou Sharingan active, this jutsu can not be used."
		 return
		handseals(60,60)
		if(!sealpass)return
		jutsulevelup(4,clanskill7,3)
		var/BL=clanskill7
		clanskill7+=variable
		if(BL<200&&clanskill7>=200)src<<output("<font size=2><b><font color=lime>Your Amaterasu is now level 2! It now lasts longer!","infobox")
		if(BL<300&&clanskill7>=300)
			clanskill7=1000
			src<<output("<font size=2><b><font color=lime>You have mastered Amaterasu! It now affects a wider range and lasts longer!","infobox")
		cdelay7=1
		freeze=0
		for(var/obj/jutsu/uchiha/Amaterasu/M in src)M.overlays+='timer.dmi'
		var/sdelay=7000
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/uchiha/Amaterasu/M in src)M.overlays-='timer.dmi'
			cdelay7=0
		var/g=4
		var/t=80
		if(clanskill7<200)t=100
		if(clanskill7>=300)
			t=120
			g=6
		for(var/turf/G in oview(g))
			var/T=new/obj/amaterassu(locate(G.x,G.y,G.z))
			T:owner=src
		var/t1=new/obj/amaterassu(locate(x-1,y,z))
		var/t2=new/obj/amaterassu(locate(x+1,y,z))
		var/t3=new/obj/amaterassu(locate(x,y-1,z))
		var/t4=new/obj/amaterassu(locate(x,y+1,z))
		t1:pixel_x=10
		t2:pixel_x=-10
		t3:pixel_y=10
		t4:pixel_y=-10
		spawn(t)
			del t1
			del t2
			del t3
			del t4
			for(var/obj/amaterassu/G in world)if(G:owner==src)del G
			freeze=0
obj/ironprison
	name="Prison"
	icon='ironprison.dmi'
	layer=10
	density=1
	New()
		..()
		spawn(50)
		del src
mob/Bump(A)
	if(istype(A,/mob/ironsand))
		loc=A:loc
		return
	..()
mob
	ironsand
		name="Iron Sand"
		icon='ironrain.dmi'
		density=1
		rundelay=0
		layer=25
		isiron=1
		New()
			var/random=rand(1,3)
			if(random==1)icon_state=""
			if(random==2)icon_state="1"
			if(random==3)icon_state="2"
			loop
				spawn(10)
					for(var/mob/M in oview(14))if(M==owner)
						if(owner:cha)
							owner:cha--
							if(owner:cha==0)
								owner<<"<b>You ran out of chakra to control iron sand."
								del src
						else del src
						goto loop
					del src
		Move()
			..()
			if(!owner)del src
			for(var/mob/M in oview(0))
				if(M==owner||M.isiron||attacking)continue
				attacking=1
				spawn(20)attacking=0
				if(owner:inchunin!=4)if(owner:village==M.village&&!M.pktoggle&&!owner:pktoggle&&owner:village!="None")continue
				var/damage=round(round(owner:pow/3.5)-(round(M.def/3))+rand(2,5))
				M.clothingboosts(src,1)
				damage=(damage*M.variable)+M.variable2
				if(skillpowplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
				if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(damage<1)damage=1
				if(M.shield||M.pines)damage=0
				if(M.sandshield)
					damage=0
					M.cha-=rand(1,8)
					if(M.cha<=0)
						M.cha=0
						M<<output("You have ran out of chakra!","infobox")
						M.shelloff()
				M.hp-=damage
				new/obj/hit(M.loc)
				M.death(owner)
		Bump(A)
			if(ismob(A))
				//if(istype(A,/mob/byakuyapetals))return
				loc=A:loc
			if(isobj(A))loc=A:loc
mob/Click()
	if(usr.clan=="Iron")
		for(var/mob/ironsand/K in world)if(K.owner==usr)
			var/w=rand(0,2)
			walk_towards(K,locate(K.x+rand(-w,w),K.y+rand(-w,w),K.z))
			spawn(w)
				walk_to(K,locate(x+rand(-2,2),y+rand(-2,2),z))
				spawn(rand(4,7))
				walk_towards(K,loc)
	..()
obj/Click()
	if(usr.clan=="Iron")
		for(var/mob/ironsand/K in world)if(K.owner==usr)
			var/w=rand(0,2)
			walk_towards(K,locate(K.x+rand(-w,w),K.y+rand(-w,w),K.z))
			spawn(w)
				walk_to(K,locate(x+rand(-2,2),y+rand(-2,2),z))
				spawn(rand(4,7))
				walk_towards(K,loc)
	..()
turf/Click()
	if(usr.clan=="Iron")
		for(var/mob/ironsand/K in world)if(K.owner==usr)
			var/w=rand(0,3)
			walk_towards(K,locate(K.x+rand(-w,w),K.y+rand(-w,w),K.z))
			spawn(w)walk_towards(K,src)
	..()
