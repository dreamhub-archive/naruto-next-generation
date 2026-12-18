client/mouse_pointer_icon = /obj/arrowcursor
obj/arrowcursor
	icon='cursor.dmi'
	name=""
	layer=FLY_LAYER
	mouse_over_pointer=MOUSE_ACTIVE_POINTER
mob/var/tmp/barrierhold=0
mob/var/tmp/bubble=null
mob/player/Move()
	if(paralysed||dead||resting||shield||pines||sandshield||freeze||ingenin==2||name=="Tree"||!fast&&moving)return
	var/fasting=0
	if(fast)fasting=1
	if(!fasting&&!demon)moving=1
	if(cloaking)
		if(fullbody!=/obj/stealthsuit&&skillhidemast==0)
			var/T=new/obj/cloakshadow(loc)
			T:dir=dir
	..()
	if(clan=="Hyuuga"&&busy=="webbed2")weboff()
	if(barrierhold)
		icon_state=""
		barrierhold=0
	for(var/obj/collision/C in oview(2))if(C.owner==src)C.loc=loc
	for(var/obj/bars/C in oview(1))if(C.barowner==src)C.loc=loc
	var/D=0
	for(var/obj/sandwave/C in loc)if(C.owner!=src)
		sandwave(C.owner)
		D=1
	if(D==0)
		if(coffined==2)
			pixel_y=0
			overlays-=/obj/burybegin
			overlay()
			layer=3
		sandwave=0
		overlays-=/obj/burybegin
	delay()
	runstep++
	if(runstep>=4)if(!running&&!runningt&&client)
		if(onwater&&fullbody!=/obj/mistdemonsuit)goto norun
		if(z==2&&x>=102&&x<=202&&y<=274&&y>=2&&village!="Sand"&&headgear!=/obj/clothmask)goto norun
		runstep=5
		running=1
		icon_state="run"
		if(fullbody==/obj/stealthsuit)invisibility+=2
	norun
	if(runstep>6)runstep=6
	if(running)
		if(fullbody==/obj/stealthsuit)
			var/T=new/obj/runshadow(loc)
			T:dir=dir
		var/T=60-vit
		if(T<1)T=1
		if(energy>=35)
			energy-=T/rand(9,16)+rand(0,2)
			if(energy<0)energy=0
	var/tank=0
	for(var/obj/items/Full_Water_Container/M in src)tank=1
	if(bubble)bubble:loc=loc
	if(energy<=10||tank)
		runstep=0
		if(running)
			running=0
			icon_state=""
			if(fullbody==/obj/stealthsuit)invisibility-=2
	if(icon_state=="swim")
		var/c=(100-vit)/10
		if(c<1)c=1
		energy-=rand(1,c)
		if(energy<0)deathdrown()
	if(!fasting)spawn(delay)moving=0
mob/NPC/Move()
	if(caught||buttonjam||addled||imitated||paralysed||dead||shield||pines||sandshield||freeze||ingenin==2||name=="Tree"||!fast&&moving)return
	var/fasting=0
	if(fast)fasting=1
	if(!fasting)moving=1
	..()
	for(var/obj/collision/C in oview(2))if(C.owner==src)C.loc=loc
	for(var/obj/bars/C in oview(1))if(C.barowner==src)C.loc=loc
	var/D=0
	for(var/obj/sandwave/C in loc)if(C.owner!=src)
		sandwave(C.owner)
		D=1
	if(D==0)
		if(coffined==2)
			pixel_y=0
			overlays-=/obj/burybegin
			overlay()
			layer=3
		sandwave=0
		overlays-=/obj/burybegin
	delay=rundelay
	delay+=gassed
	if(agi>=60)delay--
	if(agi>=120)delay--
	if(agi>=180)delay=0
	delay+=sandstormslow
	if(!fasting)spawn(delay)moving=0
