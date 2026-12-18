		Tsukiyomi()
			if(sharingan < 5)
				src<<"<b>Without the Mangekyou Sharingan active, this jutsu can not be used."
				return
			prejutsu()
			if(seals||cdelay1||swim||paralysed||dead||resting||addled||busy||imitated||moving)return
			handseals(140,100)
			if(!sealpass)return
			cdelay1=1
			range(8)<<"<b><font color=red>[src]: Tsukiyomi!"
			spawn(250)blind+=0
			for(var/obj/jutsu/uchiha/Tsukiyomi/M in src)M.overlays+='timer.dmi'
			var/sdelay=1200
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/uchiha/Tsukiyomi/M in src)M.overlays-='timer.dmi'
				cdelay1=0
			var/K=new/obj/tsukuyomi(loc)
			K:owner=src
			step(K,dir)
			step(K,dir)
			step(K,dir)
			step(K,dir)
			step(K,dir)
			step(K,dir)
			step(K,dir)
			step(K,dir)
			K:loc=locate(0,0,0)

obj
	tsukuyomi
		density=1
		rundelay=0
		New()spawn(250)del src
		Bump(A)
			..()
			if(ismob(A))
				if(A==owner||owner:village==A:village&&!A:pktoggle&&!owner:pktoggle&&owner:village!="None")
					loc=A:loc
					return
				loc=locate(0,0,0)
				A:freeze=1
				owner:freeze=1
				A:paralysed=1
				owner:paralysed=1
				A:busy="tsukuyomi"
				owner:busy="tsukuyomi"
				A:tsuku(90,owner)
				spawn(100)
					A:freeze=0
					owner:freeze=0
					if(A:paralysed&&owner:paralysed)
						var/damage=round(owner:con*3)-(round(A:def/3))+rand(20,30)
						A:clothingboosts(owner)
						damage=(damage*A:variable)+A:variable2
						if(owner:village=="Leaf"&&leafpriority=="Aggressiveness"||owner:village=="Sand"&&sandpriority=="Aggressiveness"||owner:village=="Sound"&&soundpriority=="Aggressiveness")damage=round(damage*1.15)
						if(owner:skillconcentrate)damage=round(damage*(1.11+(0.03*(owner:skillconcentrate-1))))
						if(damage<1)damage=1
						A:hp -= damage
						A:death(owner)
					A:busy=null
					owner:busy=null
					A:paralysed=0
					owner:paralysed=0
			if(istype(A,/turf/))
				loc=A:loc
				return
			if(istype(A,/obj/))
				loc=A:loc
				return
		Move()
			moving=0
			..()
			moving=0

mob/proc
	tsuku(var/tz,var/M)
		if(client)
			client.perspective=EYE_PERSPECTIVE
			client.eye=locate(18,103,1)
		M:client.perspective=EYE_PERSPECTIVE
		M:client.eye=locate(18,102,1)
		var/K = new/obj/himage(locate(18,103,1))
		K:owner=src
		K:overlays+=overlays
		K:icon=icon
		K:dir=SOUTH
		var/K1 = new/obj/himage(locate(18,103,1))
		K1:owner=M
		K1:overlays+=M:overlays
		K1:icon=M:icon
		K1:pixel_y=-20
		K1:dir=NORTH
		var/K2 = new/obj/himage(locate(18,103,1))
		K2:owner=M
		K2:overlays+=M:overlays
		K2:icon=M:icon
		K2:pixel_x=-20
		K2:dir=EAST
		var/K3 = new/obj/himage(locate(18,103,1))
		K2:owner=M
		K3:overlays+=M:overlays
		K3:icon=M:icon
		K3:pixel_x=20
		K3:dir=WEST
		viewed=1
		var/looptimes=0
		spawn(1)
			loop
				if(looptimes<7)
					flick("attack",K1)
					spawn(4)
						flick("attack",K2)
						spawn(4)
							flick("attack",K3)
							spawn(4)
								looptimes++
								goto loop
		spawn(tz)
			if(src)
				if(src.client)
					client.perspective=MOB_PERSPECTIVE
					client.eye=client.mob
			M:client.perspective=MOB_PERSPECTIVE
			M:client.eye=M:client.mob
			viewed=0
			del K
			del K1
			del K2