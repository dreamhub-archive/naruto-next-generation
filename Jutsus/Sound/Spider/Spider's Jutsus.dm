obj/proc/boomerang(var/K)
	var/T=0
	loop
		if(T<K)
			T++
			step(src,dir)
			spawn(1)goto loop
		else
			T=0
			loop2
				step_towards(src,owner)
				spawn(1)goto loop2
mob/proc
	spiderkunai()
		if(!jutsutoggle)
			jutsutoggle=1
			usr<<output("You now throw golden spider kunais.","infobox")
		else
			jutsutoggle=0
			usr<<output("You now throw regular kunais.","infobox")
	spiderspikes()
		prejutsu()
		if(cdelay3||swim||paralysed||dead||addled||resting||caught||seals||busy)return
		handseals(30,30)
		if(!sealpass)return
		jutsulevelup(2,clanskill3,3)
		var/BL=clanskill3
		clanskill3+=variable
		if(BL<200&&clanskill3>=200)src<<output("<font size=2><b><font color=lime>Your golden spider spikes are now level 2! It now goes further!","infobox")
		if(BL<300&&clanskill3>=300)
			clanskill3=1000
			src<<output("<font size=2><b><font color=lime>You have mastered your golden spider spikes! The boomerang now pierces!","infobox")
		cdelay3=1
		for(var/obj/jutsu/spider/Golden_Spider_Spike/M in src)M.overlays+='timer.dmi'
		flick("attack",usr)
		var/L=new/obj/breakable/Golden_Spider_Spike(loc)
		L:owner=usr
		L:dir=dir
		if(clanskill3<200)L:boomerang(6)
		else L:boomerang(8)
		var/sdelay=100
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/spider/Golden_Spider_Spike/M in src)M.overlays-='timer.dmi'
			cdelay3=0
	spidercocoon()
		prejutsu()
		if(swim||cdelay4||dead||caught||seals||busy||imitated)return
		var/T=0
		for(var/mob/M in oview(8))if(M.busy=="webbed"||M.busy=="webbed2")T=1
		if(T)
			handseals(55,85)
			if(!sealpass)return
			jutsulevelup(5,clanskill4,2)
			var/BL=clanskill4
			clanskill4+=variable
			if(BL<200&&clanskill4>=200)src<<output("<font size=2><b><font color=lime>You have mastered Spider Cocoon! Victims now stay trapped in the cocoon longer!","infobox")
			cdelay4=1
			for(var/obj/jutsu/spider/Spider_Cocoon/M in src)M.overlays+='timer.dmi'
			view(8)<<"<b><font color=white>[usr]: Spider Cocoon!"
			for(var/mob/M in oview(8))
				if(M.busy=="webbed"||M.busy=="webbed2")
					M.overlays+=/obj/cocoon
					M.busy="cocoon"
					overlays-=/obj/webbed
					if(clanskill4<200)
						spawn(100)
							M.addled=0
							M.busy=null
							M.overlays-=/obj/webbed
							M.overlays-=/obj/cocoon
					else
						spawn(150)
							M.addled=0
							M.busy=null
							M.overlays-=/obj/webbed
							M.overlays-=/obj/cocoon
			var/sdelay=300
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/spider/Spider_Cocoon/M in src)M.overlays-='timer.dmi'
				cdelay4=0
	spiderbow()
		prejutsu()
		if(cdelay5||swim||paralysed||dead||resting||addled||busy||freeze||moving)return
		handseals(25,60,1)
		if(!sealpass)return
		jutsulevelup(4,clanskill5,3)
		var/BL=clanskill5
		clanskill5+=variable
		if(BL<200&&clanskill5>=200)src<<output("<font size=2><b><font color=lime>Your Spider War Bow is now level 2! You can now shoot the arrow twice as fast!","infobox")
		if(BL<300&&clanskill5>=300)
			clanskill5=1000
			src<<output("<font size=2><b><font color=lime>You have mastered Spider War Bow! The arrow is now more deadly and is fatal if hit from the back!","infobox")
		cdelay5=1
		freeze=1
		range(8)<<"<b><font color='#996633'>[src]: Golden War Bow!"
		for(var/obj/jutsu/spider/Spider_War_Bow/M in src)M.overlays+='timer.dmi'
		icon_state="spear"
		var/L=new/obj/spiderbow(loc)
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
			var/K=new/obj/spiderarrow(loc)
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
			for(var/obj/spiderarrowt/M in loc)del M
		var/sdelay=120
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay)
			for(var/obj/jutsu/spider/Spider_War_Bow/M in src)M.overlays-='timer.dmi'
			cdelay5=0
	spiderspit()
		prejutsu()
		if(cdelay1||cdelay6==2||swim||paralysed||dead||addled||resting||caught||seals||busy)return
		handseals(16,25,1)
		if(!sealpass)return
		jutsulevelup(4,clanskill1,4)
		var/BL=clanskill1
		clanskill1+=variable
		if(BL<200&&clanskill1>=200)src<<output("<font size=2><b><font color=lime>Your spider sticking spit is now level 2! It now lasts longer!","infobox")
		if(BL<300&&clanskill1>=300)src<<output("<font size=2><b><font color=lime>Your spider sticking spit is now level 3! Hyuugas and chakra blades now need more force to break out!","infobox")
		if(BL<400&&clanskill1>=400)
			clanskill1=1000
			src<<output("<font size=2><b><font color=lime>You have mastered your spider sticking spit! You can now rapid fire!","infobox")
		cdelay1=1
		for(var/obj/jutsu/spider/Spider_Sticking_Spit/M in src)M.overlays+='timer.dmi'
		var/L=new/obj/Spider_Sticking_Spit(loc)
		L:owner=usr
		walk(L,dir)
		var/sdelay=50
		if(clanskill1>=40)sdelay=10
		spawn(sdelay)
			for(var/obj/jutsu/spider/Spider_Sticking_Spit/M in src)M.overlays-='timer.dmi'
			cdelay1=0
	rainofspiders()
		prejutsu()
		if(cdelay6||swim||paralysed||dead||addled||resting||caught||seals||busy)return
		handseals(100,100,2)
		if(!sealpass)return
		cdelay6=2
		range(8)<<"<b><font color='#996633'>[src]: Rain of Spiders!"
		for(var/obj/jutsu/spider/Rain_Of_Spiders/M in src)M.overlays+='timer.dmi'
		var/sdelay=650
		if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
		if(curseseal==2)sdelay=sdelay/1.5
		if(curseseal==3)sdelay=sdelay/2
		spawn(sdelay/2)cdelay6=1
		spawn(sdelay)
			for(var/obj/jutsu/spider/Rain_Of_Spiders/M in src)M.overlays-='timer.dmi'
			cdelay6=0
		spidering=1
		var/times=0
		loop
			if(times<10)
				times++
				var/L=new/obj/Spider(loc)
				if(dir==SOUTH||dir==NORTH)
					var/G=pick(1,2,3)
					if(G==1)L:x++
					if(G==3)L:x--
				if(dir==EAST||dir==WEST)
					var/G=pick(1,2,3)
					if(G==1)L:y++
					if(G==3)L:y--
				L:owner=usr
				walk(L,dir)
				spawn(2)goto loop
			else
				if(times<50)
					times++
					var/L=new/obj/breakable/Golden_Spider_Kunai(loc)
					if(dir==SOUTH||dir==NORTH)
						var/G=pick(1,2,3)
						if(G==1)L:x++
						if(G==3)L:x--
					if(dir==EAST||dir==WEST)
						var/G=pick(1,2,3)
						if(G==1)L:y++
						if(G==3)L:y--
					L:owner=usr
					walk(L,dir)
					spawn(1)goto loop
				else
					spidering=0
					range(8)<<"<b><font color='#996633'>[src]: Golden War Bow! Terrible Split!"