mob/Animal/Move()
	if(caught||buttonjam||addled||imitated||paralysed||dead||shield||pines||sandshield||freeze||ingenin==2||name=="Tree"||!fast&&moving)return
	var/fasting=0
	if(fast)fasting=1
	if(!fasting)moving=1
	..()
	for(var/obj/collision/C in oview(1))if(C.owner==src)C.loc=loc
	for(var/obj/bars/C in oview(1))if(C.barowner==src)C.loc=loc
	var/D=0
	for(var/obj/sandwave/C in loc)if(C.owner!=src)
		sandwave(C.owner)
		D=1
	if(D==0)
		if(coffined==2)
			pixel_y=0
			overlays-=/obj/burybegin
			overlay()
			layer=3
		sandwave=0
		overlays-=/obj/burybegin
	if(!fasting)spawn(rundelay)moving=0
mob/var
	runstep=0
	running=0
	delay=1
mob/proc/delay()
	delay=rundelay
	if(sharingan>=2)delay--
	if(skillmoveplus)delay--
	for(var/obj/weed/C in loc)delay+=2
	for(var/obj/items/Full_Water_Container/M in src)delay+=1
	if(onwater&&con<60||seals)delay++
	if(cloaking)if(fullbody!=/obj/stealthsuit||skillhidemast>=2)delay+=2
	if(client)if(client.lazy_eye>=3)delay+=2
	delay+=gassed
	if(busy=="rasengan")delay--
	if(istype(src,/mob/player))if(prob(rand(1,2))&&running)agiexp()
	if(running)
		delay-=2
		if(skillmoveplus>=2)delay--
	if(icon_state=="swim")delay+=2
	if(agi>=60)delay--
	if(agi>=120)delay--
	if(agi>=180)delay=0
	if(energy<=10)delay+=2
	delay+=sandstormslow
obj/Bump(obj/M)
	if(istype(M,/obj/Chakra_Barrier))
		loc=M.loc
		return
	..()
obj/Move()
	if(moving||freeze)return
	moving=1
	if(istype(src,/obj/Tsunami_Creation))
		var/J=new/obj/sandwave(loc)
		J:dir=dir
		if(J)J:owner=owner
		if(firstsand)
			firstsand=0
			J:icon_state="end"
	..()
	if(istype(src,/obj/Bone_Creation))
		var/J=new/obj/bonespike(loc)
		if(J)J:owner=owner
	spawn(rundelay)
	moving=0
obj/var/firstsand=0
obj/collision
	icon='collision.dmi'
	animate_movement=2
	New()
		..()
		pixel_y=rand(-6,6)
		layer=30
		spawn(15)del src
obj/bloodstep
	New()
		..()
		pixel_x+=rand(-5,5)
		pixel_y+=rand(-1,2)
		flick('bloodstep.dmi',src)
		spawn(50)del src
obj/shitstep
	New()
		..()
		pixel_x+=rand(-5,5)
		pixel_y+=rand(-1,2)
		flick('shitstep.dmi',src)
		spawn(70)del src
obj/repbar
	layer=80
	screen_loc="15,17"
	Click()
		usr<<"<b><font color=lime>Leaf Influence: [leafrep]%"
		usr<<"<b><font color='#E0A175'>Sand Influence: [sandrep]%"
		usr<<"<b><font color=silver>Sound Influence: [soundrep]%"
	leaf
		icon='leafrep.dmi'
		New()
			refresh()
			..()
		proc/refresh()
			var/percent=round(leafrep,10)
			if(percent>200)percent=200
			if(percent<50)percent=50
			icon_state=num2text(percent)
			spawn(rand(300,1700))refresh()
	cloud
		icon='cloudrep.dmi'
		New()
			refresh()
			..()
		proc/refresh()
			var/percent=round(cloudrep,10)
			if(percent>200)percent=200
			if(percent<50)percent=50
			icon_state=num2text(percent)
			spawn(rand(300,1700))refresh()
	sand
		icon='sandrep.dmi'
		New()
			refresh()
			..()
		proc/refresh()
			var/percent=round(sandrep,10)
			if(percent>200)percent=200
			if(percent<50)percent=50
			icon_state=num2text(percent)
			spawn(rand(300,1700))refresh()
	sound
		icon='soundrep.dmi'
		New()
			refresh()
			..()
		proc/refresh()
			var/percent=round(soundrep,10)
			if(percent>200)percent=200
			if(percent<50)percent=50
			icon_state=num2text(percent)
			spawn(rand(300,1700))refresh()
