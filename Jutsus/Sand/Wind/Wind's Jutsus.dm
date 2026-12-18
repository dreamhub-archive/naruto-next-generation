mob/proc
	sicklingwind()
		prejutsu()
		if(cdelay1||swim||paralysed||dead||resting||addled||busy||moving)return
		handseals(20,0,1)
		if(!sealpass)return
		jutsulevelup(2,clanskill1,4)
		var/BL=clanskill1
		clanskill1+=variable
		if(BL<200&&clanskill1>=200)src<<output("<font size=2><b><font color=lime>Your Sickling Wind is now level 2! It now deals more constant damage and knocks back more!","infobox")
		if(BL<300&&clanskill1>=300)src<<output("<font size=2><b><font color=lime>Your Sickling Wind is now level 3! It now affect a wider range!","infobox")
		if(BL<400&&clanskill1>=400)
			clanskill1=1000
			src<<output("<font size=2><b><font color=lime>You have mastered Sickling Wind! It now deflects weaponry!","infobox")
		cdelay1=1
		for(var/obj/jutsu/wind/Sickling_Wind/M in src)M.overlays+='timer.dmi'
		var/sdelay=50
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/wind/Sickling_Wind/M in src)M.overlays-='timer.dmi'
			cdelay1=0
		flick("attack",usr)
		new/obj/sicklewind(loc)
		var/L2=new/obj/sicklewind(loc)
		var/L3=new/obj/sicklewind(loc)
		var/L4=new/obj/sicklewind(loc)
		var/L5=new/obj/sicklewind(loc)
		if(dir==NORTH||dir==SOUTH)
			L2:loc=locate(x+1,y,z)
			L3:loc=locate(x-1,y,z)
			L4:loc=locate(x+2,y,z)
			L5:loc=locate(x-2,y,z)
		if(dir==EAST||dir==WEST)
			L2:loc=locate(x,y-1,z)
			L3:loc=locate(x,y+1,z)
			L4:loc=locate(x,y+2,z)
			L5:loc=locate(x,y-2,z)
		if(clanskill1<300)
			del L4
			del L5
		for(var/obj/sicklewind/M in view(2))
			M.dir=dir
			M.owner=usr
			walk(M,dir)
	greatsicklingwind()
		prejutsu()
		if(cdelay5||swim||paralysed||dead||resting||addled||seals||busy||moving)return
		handseals(80,70,1)
		if(!sealpass)return
		jutsulevelup(4,clanskill5,2)
		var/BL=clanskill5
		clanskill5+=variable
		if(BL<200&&clanskill5>=200)src<<output("<font size=2><b><font color=lime>Your Great Sickling Wind is now level 2! The knockback is now higher!","infobox")
		if(BL<300&&clanskill5>=300)
			clanskill5=1000
			src<<output("<font size=2><b><font color=lime>You have mastered Great Sickling Wind! It now shreds the entire screen!","infobox")
		cdelay5=1
		for(var/obj/jutsu/wind/Great_Sickling_Wind/M in src)M.overlays+='timer.dmi'
		var/sdelay=400
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/wind/Great_Sickling_Wind/M in src)M.overlays-='timer.dmi'
			cdelay5=0
		icon_state="spear"
		freeze=1
		range(8)<<"<b><font color=silver>[src]: Wind Style!"
		sleep(10)
		freeze=0
		icon_state=""
		range(8)<<"<b><font color=silver>[src]: Great Sickling Wind!"
		flick("attack",usr)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(loc)
		new/obj/gsickling(locate(x+3,y,z))
		new/obj/gsickling(locate(x-3,y+5,z))
		new/obj/gsickling(locate(x+4,y+2,z))
		new/obj/gsickling(locate(x,y+4,z))
		new/obj/gsickling(locate(x+5,y-2,z))
		new/obj/gsickling(locate(x,y-4,z))
		new/obj/gsickling(locate(x+2,y-2,z))
		new/obj/gsickling(locate(x-5,y,z))
		new/obj/gsickling(locate(x-3,y+3,z))
		if(clanskill5>=300)
			new/obj/gsickling(loc)
			new/obj/gsickling(loc)
			new/obj/gsickling(loc)
			new/obj/gsickling(loc)
			new/obj/gsickling(loc)
			new/obj/gsickling(loc)
			new/obj/gsickling(loc)
			new/obj/gsickling(loc)
			new/obj/gsickling(loc)
			new/obj/gsickling(loc)
			new/obj/gsickling(loc)
			new/obj/gsickling(loc)
			new/obj/gsickling(locate(x+5,y,z))
			new/obj/gsickling(locate(x-5,y+7,z))
			new/obj/gsickling(locate(x+6,y+4,z))
			new/obj/gsickling(locate(x,y+6,z))
			new/obj/gsickling(locate(x+7,y-4,z))
			new/obj/gsickling(locate(x,y-6,z))
			new/obj/gsickling(locate(x+4,y-4,z))
			new/obj/gsickling(locate(x-7,y,z))
			new/obj/gsickling(locate(x-8,y+5,z))
		for(var/obj/gsickling/M in range(8))
			walk_towards(M,locate(x+rand(-8,8),y+rand(-8,8),z))
			spawn(rand(1,6))walk_rand(M)
		var/kb=3
		if(clanskill5>=200)kb=5
		if(clanskill5<300)
			for(var/mob/M in oview(5))
				if(M.isiron)continue
				if(inchunin!=4)if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")continue
				var/damage=round((usr.str)+(usr.pow))-(round(M.def/3))+rand(20,40)
				M.clothingboosts(src)
				damage=(damage*M.variable)+M.variable2
				if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(skillpowplus)damage=round(damage*(1.11+(0.03*(skillpowplus-1))))
				if(damage<1)damage=1
				if(M.pines)damage=0
				if(M.shield)damage=0
				if(M.sandshield)
					damage=0
					M.cha-=rand(1,8)
					if(M.cha<=0)
						M.cha=0
						M<<output("You have ran out of chakra!","infobox")
						M.shelloff()
				M.hp-=damage
				new/obj/hit(M.loc)
				spawn(1)new/obj/hit(M.loc)
				spawn(2)new/obj/hit(M.loc)
				spawn(3)new/obj/hit(M.loc)
				M.stepback(kb)
				M.death(usr)
		else
			for(var/mob/M in oview(8))
				if(inchunin!=4)if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")continue
				if(M.isiron)continue
				var/damage=round((usr.str)+(usr.pow))-(round(M.def/3))+rand(20,40)
				M.clothingboosts(src)
				damage=(damage*M.variable)+M.variable2
				if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(skillpowplus)damage=round(damage*(1.11+(0.03*(skillpowplus-1))))
				if(damage<1)damage=1
				if(M.pines)damage=0
				if(M.shield)damage=0
				if(M.sandshield)
					damage=0
					M.cha-=rand(1,8)
					if(M.cha<=0)
						M.cha=0
						M<<output("You have ran out of chakra!","infobox")
						M.shelloff()
				M.hp-=damage
				new/obj/hit(M.loc)
				spawn(1)new/obj/hit(M.loc)
				spawn(2)new/obj/hit(M.loc)
				spawn(3)new/obj/hit(M.loc)
				spawn(4)new/obj/hit(M.loc)
				M.stepback(kb)
				M.death(usr)
	airbullet()
		prejutsu()
		if(cdelay3||swim||paralysed||dead||resting||addled||busy||moving)return
		handseals(25,70,1)
		if(!sealpass)return
		jutsulevelup(5,clanskill3,5)
		var/BL=clanskill3
		clanskill3+=variable
		if(BL<200&&clanskill3>=200)src<<output("<font size=2><b><font color=lime>Your Air Bullet is now level 2! It now does higher constant damage!","infobox")
		if(BL<300&&clanskill3>=300)src<<output("<font size=2><b><font color=lime>Your Air Bullet is now level 3! It now pierces!","infobox")
		if(BL<400&&clanskill3>=400)src<<output("<font size=2><b><font color=lime>Your Air Bullet is now level 4! The cooldown of this move is halfened!","infobox")
		if(BL<500&&clanskill3>=500)src<<output("<font size=2><b><font color=lime>You have mastered Air Bullet! It now does even more damage!","infobox")
		cdelay3=1
		for(var/obj/jutsu/wind/Air_Bullet/M in src)M.overlays+='timer.dmi'
		var/sdelay=100
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(clanskill3>=400)sdelay=sdelay/2
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/wind/Air_Bullet/M in src)M.overlays-='timer.dmi'
			cdelay3=0
		flick("attack",usr)
		var/L=new/obj/Air_Bullet(loc)
		L:owner=usr
		walk(L,dir)
	dragonsstorm()
		prejutsu()
		if(seals||cdelay4||swim||paralysed||dead||resting||addled||busy||moving)return
		handseals(80,80,1)
		if(!sealpass)return
		jutsulevelup(5,clanskill4,3)
		var/BL=clanskill4
		clanskill4+=variable
		if(BL<200&&clanskill4>=200)src<<output("<font size=2><b><font color=lime>Your Dragon's Storm is now level 2! The direct hit is now higher!","infobox")
		if(BL<300&&clanskill4>=300)
			clanskill4=1000
			src<<output("<font size=2><b><font color=lime>You have mastered Dragon's Storm! It's indirect damage is now higher and it moves faster!","infobox")
		cdelay4=1
		for(var/obj/jutsu/wind/Dragons_Storm/M in src)M.overlays+='timer.dmi'
		var/sdelay=420
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/wind/Dragons_Storm/M in src)M.overlays-='timer.dmi'
			cdelay4=0
		freeze=1
		icon_state="spear"
		sleep(20)
		freeze=0
		range(8)<<"<b><font color=silver>[src]: Dragon's Storm!"
		icon_state=""
		flick("attack",usr)
		var/K=new/obj/dragonsstorm(loc)
		K:owner=src
		var/d=3
		if(clanskill4>=300)
			K:maxmove=16
			d--
		K:tmoving(d)
	sandstorm()
		prejutsu()
		if(cdelay2||swim||paralysed||dead||resting||addled||busy||moving||seals)return
		handseals(20,40,1)
		if(!sealpass)return
		jutsulevelup(4,clanskill2,3)
		var/BL=clanskill2
		clanskill2+=variable
		if(BL<200&&clanskill2>=200)src<<output("<font size=2><b><font color=lime>Your Sandstorm is now level 2! It now slows down more for a longer duration!","infobox")
		if(BL<300&&clanskill2>=300)
			clanskill2=1000
			src<<output("<font size=2><b><font color=lime>You have mastered Sandstorm! It now affects a wider range!","infobox")
		cdelay2=1
		for(var/obj/jutsu/wind/Sandstorm/M in src)M.overlays+='timer.dmi'
		var/sdelay=80
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/wind/Sandstorm/M in src)M.overlays-='timer.dmi'
			cdelay2=0
		flick("attack",usr)
		new/obj/sandstormwind(loc)
		var/L2=new/obj/sandstormwind(loc)
		var/L3=new/obj/sandstormwind(loc)
		var/L4=new/obj/sandstormwind(loc)
		var/L5=new/obj/sandstormwind(loc)
		if(dir==NORTH||dir==SOUTH)
			L2:loc=locate(x+1,y,z)
			L3:loc=locate(x-1,y,z)
			L4:loc=locate(x+2,y,z)
			L5:loc=locate(x-2,y,z)
		if(dir==EAST||dir==WEST)
			L2:loc=locate(x,y-1,z)
			L3:loc=locate(x,y+1,z)
			L4:loc=locate(x,y+2,z)
			L5:loc=locate(x,y-2,z)
		if(clanskill2<300)
			del L4
			del L5
		for(var/obj/sandstormwind/M in view(2))
			M.owner=usr
			M.dir=dir
			walk(M,dir)
	rippinggalejutsu()
		prejutsu()
		if(cdelay6==1||swim||paralysed||attacking||dead||resting||addled||busy||moving||seals)return
		if(cdelay6==0)
			handseals(60,90,1)
			if(!sealpass)return
			jutsulevelup(4,clanskill6,3)
			var/BL=clanskill6
			clanskill6+=variable
			if(BL<200&&clanskill6>=200)src<<output("<font size=2><b><font color=lime>Your Ripping Gale Jutsu is now level 2! You can now fire up to five!","infobox")
			if(BL<300&&clanskill6>=300)
				clanskill6=1000
				src<<output("<font size=2><b><font color=lime>You have mastered Ripping Gale Jutsu! The extra slashes now take less chakra!","infobox")
			cdelay6=2
			for(var/obj/jutsu/wind/Ripping_Gale_Jutsu/M in src)M.overlays+='timer.dmi'
			var/sdelay=400
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(40)cdelay6=1
			spawn(sdelay)
				for(var/obj/jutsu/wind/Ripping_Gale_Jutsu/M in src)M.overlays-='timer.dmi'
				cdelay6=0
			flick("attack",usr)
			attacking=1
			variable3=1
			spawn(5)attacking=0
			var/T=new/obj/galeslice(loc)
			T:owner=src
			T:dir=dir
			T:overlayyes()
			walk(T,dir)
		else
			if(variable3>=3&&clanskill6<200||variable3>=5)return
			if(clanskill6<300)handseals(40,0,1)
			else handseals(25,0,1)
			if(!sealpass)return
			flick("attack",usr)
			attacking=1
			variable3++
			spawn(5)attacking=0
			var/T=new/obj/galeslice(loc)
			T:owner=src
			T:dir=dir
			T:overlayyes()
			walk(T,dir)
