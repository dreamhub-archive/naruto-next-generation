mob
	proc
		airblast()
			hengeback()
			cloakoff()
			if(subinvis)
				subinvis=0
				invisibility=2
			if(cdelay1||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			cdelay1=1
			var/K=new/obj/airblast(loc)
			K:owner=usr
			K:dir=dir
			var/N=8
			loop
				if(N>0)
					N--
					step(K,dir)
					if(K)
						K:moving=0
						goto loop
			del K
			spawn(10)cdelay1=0
		zankuuha()
			prejutsu()
			if(cdelay3||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			handseals(15,30,1)
			if(!sealpass)return
			jutsulevelup(2,clanskill3,5)
			var/BL=clanskill3
			clanskill3+=variable
			if(BL<200&&clanskill3>=200)src<<output("<font size=2><b><font color=lime>Your Sound Splicing Wave is now level 2! The range is now higher!","infobox")
			if(BL<300&&clanskill3>=300)src<<output("<font size=2><b><font color=lime>Your Sound Splicing Wave is now level 3! The range is now higher and it now does more damage!","infobox")
			if(BL<400&&clanskill3>=400)src<<output("<font size=2><b><font color=lime>Your Sound Splicing Wave is now level 4! The range is now higher and it now does more damage!","infobox")
			if(BL<500&&clanskill3>=500)
				clanskill3=1000
				src<<output("<font size=2><b><font color=lime>You have mastered Sound Splicing Wave! The range is now higher and it now does more damage!","infobox")
			cdelay3=1
			for(var/obj/jutsu/soundc/Splicing_Sound_Wave/M in src)M.overlays+='timer.dmi'
			buttonjam=1
			icon_state="jutsu"
			busy="addled"
			var/K=new/obj/zankuuha(loc)
			K:owner=usr
			var/N=4
			K:powmin=4
			K:powmax=8
			if(clanskill3>=200)N++
			if(clanskill3>=300)
				N++
				K:powmin=8
				K:powmax=12
			if(clanskill3>=400)
				N++
				K:powmin=16
				K:powmax=20
			if(clanskill3>=500)
				N++
				K:powmin=30
				K:powmax=30
			K:dir=dir
			loop
				if(N>0)
					N--
					if(K)
						step(K,dir)
						if(K)K:moving=0
						goto loop
			for(var/obj/zankuuhat/M in loc)M.icon_state="blast"
			var/sdelay=60
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/soundc/Splicing_Sound_Wave/M in src)M.overlays-='timer.dmi'
				cdelay3=0
			spawn(20)
				busy=null
				icon_state=""
				buttonjam=0
		chakraabsorb()
			prejutsu()
			if(cdelay2||swim||paralysed||dead||freeze||resting||addled||busy||moving)return
			jutsulevelup(3,clanskill2,3)
			var/BL=clanskill2
			clanskill2+=variable
			if(BL<200&&clanskill2>=200)src<<output("<font size=2><b><font color=lime>Your Chakra Absorption is now level 2! It now does higher constant damage!","infobox")
			if(BL<300&&clanskill2>=300)
				clanskill2=1000
				src<<output("<font size=2><b><font color=lime>You have mastered Chakra Absorption! It now does even more damage!","infobox")
			cdelay2=1
			for(var/obj/jutsu/soundc/Chakra_Absorption/M in src)M.overlays+='timer.dmi'
			var/sdelay=80
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			if(clanskill2>=400)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/soundc/Chakra_Absorption/M in src)M.overlays-='timer.dmi'
				cdelay2=0
			icon_state="jutsu"
			freeze=1
			var/T=new/obj(loc)
			T:layer=40
			flick('chakraabsorb.dmi',T)
			step(T,dir)
			spawn(4)del T
			for(var/mob/M in get_step(src,dir))
				if(inchunin!=4)if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")continue
				if(M.isiron)continue
				var/hitrate=round(70+(agi/2)+level)-M.level-M.agi/2
				var/random=rand(0,100)
				if(hitrate<=random)
					faceme(M)
					M.stepback(1)
					M<<"<b><font color=red>[M] avoided your attempt to absorb their chakra!"
					M<<"<b><font color=silver>You avoided [src]'s attempt to absorb your chakra!"
				for(var/mob/G in get_step(usr,dir))if(G==M)
					var/damage=round(15-(M.level+M.agi)/2+(level+agi)/2)
					if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
					var/min=5
					var/max=20
					if(clanskill2>=200)
						min=10
						max=30
					if(clanskill2>=300)
						min=15
						max=40
					if(damage>max)damage=max
					if(damage<min)damage=min
					damage=(M.maxcha*damage)/100
					if(damage>=cha)damage=cha
					M.cha-=damage
					M.energy-=35
					energy+=35
					if(energy>100)energy=100
					if(M.energy<0)M.energy=0
					cha+=damage
					if(cha>=maxcha)cha=maxcha
					if(!M.freeze)
						M.freeze=1
						spawn(20)M.freeze=0
			spawn(2)
				freeze=0
				icon_state=""
		vibratingsounddrill()
			prejutsu()
			if(cdelay4||swim||paralysed||dead||resting||addled||busy||moving)return
			handseals(30,40,1)
			if(!sealpass)return
			jutsulevelup(4,clanskill4,4)
			var/BL=clanskill4
			clanskill4+=variable
			if(BL<200&&clanskill4>=200)src<<output("<font size=2><b><font color=lime>Your Vibrating Sound Drill is now level 2! The confusion effect now last longer!","infobox")
			if(BL<300&&clanskill4>=300)src<<output("<font size=2><b><font color=lime>Your Vibrating Sound Drill is now level 3! The confusion effect now last longer!!","infobox")
			if(BL<400&&clanskill4>=400)
				clanskill4=1000
				src<<output("<font size=2><b><font color=lime>You have mastered Vibrating Sound Drill! The confusion effect now last longer!!","infobox")
			cdelay4=1
			for(var/obj/jutsu/soundc/Vibrating_Sound_Drill/M in src)M.overlays+='timer.dmi'
			var/sdelay=180
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			if(clanskill3>=400)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/soundc/Vibrating_Sound_Drill/M in src)M.overlays-='timer.dmi'
				cdelay4=0
			icon_state="jutsu"
			freeze=1
			new/obj/Vibrating_Sound_Drill(loc)
			var/L2=new/obj/Vibrating_Sound_Drill(loc)
			var/L3=new/obj/Vibrating_Sound_Drill(loc)
			if(dir==NORTH||dir==SOUTH)
				L2:loc=locate(x+1,y,z)
				L3:loc=locate(x-1,y,z)
			if(dir==EAST||dir==WEST)
				L2:loc=locate(x,y-1,z)
				L3:loc=locate(x,y+1,z)
			for(var/obj/Vibrating_Sound_Drill/M in view(1))
				M.dir=dir
				M.owner=usr
				walk(M,dir)
			spawn(10)
				icon_state=""
				freeze=0
		chakrabarrier()
			prejutsu()
			if(cdelay5||freeze||swim||seals||paralysed||dead||barrierhold||resting||addled||busy||moving)return
			handseals(25,50)
			if(!sealpass)return
			jutsulevelup(3,clanskill5,4)
			var/BL=clanskill5
			clanskill5+=variable
			if(BL<200&&clanskill5>=200)src<<output("<font size=2><b><font color=lime>Your Chakra Barrier is now level 2! Your barrier is now bigger and lasts longer!","infobox")
			if(BL<300&&clanskill5>=300)src<<output("<font size=2><b><font color=lime>Your Chakra Barrier is now level 3! Your barrier is now covers a much larger area!","infobox")
			if(BL<400&&clanskill5>=400)
				clanskill5=1000
				src<<output("<font size=2><b><font color=lime>You have mastered Chakra Barrier! Your barrier now covers a huge area and if you don't move you can keep the barrier up as long as you want!","infobox")
			cdelay5=1
			for(var/obj/jutsu/soundc/Chakra_Barrier/M in src)M.overlays+='timer.dmi'
			var/sdelay=300
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			if(clanskill3>=400)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/soundc/Chakra_Barrier/M in src)M.overlays-='timer.dmi'
				cdelay5=0
			icon_state="jutsu"
			range(8)<<"<b><font color=silver>[src]: Chakra Barrier!"
			freeze=1
			new/obj/Chakra_Barrier(loc)
			var/L2=new/obj/Chakra_Barrier(loc)
			var/L3=new/obj/Chakra_Barrier(loc)
			var/L4=new/obj/Chakra_Barrier(loc)
			var/L5=new/obj/Chakra_Barrier(loc)
			var/L6=new/obj/Chakra_Barrier(loc)
			var/L7=new/obj/Chakra_Barrier(loc)
			var/L8=new/obj/Chakra_Barrier(loc)
			var/L9=new/obj/Chakra_Barrier(loc)
			if(dir==NORTH||dir==SOUTH)
				L2:loc=locate(x+1,y,z)
				L3:loc=locate(x-1,y,z)
				L4:loc=locate(x+2,y,z)
				L5:loc=locate(x-2,y,z)
				L6:loc=locate(x+3,y,z)
				L7:loc=locate(x-3,y,z)
				L8:loc=locate(x+4,y,z)
				L9:loc=locate(x-4,y,z)
			if(dir==EAST||dir==WEST)
				L2:loc=locate(x,y-1,z)
				L3:loc=locate(x,y+1,z)
				L4:loc=locate(x,y+2,z)
				L5:loc=locate(x,y-2,z)
				L6:loc=locate(x,y-3,z)
				L7:loc=locate(x,y+3,z)
				L8:loc=locate(x,y+4,z)
				L9:loc=locate(x,y-4,z)
			if(clanskill5<400)
				del L8
				del L9
			if(clanskill5<300)
				del L6
				del L7
			if(clanskill5<200)
				del L4
				del L5
			for(var/obj/Chakra_Barrier/M in view(4))
				M.density=0
				M.dir=dir
				step(M,dir)
				M.density=1
				M.owner=usr
				if(M.dir==NORTH||M.dir==SOUTH)M.charod(1)
				else M.charod(2)
			if(clanskill5>=400)barrierhold=1
			spawn(30)
				freeze=0
				if(!barrierhold)icon_state=""
		superzankuuha()
			prejutsu()
			if(cdelay6||swim||paralysed||dead||resting||addled||busy||moving)return
			handseals(80,65,1)
			if(!sealpass)return
			jutsulevelup(2,clanskill6,5)
			var/BL=clanskill6
			clanskill6+=variable
			if(BL<200&&clanskill6>=200)src<<output("<font size=2><b><font color=lime>Your Super Sonic Splicing Wave is now level 2! It now does higher constant damage!","infobox")
			if(BL<300&&clanskill6>=300)
				clanskill6=1000
				src<<output("<font size=2><b><font color=lime>You have mastered Super Sonic Splicing Wave! It now does even more damage!","infobox")
			cdelay6=1
			for(var/obj/jutsu/soundc/Super_Sonic_Splicing_Wave/M in src)M.overlays+='timer.dmi'
			var/sdelay=200
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/soundc/Super_Sonic_Splicing_Wave/M in src)M.overlays-='timer.dmi'
				cdelay6=0
			icon_state="jutsu"
			range(8)<<"<b><font color=silver>[src]: Sound Technique!"
			sleep(20)
			range(8)<<"<b><font color=silver>[src]: Super Sonic Splicing Wave!"
			var/time=80
			if(clanskill6>=200)time+=40
			if(clanskill6>=300)time+=80
			var/L=new/obj/zwave/superzleft(loc)
			L:owner=usr
			L:icon_state="1"
			var/L2=new/obj/zwave/superzright(loc)
			L2:owner=usr
			L2:icon_state="2"
			L:dir=dir
			L2:dir=dir
			var/T=0
			freeze=1
			if(dir==NORTH)
				skip
					if(T<12)
						T++
						L:y++
						L:x--
						L2:y++
						L2:x++
						L:ztrail()
						L:ztrail2(T)
						L2:ztrail()
						goto skip
			if(dir==SOUTH)
				skip
					if(T<12)
						T++
						L:y--
						L:x--
						L2:y--
						L2:x++
						L:ztrail()
						L:ztrail2(T)
						L2:ztrail()
						goto skip
			if(dir==EAST)
				skip
					if(T<12)
						T++
						L:y++
						L:x++
						L2:y--
						L2:x++
						L:ztrail()
						L:ztrail2(T)
						L2:ztrail()
						goto skip
			if(dir==WEST)
				skip
					if(T<12)
						T++
						L:y++
						L:x--
						L2:y--
						L2:x--
						L:ztrail()
						L:ztrail2(T)
						L2:ztrail()
						goto skip
			var/e=0
			for(var/obj/zwave/A in loc)
				if(!e)
					A:icon_state="begin"
					e=1
				else del A
			for(var/obj/zwave/M2 in oview(8))if(M2:owner==src)
				for(var/mob/M in M2.loc)
					if(inchunin!=4)if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")continue
					if(M.isiron)continue
					var/damage=round(pow*1.6-(M.def/3)+rand(13,30))
					M.clothingboosts(src)
					damage=(damage*M.variable)+M.variable2
					if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
					if(skillpowplus)damage=round(damage*(1.11+(0.03*(skillpowplus-1))))
					if(damage<1)damage=1
					M.hp-=damage
					new/obj/hit(M.loc)
					M.death(usr)
					M.szankuuhaed(time)
			spawn(35)
				freeze=0
				icon_state=""
