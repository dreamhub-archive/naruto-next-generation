mob/proc
	crystalshuriken()
		if(!jutsutoggle)
			jutsutoggle=1
			usr<<output("You now throw crystal shurikens.","infobox")
		else
			jutsutoggle=0
			usr<<output("You now throw regular shurikens.","infobox")
	jadecrystalhexagonalpillars()
		prejutsu()
		if(cdelay2||swim||paralysed||dead||resting||addled||seals||busy||freeze||moving)return
		handseals(20,60)
		if(!sealpass)return
		jutsulevelup(4,clanskill2,3)
		var/BL=clanskill2
		clanskill2+=variable
		if(BL<200&&clanskill2>=200)src<<output("<font size=2><b><font color=lime>Your Jade Crystal Hexagonal Pillars is now level 2! It now lasts longer!","infobox")
		if(BL<300&&clanskill2>=300)
			clanskill2=1000
			src<<output("<font size=2><b><font color=lime>You have mastered Jade Crystal Hexagonal Pillars! You now imprison at a higher range, it's harder to resist and it lasts longer!","infobox")
		cdelay2=1
		for(var/obj/jutsu/Crystal/Jade_Crystal_Hexagonal_Pillars/M in src)M.overlays+='timer.dmi'
		var/wait=30
		if(clanskill2>=200)wait+=10
		if(clanskill2>=300)wait+=10
		if(clanskill2<300)for(var/mob/M in oview(3))
			if(M.con<pow*1.2)
				var/t1=new/obj/Crystalhex(locate(M.x-1,M.y,M.z))
				var/t2=new/obj/Crystalhex(locate(M.x+1,M.y,M.z))
				var/t3=new/obj/Crystalhex(locate(M.x,M.y-1,M.z))
				var/t4=new/obj/Crystalhex(locate(M.x,M.y+1,M.z))
				spawn(wait)
					del t1
					del t2
					del t3
					del t4
			else range(8)<<"[M] resisted [src]'s prison!"
		else for(var/mob/M in oview(5))if(M.con<pow*1.5)
			var/t1=new/obj/Crystalhex(locate(M.x-1,M.y,M.z))
			var/t2=new/obj/Crystalhex(locate(M.x+1,M.y,M.z))
			var/t3=new/obj/Crystalhex(locate(M.x,M.y-1,M.z))
			var/t4=new/obj/Crystalhex(locate(M.x,M.y+1,M.z))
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
		//	for(var/obj/jutsu/Crystal/Jade_Crystal_Hexagonal_Pillars/M in src)M.overlays-='timer.dmi'
		//	cdelay2=0
	crystaldragon()
		prejutsu()
		if(cdelay4||swim||paralysed||dead||resting||addled||seals||busy||freeze||moving)return
		handseals(40,60,1)
		if(!sealpass)return
		cdelay4=1
		freeze=1
		for(var/obj/jutsu/Crystal/Crystal_Falling_Dragon/M in src)M.overlays+='timer.dmi'
		icon_state="spear"
		var/L
		L=new/obj/Crystaldragon(loc)
		L:owner=src
		L:dir=dir
		var/q=new/obj/Crystaldragon/tip(loc)
		var/r=new/obj/Crystaldragon/end(loc)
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
		spawn(2)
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
			for(var/obj/jutsu/Crystal/Crystal_Falling_Dragon/M in src)M.overlays-='timer.dmi'
			cdelay4=0
	hcrystalshuriken()
		prejutsu()
		if(cdelay2||swim||paralysed||dead||resting||addled||busy||moving)return
		handseals(25,70,1)
		if(!sealpass)return
		jutsulevelup(5,clanskill2,5)
		var/BL=clanskill2
		clanskill2+=variable
		if(BL<200&&clanskill2>=200)src<<output("<font size=2><b><font color=lime>Your Crystal: Hexagonal Shuriken is now level 2! It now does higher constant damage!","infobox")
		if(BL<300&&clanskill2>=300)src<<output("<font size=2><b><font color=lime>Your Crystal: Hexagonal Shuriken is now level 3! It now pierces!","infobox")
		if(BL<400&&clanskill2>=400)src<<output("<font size=2><b><font color=lime>Your Crystal: Hexagonal Shuriken is now level 4! The cooldown of this move is halfened!","infobox")
		if(BL<500&&clanskill2>=500)src<<output("<font size=2><b><font color=lime>You have mastered Crystal: Hexagonal Shuriken! It now does even more damage!","infobox")
		cdelay2=1
		for(var/obj/jutsu/Crystal/Crystal_Hexagon_Shuriken in src)
		var/sdelay=100
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(clanskill2>=400)sdelay=sdelay/2
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		flick("attack",usr)
		var/L=new/obj/HexagonalShuriken(loc)
		L:owner=usr
		walk(L,dir)
		spawn(sdelay)
			for(var/obj/jutsu/Crystal/Crystal_Hexagon_Shuriken in src)
			cdelay2=0
	cbeam()
		prejutsu()
		if(cdelay4||freeze||seals||swim||paralysed||dead||resting||addled||busy||moving)return
		handseals(60,60)
		if(!sealpass)return
		jutsulevelup(4,clanskill4,3)
		var/BL=clanskill4
		clanskill4+=variable
		if(BL<200&&clanskill4>=200)src<<output("<font size=2><b><font color=lime>Your Crystal Beam is now level 2! It now lasts longer!","infobox")
		if(BL<300&&clanskill4>=300)
			clanskill4=1000
			src<<output("<font size=2><b><font color=lime>You have mastered Crystal Beam! It now affects a wider range and lasts longer!","infobox")
		cdelay4=1
		freeze=1
		for(var/obj/jutsu/Crystal/C_Beam/M in src)M.overlays+='timer.dmi'
		var/sdelay=200
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/Crystal/C_Beam/M in src)M.overlays-='timer.dmi'
			cdelay4=0
		var/g=3
		var/t=50
		if(clanskill4<200)t=70
		if(clanskill4>=300)
			t=10
			g=5
		for(var/turf/G in oview(g))
			var/T=new/obj/cbeam(locate(G.x,G.y,G.z))
			T:owner=src
		var/t1=new/obj/cbeam(locate(x-1,y,z))
		var/t2=new/obj/cbeam(locate(x+1,y,z))
		var/t3=new/obj/cbeam(locate(x,y-1,z))
		var/t4=new/obj/cbeam(locate(x,y+1,z))
		t1:pixel_x=10
		t2:pixel_x=-10
		t3:pixel_y=10
		t4:pixel_y=-10
		spawn(t)
			del t1
			del t2
			del t3
			del t4
			for(var/obj/cbeam/G in world)if(G:owner==src)del G
			freeze=0
	string()
		prejutsu()
		if(cdelay5||swim||paralysed||dead||resting||addled||busy||freeze||moving)return
		handseals(25,60,1)
		if(!sealpass)return
		jutsulevelup(4,clanskill5,3)
		var/BL=clanskill5
		clanskill5+=variable
		if(BL<200&&clanskill5>=200)src<<output("<font size=2><b><font color=lime>Your String of Glory is now level 2! You can now shoot the arrow twice as fast!","infobox")
		if(BL<300&&clanskill5>=300)
			clanskill5=1000
			src<<output("<font size=2><b><font color=lime>You have mastered String of Glory! The arrow is now more deadly and is fatal if hit from the back!","infobox")
		cdelay5=1
		freeze=1
		range(8)<<"<b><font color='#996633'>[src]: String of Glory!"
		for(var/obj/jutsu/Crystal/String_of_Glory/M in src)M.overlays+='timer.dmi'
		icon_state="spear"
		var/L=new/obj/string(loc)
		L:owner=usr
		L:dir=dir
		//
		var/wait=15
		if(clanskill5>=200)wait-=10
		spawn(wait)
			freeze=0
			icon_state=""
			flick("attack",src)
			del L
			var/K=new/obj/string(loc)
			K:owner=usr
			var/N=12
			K:dir=dir
			loop
				if(N>0)
					N--
					if(K)
						step(K,dir)
						if(K)K:moving=0
						goto loop
			for(var/obj/stringt/M in loc)del M
		var/sdelay=120
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/Crystal/String_of_Glory/M in src)M.overlays-='timer.dmi'
			cdelay5=0