obj/bars
	var/barowner=null
	animate_movement=2
	layer=65
	pixel_y=-32
	healthbar
		icon='healthbar.dmi'
		proc/refresh()
			spawn(5)
				if(barowner==null||!barowner)del src
				invisibility=barowner:invisibility
				if(barowner:name=="Tree")invisibility=20
				loc=barowner:loc
				var/percent=round((barowner:hp/barowner:maxhp)*100,10)
				if(percent>100)percent=100
				if(percent<0)percent=0
				icon_state=num2text(percent)
				if(barowner:client)
					winset(barowner,"default.hpbar","value='[percent]'")
					winset(barowner,"default.hpbars","text='[barowner:hp]'")
				refresh()
		proc/copy(var/O)
			spawn(1)
				if(barowner==null||!barowner||!O)del src
				invisibility=barowner:invisibility
				loc=barowner:loc
				var/percent=round((O:hp/O:maxhp)*100,10)
				if(percent>100)percent=100
				if(percent<0)percent=0
				icon_state=num2text(percent)
				check()
		proc/check()
			spawn(5)
				if(barowner==null)del src
				loc=barowner:loc
				check()
		proc/standnpc()
			spawn(rand(50,200))
				if(barowner==null)del src
				loc=barowner:loc
				icon_state=100
				standnpc()
	chakrabar
		icon='chakrabar.dmi'
		proc/refresh()
			spawn(5)
				if(barowner==null||!barowner)del src
				invisibility=barowner:invisibility
				if(barowner:name=="Tree")invisibility=20
				loc=barowner:loc
				var/percent=round((barowner:cha/barowner:maxcha)*100,10)
				if(percent>100)percent=100
				if(percent<0)percent=0
				icon_state=num2text(percent)
				if(barowner:client)
					winset(barowner,"default.chabar","value='[percent]'")
					winset(barowner,"default.chabars","text='[barowner:cha]'")
				refresh()
		proc/copy(var/O)
			spawn(1)
				if(barowner==null||!barowner||!O)del src
				invisibility=barowner:invisibility
				loc=barowner:loc
				var/percent=round((O:cha/O:maxcha)*100,10)
				if(percent>100)percent=100
				if(percent<0)percent=0
				icon_state=num2text(percent)
				check()
		proc/check()
			spawn(5)
				if(barowner==null)del src
				loc=barowner:loc
				check()
		proc/standnpc()
			spawn(rand(50,200))
				if(barowner==null)del src
				loc=barowner:loc
				icon_state=100
				standnpc()