obj/proc/ztrail()
	var/T=new/obj/zwave(loc)
	T:icon_state=icon_state
	T:dir=dir
	T:owner=owner
obj/proc/ztrail2(var/X)
	var/E=X*2-1
	var/c=0
	loop
		if(E>0)
			E--
			c++
			if(dir==NORTH)
				var/T=new/obj/zwave(locate(x+c,y,z))
				T:owner=owner
			if(dir==SOUTH)
				var/T=new/obj/zwave(locate(x+c,y,z))
				T:owner=owner
			if(dir==EAST)
				var/T=new/obj/zwave(locate(x,y-c,z))
				T:owner=owner
			if(dir==WEST)
				var/T=new/obj/zwave(locate(x,y-c,z))
				T:owner=owner
			goto loop
obj/zwave
	icon='supersplicingwave.dmi'
	invisibility=2
	density=0
	layer=50
	New()
		..()
		spawn(35)del src
	superzleft/icon_state="1"
	superzright/icon_state="2"
mob/proc/zankuuhaed()
	if(client)
		client.lazy_eye++
		spawn(50)client.lazy_eye--
mob/proc/blackthunderdragoned()
	if(client)
		client.lazy_eye++
		spawn(50)client.lazy_eye--
mob/proc/darkpiercingbolted()
	if(client)
		client.lazy_eye++
		spawn(50)client.lazy_eye--
