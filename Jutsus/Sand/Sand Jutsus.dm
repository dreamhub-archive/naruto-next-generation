mob/proc
	sandclone()
		if(swim)return
		prejutsu()
		if(paralysed||resting||meditating||dead||addled||seals||busy)return
		if(cloned)
			var/T=0
			for(var/mob/Clone/O in world)if(O.cloneowner==usr)
				T++
				del O
			if(!T)goto cloneless
			cloned=0
			usr<<output("You have destroyed your clones.","infobox")
			return
		cloneless
		if(clonedelay)return
		for(var/turf/T in oview(2))if(T.density)
			usr<<output("The space is too cramped to use.","infobox")
			return
		handseals(20,20)
		if(!sealpass)return
		jutsulevelup(3,villskill1,4)
		var/BL=villskill1
		villskill1+=variable
		if(BL<200&&villskill1>=200)src<<output("<font size=2><b><font color=lime>Your Sand Clone Jutsu level is now level 2! You now create 2 clones!","infobox")
		if(BL<300&&villskill1>=300)src<<output("<font size=2><b><font color=lime>Your Sand Clone Jutsu level is now level 3! You now create 3 clones with 1/3rd of your power and health!","infobox")
		if(BL<400&&villskill1>=400)
			villskill1=1000
			src<<output("<font size=2><b><font color=lime>You have mastered Sand Clone Jutsu! Your sand clones now have 50% of your power and health!","infobox")
		clonedelay=1
		for(var/obj/jutsu/Clone_Jutsu/M in src)M.overlays+='timer.dmi'
		for(var/obj/jutsu/Shadow_Clone_Jutsu/M in src)M.overlays+='timer.dmi'
		for(var/obj/jutsu/sand/Sand_Clone_Jutsu/M in src)M.overlays+='timer.dmi'
		view(8)<<"<font color='#E0A175'><b>[usr]: Sand Clone Jutsu!"
		cloned=1
		buttonjam=1
		spawn(10)buttonjam=0
		new/obj/smoke(loc)
		var/K=new/mob/Clone/sandclone(locate(x-2,y,z))
		K:cloneowner=usr
		if(villskill1>=200)
			var/K3=new/mob/Clone/sandclone(locate(x,x+2,z))
			K3:cloneowner=usr
		if(villskill1>=300)
			var/K4=new/mob/Clone/sandclone(locate(x,y-2,z))
			K4:cloneowner=usr
		for(var/mob/Clone/sandclone/M in oview(2))if(M.cloneowner==usr)
			M.icon=icon
			M.dir=dir
			M.moving=0
			M.overlays=overlays
			M.animate_movement=2
			M.name=name
			M.village=village
			M.rundelay=2
			M.str=round(pow/4)
			M.maxhp=round(hp/4)
			M.hp=round(hp/4)
			if(villskill1>=300)
				M.maxhp=round(hp/3)
				M.hp=round(hp/3)
				M.str=round(pow/3)
			if(villskill1>=400)
				M.maxhp=round(hp/2)
				M.hp=round(hp/2)
				M.str=round(pow/2)
			M.shadowclone()
			var/B1=new/obj/bars/healthbar(M.loc)
			B1:barowner=M
			B1:copy(src)
			var/B2=new/obj/bars/chakrabar(M.loc)
			B2:barowner=M
			B2:copy(src)
		spawn(300)
			for(var/obj/jutsu/Clone_Jutsu/M in src)M.overlays-='timer.dmi'
			for(var/obj/jutsu/Shadow_Clone_Jutsu/M in src)M.overlays-='timer.dmi'
			for(var/obj/jutsu/sand/Sand_Clone_Jutsu/M in src)M.overlays-='timer.dmi'
			clonedelay=0
	windpressureblast()
		prejutsu()
		if(vdelay2||freeze||swim||paralysed||dead||seals||resting||addled||busy||moving)return
		handseals(20,30)
		if(!sealpass)return
		jutsulevelup(2,villskill2,4)
		var/BL=villskill2
		villskill2+=variable
		if(BL<200&&villskill2>=200)src<<output("<font size=2><b><font color=lime>Your Wind Pressure Blast level is now level 2! It now does more damage.","infobox")
		if(BL<300&&villskill2>=300)src<<output("<font size=2><b><font color=lime>Your Wind Pressure Blast level is now level 3! You now fire three.","infobox")
		if(BL<400&&villskill2>=400)
			villskill2=1000
			src<<output("<font size=2><b><font color=lime>You have mastered Wind Pressure Blast! It now does even more damage","infobox")
		vdelay2=1
		for(var/obj/jutsu/sand/Wind_Pressure_Blast/M in src)M.overlays+='timer.dmi'
		var/sdelay=120
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/sand/Wind_Pressure_Blast/M in src)M.overlays-='timer.dmi'
			vdelay2=0
		var/K=new/obj/windpressureblast(loc)
		K:dir=dir
		K:owner=src
		walk(K,dir)
		if(villskill2>=300)
			var/K2=new/obj/windpressureblast(loc)
			K2:dir=dir
			K2:owner=src
			var/K3=new/obj/windpressureblast(loc)
			K3:dir=dir
			K3:owner=src
			if(dir==NORTH||dir==SOUTH)
				K2:x--
				K3:x++
			if(dir==WEST||dir==EAST)
				K2:y--
				K3:y++
			walk(K2,dir)
			walk(K3,dir)
	windsword()
		prejutsu()
		if(vdelay3||freeze||swim||paralysed||dead||seals||resting||addled||busy||moving)return
		handseals(35,80,1)
		if(!sealpass)return
		vdelay3=1
		for(var/obj/jutsu/sand/Wind_Sword/M in src)M.overlays+='timer.dmi'
		var/sdelay=300
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/sand/Wind_Sword/M in src)M.overlays-='timer.dmi'
			vdelay3=0
		var/K=new/obj/windsword(loc)
		K:owner=src
		if(K)step(K,dir)
		if(K)step(K,dir)
		if(K)step(K,dir)
		if(K)step(K,dir)
		if(K)step(K,dir)
		if(K)step(K,dir)
		if(K)step(K,dir)
		if(K)step(K,dir)
		del K
	violentwindpalm()
		prejutsu()
		if(vdelay4||freeze||swim||paralysed||seals||dead||resting||addled||busy||moving)return
		handseals(70,70)
		if(!sealpass)return
		view(8)<<"<font color=silver>[usr]: Violent Wind Palm!"
		vdelay4=1
		freeze=1
		for(var/obj/jutsu/sand/Violent_Wind_Palm/M in src)M.overlays+='timer.dmi'
		var/sdelay=300
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/sand/Violent_Wind_Palm/M in src)M.overlays-='timer.dmi'
			vdelay4=0
		var/K=new/obj/violentwindpalm(loc)
		K:owner=src
		walk(K,dir)