mob/var/spidering=0
obj/spiderbow
	layer=30
	icon='spiderbow.dmi'
	New()
		spawn(25)del src
obj/Spider_Sticking_Spit
	density=1
	layer=10
	rundelay=0
	icon='spiderspit.dmi'
	invisibility=3
	New()
		..()
		spawn(100)del src
	Bump(A)
		..()
		if(ismob(A))
			if(A:isiron)
				loc=A:loc
				return
			if(owner:inchunin!=4&&!A:isiron)if(owner:village==A:village&&!A:pktoggle&&!owner:pktoggle&&owner:village!="None")
				loc=A:loc
				return
			var/T=20+(owner:con-A:con)/2
			if(owner:clanskill1>=200)T+=10
			T+=10
			A:webbind(T,owner)
			del src
		if(isturf(A))del src
		if(isobj(A))del src
obj/Spider
	density=1
	layer=10
	rundelay=0
	icon='spiderrain.dmi'
	invisibility=3
	New()
		..()
		spawn(100)del src
	Bump(A)
		..()
		if(ismob(A))
			if(owner:inchunin!=4&&!A:isiron)if(owner:village==A:village&&!A:pktoggle&&!owner:pktoggle&&owner:village!="None")
				loc=A:loc
				return
			if(A:isiron)
				loc=A:loc
				return
			A:webbind(55,owner)
			del src
		if(isturf(A))del src
		if(isobj(A))del src
mob/proc/webbind(var/T,var/mob/W)
	if(T>=50)T=50
	if(busy)return
	if(addled)return
	busy="webbed"
	if(W.clanskill1>=300)busy="webbed2"
	addled=1
	overlays+=/obj/webbed
	spawn(T)
		if(busy!="cocoon")
			addled=0
			busy=null
			overlays-=/obj/webbed
mob/proc/weboff()
	if(busy=="webber"||busy=="webbed2")
		addled=0
		busy=null
		overlays-=/obj/webbed
obj/webbed
	layer=30
	icon='spiderspit.dmi'
	icon_state="caught"
obj/cocoon
	layer=30
	icon='spidercocoon.dmi'