mob/proc/szankuuhaed(var/T)
	if(client)
		client.lazy_eye+=3
		spawn(T)client.lazy_eye-=3
obj/Chakra_Barrier
	icon='chakrabarrier.dmi'
	layer=65
	density=1
	proc/charod(var/G)
		if(G==1)
			new/obj/chaov(loc)
			new/obj/chaov(loc)
			new/obj/chaov(loc)
			for(var/obj/chaov/M in loc)M.pixel_x=rand(-16,16)
		else
			new/obj/chaov(loc)
			new/obj/chaov(loc)
			for(var/obj/chaov/M in loc)
				M.pixel_y=rand(9,-10)
				M.pixel_x=rand(-2,2)
	New()
		overlays+=/obj/barriermid
		overlays+=/obj/barriertop
		..()
		spawn(1)
			var/G=80
			if(owner)
				if(owner:clanskill5>=200)G+=40
				if(owner:clanskill5>=200)G+=60
			else del src
			spawn(G-1)
				loop
					if(!owner||!owner:barrierhold)del src
					else spawn(2)goto loop
	Del()
		for(var/obj/chaov/M in loc)del M
		..()
obj/chaov
	layer=64
	icon='chakrabarrier.dmi'
	New()
		overlays+=/obj/barriermid
		overlays+=/obj/barriertop
obj/barriermid
	icon='chakrabarrier.dmi'
	layer=65
	icon_state="mid"
	pixel_y=32
obj/barriertop
	icon='chakrabarrier.dmi'
	layer=65
	pixel_y=64
	icon_state="top"