obj
	windpressureblast
		icon='windpressureblast.dmi'
		density=1
		invisibility=3
		rundelay=0
		var/T=0
		Bump(A)
			..()
			if(ismob(A))
				A:stepback(3)
				if(owner:villskill2>=200)
					if(owner:villskill2>=400)
						projectile(owner,A,round(round(owner:pow/1.6)-(round(A:def/3))+rand(10,18)))
					else projectile(owner,A,round(round(owner:pow/1.8)-(round(A:def/3))+rand(18,24)))
				else
					projectile(owner,A,round(round(owner:pow/2)-(round(A:def/3))+rand(6,12)))
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
		Del()
			new/obj/windpressureexplosion(loc)
			..()
		Move()
			..()
			T++
			if(T>8)del src
	windsword
		density=1
		rundelay=0
		Bump(A)
			..()
			if(ismob(A))
				loc=A:loc
				projectile(owner,A,round(rand(125,170)-A:def/3))
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
		Del()
			new/obj/windswordexp(loc)
			new/obj/windswordexptop(loc)
			..()
		Move()
			moving=0
			..()
			moving=0
	violenttrail
		name="Violent Wind Palm"
		icon='violentwindpalm.dmi'
		invisibility=3
		layer=15
		New()spawn(100)del src
	violentwindpalm
		density=1
		invisibility=3
		rundelay=0
		var/ur=0
		Move()
			ur++
			if(ur>=15)del src
			var/K=new/obj/violenttrail(loc)
			K:owner=src
			K:dir=dir
			..()
		Bump(A)
			..()
			if(ismob(A))
				A:stepback(1)
				if(!A)del src
				if(A==owner||owner:village==A:village&&!A:pktoggle&&!owner:pktoggle&&owner:village!="None")
					loc=A:loc
					return
				var/damage=round(round(owner:pow/1.7)-(round(A:def/3))+rand(12,22))
				A:clothingboosts(owner)
				damage=(damage*A:variable)+A:variable2
				if(owner:village=="Leaf"&&leafpriority=="Aggressiveness"||owner:village=="Sand"&&sandpriority=="Aggressiveness"||owner:village=="Sound"&&soundpriority=="Aggressiveness"||owner:village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(owner:skillpowplus)damage=round(damage*(1.11+(0.03*(owner:skillpowplus-1))))
				if(damage<1)damage=1
				if(A:shield||A:pines)damage=0
				if(A:sandshield)
					damage=0
					A:cha-=rand(1,8)
					if(A:cha<=0)
						A:cha=0
						A<<output("You have ran out of chakra!","infobox")
						A:shelloff()
				A:hp-=damage
				new/obj/hit(A:loc)
				A:death(owner)
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
		Del()
			if(owner)owner:freeze=0
			if(owner)owner:icon_state=""
			for(var/obj/violenttrail/G in world)if(G.owner==src)del G
			..()