mob/var/necking=0
mob/proc
	paralysis()
		prejutsu()
		if(shadowdelay||swim||!paraown&&paralysed||cdelay6==1||dead||addled||teleport||resting||caught||seals||busy||!cha||imitation||imitated)return
		if(!shadow)
			shadow=1
			view(8)<<output("<b>[usr]: Shadow Paralysis Jutsu!","infobox")
			freeze=1
			icon_state="jutsu"
			var/K=new/obj/paralysis(loc)
			K:owner=usr
			K:dir=dir
			K:shadowstep=K:dir
			K:icon_state="start"
			sleep(5)
			if(!K)goto end
			K:icon_state=""
			step(K,dir)
			for(var/obj/paralysist/M in loc)M.icon_state="begin"
			sleep(2)
			if(!K)goto end
			var/N=18
			var/iview=0
			loop
				if(N>0||!iview)
					N--
					iview=0
					if(K)
						step(K,K:dir)
						if(K in oview(src,8))iview=1
						spawn(1)goto loop
				else
					K:icon_state="struggle"
					sleep(15)
					shadowparaoff()
					del K
		else
			shadowparaoff()
			shadowoff()
		return
		end
		shadowparaoff()
		shadowoff()
		shadow=0
		freeze=0
		icon_state=""
	shadowfist()
		prejutsu()
		if(cdelay3||swim||paralysed||dead||cdelay6==1||addled||resting||caught||seals||busy)return
		handseals(15,30,1)
		if(!sealpass)return
		icon_state="jutsu"
		cdelay3=1
		freeze=1
		for(var/obj/jutsu/nara/Shadow_Fist_Jutsu/M in src)M.overlays+='timer.dmi'
		var/sdelay=50
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/nara/Shadow_Fist_Jutsu/M in src)M.overlays-='timer.dmi'
			cdelay3=0
		var/L=new/obj/shadowfist(loc)
		L:owner=usr
		L:dir=dir
		walk(L,dir)
		sleep(10)
		freeze=0
		icon_state=""
		if(L)del L
	neckbind()
		prejutsu()
		if(swim||!paraown&&paralysed||dead||cdelay6==1||caught||seals||busy||imitated)return
		if(paraown||imitation)
			for(var/mob/M in world)if(imitation==M||paraown==M)
				if(M.freeze)return
				handseals(20,45)
				if(!sealpass)return
				jutsulevelup(2,clanskill2,4)
				var/BL=clanskill2
				clanskill2+=variable
				if(BL<200&&clanskill2>=200)src<<output("<font size=2><b><font color=lime>Your Shadow Strangle level is now level 2! It now hits more!","infobox")
				if(BL<300&&clanskill2>=300)src<<output("<font size=2><b><font color=lime>Your Shadow Strangle level is now level 3! It now hits more!","infobox")
				if(BL<400&&clanskill2>=400)
					clanskill2=1000
					src<<output("<font size=2><b><font color=lime>You have mastered Shadow Strangle! It now hits more and slows down for 10 seconds!","infobox")
				M.freeze=1
				view(8)<<output("<b>[src]: Shadow Strangle!","infobox")
				for(var/obj/imitationt/T in world)if(T.owner==src)T.icon='shadowneck.dmi'
				for(var/obj/paralysist/T in world)if(T.owner==src)T.icon='shadowneck.dmi'
				var/P=new/obj/neckbind(M.loc)
				var/Z=0
				var/T=3
				if(clanskill2>=200)T++
				if(clanskill2>=300)T++
				if(clanskill2>=400)T++
				necking=1
				loop
					if(!M||M.dead||!M.paralysed&&!M.imitated)
						del P
						necking=0
						shadowoff()
						shadowparaoff()
						return
					if(Z<T)
						Z++
						var/damage=round(pow/2-M.def/3+rand(10,16))
						M.clothingboosts(src)
						damage=(damage*M.variable)+M.variable2
						if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
						M.hp-=damage
						new/obj/hit(M.loc)
						if(M.dead)del P
						spawn(10)goto loop
					else
						M.freeze=0
						M.death(src)
						if(P)del P
						shadowparaoff()
						shadowoff()
						M.freeze=0
						necking=0
	shadowsummoning()
		prejutsu()
		if(swim||!paraown&&paralysed||cdelay6||dead||caught||seals||busy||imitated)return
		if(paraown||imitation)
			for(var/mob/M in world)if(imitation==M||paraown==M)
				if(M.freeze)return
				handseals(140,100)
				if(!sealpass)
					shadowoff()
					shadowparaoff()
					return
				M.freeze=1
				cdelay6=2
				for(var/obj/jutsu/nara/Shadow_Summoning/M2 in src)M2.overlays+='timer.dmi'
				var/sdelay=1200
				if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
				if(curseseal==2)sdelay=sdelay/1.5
				if(curseseal==3)sdelay=sdelay/2
				spawn(300)cdelay6=1
				spawn(sdelay)
					for(var/obj/jutsu/nara/Shadow_Summoning/M2 in src)M2.overlays-='timer.dmi'
					cdelay6=0
				view(8)<<output("[src]: Shadow Endgame Jutsu!","infobox")
				sleep(20)
				view(8)<<output("[src]: Shadow Summoning!","infobox")
				for(var/obj/imitationt/T in world)if(T.owner==src)del T
				for(var/obj/paralysist/T in world)if(T.owner==src)del T
				new/obj/shadowsummon(M.loc)
				new/obj/shadowsummontop(M.loc)
				var/damage=round(pow*3.6-M.def/3+rand(32,60))
				M.clothingboosts(src)
				damage=(damage*M.variable)+M.variable2
				if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				M.hp-=damage
				new/obj/hit(M.loc)
				M.death(src)
				M.freeze=0
				shadowoff()
				shadowparaoff()
	shadowsewing()
		prejutsu()
		if(shadowdelay||cdelay5||swim||cdelay6==1||paralysed||dead||addled||teleport||resting||caught||seals||busy||!cha||imitated||paralysed)return
		if(!sewing)
			handseals(35,50)
			if(!sealpass)return
			jutsulevelup(4,clanskill5,3)
			var/BL=clanskill5
			clanskill5+=variable
			if(BL<200&&clanskill5>=200)src<<output("<font size=2><b><font color=lime>Your Shadow Sewing level is now level 2! It now stuns for longer!","infobox")
			if(BL<300&&clanskill5>=300)
				clanskill5=1000
				src<<output("<font size=2><b><font color=lime>You have mastered Shadow Sewing! It now stuns for longer and does more damage!","infobox")
			cdelay5=1
			for(var/obj/jutsu/nara/Shadow_Sewing_Jutsu/M in src)M.overlays+='timer.dmi'
			var/sdelay=150
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/nara/Shadow_Sewing_Jutsu/M in src)M.overlays-='timer.dmi'
				cdelay5=0
			view(8)<<output("[usr]: Shadow Sewing Jutsu!","infobox")
			freeze=1
			sewing=1
			icon_state="jutsu"
			var/K=new/obj/shadowsewing(loc)
			K:dir=SOUTH
			if(dir==NORTH)del K
			var/K2=new/obj/shadowsewing(loc)
			K2:dir=NORTH
			if(dir==SOUTH)del K2
			var/K3=new/obj/shadowsewing(loc)
			K3:dir=EAST
			if(dir==WEST)del K3
			var/K4=new/obj/shadowsewing(loc)
			K4:dir=WEST
			if(dir==EAST)del K4
			for(var/obj/shadowsewing/U in loc)
				U.owner=usr
				U.icon_state=""
				U.shadowstep=U.dir
			if(K)step(K,K:dir)
			if(K2)step(K2,K2:dir)
			if(K3)step(K3,K3:dir)
			if(K4)step(K4,K4:dir)
			for(var/obj/shadowsewing/M in loc)M.icon_state="begin"
			sleep(2)
			var/N=32
			loop
				if(N>0)
					N--
					if(K)step(K,K:dir)
					if(K2)step(K2,K2:dir)
					if(K3)step(K3,K3:dir)
					if(K4)step(K4,K4:dir)
					spawn(1)goto loop
				else
					sleep(15)
					shadowsewingoff()
					del K
		else
			shadowoff()
			shadowsewingoff()
			shadowparaoff()
	imitation()
		prejutsu()
		if(shadowdelay||swim||paralysed||dead||cdelay6==1||addled||teleport||resting||caught||seals||busy||!cha||imitated||paralysed)return
		if(!shadow)
			shadow=1
			view(8)<<output("[usr]: Shadow Imitation Jutsu!","infobox")
			freeze=1
			icon_state="jutsu"
			var/K=new/obj/imitation(loc)
			K:owner=usr
			K:dir=dir
			K:shadowstep=K:dir
			K:icon_state="start"
			sleep(5)
			if(!K)goto end
			K:icon_state=""
			step(K,dir)
			for(var/obj/imitationt/M in loc)M.icon_state="begin"
			sleep(2)
			if(!K)goto end
			var/N=18
			var/iview=0
			loop
				if(N>0||!iview)
					N--
					iview=0
					if(K)
						step(K,K:dir)
						if(K in oview(src,8))iview=1
						spawn(2)goto loop
				else
					K:icon_state="struggle"
					sleep(15)
					shadowoff()
					del K
		else
			shadowoff()
			shadowparaoff()
		return
		end
		shadowparaoff()
		shadowoff()
		shadow=0
		freeze=0
		icon_state=""