obj
	dragonsstorm
		icon='dragonsstorm.dmi'
		density=1
		invisibility=3
		rundelay=0
		var/maxmove=12
		New()
			..()
			var/c=new/obj/dragonsstormtop
			var/c2=new/obj/dragonsstormtop
			c:pixel_y=32
			c2:pixel_y=64
			overlays+=c
			overlays+=c2
		proc
			tmoving(var/speed)
				loop
					walk(src,0)
					var/K=0
					for(var/mob/M in oview(14,src))
						if(M.isanimal&&!M.aggressive||owner==M||owner:village==M.village&&!M.pktoggle||owner:village==M.tmpvillage&&!M.pktoggle)continue
						K=1
						walk_to(src,M,1,speed)
						for(var/mob/G in oview(1,src))if(G==M)walk_towards(src,M,speed)
						break
					if(K)spawn(speed)goto loop
					else
						step_rand(src)
						spawn(speed)goto loop
		Bump(A)
			..()
			if(ismob(A))
				A:stepback(5)
				if(owner:inchunin!=4)if(owner!=A)if(owner:village==A:village&&!A:pktoggle&&!owner:pktoggle&&owner:village!="None")return
				if(A:isiron)return
				var/damage=round(owner:pow*1.3)-(round(A:def/3))+rand(15,30)
				A:clothingboosts(owner)
				damage=(damage*A:variable)+A:variable2
				if(owner:clanskill4>=300)damage=round(owner:pow*1.6)-(round(A:def/3))+rand(30,45)
				if(owner:village=="Leaf"&&leafpriority=="Aggressiveness"||owner:village=="Sand"&&sandpriority=="Aggressiveness"||owner:village=="Sound"&&soundpriority=="Aggressiveness"||owner:village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(owner:skillstrplus)damage=round(damage*(1.11+(0.03*(owner:skillstrplus-1))))
				if(damage<1)damage=1
				if(A:pines)damage=0
				if(A:shield)damage=0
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
		Move()
			..()
			if(!owner)del src
			for(var/mob/M in oview(1))
				if(owner:inchunin!=4)if(owner!=M)if(owner:village==M.village&&!M.pktoggle&&!owner:pktoggle&&owner:village!="None")continue
				if(M.isiron)continue
				var/damage=round(owner:pow/2)-(round(M.def/3))+rand(10,20)
				M.clothingboosts(owner)
				damage=(damage*M.variable)+M.variable2
				if(owner:clanskill4>=300)damage=round(owner:pow/1.3)-(round(M.def/3))+rand(20,30)
				if(owner:village=="Leaf"&&leafpriority=="Aggressiveness"||owner:village=="Sand"&&sandpriority=="Aggressiveness"||owner:village=="Sound"&&soundpriority=="Aggressiveness"||owner:village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(owner:skillpowplus)damage=round(damage*(1.11+(0.03*(owner:skillpowplus-1))))
				if(damage<1)damage=1
				if(M.pines)damage=0
				if(M.shield)damage=0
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
			maxmove--
			if(maxmove<=0)del src
		Del()
			if(owner)
				var/a1=new/obj/sicklewind(loc)
				var/a2=new/obj/sicklewind(loc)
				var/a3=new/obj/sicklewind(loc)
				var/a4=new/obj/sicklewind(loc)
				var/a5=new/obj/sicklewind(loc)
				var/a6=new/obj/sicklewind(loc)
				var/a7=new/obj/sicklewind(loc)
				var/a8=new/obj/sicklewind(loc)
				for(var/obj/sicklewind/M in loc)M.owner=owner
				walk(a1,NORTHEAST)
				walk(a2,NORTHWEST)
				walk(a3,SOUTHWEST)
				walk(a4,SOUTHEAST)
				walk(a5,WEST)
				walk(a6,EAST)
				walk(a7,SOUTH)
				walk(a8,NORTH)
			..()
	dragonsstormtop
		icon='dragonsstorm.dmi'
		density=1
		icon_state="2"
		invisibility=3
		layer=20
	sicklewind
		icon='sickling.dmi'
		density=1
		invisibility=3
		rundelay=0
		Bump(A)
			..()
			if(ismob(A))
				owner:faceme2(A)
				if(owner:clanskill1<200)
					A:stepback(1)
					projectile(owner,A,round(round(owner:str/2)-(round(A:def/3))+rand(5,13)))
				else
					A:stepback(2)
					projectile(owner,A,round(round(owner:str/1.5)-(round(A:def/3))+rand(7,20)))
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
	gsickling
		icon='sickling.dmi'
		density=0
		invisibility=3
		rundelay=0
		layer=3
		New()
			..()
			layer=rand(2,65)
			spawn(rand(5,16))del src
	sandstormwind
		icon='sandstormwind.dmi'
		density=1
		invisibility=3
		rundelay=0
		Bump(A)
			..()
			if(ismob(A))
				if(owner:clanskill2<200)A:sandslow(0)
				else A:sandslow(1)
				projectilep(owner,A,round(round(owner:pow/2)-(round(A:def/3))+rand(10,20)))
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
	sandstormslow
		icon='sandstormslow.dmi'
		layer=15
		New()
			..()
			spawn(120)del src
	Air_Bullet
		icon='airbullet.dmi'
		density=1
		invisibility=3
		rundelay=0
		Bump(A)
			..()
			if(ismob(A))
				if(owner:clanskill3<200)projectile(owner,A,round(round(owner:pow/1.5)-(round(A:def/3))+20))
				else
					if(owner:clanskill3<300)projectile(owner,A,round(round(owner:pow/1.5)-(round(A:def/3))+35))
					else
						if(owner:clanskill3<500)projectilep(owner,A,round(round(owner:pow/1.5)-(round(A:def/3))+35))
						else
							projectilep(owner,A,round(round(owner:pow)-(round(A:def/3))+40))
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
mob/var/tmp/sandstormslow=0
mob/proc/sandslow(var/N=0)
	if(N==0)
		overlays+=/obj/sandstormslow
		sandstormslow+=2
		spawn(80)
			sandstormslow-=2
			overlays-=/obj/sandstormslow
	else
		overlays+=/obj/sandstormslow
		sandstormslow+=3
		spawn(120)
			sandstormslow-=3
			overlays-=/obj/sandstormslow
obj
	galeslice
		name="Ripping Gale"
		icon='gale.dmi'
		density=1
		rundelay=0
		layer=12
		var
			leftie
			rightie
		proc/overlayyes()
			var/Q=new/obj/gale1
			var/W=new/obj/gale2
			Q:owner=owner
			W:owner=owner
			if(dir==NORTH||dir==SOUTH)
				Q:loc=locate(x-1,y,z)
				W:loc=locate(x+1,y,z)
			if(dir==EAST||dir==WEST)
				Q:loc=locate(x,y-1,z)
				W:loc=locate(x,y+1,z)
			Q:orig=src
			W:orig=src
			rightie=W
			leftie=Q
			Q:rightie=W
			W:leftie=Q
			walk(Q,dir)
			walk(W,dir)
		Del()
			if(rightie)del rightie
			if(leftie)del leftie
			..()
		Bump(A)
			..()
			if(ismob(A))projectilep(owner,A,round(owner:pow*1.5-A:def/3+rand(20,40)))
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))loc=A:loc
	gale1
		name="Ripping Gale"
		icon='gale.dmi'
		icon_state="2"
		rundelay=0
		density=1
		layer=10
		var/orig
		var/rightie
		Bump(A)
			..()
			if(ismob(A))projectilep(owner,A,round(owner:pow*1.5-A:def/3+rand(20,40)))
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
		Del()
			if(orig)del orig
			if(rightie)del rightie
			..()
	gale2
		name="Ripping Gale"
		icon='gale.dmi'
		icon_state="1"
		layer=10
		density=1
		rundelay=0
		var/orig
		var/leftie
		Bump(A)
			..()
			if(ismob(A))projectilep(owner,A,round(owner:pow*1.5-A:def/3+rand(20,40)))
			if(istype(A,/turf/))del(src)
			if(istype(A,/obj/))del(src)
		Del()
			if(orig)del orig
			if(leftie)del leftie
			..()