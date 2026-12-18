mob
	proc
		sharingan()
			prejutsu()
			if(swim||paralysed||dead||addled||buttonjam||resting||caught||seals||moving||dous||busy)return
			if(blind>=100)
				src<<"<font color=red><b>You can not use Sharingan anymore! You are blind! Rest to slowly regain your eyesight!"
				return
			dous=1
			for(var/obj/jutsu/uchiha/Sharingan1/M in src)M.overlays+='timer.dmi'
			for(var/obj/jutsu/uchiha/Sharingan2/M in src)M.overlays+='timer.dmi'
			for(var/obj/jutsu/uchiha/Sharingan3/M in src)M.overlays+='timer.dmi'
			for(var/obj/jutsu/uchiha/Sharinganm/M in src)M.overlays+='timer.dmi'
			spawn(30)
				for(var/obj/jutsu/uchiha/Sharingan1/M in src)M.overlays-='timer.dmi'
				for(var/obj/jutsu/uchiha/Sharingan2/M in src)M.overlays-='timer.dmi'
				for(var/obj/jutsu/uchiha/Sharingan3/M in src)M.overlays-='timer.dmi'
				for(var/obj/jutsu/uchiha/Sharinganm/M in src)M.overlays-='timer.dmi'
				dous=0
			if(!sharingan)
				new/obj/eyeac(loc)
				sharingan++
				view(8)<<"<font color=red><b>[usr]: Sharingan!"
				if(clanskill1>=200)sharingan++
				if(clanskill1>=300)sharingan++
				if(clanskill1>=400)sharingan++
				byakucreate()
				overlay()
				sharregen()
				client.addbyakugan()
				client.sharinganupdate()
			else
				client.removebyakugan()
				overlays-=/obj/mangekyousharingan
				new/obj/eyeac(loc)
				sharingan=0
				overlay()
				view(8)<<"<font color=red>[usr] deactivates his Sharingan."
		falcondrop()
			if(!sharingan)
				src<<"<b>Without the Sharingan active, this jutsu can not be used."
				return
			prejutsu()
			if(cdelay3||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			jutsulevelup(3,clanskill3,3)
			var/BL=clanskill3
			clanskill3+=variable
			if(BL<200&&clanskill3>=200)src<<output("<font size=2><b><font color=lime>Your Peregrine Falcon Drop level is now level 2! It now does more damage!","infobox")
			if(BL<300&&clanskill3>=300)
				clanskill3=1000
				src<<output("<font size=2><b><font color=lime>You have mastered Peregrine Falcon Drop! It now does more damage!","infobox")
			view(8)<<output("<b><font color=red>[usr]: Peregrine Falcon Drop!","infobox")
			cdelay3=1
			for(var/obj/jutsu/uchiha/Peregrine_Falcon_Drop/M in src)M.overlays+='timer.dmi'
			var/sdelay=200
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/uchiha/Peregrine_Falcon_Drop/M in src)M.overlays-='timer.dmi'
				cdelay3=0
			stepup(5)
			buttonjam=1
			spawn(1)pixel_y=2
			spawn(2)pixel_y=4
			spawn(3)pixel_y=5
			spawn(4)pixel_y=3
			spawn(5)
				pixel_y=0
				buttonjam=0
			spawn(2)
				for(var/mob/M in get_step(src,dir))
					if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")return
					if(M.client)M.buttonjam=1
					faceme(M)
					flick("attack",src)
					var/damage=round(str/1.8-M:def/3+rand(8,13))
					if(clanskill3>=200)damage=round(str/1.5-M:def/3+rand(11,16))
					if(clanskill3>=300)damage=round(str/1.2-M:def/3+rand(14,20))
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
					M.stepback(5)
					spawn(1)M.pixel_y=pixel_y+5
					spawn(2)M.pixel_y=pixel_y+5
					spawn(3)M.pixel_y=pixel_y+5
					spawn(4)M.pixel_y=pixel_y+5
					spawn(5)
						new/obj/hit(M.loc)
						M.pixel_y=50
						var/image2=new/obj/kimage(loc)
						image2:dir=dir
						image2:icon=icon
						image2:overlays=overlays
						image2:pixel_y=M.pixel_y-5
						invisibility+=5
						spawn(3)
							invisibility-=5
							del image2
					spawn(6)M.pixel_y=80
					spawn(7)M.pixel_y=90
					spawn(8)M.pixel_y=95
					spawn(9)M.pixel_y=40
					spawn(10)M.pixel_y=10
					spawn(11)M.pixel_y=0
					spawn(12)M.pixel_y=10
					spawn(13)
						M.buttonjam=0
						M.pixel_y=0
						new/obj/crater(M.loc)
						new/obj/hit(M.loc)
						M.hp-=damage
						M.pixel_y=0
						pixel_y=0
						M.death(src)
		phoenixflower()
			prejutsu()
			if(cdelay3||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			handseals(15,40)
			if(!sealpass)return
			jutsulevelup(3,clanskill2,4)
			var/BL=clanskill2
			clanskill2+=variable
			if(BL<200&&clanskill2>=200)src<<"<font size=2><b><font color=lime>Your Phoenix Flower Jutsu level is now level 2! You now shoot out more fireballs"
			if(BL<300&&clanskill2>=300)src<<"<font size=2><b><font color=lime>Your Phoenix Flower Jutsu level is now level 3! You now shoot out even more fireballs!"
			if(BL<400&&clanskill2>=400)
				clanskill2=1000
				src<<"<font size=2><b><font color=lime>You have mastered Phoenix Flower Jutsu! The power of the fireballs have increased!"
			view(8)<<"<b><font color=red>[usr]: Fire Style! Phoenix Flower Jutsu!"
			cdelay3=1
			for(var/obj/jutsu/uchiha/Phoenix_Flower_Jutsu/M in src)M.overlays+='timer.dmi'
			var/sdelay=100
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/uchiha/Phoenix_Flower_Jutsu/M in src)M.overlays-='timer.dmi'
				cdelay3=0
			var/L=new/obj/fflower(loc)
			L:owner=usr
			L:dir=dir
			walk(L,dir)
			sleep(5)
			var/L1=new/obj/fflower(loc)
			L1:owner=usr
			L1:dir=dir
			walk(L1,dir)
			sleep(5)
			var/L2=new/obj/fflower(loc)
			L2:owner=usr
			L2:dir=dir
			walk(L2,dir)
			if(clanskill2>=200)
				sleep(5)
				var/L3=new/obj/fflower(loc)
				L3:owner=usr
				L3:dir=dir
				walk(L3,dir)
			if(clanskill2>=300)
				sleep(5)
				var/L4=new/obj/fflower(loc)
				L4:owner=usr
				L4:dir=dir
				walk(L4,dir)
		mangekyou()
			prejutsu()
			if(swim||paralysed||dead||addled||buttonjam||resting||caught||seals||moving||dous||busy)return
			dous=1
			for(var/obj/jutsu/uchiha/Mangekyou_Sharingan/M in src)M.overlays+='timer.dmi'
			spawn(30)
				for(var/obj/jutsu/uchiha/Mangekyou_Sharingan/M in src)M.overlays-='timer.dmi'
				dous=0
			if(sharingan==5)
				overlays-=/obj/mangekyousharingan
				new/obj/eyeac(loc)
				sharingan=4
				view(8)<<output("<font color=red>[usr] deactivates his Mangekyou Sharingan.","infobox")
				return
			if(sharingan==4)
				overlays+=/obj/mangekyousharingan
				new/obj/eyeac(loc)
				sharingan=5
				view(8)<<output("<font color=red><b>[usr]: Mangekyou Sharingan!","infobox")
				mangekyoublind()
			else
				src<<output("<font color=red><b>You must activate Sharingan first!","infobox")
		eternal()
			prejutsu()
			if(swim||paralysed||dead||addled||buttonjam||resting||caught||seals||moving||dous||busy)return
			dous=1
			for(var/obj/jutsu/uchiha/Eternal_Mangekyou_Sharingan/M in src)M.overlays+='timer.dmi'
			spawn(30)
				for(var/obj/jutsu/uchiha/Eternal_Mangekyou_Sharingan/M in src)M.overlays-='timer.dmi'
				dous=0
			if(sharingan==5)
				overlays-=/obj/mangekyousharingan
				new/obj/eyeac(loc)
				sharingan=4
				view(8)<<output("<font color=red>[usr] deactivates his Eternal Mangekyou Sharingan.","infobox")
				return
			if(sharingan==4)
				overlays+=/obj/mangekyousharingan
				new/obj/eyeac(loc)
				sharingan=5
				view(8)<<output("<font color=red><b>[usr]: Eternal Mangekyou Sharingan!","infobox")
		triplewindmill()
			if(!sharingan)
				src<<"<b>Without the Sharingan active, this jutsu can not be used."
				return
			prejutsu()
			if(cdelay2||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			cdelay2=1
			for(var/obj/jutsu/uchiha/Triple_Windmill/M in src)M.overlays+='timer.dmi'
			flick("attack",src)
			sleep(5)
			var/K=new/obj/wire(loc)
			K:owner=usr
			K:dir=dir
			walk(K,dir)
			spawn(12)if(K)if(K:loc!=locate(0,0,0))del K
			var/sdelay=400
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/uchiha/Triple_Windmill/M in src)M.overlays-='timer.dmi'
				cdelay2=0
		dragonflames()
			if(!sharingan||clanskill1<200)
				src<<"<b>Without the half mature Sharingan active, this jutsu can not be used."
				return
			prejutsu()
			if(cdelay5||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			jutsulevelup(3,clanskill5,3)
			var/BL=clanskill5
			clanskill5+=variable
			if(BL<200&&clanskill5>=200)src<<"<font size=2><b><font color=lime>Your Phoenix Flower Jutsu level is now level 2! The flame explosion now lasts longer!"
			if(BL<300&&clanskill5>=300)
				clanskill5=1000
				src<<"<font size=2><b><font color=lime>You have mastered Dragon Flames Jutsu! The flame explosion is now bigger and last longer!"
			handseals(50,80)
			if(!sealpass)return
			view(8)<<output("<font color=red>[usr]: Fire Style! Dragon Flames Jutsu!","infobox")
			icon_state="jutsu"
			cdelay5=1
			freeze=1
			for(var/obj/jutsu/uchiha/Dragon_Flames_Jutsu/M in src)M.overlays+='timer.dmi'
			var/sdelay=150
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/uchiha/Dragon_Flames_Jutsu/M in src)M.overlays-='timer.dmi'
				cdelay5=0
			var/L=new/obj/dragonfire(loc)
			L:owner=usr
			L:dir=dir
			walk(L,dir)
			sleep(20)
			freeze=0
			icon_state=""
			if(L)del L
		greatdragonflames()
			prejutsu()
			if(cdelay6||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			handseals(120,110)
			if(!sealpass)return
			view(8)<<output("<font color=red>[usr]: Fire Style! Great Dragon Flames!","infobox")
			cdelay6=1
			for(var/obj/jutsu/uchiha/Great_Dragon_Flames/M in src)M.overlays+='timer.dmi'
			var/sdelay=300
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/uchiha/Great_Dragon_Flames/M in src)M.overlays-='timer.dmi'
				cdelay6=0
			freeze=1
			var/L=new/obj/greatdragonflames(loc)
			L:owner=usr
			L:dir=dir
			walk(L,dir)
			sleep(5)
			var/L1=new/obj/greatdragonflames(loc)
			L1:owner=usr
			L1:dir=dir
			walk(L1,dir)
			if(pow>=160)
				sleep(5)
				var/L3=new/obj/greatdragonflames(loc)
				L3:owner=usr
				L3:dir=dir
				walk(L3,dir)
			if(pow>=190)
				sleep(5)
				var/L4=new/obj/greatdragonflames(loc)
				L4:owner=usr
				L4:dir=dir
				walk(L4,dir)
			freeze=0
		amaterasu()
		 if(clanskill1 < 5)
		  src<<"<b>Without a Mangekyou Sharingan active, this jutsu can not be used."
				return
			prejutsu()
			if(cdelay6||swim||dead||freeze|resting||busy)return
			view(8)<<"<b><font color=red>[usr]: Amaterasu!"
			cdelay6=1
			for(var/obj/jutsu/uchiha/Amaterasu/M in src)M.overlays+='timer.dmi'
			var/sdelay=6000
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
			for(var/obj/jutsu/uchiha/Amaterasu/M in src)M.overlays-='timer.dmi'
			cdelay6=0
			var/T=new/obj/amaterasu(loc)
			T:owner=src
		chidori()
			if(!sharingan||clanskill1<200)
				src<<"<b>Without the half mature Sharingan active, this jutsu can not be used."
				return
			prejutsu()
			if(cdelay4||swim||paralysed||dead||addled||caught||seals||busy||!sharingan)return
			jutsulevelup(5,clanskill4,4)
			var/BL=clanskill4
			clanskill4+=variable
			if(BL<200&&clanskill4>=200)src<<"<font size=2><b><font color=lime>Your Chidori level is now level 2! It now does more damage, hits with more force and lasts longer!"
			if(BL<300&&clanskill4>=300)src<<"<font size=2><b><font color=lime>Your Chidori level is now level 3! It's now more deadly and doesn't take time to charge anymore!"
			if(BL<400&&clanskill4>=400)
				clanskill4=1000
				src<<"<font size=2><b><font color=lime>You have mastered Chidori! You can control your vision while using it and it's more deadly!"
			handseals(60,90)
			if(!sealpass)return
			cdelay4=1
			for(var/obj/jutsu/uchiha/Chidori/M in src)M.overlays+='timer.dmi'
			buttonjam=1
			busy="addled"
			view(8)<<output("<font color=aqua><b>[usr]: Chidori!","infobox")
			var/ltime=15
			overlays+=/obj/chidori
			if(clanskill4<200)
				sleep(10)
			if(clanskill4>=200&&clanskill4<300)
				ltime=20
				sleep(10)
			if(clanskill4>=300&&clanskill4<400)ltime=30
			if(clanskill4>=400)ltime=40
			if(clanskill4<400)chidorieffect()
			buttonjam=0
			busy="chidori"
			icon_state="chidori"
			chidorimove()
			sleep(ltime)
			overlays-=/obj/chidori
			if(busy=="chidori")
				icon_state=""
				busy=null
				src<<output("<b>You lost control of your Chidori!","infobox")
			var/sdelay=600
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/uchiha/Chidori/M in src)M.overlays-='timer.dmi'
				cdelay4=0