obj/Crystaldragon
	name="Crystal Falling Dragon"
	icon='Crystle tearing Dragon.dmi'
	icon_state="trail"
	density=1
	invisibility=3
	rundelay=0
	tip/icon_state="head"
	end/icon_state="tail"
	Bump(A)
		..()
		if(ismob(A))
			projectile(owner,A,round(round(owner:pow/1.8))+(owner:str)-(round(A:def/3))+rand(1,65))
		if(istype(A,/turf/))del(src)
		if(istype(A,/obj/))del(src)
	Del()
		for(var/obj/M in oview(3))if(M.owner==src)del M
		..()
obj
	HexagonalShuriken
		icon='Gaint Hexigonal Shurkin.dmi'
		icon_state="hexagon"
		density=1
		invisibility=3
		rundelay=0
		Bump(A)
			..()
			if(ismob(A))
				if(owner:clanskill3<200)projectile(owner,A,round(round(owner:pow/3)+(round(owner:str/1.5))-(round(A:def/3))+rand(5,7)))
				else
					if(owner:clanskill3<300)projectile(owner,A,round(round(owner:pow/3)+(round(owner:str/1.4))-(round(A:def/3))+rand(10,14)))
					else
						if(owner:clanskill3<500)projectilep(owner,A,round(round(owner:pow/2.5)+(round(owner:str/1.3))-(round(A:def/3))+rand(20,28)))
						else
							projectilep(owner,A,round(round(owner:pow/2)+(round(owner:str/1.2))-(round(A:def/3))+rand(40,56)))
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
obj/Crystalhex
	name="Crystalhex"
	icon='Jade Crystal Hexagonal Pillars.dmi'
	layer=10
	density=1
	New()
		..()
		spawn(50)
		del src
mob
	cbeam
		name="cBeam"
		icon='beam.dmi'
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
								owner<<"<b>You ran out of chakra to control Beams."
								del src
						else del src
						goto loop
					del src
obj/string
	layer=30
	icon='String of Glory.dmi'
	New()
		spawn(25)del src