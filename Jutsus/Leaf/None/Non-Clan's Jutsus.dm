mob
	proc
		sexy()
			if(cdelay1||paralysed||dead||resting||swim||addled||imitated||imitation||caught||seals||busy)return
			prejutsu()
			handseals(5,30)
			if(!sealpass)return
			buttonjam=1
			for(var/obj/jutsu/leaf/Sexy_Jutsu/M in src)M.overlays+='timer.dmi'
			var/sdelay=400
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/leaf/Sexy_Jutsu/M in src)M.overlays-='timer.dmi'
				cdelay3=0
			cdelay1=1
			spawn(27)buttonjam=0
			flick('sexy jutsu.dmi',src)
			for(var/mob/player/M in oview(3))if(!M.addled)
				new/obj/heart(M.loc)
				M.addled=1
				spawn(40)M.addled=0
		shadowclonecombo()
			prejutsu()
			if(cdelay2||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			if(pow<70||con<50)
				handseals(25,50)
				if(!sealpass)return
			view(8)<<output("<b><font color=red>[usr]: Shadow Clone Combo!","infobox")
			cdelay2=1
			for(var/obj/jutsu/leafnon/Shadow_Clone_Combo/M in src)M.overlays+='timer.dmi'
			var/sdelay=100
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/leafnon/Shadow_Clone_Combo/M in src)M.overlays-='timer.dmi'
				cdelay2=0
			for(var/mob/M in get_step(src,dir))
				if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")return
				M.freeze=1
				freeze=1
				busy="addled"
				faceme(M)
				var/a=new/obj/himage(loc)
				var/aa=new/obj/himage(loc)
				var/aaa=new/obj/himage(loc)
				var/aaaa=new/obj/himage(loc)
				for(var/obj/himage/A in loc)
					A.overlays=overlays
					A.icon=icon
					A.loc=M.loc
					new/obj/smoke(A.loc)
					spawn(1)flick("attack",A)
				a:pixel_x=-12
				aa:pixel_x=-8
				aaa:pixel_x=12
				aaaa:pixel_x=8
				a:dir=EAST
				aa:dir=EAST
				aaa:dir=WEST
				aaaa:dir=WEST
				var/damage
				if(pow<50)damage=round(str/2.5-M:def/3+rand(7,12))
				else damage=round(str/2-M:def/3+rand(12,16))
				if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
				if(damage<1)damage=1
				if(M.shield||M.pines)damage=0
				if(M.sandshield)
					damage=0
					M.cha-=rand(1,8)
					if(M.cha<=0)
						M.cha=0
						M<<output("You have ran out of chakra!","infobox")
						M.shelloff()
				var/T=0
				loop
					if(T<3)
						T++
						var/image=new/obj/kimage(M.loc)
						image:dir=M.dir
						image:icon=M.icon
						image:overlays=M.overlays
						image:pixel_y=M.pixel_y
						M.pixel_y+=32
						sleep(1)
						goto loop
				var/image3=new/obj/kimage(loc)
				image3:dir=dir
				image3:icon=icon
				image3:overlays=overlays
				loc=M.loc
				pixel_y=80
				flick("attack",src)
				M.hp-=damage
				sleep(5)
				T=0
				loop2
					if(T<3)
						T++
						var/image=new/obj/kimage(M.loc)
						image:dir=M.dir
						image:icon=M.icon
						image:overlays=M.overlays
						image:pixel_y=M.pixel_y
						M.pixel_y-=32
						var/image2=new/obj/kimage(loc)
						image2:dir=dir
						image2:icon=icon
						image2:overlays=overlays
						image2:pixel_y=pixel_y
						pixel_y-=27
						sleep(1)
						goto loop2
				new/obj/crater(M.loc)
				new/obj/hit(M.loc)
				freeze=0
				M.freeze=0
				M.pixel_y=0
				pixel_y=0
				for(var/obj/himage/A in loc)
					new/obj/smoke(A.loc)
					del A
				stepback(3)
				M.stepback(3)
				sleep(3)
				busy=null
				M.death(src)
		firedragonflameblast()
			hengeback()
			cloakoff()
			if(cdelay3||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			handseals(35,80)
			if(!sealpass)return
			cdelay3=1
			for(var/obj/jutsu/leafnon/Fire_Dragon_Flame_Blast/M in src)M.overlays+='timer.dmi'
			buttonjam=1
			icon_state="blast"
			busy="addled"
			var/K=new/obj/zankuuha(loc)
			K:owner=usr
			var/N=4
			K:powmin=4
			K:powmax=8
			if(pow>=65)N++
			if(pow>=80)
				N++
				K:powmin=8
				K:powmax=12
			if(pow>=100)
				N++
				K:powmin=16
				K:powmax=20
			if(pow>=120)
				N++
				K:powmin=30
				K:powmax=30
			K:dir=dir
			loop
				if(N>0)
					N--
					if(K)
						step(K,dir)
						K:moving=0
						goto loop
			for(var/obj/zankuuhat/M in loc)del M
			for(var/obj/zankuuhat/M in get_step(usr,dir))M.icon_state="blast"
			var/sdelay=100
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/leafnon/Fire_Dragon_Flame_Blast/M in src)M.overlays-='timer.dmi'
				cdelay3=0
			spawn(20)
				busy=null
				icon_state=""
				buttonjam=0
		raikiri()
			hengeback()
			cloakoff()
			if(cdelay4||swim||paralysed||dead||addled||caught||seals||busy)return
			handseals(130,180)
			if(!sealpass)return
			cdelay4=1
			for(var/obj/jutsu/leafnon/Lightning_Blade/M in src)M.overlays+='timer.dmi'
			buttonjam=1
			busy="addled"
			view(8)<<output("<font color=aqua>[usr]: Lightning Blade!","infobox")
			var/ltime=60
			overlays+=/obj/chidori
			goto skip
			skip
			buttonjam=0
			busy="raikiri"
			icon_state="chidori"
			chidorimove()
			sleep(ltime)
			overlays-=/obj/chidori
			if(busy=="raikiri")
				icon_state=""
				busy=null
				src<<output("<b>You lost control of your Lightning Blade!","infobox")
			var/sdelay=1200
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/leafnon/Lightning_Blade/M in src)M.overlays-='timer.dmi'
				cdelay4=0