mob/proc
	izanagi()
		if(sharingan<4)
		 src<<"<b>Without a Fully Mature Sharingan active, this jutsu can not be used."
		 return
		prejutsu()
		if(izanagidelay||swim||paralysed||dead||addled||resting||caught||seals||busy)return
		izanagidelay=1
		for(var/obj/jutsu/uchiha/Izanagi/M in src)M.overlays+='timer.dmi'
		view(8)<<"<font color=red><b>[usr]:  Izanagi !"
		usr<<output("You activated your Izanagi.","infobox")
		usr.npc=1
		sleep(150)
		usr.npc=0
		usr.blind=100
		usr.sharingan=0
		sleep(3000)
		usr.blind=0
		usr<<output("Your Izanagi deactivated.","infobox")
		var/sdelay=4000
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/uchiha/Izanagi/M in src)M.overlays-='timer.dmi'
			izanagidelay=0
	spacetime()
		if(sharingan<5)
		 src<<"<b>Without a Mangekyou Sharingan active, this jutsu can not be used."
		 return
		prejutsu()
		if(spacetimedelay||swim||paralysed||dead||addled||resting||caught||seals||busy)return
		handseals(20,0,1)
		if(!sealpass)return
		jutsulevelup(2,spacetime,4)
		var/BL=spacetime
		spacetime+=variable
		if(BL<200&&spacetime>=200)src<<output("<font size=2><b><font color=lime>Your Body Distort is now level 2! It now lasts longer!","infobox")
		if(BL<300&&spacetime>=300)src<<output("<font size=2><b><font color=lime>Your Body Distort is now level 3! It now lasts longer!","infobox")
		if(BL<400&&spacetime>=400)src<<output("<font size=2><b><font color=lime>Your Body Distort is now level 4! It now lasts longer!","infobox")
		if(BL<400&&spacetime>=500)src<<output("<font size=2><b><font color=lime>Your Body Distort is now level 5! It now lasts longer!","infobox")
		if(BL<400&&spacetime>=500)
			spacetime=1000
			src<<output("<font size=2><b><font color=lime>You have mastered Body Distort! It now lasts longer!","infobox")
		spacetimedelay=1
		for(var/obj/jutsu/uchiha/Distort/M in src)M.overlays+='timer.dmi'
		usr<<output("You dematerialised your body.","infobox")
		usr.density=0
		usr.seals=1
		usr.attacking=1
		usr.busy=1
		sleep(50)
		if(spacetime==100)sleep(50)
		if(spacetime==200)sleep(52)
		if(spacetime==300)sleep(54)
		if(spacetime==400)sleep(56)
		if(spacetime==500)sleep(58)
		if(spacetime==600)sleep(60)
		usr.density=1
		usr.seals=0
		usr.busy=0
		usr.attacking=0
		usr<<output("Your rematerializes your body.","infobox")
		var/sdelay=300
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/uchiha/Distort/M in src)M.overlays-='timer.dmi'
			spacetimedelay=0
mob/proc/chidorieffect()
	loop
		if(!client)return
		if(busy=="chidori"||busy=="raikiri")
			var/oldeye=client.eye
			client.eye=get_step(src,pick(NORTH,SOUTH,EAST,WEST))
			spawn(1)
				client.eye=oldeye
				goto loop