mob/var/tmp/confused=0
client
	North()
		if(mob.meditating)
			var/T=0
			for(var/obj/chakraarrow/M in oview(mob,1))if(M.dir==NORTH)T=1
			if(T==0)
				mob.cha-=mob.maxcha/10
				if(mob.cha<0)mob.cha=0
				mob.breakmed()
			else
				if(prob(7))mob.powexp()
				if(prob(13))mob.conexp()
				if(prob(5))
					mob.powexp()
					mob.conexp()
				for(var/obj/chakraarrow/M in oview(mob,1))M.dir=pick(SOUTH,EAST,WEST)
				mob.cha-=pick(0,0,0,0,0,1,1,2)
				if(mob.cha<=0)
					mob.cha=0
					mob.breakmed()
			return
		if(mob.busy=="coffin")for(var/obj/coffinmove/M in oview(12))if(M.owner==mob)if(M.dir!=SOUTH)M.dir=NORTH
		if(mob.freeze&&mob.shadow)for(var/obj/imitation/M in oview(8))if(M.owner==mob)if(M.dir!=SOUTH)if(M.icon_state!="struggle")if(M.turns<2)
			M.dir=NORTH
			M.turns++
		if(mob.freeze&&mob.shadow)for(var/obj/paralysis/M in oview(8))if(M.owner==mob)if(M.dir!=SOUTH)if(M.icon_state!="struggle")if(M.turns<2)
			M.dir=NORTH
			M.turns++
		if(mob.freeze&&mob.sewing)for(var/obj/shadowsewing/M in oview(14))if(M.owner==mob)if(M.dir!=SOUTH)if(M.icon_state!="struggle")if(M.turns<2)
			M.dir=NORTH
			M.turns++
		if(mob.caught||mob.buttonjam||mob.addled||mob.freeze||mob.imitated||mob.paralysed)return
		if(mob.imitation)for(var/mob/M in world)if(mob.imitation==M)
			if(mob.moving||mob.resting||mob.freeze||M.freeze)return
			M.moving=0
			for(var/obj/imitationt/T in world)if(T.owner==mob)step(T,NORTH)
			step(mob,NORTH)
			step(M,NORTH)
			mob.dir=mob.shadowdir
			M.dir=M.shadowdir
		else
			if(mob.confused)
				mob.dir=SOUTH
				if(mob.cloned)for(var/mob/Clone/clone/M in oview(4))if(M.cloneowner==mob)step(M,SOUTH)
				step(mob,SOUTH)
			else
				if(mob.spidering)
					var/T=mob.dir
					..()
					mob.dir=T
					return
				mob.dir=NORTH
				if(mob.cloned)for(var/mob/Clone/clone/M in oview(4))if(M.cloneowner==mob)step(M,NORTH)
				..()
	South()
		if(mob.meditating)
			var/T=0
			for(var/obj/chakraarrow/M in oview(mob,1))if(M.dir==SOUTH)T=1
			if(T==0)
				mob.cha-=mob.maxcha/10
				if(mob.cha<0)mob.cha=0
				mob.breakresting()
			else
				if(prob(7))mob.powexp()
				if(prob(13))mob.conexp()
				if(prob(5))
					mob.powexp()
					mob.conexp()
				for(var/obj/chakraarrow/M in oview(mob,1))M.dir=pick(NORTH,EAST,WEST)
				mob.cha-=pick(0,0,0,0,0,1,1,2)
				if(mob.cha<=0)
					mob.cha=0
					mob.breakresting()
			return
		if(mob.busy=="coffin")for(var/obj/coffinmove/M in oview(12))if(M.owner==mob)if(M.dir!=NORTH)M.dir=SOUTH
		if(mob.freeze&&mob.shadow)for(var/obj/imitation/M in oview(8))if(M.owner==mob)if(M.dir!=NORTH)if(M.icon_state!="struggle")if(M.turns<2)
			M.dir=SOUTH
			M.turns++
		if(mob.freeze&&mob.shadow)for(var/obj/paralysis/M in oview(8))if(M.owner==mob)if(M.dir!=NORTH)if(M.icon_state!="struggle")if(M.turns<2)
			M.dir=SOUTH
			M.turns++
		if(mob.freeze&&mob.sewing)for(var/obj/shadowsewing/M in oview(8))if(M.owner==mob)if(M.dir!=NORTH)if(M.icon_state!="struggle")if(M.turns<2)
			M.dir=SOUTH
			M.turns++
		if(mob.caught||mob.buttonjam||mob.addled||mob.freeze||mob.imitated||mob.paralysed||mob.spidering&&mob.dir==NORTH)return
		if(mob.imitation)for(var/mob/M in world)if(mob.imitation==M)
			if(mob.moving||mob.resting||mob.freeze||M.freeze)return
			M.moving=0
			for(var/obj/imitationt/T in world)if(T.owner==mob)step(T,SOUTH)
			step(mob,SOUTH)
			step(M,SOUTH)
			mob.dir=mob.shadowdir
			M.dir=M.shadowdir
		else
			if(mob.confused)
				mob.dir=NORTH
				if(mob.cloned)for(var/mob/Clone/clone/M in oview(4))if(M.cloneowner==mob)step(M,NORTH)
				step(mob,NORTH)
			else
				if(mob.spidering)
					var/T=mob.dir
					..()
					mob.dir=T
					return
				mob.dir=SOUTH
				if(mob.cloned)for(var/mob/Clone/clone/M in oview(4))if(M.cloneowner==mob)step(M,SOUTH)
				..()
	East()
		if(mob.meditating)
			var/T=0
			for(var/obj/chakraarrow/M in oview(mob,1))if(M.dir==EAST)T=1
			if(T==0)
				mob.cha-=mob.maxcha/10
				if(mob.cha<0)mob.cha=0
				mob.breakresting()
			else
				if(prob(7))mob.powexp()
				if(prob(13))mob.conexp()
				if(prob(5))
					mob.powexp()
					mob.conexp()
				for(var/obj/chakraarrow/M in oview(mob,1))M.dir=pick(SOUTH,NORTH,WEST)
				mob.cha-=pick(0,0,0,0,0,1,1,2)
				if(mob.cha<=0)
					mob.cha=0
					mob.breakresting()
			return
		if(mob.busy=="coffin")for(var/obj/coffinmove/M in oview(12))if(M.owner==mob)if(M.dir!=WEST)M.dir=EAST
		if(mob.freeze&&mob.shadow)for(var/obj/imitation/M in oview(8))if(M.owner==mob)if(M.dir!=WEST)if(M.icon_state!="struggle")if(M.turns<2)
			M.dir=EAST
			M.turns++
		if(mob.freeze&&mob.shadow)for(var/obj/paralysis/M in oview(8))if(M.owner==mob)if(M.dir!=WEST)if(M.icon_state!="struggle")if(M.turns<2)
			M.dir=EAST
			M.turns++
		if(mob.freeze&&mob.sewing)for(var/obj/shadowsewing/M in oview(8))if(M.owner==mob)if(M.dir!=WEST)if(M.icon_state!="struggle")if(M.turns<2)
			M.dir=EAST
			M.turns++
		if(mob.caught||mob.buttonjam||mob.addled||mob.freeze||mob.imitated||mob.paralysed)return
		if(mob.imitation)for(var/mob/M in world)if(mob.imitation==M)
			if(mob.moving||mob.resting||mob.freeze||M.freeze)return
			M.moving=0
			for(var/obj/imitationt/T in world)if(T.owner==mob)step(T,EAST)
			step(mob,EAST)
			step(M,EAST)
			mob.dir=mob.shadowdir
			M.dir=M.shadowdir
		else
			if(mob.confused)
				mob.dir=WEST
				if(mob.cloned)for(var/mob/Clone/clone/M in oview(4))if(M.cloneowner==mob)step(M,WEST)
				step(mob,WEST)
			else
				if(mob.spidering)
					var/T=mob.dir
					..()
					mob.dir=T
					return
				mob.dir=EAST
				if(mob.cloned)for(var/mob/Clone/clone/M in oview(4))if(M.cloneowner==mob)step(M,EAST)
				..()
	West()
		if(mob.meditating)
			var/T=0
			for(var/obj/chakraarrow/M in oview(mob,1))if(M.dir==WEST)T=1
			if(T==0)
				mob.cha-=mob.maxcha/10
				if(mob.cha<0)mob.cha=0
				mob.breakresting()
			else
				if(prob(7))mob.powexp()
				if(prob(13))mob.conexp()
				if(prob(5))
					mob.powexp()
					mob.conexp()
				for(var/obj/chakraarrow/M in oview(mob,1))M.dir=pick(SOUTH,EAST,NORTH)
				mob.cha-=pick(0,0,1,1,1,1,2,3)
				if(mob.cha<=0)
					mob.cha=0
					mob.breakresting()
			return
		if(mob.busy=="coffin")for(var/obj/coffinmove/M in oview(12))if(M.owner==mob)if(M.dir!=EAST)M.dir=WEST
		if(mob.freeze&&mob.shadow)for(var/obj/imitation/M in oview(8))if(M.owner==mob)if(M.dir!=EAST)if(M.icon_state!="struggle")if(M.turns<2)
			M.dir=WEST
			M.turns++
		if(mob.freeze&&mob.shadow)for(var/obj/paralysis/M in oview(8))if(M.owner==mob)if(M.dir!=EAST)if(M.icon_state!="struggle")if(M.turns<2)
			M.dir=WEST
			M.turns++
		if(mob.freeze&&mob.sewing)for(var/obj/shadowsewing/M in oview(8))if(M.owner==mob)if(M.dir!=EAST)if(M.icon_state!="struggle")if(M.turns<2)
			M.dir=WEST
			M.turns++
		if(mob.caught||mob.buttonjam||mob.addled||mob.freeze||mob.imitated||mob.paralysed)return
		if(mob.imitation)for(var/mob/M in world)if(mob.imitation==M)
			if(mob.moving||mob.resting||mob.freeze||M.freeze)return
			M.moving=0
			for(var/obj/imitationt/T in world)if(T.owner==mob)step(T,WEST)
			step(mob,WEST)
			step(M,WEST)
			mob.dir=mob.shadowdir
			M.dir=M.shadowdir
		else
			if(mob.confused)
				mob.dir=EAST
				if(mob.cloned)for(var/mob/Clone/clone/M in oview(4))if(M.cloneowner==mob)step(M,EAST)
				step(mob,EAST)
			else
				if(mob.spidering)
					var/T=mob.dir
					..()
					mob.dir=T
					return
				mob.dir=WEST
				if(mob.cloned)for(var/mob/Clone/clone/M in oview(4))if(M.cloneowner==mob)step(M,WEST)
				..()
	Northwest()return
	Northeast()return
	Southwest()return
	Southeast()return
mob/proc
	Northwest()
		var/G=pick(NORTH,WEST)
		var/T
		if(G==NORTH)T=WEST
		else T=NORTH
		for(var/atom/M in get_step(src,G))if(density)
			step(src,T)
			return
		step(src,G)
	Northeast()
		var/G=pick(NORTH,EAST)
		var/T
		if(G==NORTH)T=EAST
		else T=NORTH
		for(var/atom/M in get_step(src,G))if(density)
			step(src,T)
			return
		step(src,G)
	Southwest()
		var/G=pick(SOUTH,WEST)
		var/T
		if(G==SOUTH)T=WEST
		else T=SOUTH
		for(var/atom/M in get_step(src,G))if(density)
			step(src,T)
			return
		step(src,G)
	Southeast()
		var/G=pick(SOUTH,EAST)
		var/T
		if(G==SOUTH)T=EAST
		else T=SOUTH
		for(var/atom/M in get_step(src,G))if(density)
			step(src,T)
			return
		step(src,G)
proc
	realnum(num=0)
		if(!isnum(num)) return 0
		var/num_text = "[num]"
		var/newNum = ""
		var/e_loc = findtext(num_text,"e")
		if(!e_loc) return num
		var/num_1 = copytext(num_text,1,e_loc)
		var/num_2 = copytext(num_text,e_loc+2,length(num_text)+1)
		var/newNum_1 = text2num(num_1)
		var/newNum_2 = text2num(num_2)
		var/multiply = ""
		for(var/loop = 1 to newNum_2)
			multiply += "0"
		multiply = text2num("1[multiply]")
		newNum = num2text(newNum_1*multiply,newNum_2+1)
		return newNum

