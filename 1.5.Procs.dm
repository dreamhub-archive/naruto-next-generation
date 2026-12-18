q/*mob/verb/newstats()
	str=10
	maxhp=100
	maxcha=50
	def=10
	agi=10
	vit=10
	pow=10
	con=10
	level=1
	maxexp=8
	exp=0
	var/newstr=input("str?") as num
	var/newvit=input("vit?") as num
	var/newdef=input("def?") as num
	var/newagi=input("agi?") as num
	var/newpow=input("pow?") as num
	var/newcon=input("con?") as num
	newstr=newstr-10
	newvit=newvit-10
	newdef=newdef-10
	newagi=newagi-10
	newpow=newpow-10
	newcon=newcon-10
	loop
		if(0<newstr)
			newstr--
			strexp=100
			strexp()
			goto loop
	loop2
		if(0<newvit)
			newvit--
			vitexp=100
			vitexp()
			goto loop2
	loop3
		if(0<newdef)
			newdef--
			defexp=100
			defexp()
			goto loop3
	loop4
		if(0<newagi)
			newagi--
			agiexp=100
			agiexp()
			goto loop4
	loop5
		if(0<newpow)
			newpow--
			powexp=100
			powexp()
			goto loop5
	loop6
		if(0<newcon)
			newcon--
			conexp=100
			conexp()
			goto loop6*/
atom/movable/var/level_cap =250

mob/proc
	deathview(var/tz)
		if(headgear==/obj/sunglasses)
			range(8)<<"<b>[src] is uneffected by the death viewing technique!"
			return
		else
			range(8)<<"<b>[src] has been caught in a death viewing technique!"
			if(client)
				client.perspective=EYE_PERSPECTIVE
				client.eye=locate(18,74,1)
				var/K=new/obj/deadbody(locate(18,74,1))
				K:overlays+=overlays
				K:icon=icon
				spawn(tz)
					client.perspective=MOB_PERSPECTIVE
					client.eye=client.mob
					del K
			else
				freeze=1
				spawn(tz)freeze=0
	intensedown()
		loop
			spawn(70)
				if(intense>=1)
					var/T=0
					for(var/mob/M in oview(8))if(village==M.village&&!M.pktoggle&&!pktoggle&&M.village!="None")T=1
					if(T==0)
						intense=0
						overlay()
				goto loop
	rundown()
		loop
			var/T=delay
			if(running)T++
			else T+=2
			if(T<=1)T=2
			spawn(T)
				if(runstep>0)runstep--
				if(running&&runstep<4)
					icon_state=null
					running=0
					if(fullbody==/obj/stealthsuit)invisibility-=2
				goto loop
	ryorefreshloop()
		loop
			ryorefresh()
			spawn(150)goto loop
	attack()
		if(!intense&&weapon)
			intense=1
			overlay()
			return
		prejutsu()
		if(attacking||paralysed||dead||swim||meditating||resting)return
		if(energy<=10)
			usr<<output("<b>You need to catch your breath!","infobox")
			attacking=1
			spawn(30)attacking=0
			return
		if(busy=="rasengan")
			view(8)<<output("<font color=aqua><b>[usr]: Rasengan!","infobox")
			busy="rasenganhit"
			buttonjam=1
			stepup(4)
			spawn(4)
				buttonjam=0
				busy=null
				overlays-=/obj/rasengan
			return
		attacking=1
		for(var/obj/tree/M in get_step(src,dir))
			flick("attack",usr)
			new/obj/hit(M.loc)
			if(prob(23))strexp()
			if(prob(23))stepback(1)
			var/g=100-vit
			if(g<1)g=1
			energy-=round(g/rand(3,7)+rand(1,5))
			if(energy<0)energy=0
			spawn(10)attacking=0
			return
		for(var/obj/log2/M in get_step(src,dir))
			flick("attack",usr)
			new/obj/hit(M.loc)
			if(prob(30))strexp()
			if(prob(25))stepback(1)
			var/g=100-vit
			if(g<1)g=1
			energy-=round(g/rand(3,7)+rand(1,3))
			if(energy<0)energy=0
			spawn(10)attacking=0
			return
		for(var/obj/Str_Dummy/M in get_step(src,dir))
			flick("attack",usr)
			flick("attacked",M)
			new/obj/hit(M.loc)
			if(prob(99999999999999999900000))strexp()
			spawn(100)attacking=0
		for(var/obj/Pow_Dummy/M in get_step(src,dir))
			flick("attack",usr)
			flick("attacked",M)
			new/obj/hit(M.loc)
			if(prob(99999999999999999900000))powexp()
			spawn(0)attacking=0
		for(var/obj/Def_Dummy/M in get_step(src,dir))
			flick("attack",usr)
			flick("attacked",M)
			new/obj/hit(M.loc)
			if(prob(99999999999999999900000))defexp()
			spawn(0)attacking=0
		for(var/obj/Con_Dummy/M in get_step(src,dir))
			flick("attack",usr)
			flick("attacked",M)
			new/obj/hit(M.loc)
			if(prob(99999999999999999900000))conexp()
			spawn(0)attacking=0
		for(var/obj/Vit_Dummy/M in get_step(src,dir))
			flick("attack",usr)
			flick("attacked",M)
			new/obj/hit(M.loc)
			if(prob(99999999999999999900000))vitexp()
			spawn(0)attacking=0
		for(var/obj/Agi_Dummy/M in get_step(src,dir))
			flick("attack",usr)
			flick("attacked",M)
			new/obj/hit(M.loc)
			if(prob(99999999999999999900000))agiexp()
			spawn(0)attacking=0
		for(var/obj/Super_Dummy/M in get_step(src,dir))
			flick("attack",usr)
			flick("attacked",M)
			new/obj/hit(M.loc)
			if(prob(25))strexp()
			if(prob(25))powexp()
			spawn(5)attacking=0
			return
		for(var/obj/dummy/M in get_step(src,dir))if(intut==6)
			new/obj/hit(M.loc)
			flick("attack",usr)
			usr<<"[usr] collapses the dummy!"
			flick("destroy",M)
			intut=7
			spawn(10)attacking=0
			return
		var/T=dir
		for(var/mob/M in get_step(src,dir))goto dirchose
		if(dir==NORTH)
			for(var/mob/M in get_step(src,NORTHEAST))
				T=NORTHEAST
				goto dirchose
			for(var/mob/M in get_step(src,NORTHWEST))
				T=NORTHWEST
				goto dirchose
		if(dir==SOUTH)
			for(var/mob/M in get_step(src,SOUTHEAST))
				T=SOUTHEAST
				goto dirchose
			for(var/mob/M in get_step(src,SOUTHWEST))
				T=SOUTHWEST
				goto dirchose
		if(dir==EAST)
			for(var/mob/M in get_step(src,NORTHEAST))
				T=NORTHEAST
				goto dirchose
			for(var/mob/M in get_step(src,SOUTHEAST))
				T=SOUTHEAST
				goto dirchose
		if(dir==WEST)
			for(var/mob/M in get_step(src,SOUTHWEST))
				T=SOUTHWEST
				goto dirchose
			for(var/mob/M in get_step(src,NORTHWEST))T=NORTHWEST
		dirchose
		if(usr.weapon==/obj/gourd)
			new/obj/sandfist(get_step(src,T))
			spawn(1)
				for(var/mob/M in get_step(src,T))
					if(M.isiron)continue
					if(inchunin!=4)if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")continue
					var/damage=round(pow/3-M.def/6+rand(7,14))
					M.clothingboosts(src)
					damage=(damage*M.variable)+M.variable2
					if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
					if(skillpowplus)damage=round(damage*(1.11+(0.03*(skillpowplus-1))))
					if(damage<1)damage=1
					if(M.pines)
						if(M.pines==2)
							hp-=damage
							new/obj/deflect(M.loc)
							death(M)
							break
						if(M.pines==3)
							hp-=damage*2
							new/obj/deflect(M.loc)
							death(M)
							break
						damage=0
					if(M.shield)damage=0
					if(M.sandshield)
						damage=0
						M.cha-=rand(1,8)
						if(M.cha<=0)
							M.cha=0
							M<<output("You have ran out of chakra!","infobox")
							M.shelloff()
					M.hp-=damage
					if(M.npc==0)if(prob(33))if(damage>=5)powexp()
					if(prob(33))if(damage>=5)M.defexp()
					M.punchanimation()
					new/obj/hit(M.loc)
					M.death(usr)
				var/delay=10
				if(byakugan||sharingan>=2)delay-=3
				spawn(delay)attacking=0
		else
			flick("attack",usr)
			for(var/mob/M in get_step(src,T))
				if(M.isiron)continue
				if(inchunin!=4)if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")continue
				var/hitrate=round(70+(agi/2)+level)-M.level-M.agi/2
				var/critrate=round(hitrate/20)+1
				if(skillconcentrate)critrate+=4+skillconcentrate
				if(M.sharingan)
					hitrate-=30
					if(M.sharingan==2)hitrate-=20
					if(M.sharingan==4)hitrate-=20
					if(M.sharingan==5)hitrate-=100
				if(M.shirt==/obj/leafunderup)hitrate+=10
				if(hitrate<60&&headgear==/obj/glasses)hitrate+=15
				if(M.headgear)critrate-=2
				if(critrate>15)critrate=15
				if(M.headgear==/obj/combathelmet)critrate=0
				if(hitrate<5)hitrate=5
				if(hitrate>95)hitrate=95
				if(byakugan)critrate+=3
				if(byakugan>=3||sharingan)
					hitrate=100
					critrate+=3
				var/random=rand(0,100)
				if(hitrate<=random)
					faceme(M)
					M.stepback(1)
				for(var/mob/G in get_step(usr,T))if(G==M)
					var/C=0
					random=rand(0,100)
					if(critrate>random)C=1
					var/damage=round(str/3)+wdmg-(round(M.def/3))+rand(4,9)
					if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
					if(C)damage=round(str)-(round(M.def/3))+wdmg
					M.clothingboosts(src,1)
					damage=(damage*M.variable)+M.variable2
					if(weapon==/obj/boxinggloves)damage=damage/2
					var/S=energy+200
					if(S>100)S=100
					damage=round((S*damage)/100)
					if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
					if(damage<1)damage=1
					if(byakugan)damage+=rand(4,8)
					if(M.pines)
						if(M.pines==2)
							hp-=damage
							new/obj/deflect(M.loc)
							death(M)
							break
						if(M.pines==3)
							hp-=damage*2
							new/obj/deflect(M.loc)
							death(M)
							break
						damage=0
					if(M.shield)damage=0
					if(M.sandshield)
						damage=0
						M.cha-=rand(1,8)
						if(M.cha<=0)
							M.cha=0
							M<<output("You have ran out of chakra!","infobox")
							M.shelloff()
					M.hp-=damage
					if(!M.intut&&!intut)
						for(var/obj/Safe_Zone/M2 in loc)goto zkip
						if(M.npc==0)if(prob(33))if(damage>=5)strexp()
						if(prob(33))if(damage>=5)M.defexp()
					zkip
					M.punchanimation()
					new/obj/hit(M.loc)
					if(C)
						faceme(M)
						M.stepback(1)
						new/obj/crater(M.loc)
					if(byakugan)
						faceme(M)
						M.stepback(1)
						M.cha-=round(damage/5)
						if(byakugan>1)M.cha-=round(damage/5)
						if(M.cha<0)M.cha=0
					M.death(usr)
			var/delay=10
			if(byakugan||sharingan>=2)delay-=3
			spawn(delay)attacking=0
	throw_()
		hengeback()
		cloakoff()
		if(subinvis)
			subinvis=0
			invisibility=2
		if(!intense&&weapon)
			intense=1
			overlay()
			return
		if(ingenin==4)
			if(swim||dead||paralysed||meditating||resting||attacking)return
			flick("attack",usr)
			var/L=new/obj/eKunai(loc)
			attacking=1
			L:owner=usr
			walk(L,dir)
			spawn(8)attacking=0
			spawn(50)if(L)del L
		else
			if(swim||dead||paralysed||resting||attacking)return
			if(kstoggle=="Kunai"&&jutsutoggle&&clan=="Spider")
				if(cha<2)return
				cha-=2
				jutsulevelup(5,clanskill2,3)
				var/BL=clanskill2
				clanskill2+=variable
				if(BL<200&&clanskill2>=200)src<<output("<font size=2><b><font color=lime>Your golden spider kunais are now level 2! You can now use them as fast as regular kunais!","infobox")
				if(BL<300&&clanskill2>=300)src<<output("<font size=2><b><font color=lime>You have mastered your golden spider kunais! They now deal more damage!","infobox")
				var/L=new/obj/breakable/Golden_Spider_Kunai(loc)
				attacking=1
				flick("attack",usr)
				L:owner=usr
				walk(L,dir)
				if(clanskill2>=200)spawn(13)attacking=0
				else spawn(18)attacking=0
				spawn(50)if(L)del L
				goto stop
			if(kstoggle=="Shuriken"&&jutsutoggle&&clan=="Sand")
				if(cha<2)return
				cha-=2
				jutsulevelup(5,clanskill1,3)
				var/BL=clanskill1
				clanskill1+=variable
				if(BL<200&&clanskill1>=200)src<<output("<font size=2><b><font color=lime>Your sand shurikens are now level 2! You can now use them faster than normal shurikens!","infobox")
				if(BL<300&&clanskill1>=300)src<<output("<font size=2><b><font color=lime>You have mastered your sand shurikens! You now shoot two at once!","infobox")
				var/R=dir
				var/L=new/obj/breakable/Sand_Shuriken(loc)
				attacking=1
				L:owner=usr
				walk(L,R)
				spawn(2)if(clanskill1>=300)
					var/L2=new/obj/breakable/Sand_Shuriken(loc)
					L2:owner=usr
					walk(L2,R)
				if(clanskill2>=200)spawn(8)attacking=0
				else spawn(13)attacking=0
				spawn(50)if(L)del L
				goto stop
			if(kstoggle=="Shuriken"&&jutsutoggle)
				if(cha<2)return
				cha-=2
				jutsulevelup(5,villskill1,3)
				var/BL=villskill1
				villskill1+=variable
				if(BL<200&&villskill1>=200)src<<output("<font size=2><b><font color=lime>Your lighting shurikens are now level 2! You can now use them faster than normal shurikens!","infobox")
				if(BL<300&&villskill1>=300)src<<output("<font size=2><b><font color=lime>You have mastered your lighting shurikens! You now shoot two at once!","infobox")
				var/R=dir
				var/L=new/obj/breakable/Lightning_Shuriken(loc)
				attacking=1
				L:owner=usr
				walk(L,R)
				spawn(2)if(villskill1>=300)
					var/L2=new/obj/breakable/Lightning_Shuriken(loc)
					L2:owner=usr
					walk(L2,R)
				if(villskill1>=200)spawn(8)attacking=0
				else spawn(13)attacking=0
				spawn(50)if(L)del L
				goto stop
			if(weap3>=1)
				weap3--
				if(kstoggle=="Kunai")weap3--
				if(weap3<=0)
					usr<<output("<b>Your first weaponry pack has ran out!","infobox")
					weap3=0
					weapmax3=0
			else
				if(weap2>=1)
					weap2--
					if(kstoggle=="Kunai")weap2--
					if(weap2<=0)
						usr<<output("<b>Your second weaponry pack has ran out!","infobox")
						weap2=0
						weapmax2=0
				else
					if(weap1>=1)
						weap1--
						if(kstoggle=="Kunai")weap1--
						if(weap1<=0)
							usr<<output("<b>Your last weaponry pack has ran out!","infobox")
							weap1=0
							weapmax1=0
					else
						usr<<output("<b>You ran out of weaponry!","infobox")
						return
			flick("attack",usr)
			if(kstoggle=="Shuriken")
				var/L=new/obj/breakable/Shuriken(loc)
				attacking=1
				L:owner=usr
				walk(L,dir)
				spawn(20)attacking=0
				spawn(50)if(L)del L
			else
				var/L=new/obj/breakable/Kunai(loc)
				attacking=1
				L:owner=usr
				walk(L,dir)
				spawn(13)attacking=0
				spawn(50)if(L)del L
			stop
	rest()
		if(resting)
			src<<output("<b>You stop resting and got up!","infobox")
			resting=0
			freeze=0
			overlays-=/obj/sleep
			icon_state=""
			see_invisible+=3
			sight-=SEE_SELF
			if(see_invisible>3)see_invisible=3
			return
		if(imitation||imitated||swim||henge||dead||meditating||paralysed||caught||moving||buttonjam||freeze||paralysed)
			src<<output("<b>You can not do that at the moment!","worldbox")
			return
		var/bed=0
		for(var/turf/InsideKonoha/bed11/G in locate(x,y,z))bed=1
		for(var/turf/InsideKonoha/bed22/G in locate(x,y,z))bed=1
		if(!bed)
			src<<output("<b>You sit down and began resting!","infobox")
			icon_state="rest"
			resting=1
			freeze=1
		else
			src<<output("<b>You close your eyes and start sleeping!","infobox")
			dir=SOUTH
			overlays+=/obj/sleep
			resting=2
			freeze=1
			sight+=SEE_SELF
			see_invisible-=3
	hide()
		if(!cloaking)
			if(moving||dead||addled||freeze||buttonjam||busy)return
			if(shirt==/obj/narutosjacket)
				usr<<"<b>Your bright colored jacket makes it impossible for you to hide!"
				return
			for(var/mob/M in oview(8))if(!intut&&M.village!=village||!intut&&M.village=="None")
				usr<<output("<b>You can not cloak here! It is too dangerous!","infobox")
				return
			busy="cloaking"
			usr<<output("<b>You are now preparing your cloaking! Do not move for 5 seconds!","infobox")
			var/X=loc
			var/Y=hp
			sleep(10)
			if(hp<Y||X!=loc)
				usr<<output("<b>You have been interupted!","infobox")
				busy=null
				return
			usr<<output("<b>20/100","infobox")
			sleep(10)
			if(hp<Y||X!=loc)
				usr<<output("<b>You have been interupted!","infobox")
				busy=null
				return
			usr<<output("<b>40/100","infobox")
			sleep(10)
			if(hp<Y||X!=loc)
				usr<<output("<b>You have been interupted!","infobox")
				busy=null
				return
			usr<<output("<b>60/100","infobox")
			sleep(10)
			if(hp<Y||X!=loc)
				usr<<output("<b>You have been interupted!","infobox")
				busy=null
				return
			usr<<output("<b>80/100","infobox")
			sleep(10)
			if(hp<Y||X!=loc)
				usr<<output("<b>You have been interupted!","infobox")
				busy=null
				return
			usr<<output("<b>100/100","infobox")
			usr<<output("<b>You have started cloaking.","infobox")
			new/obj/cloakingstart(loc)
			freeze=1
			sleep(5)
			freeze=0
			invisibility=10
			cloaking=1
			busy=null
		else
			new/obj/cloakingend(loc)
			invisibility=2
			cloaking=0
	confusion(var/time)
		confused=1
		spawn(time)confused=0
	skilltree()
		if(initialized)
			if(client.eye==client.mob)
				client.perspective=EYE_PERSPECTIVE
				client.eye=locate(60,9,1)
				if(!skillclanjutsu1)
					client.screen+=new/obj/skilldark/clanskill2
					client.screen+=new/obj/skilldark/villskill1
				if(!skillclanjutsu2)client.screen+=new/obj/skilldark/villskill2
				if(!skillvilljutsu2)client.screen+=new/obj/skilldark/clanskill3
				if(!skillclanjutsu3)client.screen+=new/obj/skilldark/clanskill4
				if(!skillclanjutsu4)
					client.screen+=new/obj/skilldark/custjutsu
					client.screen+=new/obj/skilldark/villskill3
				if(!skillvilljutsu3)client.screen+=new/obj/skilldark/clanskill5
				if(!skillclanjutsu5)
					client.screen+=new/obj/skilldark/clanskill6
					client.screen+=new/obj/skilldark/villskill4
				if(!skillstrplus)client.screen+=new/obj/skilldark/hpplus
				if(!skillpowplus)client.screen+=new/obj/skilldark/chaplus
				if(!skillhealthplus)client.screen+=new/obj/skilldark/laststand
				if(!skillchakraplus||!skillhealthplus)client.screen+=new/obj/skilldark/rapidregen
				if(!skilllaststand||!skillhardworker)client.screen+=new/obj/skilldark/willpower
				if(!skillspeedmast||!skillhardworker)client.screen+=new/obj/skilldark/handmast
				if(!skillmoveplus)
					client.screen+=new/obj/skilldark/speedmast
					client.screen+=new/obj/skilldark/hidemast
				if(!skillhidemast||subl<300)client.screen+=new/obj/skilldark/submast
				if(!skillconcentrate)client.screen+=new/obj/skilldark/moveplus
				skilllevel()
			else
				for(var/obj/skilldark/T in client.screen)del T
				client.perspective=MOB_PERSPECTIVE
				client.eye=client.mob
	jailtime()
		loc=locate(rand(534,553),rand(186,200),1)
		src<<"<b>You are jailed. You will be free after [jailtime] seconds."
		loop
			if(jailtime>0)
				jailtime-=1
				spawn(10)goto loop
			else
				src<<"<b>Your time is up. You are brought to a safe zone."
				var/list/K=list()
				if(village=="Leaf")for(var/obj/Spawn_Point/leaf/M in world)K+=M
				if(village=="Sand")for(var/obj/Spawn_Point/sand/M in world)K+=M
				if(village=="Akatsuki")for(var/obj/Spawn_Point/missing/M in world)K+=M
				if(village=="Taka")for(var/obj/Spawn_Point/missing/M in world)K+=M
				if(village=="Sound")for(var/obj/Spawn_Point/sound/M in world)K+=M
				if(village=="None")for(var/obj/Spawn_Point/missing/M in world)K+=M
				var/S=pick(K)
				loc=S:loc
	muteproc()
		src<<"<b>You are muted. You will be unmuted after [muted] seconds."
		loop
			if(muted>0)
				muted-=1
				spawn(10)goto loop
			else world<<output("<b><font color=white>[src]<font color=red> has been unmuted because his time was up.","worldbox")
	skilllevel()
		for(var/obj/skilllevel/M in client.screen)del M
		var/A1=new/obj/skilllevel/clanskill2
		var/A2=new/obj/skilllevel/villskill1
		var/A3=new/obj/skilllevel/villskill2
		var/A4=new/obj/skilllevel/clanskill3
		var/A5=new/obj/skilllevel/clanskill4
		var/A6=new/obj/skilllevel/custjutsu
		var/A7=new/obj/skilllevel/villskill3
		var/A8=new/obj/skilllevel/clanskill5
		var/A9=new/obj/skilllevel/clanskill6
		var/B1=new/obj/skilllevel/villskill4
		var/B2=new/obj/skilllevel/hpplus
		var/B3=new/obj/skilllevel/chaplus
		var/B4=new/obj/skilllevel/laststand
		var/B5=new/obj/skilllevel/rapidregen
		var/B6=new/obj/skilllevel/willpower
		var/B7=new/obj/skilllevel/handmast
		var/B8=new/obj/skilllevel/speedmast
		var/B9=new/obj/skilllevel/moveplus
		var/C1=new/obj/skilllevel/submast
		var/C2=new/obj/skilllevel/clanskill1
		var/C3=new/obj/skilllevel/strplus
		var/C4=new/obj/skilllevel/powplus
		var/C5=new/obj/skilllevel/concentrate
		var/C6=new/obj/skilllevel/weapmast
		var/C7=new/obj/skilllevel/revenge
		var/C8=new/obj/skilllevel/hidemast
		var/C9=new/obj/skilllevel/hardworker
		A6:icon_state="[skillcustjutsu]"
		B2:icon_state="[skillhealthplus]"
		B3:icon_state="[skillchakraplus]"
		B4:icon_state="[skilllaststand]"
		B5:icon_state="[skillrapidregen]"
		B6:icon_state="[skillwillpower]"
		B7:icon_state="[skillhandmast]"
		B8:icon_state="[skillspeedmast]"
		B9:icon_state="[skillmoveplus]"
		C1:icon_state="[skillsubmast]"
		C3:icon_state="[skillstrplus]"
		C4:icon_state="[skillpowplus]"
		C5:icon_state="[skillconcentrate]"
		C6:icon_state="[skillweapmast]"
		C7:icon_state="[skillrevenge]"
		C8:icon_state="[skillhidemast]"
		C9:icon_state="[skillhardworker]"
		if(skillhealthplus==4)B2:icon_state="8"
		if(skillchakraplus==4)B3:icon_state="8"
		if(skilllaststand)B4:icon_state="8"
		if(skillrapidregen==4)B5:icon_state="8"
		if(skillwillpower==4)B6:icon_state="8"
		if(skillhandmast==3)B7:icon_state="8"
		if(skillspeedmast==4)B8:icon_state="8"
		if(skillmoveplus==4)B9:icon_state="8"
		if(skillsubmast)C1:icon_state="8"
		if(skillweapmast)C6:icon_state="8"
		if(skillrevenge)C7:icon_state="8"
		if(skillhidemast==3)C8:icon_state="8"
		if(skillhardworker==4)C9:icon_state="8"
		switch(clanskill1)
			if(100 to 200)C2:icon_state="1"
			if(200 to 300)C2:icon_state="2"
			if(300 to 400)C2:icon_state="3"
			else C2:icon_state="0"
		if(clanskill1>=1000)C2:icon_state="8"
		switch(clanskill2)
			if(100 to 200)A1:icon_state="1"
			if(200 to 300)A1:icon_state="2"
			if(300 to 400)A1:icon_state="3"
			else A1:icon_state="0"
		if(clanskill2>=1000)A1:icon_state="8"
		switch(villskill1)
			if(100 to 200)A2:icon_state="1"
			if(200 to 300)A2:icon_state="2"
			if(300 to 400)A2:icon_state="3"
			else A2:icon_state="0"
		if(villskill1>=1000)A2:icon_state="8"
		switch(villskill2)
			if(100 to 200)A3:icon_state="1"
			if(200 to 300)A3:icon_state="2"
			if(300 to 400)A3:icon_state="3"
			else A3:icon_state="0"
		if(villskill2>=1000)A3:icon_state="8"
		switch(clanskill3)
			if(100 to 200)A4:icon_state="1"
			if(200 to 300)A4:icon_state="2"
			if(300 to 400)A4:icon_state="3"
			if(400 to 500)A4:icon_state="4"
			else A4:icon_state="0"
		if(clanskill3>=1000)A4:icon_state="8"
		switch(clanskill4)
			if(100 to 200)A5:icon_state="1"
			if(200 to 300)A5:icon_state="2"
			if(300 to 400)A5:icon_state="3"
			else A5:icon_state="0"
		if(clanskill4>=1000)A5:icon_state="8"
		switch(villskill3)
			if(100 to 200)A7:icon_state="1"
			if(200 to 300)A7:icon_state="2"
			if(300 to 400)A7:icon_state="3"
			else A7:icon_state="0"
		if(villskill3>=1000)A7:icon_state="8"
		switch(clanskill5)
			if(100 to 200)A8:icon_state="1"
			if(200 to 300)A8:icon_state="2"
			if(300 to 400)A8:icon_state="3"
			else A8:icon_state="0"
		if(clanskill5>=1000)A8:icon_state="8"
		switch(clanskill6)
			if(100 to 200)A9:icon_state="1"
			if(200 to 300)A9:icon_state="2"
			if(300 to 400)A9:icon_state="3"
			else A9:icon_state="0"
		if(clanskill6>=1000)A9:icon_state="8"
		switch(villskill4)
			if(100 to 200)B1:icon_state="1"
			if(200 to 300)B1:icon_state="2"
			if(300 to 400)B1:icon_state="3"
			else B1:icon_state="0"
		if(villskill4>=1000)B1:icon_state="8"
		client.screen+=A1
		client.screen+=A2
		client.screen+=A3
		client.screen+=A4
		client.screen+=A5
		client.screen+=A6
		client.screen+=A7
		client.screen+=A8
		client.screen+=A9
		client.screen+=B1
		client.screen+=B2
		client.screen+=B3
		client.screen+=B4
		client.screen+=B5
		client.screen+=B6
		client.screen+=B7
		client.screen+=B8
		client.screen+=B9
		client.screen+=C1
		client.screen+=C2
		client.screen+=C3
		client.screen+=C4
		client.screen+=C5
		client.screen+=C6
		client.screen+=C7
		client.screen+=C8
		client.screen+=C9
	death(mob/M,bury=0)
		if(isiron)return
		if(maxbounty<bounty)maxbounty=bounty
		if(intut==16)
			tutdeath()
			return
		weboff()
		if(istype(src,/mob/Kid))
			if(M.mission=="Babysitting (D Rank)")
				if(M.savedloc)M.loc=M.savedloc
				M.missionfail("Babysitting","D")
				return
		if(isanimal)
			deathanimal(M)
			return
		if(running)
			icon_state=""
			running=0
			if(fullbody==/obj/stealthsuit)invisibility-=2
			runstep=0
		if(npc||ingenin||jailtime||intut||inchunin>0&&inchunin<4||worldpeace)hp=maxhp
		for(var/obj/Safe_Zone/M2 in loc)hp=maxhp
		if(!src||!M||dead||npc||ingenin||intut)return
		if(clone||istype(src,/mob/Clone/sandclone)&&hp<=0)del src
		cloakoff()
		hengeback()
		if(resting==2)hp=0
		breakresting()
		if(hp>0&&hp<maxhp/20&&clan=="Uchiha"&&!skillclanjutsu1)
			src<<output("<b>You have awakened your Sharingan!","infobox")
			new/obj/jutsu/uchiha/Sharingan1(src)
			skillclanjutsu1=1
			clanskill1=100
		if(imitated)for(var/mob/M2 in world)if(M2.imitation==src&&M2!=M&&prob(20))shadowoff()
		if(paralysed)
			if(paraown)
				var/Z=100
				if(con>=30)Z-=25
				if(con>=50)Z-=25
				if(con>=70)Z-=25
				if(prob(Z))shadowparaoff()
			else
				for(var/mob/M1 in world)if(M1.paraown==src)
					var/Z=100
					if(M.con>=30)Z-=25
					if(M.con>=50)Z-=25
					if(M.con>=70)Z-=25
					if(prob(Z))shadowparaoff()
		if(hp<=0||swim)
			for(var/mob/ironsand/M2 in world)if(M2.owner==usr)del M2
			if(inchunin==4)
				M<<"<b>You've defeated [src]!"
				src<<"<b>You have been defeated by [M]!"
				for(var/obj/usable/Heaven_Scroll/M3 in src)
					M3.loc=loc
					range(16)<<"<b>[src] dropped a Heaven Scroll!"
				for(var/obj/usable/Earth_Scroll/M3 in src)
					M3.loc=loc
					range(16)<<"<b>[src] dropped a Earth Scroll!"
				if(skilllaststand&&!laststand)
					laststand()
					return
				hengeback()
				if(byakugan)
					client.removebyakugan()
					byakugan=0
				for(var/mob/Clone/clone/MT in world)if(MT.cloneowner==src)del MT
				for(var/mob/Clone/shadowclone/MT in world)if(MT.cloneowner==src)del MT
				for(var/obj/neckbind/MT in loc)del MT
				var/K=new/obj/deadbody(loc)
				var/B1=new/obj/bars/healthbar(K:loc)
				B1:barowner=K
				B1:copy(src)
				var/B2=new/obj/bars/chakrabar(K:loc)
				B2:barowner=K
				cha=0
				B2:copy(src)
				K:name=name
				K:overlays+=overlays
				K:icon=icon
				if(swim||smite||bury)del K
				if(bury)new/obj/buryend(loc)
				shadowoff()
				shadowsewingoff()
				shadowparaoff()
				dead=1
				density=0
				deathclean(1)
				if(village=="Leaf")loc=locate(238,345,1)
				if(village=="Sand")loc=locate(100,166,1)
				if(village=="Sound")loc=locate(383,48,1)
			else
				if(weedpick>0&&mission=="Missing-Nin Hideout (A Rank)")missionfail("Missing-Nin Hideout","A")
				for(var/obj/items/Captured_Boar/M2 in src)
					src<<"<b>The boar escaped!"
					del M2
				if(mission=="Marauding Leaf Village"||mission=="Marauding Sand Village"||mission=="Marauding Sound Village")
					if(weedpick)
						weedpick=0
						src<<"<b>You failed to defeat 3 villagers without getting defeated."
				for(var/obj/items/Full_Water_Container/M2 in src)
					src<<"<b>Your water container is empty again!"
					del M2
					new/obj/items/Empty_Water_Container(src)
				if(skilllaststand&&!laststand)
					laststand()
					return
				var/G=10+(skillwillpower*5)
				if(G>25)G=25
				if(prob(G)&&skillwillpower&&!willpower)
					willpower()
					return
				hengeback()
				if(byakugan)
					if(client)client.removebyakugan()
					byakugan=0
				for(var/mob/Clone/clone/MT in world)if(MT.cloneowner==src)del MT
				for(var/mob/Clone/shadowclone/MT in world)if(MT.cloneowner==src)del MT
				for(var/obj/neckbind/MT in loc)del MT
				var/K=new/obj/deadbody(loc)
				var/B1=new/obj/bars/healthbar(K:loc)
				B1:barowner=K
				B1:copy(src)
				var/B2=new/obj/bars/chakrabar(K:loc)
				B2:barowner=K
				cha=0
				B2:copy(src)
				K:name=name
				K:overlays+=overlays
				K:icon=icon
				if(swim||smite||bury)del K
				if(bury)new/obj/buryend(loc)
				shadowoff()
				shadowsewingoff()
				shadowparaoff()
				dead=1
				density=0
				defeatmessage(M)
				var/jailed=0
				if(pktoggle&&M.village==village)
					M.bounty+=100
					if(M.getbounty==0)M<<"<b><font color=red>You have collected [bounty] ryo. You can receive it at an contractor."
					else M<<"<b><font color=red>You have collected [bounty] ryo for a total of [bounty+M.getbounty]."
					M.getbounty+=bounty
					var/jailv=30
					loop
						if(bounty>400)
							if(jailv<120)
								jailv++
								bounty-=400
								goto loop
							else goto secondloop
						else goto done
					secondloop
						if(bounty>1500)
							if(jailv<1400)
								jailv++
								bounty-=1500
								goto loop
							else goto done
						else goto done
					done
					if(jailv)
						jailtime=jailv
						jailtime()
						jailed=1
					bounty=0
					for(var/mob/player/D in world)if(D.bountytarget==src&&D!=M)
						M.bountytarget=null
						M<<output("<b>Bounty Info: The bounty on [src] is off.","worldbox")
				if(level>=15&&M.level>=15)
					if(village==M.village&&M.pktoggle||M.village=="None"||M.village=="Akatsuki"||M.village!=village)
						if(rank=="Academy Student"||rank=="Genin"||rank=="Chunin")
							M<<"<font color=red>Bounty Info: You have gained [70*level] ryo on the price on your head."
							M.bounty+=70*level
							goto skippah
						if(rank=="Jounin"||rank=="ANBU")
							M<<"<font color=red>Bounty Info: You have gained [80*level] ryo on the price on your head."
							M.bounty+=80*level
							goto skippah
						if(rank=="Hokage"||rank=="Kazekage"||rank=="Sound Leader")
							M<<"<font color=red>Bounty Info: You have gained 250,000 ryo on the price on your head."
							M.bounty+=250000
							goto skippah
						if(M.village=="None"||M.village=="Akatsuki"|M.village=="Taka")if(bounty)
							var/F=round(bounty/6)
							M<<"<font color=red>Bounty Info: You have gained [F] ryo on the price on your head."
							M.bounty+=F
						else
							var/F=round(bounty/8)
							if(bounty)
								M<<"<font color=red>Bounty Info: You have gained [F] ryo on the price on your head."
								M.bounty+=F
						skippah
						if(M.bountytarget==src)
							M.bountytarget=null
							if(M.getbounty==0)M<<"<b><font color=red>You have collected [bounty] ryo. You can receive it at an contractor."
							else M<<"<b><font color=red>You have collected [bounty] ryo for a total of [bounty+M.getbounty]."
							M.getbounty+=bounty
							var/jailv=0
							if(village=="Leaf"&&!pktoggle||village=="Sand"&&!pktoggle||village=="Sound"&&!pktoggle)goto done
							if(village=="None")jailv=15
							if(village=="Akatsuki"||pktoggle)jailv=10
							if(village=="Taka"||pktoggle)jailv=30
							loop
								if(bounty>400)
									if(jailv<120)
										jailv++
										bounty-=400
										goto loop
									else goto secondloop
								else goto done
							secondloop
								if(bounty>1500)
									if(jailv<1400)
										jailv++
										bounty-=1500
										goto loop
									else goto done
								else goto done
							done
							if(jailv)
								jailtime=jailv
								jailtime()
								jailed=1
							for(var/mob/player/D in world)if(D.bountytarget==src&&D!=M)
								M.bountytarget=null
								M<<output("<b>Bounty Info: The bounty on [src] is off.","worldbox")
							bounty=0
					if(!jailed&&village=="None"&&village=="Akatsuki")
						jailtime=3
						jailtime()
						jailed=1
					if(!jailed&&rank=="Hokage"||rank=="Kazekage"||rank=="Sound Leader"|rank=="Akatsuki Leader"|rank=="Taka Leader"|rank=="Akatsuki")
						jailtime=5
						jailtime()
						jailed=1
					var/strc=0
					var/defc=0
					var/agic=0
					var/conc=0
					var/powc=0
					var/vitc=0
					if(M.str+10>str)defc+=50
					if(M.agi+10>agi)vitc+=50
					if(M.con+10>con)powc+=50
					if(M.pow+10>pow)conc+=50
					if(M.vit+10>vit)agic+=50
					if(M.def+10>def)strc+=50
					if(M.str<=str)defc+=50
					if(M.agi<=agi)vitc+=50
					if(M.con<=con)powc+=50
					if(M.pow<=pow)conc+=50
					if(M.vit<=vit)agic+=50
					if(M.def<=def)strc+=50
					if(M.str<=str+10)defc+=50
					if(M.agi<=agi+10)vitc+=50
					if(M.con<=con+10)powc+=50
					if(M.pow<=pow+10)conc+=50
					if(M.vit<=vit+10)agic+=50
					if(M.def<=def+10)strc+=50
					if(M.str<=str+30)defc+=50
					if(M.agi<=agi+30)vitc+=50
					if(M.con<=con+30)powc+=50
					if(M.pow<=pow+30)conc+=50
					if(M.vit<=vit+30)agic+=50
					if(M.def<=def+30)strc+=50
					var/T=0
					loop
						T=0
						if(strc>100)
							strc-=100
							M.strexp()
							T=1
						if(powc>100)
							powc-=100
							M.powexp()
							T=1
						if(vitc>100)
							vitc-=100
							M.vitexp()
							T=1
						if(defc>100)
							defc-=100
							M.defexp()
							T=1
						if(vitc>100)
							vitc-=100
							M.vitexp()
							T=1
						if(agic>100)
							agic-=100
							M.agiexp()
							T=1
						if(T)goto loop
					if(strc<=100)if(prob(strc))M.strexp()
					if(defc<=100)if(prob(defc))M.strexp()
					if(agic<=100)if(prob(agic))M.strexp()
					if(conc<=100)if(prob(conc))M.strexp()
					if(powc<=100)if(prob(powc))M.strexp()
					if(vitc<=100)if(prob(vitc))M.strexp()
				deaths++
				M.kills++
				if(istype(src,/mob/NPC/RandomNPC/roguedude))
					M.kills--
					M.weedpick++
					if(M.weedpick<30)M<<"<b>[30-M.weedpick] rogue shinobis left to defeat."
					else
						M<<"You have defeated 30 rogue shinnobis."
						M<<"You have completed the mission. Go to your Kage house to get your reward. Use your escaper to get back up,"
				if(M.mission=="Marauding Leaf Village (B Rank)"&&village=="Leaf"||M.mission=="Marauding Sand Village (B Rank)"&&village=="Sand"||M.mission=="Marauding Sound Village (B Rank)"&&village=="Sound"||M.mission=="Marauding Cloud Village (B Rank)"&&village=="Cloud")
					if(M.weedpick<3&&rank!="Academy Student")
						var/i=0
						if(village=="Leaf")for(var/obj/Leaf_Zone/F in loc)i=1
						if(village=="Sand")for(var/obj/Sand_Zone/F in loc)i=1
						if(village=="Sound")for(var/obj/Sound_Zone/F in loc)i=1
						if(village=="Cloud")for(var/obj/Cloud_Zone/F in loc)i=1
						if(i)
							M.weedpick++
							if(M.weedpick<3)M<<"<b>[3-M.weedpick] [village] shinobis left to defeat."
							else
								M<<"You have defeated 3 [village] shinnobis."
								M<<"You have completed the mission. Go to your Kage house without dying to get your reward."
				if(village==M.village&&M.pktoggle)
					M.pkkills++
					if(M.pkkills>=7&&M.village!="None"&&M.village!="Akatsuki"&&M.village!="Taka")
						for(var/mob/Z in world)if(Z.village==M.village)Z<<output("<b><font color=silver>Village Info: <font color=white>[M]<font color=silver>'s crimes of betrayal is now unforgivable. His status is now to kill on sight.","worldbox")
						M.village="None"
						M.tmpvillage="None"
						spawn()
							var/before=world.GetMedal("Traitor",M)
							if(!before)
								spawn()world.SetMedal("Traitor",M)
								world<<output("<b><font color=yellow>Medal Info: [M]([M.key]) has earned the Traitor medal!","worldbox")
						M.missingrank()
						M.bounty+=5000
						M<<"<b>You have been kicked out of your village and is now a [rank]! You have also gained a 5000 dollar price on your head!"
				M.missingrank()
				if(M.kills==100)
					world.SetMedal("Professional Killer",M)
					world<<output("<b><font color=yellow>Medal Info: [M]([M.key]) has earned the Professional Killer medal!","worldbox")
				for(var/mob/player/T in oview(8))if(T.village!="None"&&T.skillrevenge&&!T.revenging)T.revenging()
				for(var/mob/player/T in oview(8))if(T.clan=="Uchiha"&&T.village=="Leaf"&&T.village==village)if(!T.skillclanjutsu1)
					T<<output("<b>You have awakened your Sharingan!","infobox")
					new/obj/jutsu/uchiha/Sharingan1(T)
					T.skillclanjutsu1=1
				if(!jailed)
					invisibility=10
					spawn(50)deathclean()
				else deathclean(2)
	deathanimal(mob/M)
		if(npc)
			hp=maxhp
			stepup(3)
			return
		if(!aggressive)stepup(3)
		if(!src||!M||dead)return
		if(hp<=0)
			if(M.mission=="Capture A Boar (C Rank)")
				if(istype(src,/mob/Animal/Boar))
					for(var/obj/items/Captured_Boar/N in M)goto no
					M<<"<b>You have captured the Boar!"
					new/obj/items/Captured_Boar(M)
					loc=null
					del src
					return
			no
			if(M.mission=="Hunting (C Rank)")
				if(istype(src,/mob/Animal/Deer)&&weedpick<7)
					usr.weedpick++
					if(usr.weedpick<7)usr<<"<b>You took the corpse of the deer. [7-usr.weedpick] deers left to hunt."
					else
						usr<<"You have hunted 7 deers."
						usr<<"You have completed the mission. Go to your Kage house to get your reward."
					loc=null
					del src
					return
			var/K=new/obj/deadbody(loc)
			K:icon=icon
			K:name=name
			var/B1=new/obj/bars/healthbar(K:loc)
			B1:barowner=K
			B1:copy(src)
			if(smite)del K
			if(prob(65))M.strexp()
			if(prob(65))M.defexp()
			if(prob(65))M.agiexp()
			if(prob(65))M.conexp()
			if(prob(65))M.powexp()
			if(prob(65))M.vitexp()
			var/I=copytext("[src]",1,length("[src]")-7)
			M<<"<b>You have killed a [I]."
			loc=null
			del src
	tutdeath()
		if(hp<=0)
			hengeback()
			if(byakugan)
				client.removebyakugan()
				byakugan=0
			for(var/mob/Clone/clone/MT in world)if(MT.cloneowner==src)del MT
			dead=1
			shadowparaoff()
			density=0
			src<<"<b>You have been knocked out!"
			invisibility=10
			spawn(50)deathclean()
	cloakoff()
		if(cloaking)
			new/obj/cloakingend(loc)
			invisibility=2
			cloaking=0
	revenging()
		view(8)<<output("<b>[src]'s revenge skill kicked in and now is much stronger!","infobox")
		revenging=1
		spawn(200)
			if(revenging)
				revenging=0
				view(8)<<output("<b>[src]'s revenge skill is over and he is back to normal.","infobox")
	laststand()
		view(8)<<output("<b>[src]'s last stand kicked in!","infobox")
		hp=1
		laststand=1
		spawn(3000)laststand=0
	willpower()
		willpower=1
		spawn(6000)willpower=0
		hengeback()
		cloakoff()
		for(var/mob/Clone/clone/MT in world)if(MT.cloneowner==src)del MT
		for(var/mob/Clone/shadowclone/MT in world)if(MT.cloneowner==src)del MT
		for(var/obj/neckbind/MT in loc)del MT
		var/K=new/obj/deadbody(loc)
		var/B1=new/obj/bars/healthbar(K:loc)
		B1:barowner=K
		B1:copy(src)
		var/B2=new/obj/bars/chakrabar(K:loc)
		B2:barowner=K
		B2:copy(src)
		K:name=name
		K:overlays+=overlays
		K:icon=icon
		if(swim||smite)
			del K
			del B1
			del B2
		shadowoff()
		shadowsewingoff()
		shadowparaoff()
		dead=1
		density=0
		invisibility+=10
		spawn(50)
			view(8)<<output("<b>[src]'s willpower kicked in!","infobox")
			invisibility-=10
			density=1
			dead=0
			hp=1
			if(skillwillpower==4)hp=round(maxhp*0.15)
			if(K)del K
	herodeath()
		if(pill=="hero")
			for(var/obj/items/Captured_Boar/M in src)
				src<<"<b>The boar escaped!"
				del M
			for(var/obj/items/Full_Water_Container/M in src)
				src<<"<b>Your water container is empty again!"
				del M
				new/obj/items/Empty_Water_Container(src)
			if(!src||dead||npc)return
			hengeback()
			cloakoff()
			breakresting()
			if(byakugan)
				client.removebyakugan()
				byakugan=0
			for(var/mob/Clone/clone/MT in world)if(MT.cloneowner==src)del MT
			for(var/mob/Clone/shadowclone/MT in world)if(MT.cloneowner==src)del MT
			for(var/obj/neckbind/MT in loc)del MT
			var/K=new/obj/deadbody(loc)
			K:overlays+=overlays
			K:icon=icon
			K:name=name
			shadowoff()
			shadowsewingoff()
			shadowparaoff()
			dead=1
			density=0
			sight=0
			world<<output("<b><font color=red>[src] from the [village] died from the Hero's Water's effect!","worldbox")
			deaths++
			invisibility=10
			spawn(50)deathclean()
	cursedeath()
		if(curseseal)
			for(var/obj/items/Captured_Boar/M in src)
				src<<"<b>The boar escaped!"
				del M
			for(var/obj/items/Full_Water_Container/M in src)
				src<<"<b>Your water container is empty again!"
				del M
				new/obj/items/Empty_Water_Container(src)
			if(!src||dead||npc)return
			hengeback()
			cloakoff()
			breakresting()
			if(byakugan)
				client.removebyakugan()
				byakugan=0
			for(var/mob/Clone/clone/MT in world)if(MT.cloneowner==src)del MT
			for(var/mob/Clone/shadowclone/MT in world)if(MT.cloneowner==src)del MT
			for(var/obj/neckbind/MT in loc)del MT
			var/K=new/obj/deadbody(loc)
			K:overlays+=overlays
			K:icon=icon
			K:name=name
			shadowoff()
			shadowsewingoff()
			shadowparaoff()
			dead=1
			density=0
			sight=0
			src<<"<b>You have died from the curse seal ripping your body apart."
			deaths++
			invisibility=10
			spawn(50)deathclean()
	deathdrown()
		if(energy<=0&&icon_state=="swim")
			for(var/obj/items/Captured_Boar/M in src)
				src<<"<b>The boar drowned along with you!"
				del M
			for(var/obj/items/Full_Water_Container/M in src)
				src<<"<b>Your water container is empty again!"
				del M
				new/obj/items/Empty_Water_Container(src)
			if(!src||dead||npc)return
			hengeback()
			cloakoff()
			breakresting()
			if(byakugan)
				client.removebyakugan()
				byakugan=0
			for(var/mob/Clone/clone/MT in world)if(MT.cloneowner==src)del MT
			for(var/mob/Clone/shadowclone/MT in world)if(MT.cloneowner==src)del MT
			for(var/obj/neckbind/MT in loc)del MT
			shadowoff()
			shadowsewingoff()
			shadowparaoff()
			dead=1
			density=0
			sight=0
			world<<output("<b><font color=red>[src] from the [village] drowned from swimming!","worldbox")
			deaths++
			invisibility=10
			spawn(50)deathclean()
	defeatmessage(var/mob/M)
		if(istype(src,/mob/NPC/RandomNPC/roguedude))return
		if(M.isanimal&&level>=15&&rank!="Genin"&&rank!="Academy Student")
			var/T=copytext("[M]",1,length("[M]")-7)
			for(var/mob/player/G in oview(16))if(G.village==village)G<<output("<b><font color=red>[src] has been mauled by a [T]!","worldbox")
			return
		if(rank=="Hokage"||rank=="Kazekage"||rank=="Sound Leader")
			if(village==M.village)reploss(5,"Leader betrayed")
			else M.repgain2(5,src,"Leader defeated")
		if(M.village!="None")
			if(village==M.village)
				if(pktoggle)for(var/mob/G in oview(16))if(G.village==village)G<<output("<b><font color=red>[M] from the [M.village] has defeated the traitor [src]!","worldbox")
				else
					reploss(1.5,"Villager betrayal")
					for(var/mob/G in oview(16))if(G.village==village)G<<output("<b><font color=red>[M] from the [M.village] has betrayed [src], a shinobi also from [village]!","worldbox")
			else if(level>=25||rank!="Genin"&&rank!="Academy Student")
				if(village=="None")for(var/mob/G in oview(16))if(G.village==M.village||G.village=="None")G<<output("<b><font color=red>[M] from the [M.village] has defeated the missing-nin [src]!","worldbox")
				else
					if(M.level>=level)if(prob(25))M.repgain2(0.5,src,"Villager defeated")
					else M.repgain2(0.5,src,"Villager defeated")
					for(var/mob/G in oview(16))if(G.village==M.village||G.village==village)G<<output("<b><font color=red>[M] from the [M.village] has defeated [src] from the [village]!","worldbox")
		else if(level>=25||rank!="Genin"&&rank!="Academy Student")for(var/mob/G in oview(16))if(G.village==village||G.village=="None")G<<output("<b><font color=red>[M], the Missing-Nin has defeated [src] from the [village]!","worldbox")
		M<<"<b>You have defeated [src]!"
		src<<"<b>You have been defeated by [M]!"
	variousbars()
		spawn(5)
			if(client&&src)
				var/expe=round((exp/maxexp)*100)
				if(expe>100)expe=100
				winset(src,"default.strbar","value='[round(strexp)]'")
				winset(src,"default.expbar","value='[expe]'")
				winset(src,"default.powbar","value='[round(powexp)]'")
				winset(src,"default.conbar","value='[round(conexp)]'")
				winset(src,"default.vitbar","value='[round(vitexp)]'")
				winset(src,"default.agibar","value='[round(agiexp)]'")
				winset(src,"default.defbar","value='[round(defexp)]'")
				winset(src,"default.strlabel","text='Str: [str]'")
				winset(src,"default.explabel","text='Exp: [exp]/[maxexp]'")
				winset(src,"default.powlabel","text='Pow: [pow]'")
				winset(src,"default.conlabel","text='Con: [con]'")
				winset(src,"default.vitlabel","text='Vit: [vit]'")
				winset(src,"default.agilabel","text='Agi: [agi]'")
				winset(src,"default.deflabel","text='Def: [def]'")
				winset(src,"default.levellabel","text='[level]'")
				winset(src,"default.energybar","value='[energy]'")
				winset(src,"default.skillp","text='SP: [skillpoint]'")
				variousbars()
	deathclean(E=0)
		if(!client&&E!=3)
			loc=null
			del src
			return
		hp=maxhp
		if(cha<maxcha/2)cha=round(maxcha/2)
		overlay()
		icon_state=""
		layer=3
		density=1
		dead=0
		resting=0
		freeze=0
		invisibility=2
		pill=""
		pixel_y=0
		curseseal=0
		sagemode=0
		blacklightningaura=0
		kyuubimode=0
		onwater=0
		clonedelay=0
		resting=0
		sandshield=0
		caught=0
		substitution=0
		smite=0
		cdelay1=0
		cdelay2=0
		cdelay3=0
		cdelay4=0
		cdelay5=0
		cdelay6=0
		vdelay1=0
		vdelay2=0
		vdelay3=0
		vdelay4=0
		rasengandelay=0
		sclonedelay=0
		busy=null
		moving=0
		swim=0
		attacking=0
		flicked=0
		resting=0
		if(E==1)
			src<<output("<b>You have failed the Chunin Exam.","infobox")
			inchunin=0
		if(E==0||E==3)
			var/list/K=list()
			if(village=="Leaf")for(var/obj/Spawn_Point/leaf/M in world)K+=M
			if(village=="Cloud")for(var/obj/Spawn_Point/cloud/M in world)K+=M
			if(village=="Sand")for(var/obj/Spawn_Point/sand/M in world)K+=M
			if(village=="Sound")for(var/obj/Spawn_Point/sound/M in world)K+=M
			if(village=="None")for(var/obj/Spawn_Point/missing/M in world)K+=M
			var/S=pick(K)
			loc=S:loc
			if(intut)loc=locate(109,80,1)
	betrayal()
		if(level<15)
			alert(src,"Betraying your fellow village members is unwise at your current level.")
			goto end
		if(bounty&&pktoggle)
			alert(src,"You must have no bounty to toggle your betrayal.")
			goto end
		if(pktoggle==1)
			switch(input("Do you want to toggle betrayal off? This will disallow you to attack your own village members and the village will not have a hostile status against you.")in list("Yes","No"))
				if("Yes")
					src<<"You have toggled your betrayal off."
					for(var/obj/hudbuttons/Betrayal/M in client.screen)M.icon_state="betrayaloff"
					pktoggle=0
				if("No")goto end
		else
			switch(input("Do you want to toggle betrayal on? This will allow you to attack your own village members. Doing so however will reduce your village's influence heavily and you if are killed while in betrayal status by a fellow villager you will get sent to jail. Also your village Kage can boot you out of the village.")in list("Yes","No"))
				if("Yes")
					src<<"You have toggled your betrayal on."
					for(var/obj/hudbuttons/Betrayal/M in client.screen)M.icon_state="betrayalon"
					for(var/mob/player/M in world)if(M.village==village)M<<output("<font color=red>[src] has gone rogue.","worldbox")
					pktoggle=1
					bounty+=5000
					overlay()
				if("No")goto end
		overlay()
		return
		end
	throwingtoggle()
		if(kstoggle=="Shuriken")
			kstoggle="Kunai"
			for(var/obj/hudbuttons/Throwing_Weapon_Toggle/M in client.screen)M.icon_state="kunai"
			usr<<output("Your throwing weapon is now set to Kunai.","infobox")
		else
			kstoggle="Shuriken"
			for(var/obj/hudbuttons/Throwing_Weapon_Toggle/M in client.screen)M.icon_state="shuriken"
			usr<<output("Your throwing weapon is now set to Shuriken.","infobox")
	sharregen()
		set background=1
		spawn(10)
			if(!sharingan||dead)return
			var/closs=5-sharingan
			if(clan!="Uchiha")closs*=3
			cha-=round(closs)
			if(cha<=0)
				client.removebyakugan()
				overlays-=/obj/mangekyousharingan
				new/obj/eyeac(loc)
				sharingan=0
				overlay()
				view(8)<<"<font color=red>[usr] deactivates his Sharingan."
			if(cha<0)cha=0
			if(hp>0&&hp<maxhp/10&&rank!="Academy Student"&&prob(15)&&level>=25&&skillclanjutsu1==1)
				src<<output("<b>You feel your Sharingan maturing!","infobox")
				new/obj/jutsu/uchiha/Sharingan2(src)
				for(var/obj/jutsu/uchiha/Sharingan1/M in src)del M
				for(var/obj/jutsu/uchiha/Sharingan1/M in client.screen)M.icon_state="sharingan2"
				skillclanjutsu1=2
				clanskill1=200
				hp=maxhp
			if(hp>0&&intense&&rank!="Academy Student"&&rank!="Chunin"&&prob(1)&&level>=45&&skillclanjutsu1==2)
				src<<output("<b>You feel your Sharingan maturing!","infobox")
				new/obj/jutsu/uchiha/Sharingan3(src)
				for(var/obj/jutsu/uchiha/Sharingan2/M in src)del M
				for(var/obj/jutsu/uchiha/Sharingan2/M in client.screen)M.icon_state="sharingan3"
				skillclanjutsu1=3
				clanskill1=300
				hp=maxhp
			if(skillclanjutsu1==3&&level>=70&&prob(1))
				if(prob(50))
					src<<output("<b>You have mastered your Sharingan!","infobox")
					new/obj/jutsu/uchiha/Sharinganm(src)
					for(var/obj/jutsu/uchiha/Sharingan3/M in src)del M
					skillclanjutsu1=4
					clanskill1=400
					hp=maxhp
			if(skillclanjutsu1==4&&level>=120&&prob(20))
				if(prob(50))
					src<<output("<b>You have awakened your Mangekyou Sharingan!","infobox")
					new/obj/jutsu/uchiha/Mangekyou_Sharingan(src)
					new/obj/jutsu/uchiha/Amaterasu(src)
					skillclanjutsu1=5
					clanskill1=500
					hp=maxhp
			if(skillclanjutsu1==5&&level>=160&&prob(1))
				if(prob(50))
					src<<output("<b>You have awakened your Eternal Mangekyou Sharingan!","infobox")
					new/obj/jutsu/uchiha/Eternal_Mangekyou_Sharingan(src)
					new/obj/jutsu/uchiha/Distort(src)
					new/obj/jutsu/uchiha/Izanagi(src)
					for(var/obj/jutsu/uchiha/Mangekyou_Sharingan/M in src)del M
					skillclanjutsu1=6
					clanskill1=600
					hp=maxhp
					blind=0
					spawn()world.SetMedal("I Can See",usr)
					world<<output("<b><font color=yellow>Medal Info: [usr]([usr.key]) has earned I Can See medal!","worldbox")
			spawn()sharregen()
	curseregen()
		set background=1
		spawn(10)
			if(!curseseal||dead)return
			var/multi=1+(skillrapidregen/2)
			if(fullbody==/obj/soundleadersuit)multi+=3
			var/hloss=1
			var/cgain=(1+maxcha/200)*multi
			if(curseseal==3)
				hloss=10
				cgain=5000
			if(village!="Sound")hloss*=3
			if(curseseal==4||curseseal==1)
				if(cha>0)cha-=30
				else
					cha=0
					if(energy>0)energy-=30
					else
						energy=0
						if(hp>0)
							if(village!="Sound")hp-=20
							hp-=20
							if(pill=="blood")hp+=10
						else
							if(curseseal==4)cursedeath()
							else hp=1
			else
				if(cha<maxcha)cha+=round(cgain)
				hp-=round(hloss)
				if(hp<=0)
					src<<"<b>Your curse seal calmed."
					overlay()
					if(curseseal==3)cursedeath()
					else hp=round(maxhp/4)
					curseseal=0
				energy=100
				if(hp>maxhp*2)hp=maxhp*2
				if(cha<0)cha=0
				if(hp<maxhp)if(prob(15))vitexp()
				if(cha>maxcha)cha=maxcha
			spawn()curseregen()
	sageregen()
		set background=1
		spawn(10)
			if(!sagemode||dead)return
			var/multi=1+(skillrapidregen/2)
			var/hloss=1
			var/cgain=(1+maxcha/200)*multi
			if(village!="Sound"||"Leaf"||"Sand"||"Cloud")hloss*=3
			if(sagemode==1)
			else
				if(cha<maxcha)cha+=round(cgain)
				energy=100
				if(cha<0)cha=0
				if(cha>maxcha)cha=maxcha
			spawn()sageregen()
	kyuubiregen()
		set background=1
		spawn(10)
			if(!kyuubimode||dead)return
			var/multi=1+(skillrapidregen/2)
			var/hloss=1
			var/cgain=(1+maxcha/200)*multi
			if(village!="Sound"||"Leaf"||"Sand"||"Cloud")hloss*=3
			if(kyuubimode==1)
			else
				if(cha<maxcha)cha+=round(cgain)
				energy=100
				if(cha<0)cha=0
				if(cha>maxcha)cha=maxcha
			spawn()kyuubiregen()
	regen()
		set background=1
		spawn(50)
			if(curseseal)goto skipall
			var/multi=1+(skillrapidregen/2)
			if(fullbody==/obj/soundleadersuit)multi+=3
			if(special==/obj/bandages&&hp<maxhp/3)multi++
			var/cgain=(1+maxcha/200)*multi
			var/hgain=(1+maxhp/200)*multi
			var/T=vit/100
			if(T<0.4)T=0.4
			var/egain=rand(25,40)*T
			if(resting)
				cgain+=((maxcha/25)*multi)+6
				hgain+=((maxhp/25)*multi)+10
				egain+=30
				if(resting==2)
					cgain+=round(maxcha/4)
					hgain+=round(maxhp/3)
			if(rank!="Academy Student"&&rank!="Genin")hgain+=2
			if(pill=="blood")hgain*=10
			if(pill=="chakra")cgain*=5
			if(meditating)
				cgain=0
				hgain+=10
				egain+=20
			if(pill!="hero")
				if(cha<maxcha)cha+=round(cgain)
				if(hp<maxhp)hp+=round(hgain)
			else
				cha=maxcha
				hp-=30
			if(icon_state=="swim")
				egain=round(egain/2)
				if(energy<=0)deathdrown()
			energy+=egain
			if(energy>=100)energy=100
			if(hp>maxhp)hp=maxhp
			if(cha<0)cha=0
			if(hp<maxhp)if(prob(15))vitexp()
			if(hp<=0)herodeath()
			if(cha>maxcha)cha=maxcha
			if(curselevel<4&&!curseseal)
				if(curselevel==1)
					if(prob(3))cursenow()
					if(intense&&prob(25))cursenow()
					if(hp<=maxhp/10)cursenow()
				if(curselevel==2)
					if(intense&prob(20))cursenow()
					if(hp<=maxhp/10)if(prob(50))cursenow()
				if(curselevel==3)
					if(hp<maxhp/10)if(prob(20))cursenow()
			skipall
			spawn()regen()
	bloodstep()
		set background = 1
		spawn(rand(2,8))
			if(hp<maxhp/3||curseseal==1||curseseal==4)
				new/obj/bloodstep(loc)
				runstep=0
				if(running)
					icon_state=""
					running=0
				spawn()bloodstep()
			else spawn(50)bloodstep()
	pkkills()
		set background = 1
		if(pkkills)pkkills--
		spawn(1800)bloodstep()
	clothingboosts(var/mob/attacker,var/melee=0,var/element=null)
		if(!attacker||!src)return
		variable=1
		variable2=0
		if(village=="Leaf"&&!pktoggle)for(var/obj/Leaf_Zone/M in loc)variable-=0.2
		if(village=="Cloud"&&!pktoggle)for(var/obj/Cloud_Zone/M in loc)variable-=0.2
		if(village=="Sand"&&!pktoggle)for(var/obj/Sand_Zone/M in loc)variable-=0.2
		if(village=="Sound"&&!pktoggle)for(var/obj/Sound_Zone/M in loc)variable-=0.2
		if(attacker.village=="Leaf"&&!attacker:pktoggle)for(var/obj/Leaf_Zone/M in loc)variable+=0.2
		if(attacker.village=="Cloud"&&!attacker:pktoggle)for(var/obj/Cloud_Zone/M in loc)variable+=0.2
		if(attacker.village=="Sand"&&!attacker:pktoggle)for(var/obj/Sand_Zone/M in loc)variable+=0.2
		if(attacker.village=="Sound"&&!attacker:pktoggle)for(var/obj/Sound_Zone/M in loc)variable+=0.2
		if(attacker.revenging)variable+=0.5
		if(sharingan>=3)variable-=0.1
		switch(armor)
			if(/obj/combatarmor)
				variable-=0.1
				if(melee)variable2-=10
			if(/obj/leafjacket)variable-=0.1
			if(/obj/cloudjacket)variable-=0.1
			if(/obj/sandjacket)variable-=0.1
			if(/obj/soundjacket)variable-=0.1
		switch(fullbody)
			if(/obj/bloodexilearmor)
				variable-=0.33
				if(melee)variable2-=15
			if(/obj/akatsukisuit)variable-=0.2
			if(/obj/hokagesuit)variable-=0.5
			if(/obj/raikagesuit)variable-=0.5
			if(/obj/kazekagesuit)variable-=0.5
			if(/obj/soundleadersuit)variable-=0.5
		if(headgear)
			variable2-=2
			if(headgear==/obj/blackheadband)variable2--
			if(headgear==/obj/combathelmet)variable2=-5
			if(headgear==/obj/halfhelmet)variable2-=5
		if(attacker.shirt==/obj/narutosjacket&&melee&&!attacker.weapon)variable+=0.25
		switch(attacker:fullbody)
			if(/obj/greenjumpsuit)if(!attacker:weapon)variable2+=10
			if(/obj/mistdemonsuit)variable+=0.1
			if(/obj/bloodexilearmor)variable+=0.1
			if(/obj/akatsukisuit)variable+=0.2
			if(/obj/hokagesuit)variable+=0.25
			if(/obj/raikagesuit)variable+=0.25
			if(/obj/kazekagesuit)variable+=0.25
			if(/obj/soundleadersuit)variable+=0.25
		if(attacker:curseseal==2)variable+=0.25
	handseals(var/U,var/C,var/M=0)
		sealpass=0
		var/D=con
		if(skillconcentrate)D*=1.15+skillconcentrate*0.05
		if(energy<60)D=D/1.1
		if(energy<40)D=D/1.1
		if(energy<20)D=D/1.2
		if(energy<=0)D=D/1.3
		if(!M&&sharingan<4&&agi<160)
			var/T=6
			if(weapon)
				T+=2
				if(belt==/obj/serpentbelt)T--
			if(agi>=40)T--
			if(agi>=80)T--
			if(agi>=120)T--
			T-=skillhandmast
			seals=1
			flick("seals",src)
			sleep(T)
			seals=0
		if(skillhandmast)U=round(U*(1-(0.1*skillhandmast)))
		if(D>=C*2||pill=="control"||headgear==/obj/hokagehat||headgear==/obj/kazekagehat)
			if(U<=5)U=0
			U=round(U/2)
			if(cha<U)
				src<<output("You do not have enough chakra!","infobox")
				return
			cha-=U
			if(prob(5))powexp()
			if(prob(5))conexp()
			sealpass=1
			return
		if(D<C)
			var/Z=round(U/2)
			var/H=Z
			if(D>C/2)
				Z=round(Z/1.5)
				H=-round(H/2.5)
			if(D>C/1.7)
				Z=round(Z/1.5)
				H=-round(H/3.5)
			if(D>C/1.4)
				Z=round(Z/1.5)
				H=0
			if(D>C/1.2)Z=round(Z/1.5)
			var/B=U+rand(-H,Z)
			if(B<1)B=1
			if(cha<B)
				src<<output("You do not have enough chakra!","infobox")
				return
			if(B>=U)
				if(B>U)
					src<<"You executed your jutsu but wasted some chakra."
					if(prob(30))powexp()
					if(prob(15))conexp()
				else
					if(prob(25))powexp()
					if(prob(30))conexp()
				cha-=B
				sealpass=1
			else
				if(prob(20))powexp()
				if(prob(10))conexp()
				if(M)src<<"You failed to execute the jutsu."
				else src<<"You've messed up your handseals."
			return
		if(D>=C&&D<C*2)
			if(cha<U)
				src<<output("You do not have enough chakra!","infobox")
				return
			cha-=U
			if(prob(15))powexp()
			if(prob(10))conexp()
			sealpass=1
	shadowchakra()
		set background = 1
		spawn(10)
			if(imitation)
				if(pill=="control")goto here
				if(con<80)cha--
				if(con<110)cha--
				here
				cha--
				if(cha<0)cha=0
				if(cha==0)
					src<<output("You have ran out of chakra!","infobox")
					shadowoff()
					return
				spawn()shadowchakra()
	shadowparachakra()
		set background = 1
		spawn(10)
			if(paraown)
				if(pill=="control"||necking)goto here
				if(con<30)cha--
				if(con<60)cha--
				cha--
				here
				if(cha<0)cha=0
				if(cha==0)
					src<<output("You have ran out of chakra!","infobox")
					shadowparaoff()
					return
				spawn()shadowparachakra()
	shellchakra()
		set background = 1
		spawn(10)
			if(busy!="shield")
				shelloff()
				return
			if(pill=="control")goto here
			if(con<90)cha--
			if(con<60)cha--
			here
			cha--
			if(cha<0)cha=0
			if(cha==0)
				src<<output("You have ran out of chakra!","infobox")
				shelloff()
				return
			spawn()shellchakra()
	shelloff()
		busy=null
		for(var/obj/sandbarrier/M in loc)del M
		sandshield=0
	strexp()
		var/K=rand(7,13)-str/9
		K*=5
		if(village=="Leaf"&&leafpriority=="Training"||village=="Sand"&&sandpriority=="Training"||village=="Sound"&&soundpriority=="Training"||village=="Cloud"&&cloudpriority=="Training")K=K*1.2
		if(village=="Leaf")K=K*(leafrep/100)
		if(village=="Cloud")K=K*(cloudrep/100)
		if(village=="Sand")K=K*(sandrep/100)
		if(village=="Sound")K=K*(soundrep/100)
		if(skillhardworker)K=K*(1.05+skillhardworker*0.05)
		if(rank=="Hokage"||rank=="Kazekage"||rank=="Raikage"||rank=="Sound Leader")K=K*0.75
		if(sharingan>=2)K=K*1.1
		if(K<1)K=1
		strexp+=K
		if(strexp>=100)
			var/J=strexp-100
			strexp=J
			if(usr.level==250)return
			str++
			exp++
			src<<"<center>Your strength has increased! It is now [str]!([exp]/[maxexp])"
			if(exp>=maxexp)levelup()
	vitexp()
		var/K=rand(7,13)-vit/9
		K*=5
		if(village=="Leaf"&&leafpriority=="Training"||village=="Sand"&&sandpriority=="Training"||village=="Sound"&&soundpriority=="Training"||village=="Cloud"&&cloudpriority=="Training")K=K*1.2
		if(village=="Leaf")K=K*(leafrep/100)
		if(village=="Cloud")K=K*(cloudrep/100)
		if(village=="Sand")K=K*(sandrep/100)
		if(village=="Sound")K=K*(soundrep/100)
		if(skillhardworker)K=K*(1.05+skillhardworker*0.05)
		if(rank=="Hokage"||rank=="Kazekage"||rank=="Raikage"||rank=="Sound Leader")K=K*0.75
		if(sharingan>=2)K=K*1.1
		if(K<1)K=1
		vitexp+=K
		if(vitexp>=100)
			var/J=vitexp-100
			vitexp=J
			if(usr.level==250)return
			vit++
			maxhp+=2
			hp+=2
			exp++
			src<<"<center>Your vitality has increased! It is now [vit]!([exp]/[maxexp])"
			if(exp>=maxexp)levelup()
	powexp()
		var/K=rand(7,13)-pow/9
		K*=5
		if(village=="Leaf"&&leafpriority=="Training"||village=="Sand"&&sandpriority=="Training"||village=="Sound"&&soundpriority=="Training"||village=="Cloud"&&cloudpriority=="Training")K=K*1.2
		if(village=="Leaf")K=K*(leafrep/100)
		if(village=="Cloud")K=K*(cloudrep/100)
		if(village=="Sand")K=K*(sandrep/100)
		if(village=="Sound")K=K*(soundrep/100)
		if(skillhardworker)K=K*(1.05+skillhardworker*0.05)
		if(rank=="Hokage"||rank=="Kazekage"||rank=="Raikage"||rank=="Sound Leader")K=K*0.75
		if(sharingan>=2)K=K*1.1
		if(K<1)K=1
		powexp+=K
		if(powexp>=100)
			var/J=powexp-100
			powexp=J
			if(usr.level==250)return
			pow++
			exp++
			if(prob(50))
				cha++
				maxcha++
			src<<"<center>Your power has increased! It is now [pow]!([exp]/[maxexp])"
			if(exp>=maxexp)levelup()
	defexp()
		if(busy=="shield")return
		var/K=rand(7,13)-def/9
		K*=5
		if(village=="Leaf"&&leafpriority=="Training"||village=="Sand"&&sandpriority=="Training"||village=="Sound"&&soundpriority=="Training")K=K*1.2
		if(village=="Leaf")K=K*(leafrep/100)
		if(village=="Sand")K=K*(sandrep/100)
		if(village=="Sound")K=K*(soundrep/100)
		if(skillhardworker)K=K*(1.05+skillhardworker*0.05)
		if(rank=="Hokage"||rank=="Kazekage"||rank=="Sound Leader"||rank=="Leader")K=K*0.75
		if(sharingan>=2)K=K*1.1
		if(K<5)K=5
		defexp+=K
		if(defexp>=100)
			var/J=defexp-100
			defexp=J
			if(usr.level==250)return
			def++
			exp++
			hp++
			maxhp++
			src<<"<center>Your defense has increased! It is now [def]!([exp]/[maxexp])"
			if(exp>=maxexp)levelup()

	agiexp()
		var/K=rand(7,13)-agi/9
		K*=5
		if(village=="Leaf"&&leafpriority=="Training"||village=="Sand"&&sandpriority=="Training"||village=="Sound"&&soundpriority=="Training"||village=="Cloud"&&cloudpriority=="Training")K=K*1.2
		if(village=="Leaf")K=K*(leafrep/100)
		if(village=="Cloud")K=K*(cloudrep/100)
		if(village=="Sand")K=K*(sandrep/100)
		if(village=="Sound")K=K*(soundrep/100)
		if(skillhardworker)K=K*(1.05+skillhardworker*0.05)
		if(rank=="Hokage"||rank=="Kazekage"||rank=="Sound Leader"||rank=="Raikage")K=K*0.75
		if(sharingan>=2)K=K*1.1
		if(K<1)K=1
		agiexp+=K
		if(agiexp>=100)
			var/J=agiexp-100
			agiexp=J
			if(usr.level==250)return
			agi++
			exp++
			if(prob(33))
				cha++
				maxcha++
			src<<"<center>Your agility has increased! It is now [agi]!([exp]/[maxexp])"
			if(exp>=maxexp)levelup()
	conexp()
		var/K=rand(7,13)-con/9
		K*=5
		if(village=="Leaf"&&leafpriority=="Training"||village=="Sand"&&sandpriority=="Training"||village=="Sound"&&soundpriority=="Training"||village=="Cloud"&&cloudpriority=="Training")K=K*1.2
		if(village=="Leaf")K=K*(leafrep/100)
		if(village=="Cloud")K=K*(cloudrep/100)
		if(village=="Sand")K=K*(sandrep/100)
		if(village=="Sound")K=K*(soundrep/100)
		if(skillhardworker)K=K*(1.05+skillhardworker*0.05)
		if(rank=="Hokage"||rank=="Kazekage"||rank=="Sound Leader"||rank=="Raikage")K=K*0.75
		if(sharingan>=2)K=K*1.1
		if(K<1)K=1
		conexp+=K
		if(conexp>=100)
			var/J=conexp-100
			conexp=J
			if(usr.level==250)return
			con++
			if(prob(50))
				cha++
				maxcha++
			exp++
			src<<"<center>Your control has increased! It is now [con]!([exp]/[maxexp])"
			if(exp>=maxexp)levelup()
	statsupdate()
		if(level==300)return
		var/G=0
		if(conexp>=100)
			G=1
			var/J=conexp-100
			conexp=J
			con++
			if(prob(50))
				cha++
				maxcha++
			exp++
			src<<"<center>Your control has increased! It is now [con]!"
		if(agiexp>=100)
			G=1
			var/J=agiexp-100
			agiexp=J
			agi++
			exp++
			src<<"<center>Your agility has increased! It is now [agi]!"
		if(defexp>=100)
			G=1
			var/J=defexp-100
			defexp=J
			def++
			hp++
			maxhp++
			exp++
			src<<"<center>Your defense has increased! It is now [def]!"
		if(vitexp>=100)
			G=1
			var/J=vitexp-100
			vitexp=J
			vit++
			hp+=2
			maxhp+=2
			exp++
			src<<"<center>Your vitality has increased! It is now [vit]!"
		if(strexp>=100)
			G=1
			var/J=strexp-100
			strexp=J
			str++
			exp++
			src<<"<center>Your strength has increased! It is now [str]!"
		if(powexp>=100)
			G=1
			var/J=powexp-100
			powexp=J
			pow++
			exp++
			src<<"<center>Your power has increased! It is now [pow]!"
		if(G)src<<"<center>([exp]/[maxexp])"
		if(exp>=maxexp)levelup()
	levelup()
		if(level==400)return
		if(str>=550&&agi>=550&&con>=550&&def>=550&&vit>=550&&pow>=550)
			var/before=world.GetMedal("The Master",src)
			if(!before)
				spawn()world.SetMedal("The Master",src)
				world<<output("<b><font color=yellow>Medal Info: [src]([key]) has earned The Master medal!","worldbox")
		level++
		var/J=exp-maxexp
		exp=J
		if(level==20||level==40||level==60||level==80||level==100||level==120||level==140||level==160||level==180)maxexp++
		var/MHP=4+round(vit/15)
		var/MCHA=1+round(con/20)
		if(skillhealthplus)MHP=round(MHP*(1.25+(0.05*(skillhealthplus-1))))
		if(skillchakraplus)MCHA=round(MCHA*(1.2+(0.15*(skillchakraplus-1))))
		maxhp+=MHP
		maxcha+=MCHA
		skillpoint++
		src<<"<b><font color=white><font size=2><center>You have leveled up! You are now level [level]!"
		src<<"<b><font color=white><center>Health + [MHP]([maxhp])!"
		src<<"<b><font color=white><center>Chakra + [MCHA]([maxcha])!"
		src<<"<b><font color=white><center>Skill Point + 1([skillpoint])!"
	skill()
		if(pow>=30&&con>=30&&shadowclone==-1)
			src<<output("<b>You have learned Shadow Clone Jutsu!","infobox")
			new/obj/jutsu/Shadow_Clone_Jutsu(src)
			shadowclone=100
		if(pow>=50&&shurikenclone==-1)
			src<<output("<b>You have learned Shuriken Clone Jutsu!","infobox")
			new/obj/jutsu/Shuriken_Clone_Jutsu(src)
			shurikenclone=100
		if(con>=80&&rasengan==-1)
			src<<output("<b>You have learned Rasengan!","infobox")
			new/obj/jutsu/Rasengan(src)
			rasengan=100

mob/proc/clanjutsuonelearn()
	clanskill1=100
	switch(clan)
		if("Uzumaki")
			src<<"<b><font color=lime>You have learned Shadow Clone jutsu.this jutsu lets you create clones which attack your enemy!"
			new/obj/jutsu/Shadow_Clone_Jutsu(src)
			clanskill1=1000
		if("Hyuuga")
			src<<"<b><font color=lime>You have learned Byakugan! This eye jutsu is the most important jutsu for Hyuugas. This allows you to see people from up to 20 tiles, see their chakra if they're hiding and is required for your other jutsus to work."
			new/obj/jutsu/hyuuga/Byakugan(src)
			clanskill1=1000
		if("Black Lightning")
			src<<"<b><font color=lime>You have learned Black Lightning Aura! This jutsu increse you power 10% and you defens 5%."
			new/obj/jutsu/blacklightning/Black_Lightning_Aura(src)
			clanskill1=1000
		if("None")
			src<<"<b><font color=lime>You have learned Sexy Jutsu!"
			new/obj/jutsu/leaf/Sexy_Jutsu(src)
			clanskill1=1000
		if("Wind")
			src<<"<b><font color=lime>You have learned your first wind move, Sickling Wind. With this move you will swing your fan and create powerful gusts of wind that deals damage and blows them away."
			new/obj/jutsu/wind/Sickling_Wind(src)
		if("Nara")
			src<<"<b><font color=lime>You have learned your first shadow move, Shadow Paralysis! This move lets you control your shadow. Anyone caught in your shadow will be frozen which allows your allies to attack the victim with no fear of retaliation. When allies defeat someone while they were paralysed by you you will get support kill."
			new/obj/jutsu/nara/Shadow_Paralysis(src)
		if("Iron")
			src<<"<b><font color=lime><b>You have learned Iron Sand Spikes! This jutsu creates a wave of spikes that damages everyone that it passes through."
			new/obj/jutsu/iron/Iron_Sand_Spikes(src)
		if("Sand")
			src<<"<b><font color=lime><b>You have learned Sand Shuriken! As long as you have this jutsu your shurikens gets replaced with sand shurikens, which uses your power instead of strength as multiplier, uses no weaponry and shoot faster."
			new/obj/jutsu/sandc/Sand_Shuriken(src)
		if("None(Sound)")
			src<<"<b><font color=lime><b>You have learned Multiple Attacks!"
			new/obj/jutsu/soundnon/Multiple_Attacks(src)
		if("Spider")
			src<<"<b><font color=lime><b>You have learned Spider Sticking Spit! This move lets you shoot out webs that catches enemies to the spot. They are easily broken however."
			new/obj/jutsu/spider/Spider_Sticking_Spit(src)
		if("Sound")
			src<<"<b><font color=lime><b>You have learned Air Blast! This jutsu lets you shoot out a instant, unavoidable air blast that deals damage and knocks back."
			new/obj/jutsu/soundc/Air_Blast(src)
			clanskill1=1000
		if("Kaguya")
			src<<"<b><font color=lime><b>You have learned Dance of the Camellia! With this dance, you charge forward, slicing anyone in your way."
			new/obj/jutsu/kaguya/Dance_of_the_Camellia(src)
mob/proc/clanjutsutwolearn()
	clanskill2=100
	switch(clan)
		if("Uzumaki")
			src<<"<b><font color=lime>You have learned Shadow Clone Combo jutsu.this jutsu lets you create clones which attack your all at one time dealing good damage!"
			new/obj/jutsu/leafnon/Shadow_Clone_Combo(src)
			clanskill1=1000
		if("Uchiha")
			src<<"<b><font color=lime><b>You have learned Triple Windmill! Using your sharingan reflexes, you can attach a wire to a shuriken and using your fingers, bind the enemy with them."
			new/obj/jutsu/uchiha/Triple_Windmill(src)
			villskill2=1000
		if("Black Lightning")
			src<<"<b><font color=lime>You have learned Dark Piercing Bolt! This jutsu shot one bolt."
			new/obj/jutsu/blacklightning/Dark_Piercing_Bolt(src)
		if("None)")
			new/obj/jutsu/leafnon/Shadow_Clone_Combo(src)
		if("Nara")
			src<<"<b><font color=lime><b>You have learned Shadow Neck Bind! Anyone caught in your shadow will get choked by a shadow hand for constant damage until the shadow is released."
			new/obj/jutsu/nara/Shadow_Neck_Bind(src)
		if("Hyuuga")
			src<<"<b><font color=lime><b>You have learned Rotation! This lets you use your advanced chakra control to create a spinning chakra barrier around you that also deal good damage to enemies around you."
			new/obj/jutsu/hyuuga/Rotation(src)
		if("Kaguya")
			src<<"<b><font color=lime><b>You have learned Dance of the Willow! This dance creates bone blades everywhere in your body and slash in every direction at the same time, giving a illusion of more than one of you attacking."
			new/obj/jutsu/kaguya/Dance_of_the_Willow(src)
		if("Spider")
			src<<"<b><font color=lime><b>You have learned Golden Spider Kunai! From now on when you throw kunais, they will be made from your golden web and take no weaponry!"
			new/obj/jutsu/spider/Golden_Spider_Kunai(src)
		if("Iron")
			src<<"<b><font color=lime>You have learned Iron Shield! This instantly creates a barrier of iron around you momentarily, blocking all but the strongest projectiles. Mastered users of this jutsu can damage the attacker if they were using a melee attack."
			new/obj/jutsu/iron/Iron_Shield(src)
		if("Sand")
			src<<"<b><font color=lime><b>You have learned Sand Shell! As long as this move is active you are invulnerable to all but the strongest attacks!"
			new/obj/jutsu/sandc/Sand_Shell(src)
		if("Sound")
			src<<"<b><font color=lime><b>You have learned Chakra Absorption! This move lets you absorb chakra and stun anyone in arms reach."
			new/obj/jutsu/soundc/Chakra_Absorption(src)
		if("Wind")
			src<<"<b><font color=lime><b>You have learned Sandstorm! This move allows you to create a sand filled gust of wind that slows down everyone in a wide area!"
			new/obj/jutsu/wind/Sandstorm(src)
mob/proc/clanjutsuthreelearn()
	clanskill3=100
	switch(clan)
		if("Uzumaki")
			src<<"<b><font color=lime>You have learned Multiple Hits.this jutsu lets attack your enemy mulitple times rapidly!"
			new/obj/jutsu/soundnon/Multiple_Attacks(src)
			clanskill1=1000
		if("Uchiha")
			src<<"<b><font color=lime><b>You have learned Peregrine Falcon Drop! This move makes you do some lightning fast melee attacks to knock down and wound an enemy."
			new/obj/jutsu/uchiha/Peregrine_Falcon_Drop(src)
		if("Black Lightning")
			src<<"<b><font color=lime>You have learned Black Bolt Bomb! This jutsu shot one bolt bomb."
			new/obj/jutsu/blacklightning/Black_Bolt_Bomb(src)
		if("Nara")
			src<<"<b><font color=lime><b>You have learned Shadow Fist Jutsu! This move creates a fist of shadow which punches an enemy for damage."
			new/obj/jutsu/nara/Shadow_Fist_Jutsu(src)
		if("Hyuuga")
			src<<"<b><font color=lime><b>You have learned Empty Palm! This move stuns and knocks back a enemy in front of you. If they are directly in front of you they will also get hit for heavy damage."
			new/obj/jutsu/hyuuga/Empty_Palm(src)
		if("Sound")
			src<<"<b><font color=lime><b>You have learned Splicing Sound Wave! This instant damage jutsu is weak at first, but gets a lot better with use. It also screws up the vision of anyone who is hit."
			new/obj/jutsu/soundc/Splicing_Sound_Wave(src)
		if("Kaguya")
			src<<"<b><font color=lime>You have learned Dance of the Pines! This dance protects you from all melee damage. At higher levels of this jutsu it can even deflect."
			new/obj/jutsu/kaguya/Dance_of_the_Pines(src)
		if("Iron")
			src<<"<b><font color=lime><b>You have learned Iron Sand Control! With this move you can control iron sand to deal damage. This move is also used for other iron jutsus that will will learn later on. You also learn iron dissolve, which destroys all your iron sand on screen to save chakra."
			new/obj/jutsu/iron/Iron_Sand_Control(src)
			new/obj/jutsu/iron/Iron_Dissolve(src)
		if("Wind")
			src<<"<b><font color=lime>You have learned Air Bullet! By condensing air you can create a air bullet that pierces through defenses, making this jutsu incredibly deadly."
			new/obj/jutsu/wind/Air_Bullet(src)
		if("Spider")
			src<<"<b><font color=lime>You have learned Golden Spider Spike! With this technique you can use golden web to form into a boomerang that does heavy damage!"
			new/obj/jutsu/spider/Golden_Spider_Spike(src)
		if("Sand")
			src<<"<b><font color=lime>You have learned Sand Coffin! This move lets you control sand to completely cover a enemy, allowing you and your allies to destroy them."
			new/obj/jutsu/sandc/Sand_Coffin(src)
mob/proc/clanjutsufourlearn()
	clanskill4=100
	switch(clan)
		if("Uzumaki")
			src<<"<b><font color=lime>You have learned Rasengan! This jutsu lets you create a sprialing sphere of chakara and hits your enemy with it dealing massive damage to your enemy."
			new/obj/jutsu/Rasengan(src)
		if("Uchiha")
			src<<"<b><font color=lime>You have learned Chidori! This powerful jutsu creates dense, lightning chakra in the palm of your hand that you can charge into an enemy for massive damage."
			new/obj/jutsu/uchiha/Chidori(src)
		if("Black Lightning")
			src<<"<b><font color=lime>You have learned Black Raikiri! This powerful jutsu creates dense, black lightning chakra in the palm of your hand that you can charge into an enemy for massive damage."
			new/obj/jutsu/blacklightning/Black_Raikiri(src)
		if("Nara")
			src<<"<b><font color=lime>You have learned Shadow Imitation! This jutsu is like shadow paralysis, but allows you to move while forcing the caught enemy to move with you, giving you an major tactical advantage."
			new/obj/jutsu/nara/Shadow_Imitation(src)
		if("Hyuuga")
			src<<"<b><font color=lime>You have learned your fourth clan move, Eight Trigrams Sixty Four Palms. This move will create a large circle and everyone that is caught in it will get hit for health and chakra damage repeatedly, usually causing extreme damage to one or high damage to a group of enemies."
			new/obj/jutsu/hyuuga/Sixty_Four_Palms(src)
		if("Kaguya")
			src<<"<b><font color=lime>You have learned your fourth clan jutsu, Great Dragon Flames. This jutsu will let you create multiple flame dragons, dealing heavy damage and flames on impact."
			new/obj/jutsu/kaguya/Finger_Bullets(src)
		if("Iron")
			src<<"<b><font color=lime>You have learned Iron Sand Rain! This jutsu creates a rain of iron sand that acts like razor sharp needles. Anyone caught in the rain will get constantly damaged."
			new/obj/jutsu/iron/Iron_Sand_Rain(src)
		if("Wind")
			src<<"<b><font color=lime>You have learned Dragon's Storm! This creates a raging tornado that homes in and destroy enemies as long as they are near it!"
			new/obj/jutsu/wind/Dragons_Storm(src)
		if("Spider")
			src<<"<b><font color=lime>You have learned Spider Cocoon! Anyone that is caught by your spider sticking spit are enveloped by a cocoon. While they are trapped they can not do anything for a long time. However physical attacks will not do any damage and other attacks will only do half damage while they are cocooned."
			new/obj/jutsu/spider/Spider_Cocoon(src)
		if("Sand")
			src<<"<b><font color=lime>You have learned Sand Burial! This jutsu causes any sand you have to implode violently. This will make anyone caught in your sand coffin to get fatally damaged."
			new/obj/jutsu/sandc/Sand_Burial(src)
		if("Sound")
			src<<"<b><font color=lime>You have learned Vibrating Sound Drill! This move makes you create powerful sound waves that messes up enemy's nervous system. They not only get damaged but their movements become inversed temporarily."
			new/obj/jutsu/soundc/Vibrating_Sound_Drill(src)
mob/proc/clanjutsufivelearn()
	clanskill5=100
	switch(clan)
		if("Uchiha")
			src<<"<b><font color=lime>You have learned your fifth clan jutsu, Dragon Flames Jutsu. This jutsu will let you breath out flames that deals high damage and flames on impact."
			new/obj/jutsu/uchiha/Dragon_Flames_Jutsu(src)
		if("Black Lightning")
			src<<"<b><font color=lime>You have learned Black Thunder Dragon! This powerful jutsu creates one lightning dragon."
			new/obj/jutsu/blacklightning/Black_Thunder_Dragon(src)
		if("None(Leaf)")
			src<<"<b><font color=lime>You have learned your fifth clan jutsu, Lightning Blade. This jutsu will create lightning like chakra in your palm which you use to destroy the enemy by charging."
			new/obj/jutsu/leafnon/Lightning_Blade(src)
		if("Nara")
			src<<"<b><font color=lime>You have learned your fifth clan move, Shadow Sewing. This move creates shadow needles that you control that can stab multiple enemies. If you learn how to control this this jutsu can be incredibly deadly and hard to predict."
			new/obj/jutsu/nara/Shadow_Sewing_Jutsu(src)
		if("Hyuuga")
			src<<"<b><font color=lime>You have learned your fifth clan move, Mountain Crusher. This move will let you charge up chakra to hit the person in front of you for extreme damage."
			new/obj/jutsu/hyuuga/Mountain_Crusher(src)
		if("Iron")
			src<<"<b><font color=lime>You have learned your fifth clan move,Iron Sand Spear! This jutsu creates a giant iron sand spear that you can hurl to deal great damage and pierces through enemies!"
			new/obj/jutsu/iron/Iron_Sand_Spear(src)
		if("Wind")
			src<<"<b><font color=lime>You have learned your fifth clan move, Great Sickling Wind! This jutsu is a stronger version of sickling wind that is unpredictable and attacks everyone in your sight!"
			new/obj/jutsu/wind/Great_Sickling_Wind(src)
		if("Spider")
			src<<"<b><font color=lime>You have learned your fifth clan move, Spider War Bow! This lets you form a powerful war bow and a drilling spear like arrow. The arrow pierces and deals massive damage. Masters of this skill can even instant kill."
			new/obj/jutsu/spider/Spider_War_Bow(src)
		if("Sand")
			src<<"<b><font color=lime>You have learned your fifth clan move, Shukaku's Spear! This move summons the strongest spear which you hurl in front of you. Anyone hit gets severely damaged."
			new/obj/jutsu/sandc/Shukakus_Spear(src)
		if("Sound")
			src<<"<b><font color=lime>You have learned your fifth clan move, Chakra Barrier! This move allows you to create a barrier that only you and your allies can pass. Enemys will have to walk across the barrier. Projectiles are not affected by the barrier however."
			new/obj/jutsu/soundc/Chakra_Barrier(src)
mob/proc/clanjutsusixlearn()
	clanskill6=100
	switch(clan)
		if("Uchiha")
			src<<"<b><font color=lime>You have learned your final clan jutsu, Great Dragon Flames. This jutsu will let you create multiple flame dragons, dealing high damage and flames on impact."
			new/obj/jutsu/uchiha/Great_Dragon_Flames(src)
		if("Black Lightning")
			src<<"<b><font color=lime>You have learned Storm Release Parayising Field! This jutsu creates one parayising field."
			new/obj/jutsu/blacklightning/Storm_Release_Parayising_Field(src)
		if("Hyuuga")
			src<<"<b><font color=lime>You have learned your final clan move, Eight Trigrams One Hundred and Eight Palms. This move will create a huge circle and everyone that is caught in it will get hit for health and chakra damage repeatedly, usually causing fatal damage to one or major damage to a group of enemies."
			new/obj/jutsu/hyuuga/One_Twenty_Eight_Palms(src)
		if("Kaguya")
			src<<"<b><font color=lime>You have learned your final clan jutsu, Dance of the Seedling Ferns. This jutsu will let you create a huge forest of bones dealing heavy damage to anyone that gets in it's way. You can also use the bone forest to quickly transport by double clicking."
			new/obj/jutsu/kaguya/Dance_of_the_Seedling_Ferns(src)
		if("Nara")
			src<<"<b><font color=lime><b>You have learned your final clan jutsu, Shadow Summoning! This move destroys a enemy caught in your shadow by ripping them apart by using their own shadows. This move has high instant kill capabilities."
			new/obj/jutsu/nara/Shadow_Summoning(src)
		if("Iron")
			src<<"<b><font color=lime><b>You have learned your final clan jutsu, Iron Sand World! This jutsu creates a wave of iron sand spikes that impale everyone in view multiple times."
			new/obj/jutsu/iron/Iron_Sand_World(src)
		if("Wind")
			src<<"<b><font color=lime><b>You have learned your final clan jutsu, Ripping Gale Jutsu! This jutsu lets you fire a slicing blade of wind that deals massive damage while piercing. Not only that, but you can use it two more times quickly to deal even more damage."
			new/obj/jutsu/wind/Ripping_Gale_Jutsu(src)
		if("Spider")
			src<<"<b><font color=lime><b>You have learned your final clan jutsu, Rain of Spiders! This jutsu lets you fire a barrage of sticking spiders before firing a even harder barrage of golden spider kunais. After that you get ready the warbow."
			new/obj/jutsu/spider/Rain_Of_Spiders(src)
		if("Sand")
			src<<"<b><font color=lime><b>You have learned your final clan jutsu, Sand Tsunami! This jutsu creates a tsunami of quicksand. People caught in the quicksand will sink and once they are completely trapped in the quicksand you can use sand burial to kill them instantly."
			new/obj/jutsu/sandc/Sand_Tsunami(src)
		if("Sound")
			src<<"<b><font color=lime><b>You have learned your final clan jutsu, Super Sonic Splicing Wave! This move creates a huge wave of sound taking up a quarter of the entire screen! Everyone hit will not only get hit for massive damage but their vision will be temporarily damaged."
			new/obj/jutsu/soundc/Super_Sonic_Splicing_Wave(src)
mob/proc/villjutsuonelearn()
	if(village=="Leaf")
		src<<"You have learned your second village jutsu, Fireball Jutsu. This jutsu will let you breath out a fireball that will create flames that does continuous damage on impact."
		new/obj/jutsu/leaf/Fireball_Jutsu(src)
		villskill1=100
	if(village=="Cloud")
		src<<"You have learned Lightning Shuriken! As long as you have this jutsu your shurikens gets replaced with lightning shurikens, which uses your power instead of strength as multiplier, uses no weaponry and shoot faster."
		new/obj/jutsu/cloud/Lightning_Shuriken(src)
		villskill1=100
	if(village=="Sand")
		src<<"You have learned your first village jutsu, Sand Clone. This jutsu creates clones that have a portion of your health and power that helps you attack."
		new/obj/jutsu/sand/Sand_Clone_Jutsu(src)
		villskill3=100
	if(village=="Sound")
		src<<"You have learned your first village jutsu, Striking Shadow Snake. This jutsu lets you summon a poisonous snake instantly from your sleeves, surprising your enemy and dealing constant damage from the poison after."
		new/obj/jutsu/sound/Striking_Shadow_Snake(src)
		villskill3=100
	if(village == "None" || village == "Akatsuki")
		src<<"You have learned your first village jutsu, Striking Shadow Snake. This jutsu lets you summon a poisonous snake instantly from your sleeves, surprising your enemy and dealing constant damage from the poison after."
		new/obj/jutsu/sound/Striking_Shadow_Snake(src)
		villskill3=100
mob/proc/villjutsutwolearn()
	if(village=="Leaf")
		src<<"You have learned your first village jutsu, Fuuma Shuriken. This move will let you throw a large shuriken that will deal heavy damage at the cost of 30 weaponry."
		new/obj/jutsu/leaf/Fuuma_Shuriken(src)
		villskill1=1000
//	if(village=="Leaf")
//		src<<"You have learned your second village jutsu, Fireball Jutsu. This jutsu will let you breath out a fireball that will create flames that does continuous damage on impact."
//		new/obj/jutsu/leaf/Fireball_Jutsu(src)
//		villskill2=100
	if(village=="Sand")
		src<<"You have learned your second village jutsu, Wind Pressure Blast. This wind move allows you to fire a pressured wind blast that knocks people back, slowing the assault of taijutsu users."
		new/obj/jutsu/sand/Wind_Pressure_Blast(src)
		villskill3=100
	if(village=="Sound")
		src<<"You have learned your second village jutsu, Death Viewing Technique. This jutsu consumes an enemy's vision and forces them to watch their own death as they lose vision of the actual combat."
		new/obj/jutsu/sound/Death_Viewing_Technique(src)
		villskill3=100
	if(village == "None" || village == "Akatsuki")
		src<<"You have learned your first village jutsu, Fuuma Shuriken. This move will let you throw a large shuriken that will deal heavy damage at the cost of 30 weaponry."
		new/obj/jutsu/leaf/Fuuma_Shuriken(src)
		villskill1=1000
mob/proc/villjutsuthreelearn()
	if(village=="Leaf")
		src<<"You have learned your third village jutsu, One Thousand Years of Death. This move will target someone near you and use body flicker to get behind them before striking, addling and damaging the target."
		new/obj/jutsu/leaf/One_Thousand_Years_of_Death(src)
		villskill3=100
	if(village=="Sand")
		src<<"You have learned your third village jutsu, Wind Sword. This powerful jutsu deals a fixed damage of 35 to 60 instantly to anyone in front of you. There is no way for your opponent to predict this and their defense is the only protection they have against this jutsu."
		new/obj/jutsu/sand/Wind_Sword(src)
		villskill3=100
//	if(village=="Sound")
//		src<<"You have learned your third village jutsu, Massacre Shadow Snakes. This is a much more powerful version of Striking Shadow Snake that can hit more than one enemy multiple times!"
//		new/obj/jutsu/sound/Massacre_Shadow_Snakes(src)
	//	villskill3=100
	if(village=="Sound")
		src<<"You have learned your third village jutsu, Shuriken Barrage. This jutsu makes you shoot a wide barrage of shurikens. The large area allows you to hit escaping enemies with ease and is good against multiple enemies or as a distraction."
		new/obj/jutsu/sound/Shuriken_Barrage(src)
		villskill3=100
	if(village == "None" || village == "Akatsuki")
		src<<"You have learned your third village jutsu, Wind Sword. This powerful jutsu deals a fixed damage of 35 to 60 instantly to anyone in front of you. There is no way for your opponent to predict this and their defense is the only protection they have against this jutsu."
		new/obj/jutsu/sand/Wind_Sword(src)
		villskill3=100
mob/proc/villjutsufourlearn()
	if(village=="Leaf")
		src<<"You have learned your final village jutsu, Twin Dragon Weapon Barrage. This move will create a scroll that will shoot rapid streams of kunais in threes at the cost of 150 weaponry."
		new/obj/jutsu/leaf/Twin_Dragon_Weapon_Barrage(src)
		villskill4=100
	if(village=="Sound")
		src<<"You have learned your final village jutsu, Rashoumon. This jutsu will let you create a demonic wall that will heavily damage anyone who walks into it and also creating a shield for projectiles."
		new/obj/jutsu/sound/Rashoumon(src)
		villskill4=1000
	if(village=="Sand")
		src<<"You have learned your final village jutsu, Violent Wind Palm. This powerful jutsu makes you shoot out a tornado that will constantly deal damage and knocks back with a potential to do up to 15 hits."
		new/obj/jutsu/sand/Violent_Wind_Palm(src)
		villskill4=100
	if(village == "None" || village == "Akatsuki")
		src<<"You have learned your final village jutsu, Twin Dragon Weapon Barrage. This move will create a scroll that will shoot rapid streams of kunais in threes at the cost of 150 weaponry."
		new/obj/jutsu/leaf/Twin_Dragon_Weapon_Barrage(src)
		villskill4=100
mob/proc
	prejutsu()
		if(!intense&&weapon)
			intense=1
			overlay()
		if(running)
			icon_state=""
			running=0
			if(fullbody==/obj/stealthsuit)invisibility-=2
			runstep=0
		hengeback()
		cloakoff()
		if(subinvis)
			subinvis=0
			invisibility=2
	stepback(K)
		if(istype(src,/mob/Animal/Lost_Cat))return
		fast=1
		loop
			if(!src||paralysed||imitated||npc||imitation)return
			if(K>0)
				K--
				var/image=new/obj/kimage(loc)
				image:dir=dir
				image:icon=icon
				image:overlays=overlays
				image:invisibility=invisibility
				moving=0
				var/P=dir
				if(dir==NORTH)step(src,SOUTH)
				if(dir==SOUTH)step(src,NORTH)
				if(dir==EAST)step(src,WEST)
				if(dir==WEST)step(src,EAST)
				dir=P
				runstep=0
				spawn(1)goto loop
		fast=0
	stepup(K)
		if(istype(src,/mob/Animal/Lost_Cat))return
		fast=1
		loop
			if(!src||paralysed||imitated||npc||imitation)return
			if(K>0)
				K--
				if(!istype(src,/mob/Animal))
					var/image=new/obj/kimage(loc)
					image:dir=dir
					image:icon=icon
					image:overlays=overlays
				moving=0
				step(src,dir)
				spawn(1)goto loop
		fast=0
	chidorimove()
		loop
			if(!src||paralysed||imitated||imitation||busy!="chidori"&&busy!="raikiri"&&busy!="blackraikiri")return
			step(src,dir)
			spawn(1)goto loop
	jutsulevelup(var/difficulty,var/currentlevel,var/levels)
		if(currentlevel>=levels*100)return
		var/expgain
		if(difficulty==1)expgain=8
		if(difficulty==2)expgain=5
		if(difficulty==3)expgain=2.5
		if(difficulty==4)expgain=1
		if(difficulty==5)expgain=0.5
		if(currentlevel>=levels*100-100)
			variable=expgain/5
			return
		if(currentlevel<200||currentlevel<300&levels>=4)
			variable=expgain
			return
		variable=expgain/2
		return
	blackraikirimove()
		loop
			if(!src||paralysed||imitated||imitation||busy!="blackraikiri")return
			step(src,dir)
			spawn(1)goto loop
	missioncheck()
		if(mission)
			cantmission=1
			return
		cantmission=0
	missionreceive(F,R)
		if(!mission)mission="[F] ([R] Rank)"
		if(F!="Tutorial")src<<"<b><font size=2>Mission Received: [F] ([R] Rank)"
	missioncomplete(F,R,E)
		if("[F] ([R] Rank)"==mission)mission=null
		src<<"<b><font size=2>Mission Complete: [F] ([R] Rank)"
		if(village=="Leaf"&&leafpriority=="Wealth"||village=="Sand"&&sandpriority=="Wealth"||village=="Sound"&&soundpriority=="Wealth"||village=="Cloud"&&cloudpriority=="Wealth")E=round(E*1.3)
		if(sabotaged)
			for(var/mob/player/M in world)if(sabotaged==M)
				M<<"<b><font size=2>You have received [E] ryo from [src]'s mission from your sabotage!"
				M.ryo+=E
				src<<"<b><font size=2>[M] took your ryo award due to his sabotage of the mission billboard!"
				goto gone
		if(E)src<<"<b><font size=2>You have received [E] ryo for that mission!"
		ryo+=E
		gone
		sabotaged=null
		ryorefresh()
		if(R=="D")mrankd++
		if(R=="C")
			mrankc++
			if(prob(50))repgain(0.25,"Completed C rank mission.")
			else repgain(0.1,"Completed C rank mission.")
		if(R=="B")
			mrankb++
			if(prob(50))repgain(0.5,"Completed B rank mission.")
			else repgain(0.25,"Completed B rank mission.")
		if(R=="A")
			mranka++
			if(prob(70))repgain(1,"Completed A rank mission.")
			else repgain(1.5,"Completed A rank mission.")
		if(R=="S")
			mranks++
			if(prob(70))repgain(3,"Completed S rank mission.")
			else repgain(5,"Completed S rank mission.")
		if(!intut)
			missioned=1
			spawn(1200)
				src<<"<b>There are now new missions to be asigned."
				missioned=0
		else missioned=0
	missionfail(F,R)
		if("[F] ([R] Rank)"==mission)mission=null
		sabotaged=null
		src<<"<b><font size=2><font color=red>Mission Fail: [F] ([R] Rank)"
	timer()
		loop
			if(!src||!client)return
			seconds++
			if(seconds>=60)
				seconds=0
				minutes++
			if(minutes>=60)
				minutes=0
				hours++
			if(hours>=24)
				hours=0
				days++
			if(days>=7)
				days=0
				weeks++
			if(hours==1&&minutes==0&&seconds==0&&days==0&&weeks==0&&GM==0)
				world<<output("<b><font color=aqua>[src] has played for 1 hour! He is now a player!","worldbox")
				status="Player"
			if(days==2&&hours==0&&weeks==0&&minutes==0&&seconds==0&&GM==0)
				world<<output("<b><font color=aqua>[src] has played for 2 days! He is now a veteran!","worldbox")
				status="Veteran"
			if(weeks==2&&days==0&&hours==0&&minutes==0&&seconds==0&&GM==0)
				world<<output("<b><font color=aqua>[src] has played for 2 weeks! He is now a legend!","worldbox")
				status="Legend"
			spawn(10)goto loop
	breakresting()
		if(resting)
			src<<output("<b>Someone interupted your rest!","infobox")
			resting=0
			attacking=0
			freeze=0
			buttonjam=0
			icon_state=""
			moving=0
		if(meditating)
			src<<output("<b>You broke your meditation!","infobox")
			meditating=0
			attacking=0
			freeze=0
			buttonjam=0
			icon_state=""
			moving=0
			for(var/obj/chakraarrow/M in world)if(M.owner==src)del M
			for(var/obj/chakraball/M in world)if(M.owner==src)del M
	breakmed()
		src<<output("<b>You broke your meditation!","infobox")
		meditating=0
		attacking=0
		freeze=0
		buttonjam=0
		icon_state=""
		moving=0
		for(var/obj/chakraarrow/M in world)if(M.owner==src)del M
		for(var/obj/chakraball/M in world)if(M.owner==src)del M
	faceme(var/mob/M)
		if(dir==NORTH)M.dir=SOUTH
		if(dir==SOUTH)M.dir=NORTH
		if(dir==EAST)M.dir=WEST
		if(dir==WEST)M.dir=EAST
	faceme2(var/mob/M)
		if(y<M.y)M.dir=SOUTH
		if(y>M.y)M.dir=NORTH
		if(x<M.x)M.dir=WEST
		if(x>M.x)M.dir=EAST
	punchanimation()
		var/P
		if(prob(50))new/obj/punch1(loc)
		else new/obj/punch2(loc)
		overlays+=P
		spawn(3)overlays-=P
	ring64create()
		var/C=0
		var/X=0
		var/Y=0
		while(C<155)
			sleep(-1)
			if(X>16)
				X=0
				Y++
			var/obj/sixtyfour/A=new
			A.owner=usr
			if(X>16)X=16
			if(Y>16)Y=16
			A.loc=locate(x+(X-4),y+(Y-4),z)
			A.icon_state="[X],[Y]"
			X++
			C++
	byakucreate()
		var/C=0
		var/X=0
		var/Y=0
		while(C<100)
			sleep(-1)
			if(X>16)
				X=0
				Y++
			var/obj/byakugan/A=new
			A.layer=MOB_LAYER+89
			if(X>16)X=16
			if(Y>16)Y=16
			A.screen_loc="[X+1],[Y+1]"
			A.icon_state="[X],[Y]"
			client.screen+=A
			X++
			C++
	ring128create()
		var/C=0
		var/X=0
		var/Y=0
		while(C<205)
			sleep(-1)
			if(X>16)
				X=0
				Y++
			var/obj/onetwentyeight/A=new
			A.owner=usr
			if(X>16)X=16
			if(Y>16)Y=16
			A.loc=locate(x+(X-4),y+(Y-4),z)
			A.icon_state="[X],[Y]"
			X++
			C++
	strikeblow(var/mob/M,var/damage)
		M.clothingboosts(src,1)
		if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
		flick("attack",M)
		M.moving=0
		M.loc=loc
		step_rand(M)
		M.moving=0
		step_towards(M,src)
		hp-=damage
		cha-=round(damage/5)
		if(cha<0)cha=0
	hengeback()
		if(henge)
			new/obj/smoke(loc)
			overlays=null
			overlays=savedoverlays
			if(icon_name=="base")icon='base.dmi'
			if(icon_name=="basetan")icon='basetan.dmi'
			if(icon_name=="baseblack")icon='baseblack.dmi'
			if(icon_name=="basepale")icon='basepale.dmi'
			tmpclan=clan
			tmpstatus=status
			tmpvillage=village
			tmprank=rank
			icon_state=""
			name=savedname
			henge=0
	mangekyoublind()
		set background = 1
		spawn(10)
			if(blind>=20)client.lazy_eye=1
			if(blind>=40)see_invisible=2
			if(blind>=60)see_invisible=1
			if(blind>=80)
				see_invisible=0
				client.lazy_eye=5
			if(blind>=100)
				blind=100
				sight=BLIND
			if(sharingan>4)
				var/Y=0
				if(mangekyousecs>=150)Y+=10
				if(mangekyousecs>=1000)Y+=10
				blind++
				mangekyousecs++
				spawn(mangekyousecs)mangekyoublind()
	shadowsewingoff()
		if(sewing)
			freeze=0
			sewing=0
			for(var/obj/shadowsewing/M in world)if(M.owner==src)del M
			for(var/obj/shadowsewingt/T in world)if(T.owner==src)del T
			shadowdir=null
	coffinoff()
		freeze=0
		busy=""
		icon_state=""
		for(var/obj/coffinmove/M in world)if(M.owner==src)del M
		for(var/obj/coffinmovetrail/T in world)if(T.owner==src)del T
	shadowoff()
		if(imitated||imitation||shadowdir||shadow)
			if(shadow)
				shadow=0
				shadowdelay=1
				spawn(30)if(src)shadowdelay=0
			for(var/mob/G in world)if(imitation==G)
				G.imitated=0
				G.freeze=0
				G.shadowdir=null
			if(imitated)for(var/mob/G in world)if(G.imitation==src)
				G.imitation=null
				G.freeze=0
				for(var/obj/imitation/M in world)if(M.owner==G)del M
				for(var/obj/imitationt/T in world)if(T.owner==G)del T
				G.shadowdir=null
			imitation=null
			imitated=0
			freeze=0
			necking=0
			freeze=0
			for(var/obj/imitation/M in world)if(M.owner==src)del M
			for(var/obj/imitationt/T in world)if(T.owner==src)del T
			shadowdir=null
	shadowparaoff()
		if(paraown||paralysed||shadowdir||shadow)
			if(shadow)
				shadow=0
				shadowdelay=1
				spawn(30)if(src)shadowdelay=0
			for(var/mob/G in world)if(paraown==G)
				G.paralysed=0
				G.freeze=0
				G.shadowdir=null
			if(paralysed)for(var/mob/G in world)if(G.paraown==src)
				G.paraown=null
				G.paralysed=0
				G.freeze=0
				for(var/obj/paralysis/M in world)if(M.owner==G)del M
				for(var/obj/paralysist/T in world)if(T.owner==G)del T
				G.shadowdir=null
			paraown=null
			paralysed=0
			necking=0
			freeze=0
			for(var/obj/paralysis/M in world)if(M.owner==src)del M
			for(var/obj/paralysist/T in world)if(T.owner==src)del T
			shadowdir=null
	addle(var/G)
		addled=1
		spawn(G)if(src)addled=0
	firecharge(var/K)
		var/I=0
		loop
			if(I<K)
				spawn(1)
					I++
					var/J=new/obj/fireballcharge(loc)
					spawn(1)
					step(J,dir)
					goto loop
	repgain(var/repamount,var/reason="Unknown",var/chance=100)
		var/originrep=round(repamount,0.05)
		var/appearrep=round(repamount*0.7,0.05)
		if(village=="Leaf"&&leafpriority=="Influence"||village=="Sand"&&sandpriority=="Influence"||village=="Sound"&&soundpriority=="Influence"||village=="Cloud"&&cloudpriority=="Influence")repamount=round(repamount*1.2,0.25)
		if(village=="None"||village=="Akatsuki")return
		if(village=="Leaf")
			if(leafrep>=200||sandrep<=50&&soundrep<=50&&cloudrep<=50)return
			leafrep+=repamount
			if(sandrep<=50)
				if(soundpriority=="Appearance")soundrep-=appearrep
				else soundrep-=originrep
				goto skip
			else
				if(sandpriority=="Appearance")sandrep-=appearrep/2
				else sandrep-=originrep/2
			if(soundrep<=50)
				if(sandpriority=="Appearance")sandrep-=appearrep
				else sandrep-=originrep
			else
				if(soundpriority=="Appearance")soundrep-=appearrep/2
				else soundrep-=originrep/2
			if(cloudrep<=50)
				if(sandpriority=="Appearance")sandrep-=appearrep
				else sandrep-=originrep
				goto skip
			else
				if(cloudpriority=="Appearance")cloudrep-=appearrep/2
				else cloudrep-=originrep/2
		if(village=="Cloud")
			if(cloudrep>=200||sandrep<=50&&leafrep<=50&&soundrep<=50)return
			cloudrep+=repamount
			if(sandrep<=50)
				if(soundpriority=="Appearance")soundrep-=appearrep
				else soundrep-=originrep
				goto skip
			else
				if(sandpriority=="Appearance")sandrep-=appearrep/2
				else sandrep-=originrep/2
			if(leafrep<=50)
				if(soundpriority=="Appearance")soundrep-=appearrep
				else soundrep-=originrep
				goto skip
			else
				if(leafpriority=="Appearance")leafrep-=appearrep/2
				else leafrep-=originrep/2
			if(soundrep<=50)
				if(leafpriority=="Appearance")leafrep-=appearrep
				else leafrep-=originrep
			else
				if(soundpriority=="Appearance")soundrep-=appearrep/2
				else soundrep-=originrep/2
		if(village=="Sand")
			if(sandrep>=200||leafrep<=50&&soundrep<=50&&cloudrep<=50)return
			sandrep+=repamount
			if(leafrep<=50)
				if(soundpriority=="Appearance")soundrep-=appearrep
				else soundrep-=originrep
				goto skip
			else
				if(leafpriority=="Appearance")leafrep-=appearrep/2
				else leafrep-=originrep/2
			if(soundrep<=50)
				if(leafpriority=="Appearance")leafrep-=appearrep
				else leafrep-=originrep
			else
				if(soundpriority=="Appearance")soundrep-=appearrep/2
				else soundrep-=originrep/2
			if(cloudrep<=50)
				if(leafpriority=="Appearance")leafrep-=appearrep
				else leafrep-=originrep
				goto skip
			else
				if(cloudpriority=="Appearance")cloudrep-=appearrep/2
				else cloudrep-=originrep/2
		if(village=="Sound")
			if(soundrep>=200||sandrep<=50&&leafrep<=50&&cloudrep<=50)return
			soundrep+=repamount
			if(leafrep<=50)
				if(sandpriority=="Appearance")sandrep-=appearrep
				else sandrep-=originrep
				goto skip
			else
				if(leafpriority=="Appearance")leafrep-=appearrep/2
				else leafrep-=originrep/2
			if(sandrep<=50)
				if(leafpriority=="Appearance")leafrep-=appearrep
				else leafrep-=originrep
			else
				if(sandpriority=="Appearance")sandrep-=appearrep/2
				else sandrep-=originrep/2
			if(cloudrep<=50)
				if(leafpriority=="Appearance")cloudrep-=appearrep
				else cloudrep-=originrep
				goto skip
			else
				if(cloudpriority=="Appearance")cloudrep-=appearrep/2
				else cloudrep-=originrep/2
		skip
		repcontribute+=repamount
		if(repamount>=1.5)
			for(var/mob/M in world)
				if(M.village==village)M<<output("<b><font color=lime>Village Info: [village] has gained [repamount] influence!([reason])","worldbox")
				else
					if(M.village=="Leaf")
						if(leafpriority=="Appearance")M<<output("<b><font color=lime>Village Info: [M.village] has lost [round(appearrep/2,0.05)] influence!([village] gained influence)","worldbox")
						else M<<output("<b><font color=lime>Village Info: [M.village] has lost [round(originrep/2,0.05)] influence!([village] gained influence)","worldbox")
					if(M.village=="Cloud")
						if(cloudpriority=="Appearance")M<<output("<b><font color=lime>Village Info: [M.village] has lost [round(appearrep/2,0.05)] influence!([village] gained influence)","worldbox")
						else M<<output("<b><font color=lime>Village Info: [M.village] has lost [round(originrep/2,0.05)] influence!([village] gained influence)","worldbox")
					if(M.village=="Sand")
						if(sandpriority=="Appearance")M<<output("<b><font color=lime>Village Info: [M.village] has lost [round(appearrep/2,0.05)] influence!([village] gained influence)","worldbox")
						else M<<output("<b><font color=lime>Village Info: [M.village] has lost [round(originrep/2,0.05)] influence!([village] gained influence)","worldbox")
					if(M.village=="Sound")
						if(soundpriority=="Appearance")M<<output("<b><font color=lime>Village Info: [M.village] has lost [round(appearrep/2,0.05)] influence!([village] gained influence)","worldbox")
						else M<<output("<b><font color=lime>Village Info: [M.village] has lost [round(originrep/2,0.05)] influence!([village] gained influence)","worldbox")
		else src<<output("<b><font color=lime>Village Info: [village] has gained [repamount] influence!([reason])","worldbox")
	repgain2(var/repamount,var/mob/M,var/reason="Unknown",var/reason2="Unknown")
		var/originrep=round(repamount,0.05)
		var/appearrep=round(repamount*0.7,0.05)
		if(village=="Leaf"&&leafpriority=="Influence"||village=="Sand"&&sandpriority=="Influence"||village=="Sound"&&soundpriority=="Influence"||village=="Cloud"&&cloudpriority=="Influence")repamount=round(repamount*1.2,0.25)
		if(village=="None"||village=="Akatsuki")return
		if(M.village=="None"||M.village=="Akatsuki")
			repgain(repamount,reason,reason2)
			return
		if(village=="Leaf")
			if(leafrep>=200)return
			leafrep+=repamount
			if(M.village=="Sand")
				if(sandrep<=50)return
				if(sandpriority=="Appearance")sandrep-=appearrep
				else sandrep-=originrep
			if(M.village=="Sound")
				if(soundrep<=50)return
				if(soundpriority=="Appearance")soundrep-=appearrep
				else soundrep-=originrep
			if(M.village=="Cloud")
				if(cloudrep<=50)return
				if(cloudpriority=="Appearance")cloudrep-=appearrep
				else cloudrep-=originrep
		if(village=="Sand")
			if(sandrep>=200)return
			sandrep+=repamount
			if(M.village=="Leaf")
				if(leafrep<=50)return
				if(leafpriority=="Appearance")leafrep-=appearrep
				else leafrep-=originrep
			if(M.village=="Cloud")
				if(cloudrep<=50)return
				if(cloudpriority=="Appearance")cloudrep-=appearrep
				else cloudrep-=originrep
			if(M.village=="Sound")
				if(soundrep<=50)return
				if(soundpriority=="Appearance")soundrep-=appearrep
				else soundrep-=originrep
		if(village=="Cloud")
			if(cloudrep>=200)return
			cloudrep+=repamount
			if(M.village=="Leaf")
				if(leafrep<=50)return
				if(leafpriority=="Appearance")leafrep-=appearrep
				else leafrep-=originrep
			if(M.village=="Sound")
				if(soundrep<=50)return
				if(soundpriority=="Appearance")soundrep-=appearrep
				else soundrep-=originrep
			if(M.village=="Sand")
				if(sandrep<=50)return
				if(sandpriority=="Appearance")sandrep-=appearrep
				else sandrep-=originrep
		if(village=="Sound")
			if(soundrep>=200)return
			soundrep+=repamount
			if(M.village=="Sand")
				if(sandrep<=50)return
				if(sandpriority=="Appearance")sandrep-=appearrep
				else sandrep-=originrep
			if(M.village=="Cloud")
				if(cloudrep<=50)return
				if(cloudpriority=="Appearance")cloudrep-=appearrep
				else cloudrep-=originrep
			if(M.village=="Leaf")
				if(leafrep<=50)return
				if(leafpriority=="Appearance")leafrep-=appearrep
				else leafrep-=originrep
		repcontribute+=repamount
		M.repcontribute-=repamount
		if(repamount>=1.5)
			for(var/mob/M2 in world)if(M2.village==village)M2<<output("<b><font color=lime>Village Info: [village] has gained [repamount] influence!([reason])","worldbox")
			for(var/mob/M2 in world)if(M2.village==M.village)M2<<output("<b><font color=lime>Village Info: [M.village] has lost [repamount] influence!([reason])","worldbox")
		else
			src<<output("<b><font color=lime>Village Info: [village] has gained [repamount] influence!([reason])","worldbox")
			M<<output("<b><font color=lime>Village Info: [M.village] has lost [repamount] influence!([reason])","worldbox")
	reploss(var/repamount,var/reason="Unknown")
		var/originrep=round(repamount,0.05)
		var/appearrep=round(repamount*0.2,0.05)
		if(village=="Leaf"&&leafpriority=="Appearance"||village=="Sand"&&sandpriority=="Appearance"||village=="Sound"&&soundpriority=="Appearance"||village=="Cloud"&&cloudpriority=="Appearance")repamount=round(repamount*0.7,0.25)
		if(village=="None"||village=="Akatsuki")return
		if(village=="Leaf")
			if(leafrep<=50||sandrep>=200&&soundrep>=200&&cloudrep<=200)return
			leafrep-=repamount
			if(sandrep>=200)
				if(soundpriority=="Influence")soundrep+=appearrep
				else soundrep+=originrep
				goto skip
			else
				if(sandpriority=="Influence")sandrep+=appearrep/2
				else sandrep+=originrep/2
			if(soundrep>=200)
				if(sandpriority=="Influence")sandrep+=appearrep
				else sandrep+=originrep
			else
				if(soundpriority=="Influence")soundrep+=appearrep/2
				else soundrep+=originrep/2
			if(cloudrep<=200)
				if(sandpriority=="Influence")sandrep+=appearrep
				else sandrep+=originrep
				goto skip
			else
				if(cloudpriority=="Influence")cloudrep+=appearrep/2
				else cloudrep+=originrep/2
		if(village=="Cloud")
			if(cloudrep>=50||sandrep<=200&&leafrep<=200&&soundrep<=200)return
			cloudrep-=repamount
			if(sandrep<=200)
				if(soundpriority=="Influence")soundrep+=appearrep
				else soundrep+=originrep
				goto skip
			else
				if(sandpriority=="Influence")sandrep+=appearrep/2
				else sandrep+=originrep/2
			if(leafrep<=200)
				if(soundpriority=="Influence")soundrep+=appearrep
				else soundrep+=originrep
				goto skip
			else
				if(leafpriority=="Influence")leafrep+=appearrep/2
				else leafrep+=originrep/2
			if(soundrep<=200)
				if(leafpriority=="Influence")leafrep+=appearrep
				else leafrep+=originrep
			else
				if(soundpriority=="Influence")soundrep+=appearrep/2
				else soundrep+=originrep/2
		if(village=="Sand")
			if(sandrep<=50||leafrep>=200&&soundrep>=200&&cloudrep<=200)return
			sandrep-=repamount
			if(leafrep>=200)
				if(soundpriority=="Influence")soundrep+=appearrep
				else soundrep+=originrep
				goto skip
			else
				if(leafpriority=="Influence")leafrep+=appearrep/2
				else leafrep+=originrep/2
			if(soundrep>=200)
				if(leafpriority=="Influence")leafrep+=appearrep
				else leafrep+=originrep
			else
				if(soundpriority=="Influence")soundrep+=appearrep/2
				else soundrep+=originrep/2
			if(cloudrep<=200)
				if(leafpriority=="Influence")leafrep+=appearrep
				else leafrep+=originrep
				goto skip
			else
				if(cloudpriority=="Influence")cloudrep+=appearrep/2
				else cloudrep+=originrep/2
		if(village=="Sound")
			if(soundrep<=50||sandrep>=200&&leafrep>=200&&cloudrep<=200)return
			soundrep-=repamount
			if(leafrep>=200)
				if(sandpriority=="Influence")sandrep+=appearrep
				else sandrep+=originrep
				goto skip
			else
				if(leafpriority=="Influence")leafrep+=appearrep/2
				else leafrep+=originrep/2
			if(sandrep>=200)
				if(leafpriority=="Influence")leafrep+=appearrep
				else leafrep+=originrep
			else
				if(sandpriority=="Influence")sandrep+=appearrep/2
				else sandrep+=originrep/2
			if(cloudrep<=200)
				if(leafpriority=="Influence")cloudrep+=appearrep
				else cloudrep+=originrep
				goto skip
			else
				if(cloudpriority=="Influence")cloudrep+=appearrep/2
				else cloudrep+=originrep/2
		skip
		repcontribute-=repamount
		if(repamount>=1.5)
			for(var/mob/M in world)
				if(M.village==village)M<<output("<b><font color=lime>Village Info: [village] has lost [repamount] influence!([reason])","worldbox")
				else
					if(M.village=="Leaf")
						if(leafpriority=="Appearance") M<<output("<b><font color=lime>Village Info: [M.village] has gained [round(appearrep/2,0.05)] influence!([village] lost influence)","worldbox")
						else M<<output("<b><font color=lime>Village Info: [M.village] has gained [round(originrep/2)] influence!([village] lost influence)","worldbox")
					if(M.village=="Cloud")
						if(cloudpriority=="Appearance") M<<output("<b><font color=lime>Village Info: [M.village] has gained [round(appearrep/2,0.05)] influence!([village] lost influence)","worldbox")
						else M<<output("<b><font color=lime>Village Info: [M.village] has gained [round(originrep/2)] influence!([village] lost influence)","worldbox")
					if(M.village=="Sand")
						if(sandpriority=="Appearance") M<<output("<b><font color=lime>Village Info: [M.village] has gained [round(appearrep/2,0.05)] influence!([village] lost influence)","worldbox")
						else M<<output("<b><font color=lime>Village Info: [M.village] has gained [round(originrep/2)] influence!([village] lost influence)","worldbox")
					if(M.village=="Sound")
						if(soundpriority=="Appearance") M<<output("<b><font color=lime>Village Info: [M.village] has gained [round(appearrep/2,0.05)] influence!([village] lost influence)","worldbox")
						else M<<output("<b><font color=lime>Village Info: [M.village] has gained [round(originrep/2)] influence!([village] lost influence)","worldbox")
		else src<<output("<b><font color=lime>Village Info: [village] has lost [repamount] influence!([reason])","worldbox")

obj/proc
	collision(var/mob/M,var/iconstate,var/northy,var/southy,var/westx,var/eastx)
		if(M.isiron)return
		var/K=new/obj/collision
		K:icon_state="[iconstate]"
		K:name=name
		K:dir=dir
		if(K:dir==NORTH)K:pixel_y+=-northy
		if(K:dir==SOUTH)
			K:layer=2
			K:pixel_y+=southy
		if(K:dir==EAST)K:pixel_x+=-eastx
		if(K:dir==WEST)K:pixel_x+=westx
		K:owner=M
		K:loc=M.loc
	projectile(var/mob/O,var/mob/M,var/G)
		if(O.inchunin!=4)if(M==O||O.village==M.village&&!M.pktoggle&&!O.pktoggle&&O.village!="None")
			loc=M.loc
			return
		if(M.isiron)
			loc=M.loc
			return
		var/damage=G
		M.clothingboosts(O)
		if(O.village=="Leaf"&&leafpriority=="Aggressiveness"||O.village=="Sand"&&sandpriority=="Aggressiveness"||O.village=="Sound"&&soundpriority=="Aggressiveness"||O.village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
		if(O.skillpowplus)damage=round(damage*(1.11+(0.03*(O.skillpowplus-1))))
		if(damage<1)damage=1
		if(M.shield||M.pines)damage=0
		if(M.sandshield)
			damage=0
			M.cha-=rand(1,8)
			if(M.cha<=0)
				M.cha=0
				M<<output("You have ran out of chakra!","infobox")
				M.shelloff()
		M.hp-=damage
		new/obj/hit(M.loc)
		M.death(O)
		if(istype(src,/obj/shukakusspear))
			if(M)
				if(M.hp<=0)shukakuhitd(M)
				else shukakuhit(M)
		del(src)
	projectilef(var/mob/O,var/mob/M,var/G,var/T)
		if(O.inchunin!=4)if(M==O||O.village==M.village&&!M.pktoggle&&!O.pktoggle&&O.village!="None")
			loc=M.loc
			return
		if(M.isiron)
			loc=M.loc
			return
		var/damage=G
		M.clothingboosts(O)
		damage=(damage*M.variable)+M.variable2
		if(O.village=="Leaf"&&leafpriority=="Aggressiveness"||O.village=="Sand"&&sandpriority=="Aggressiveness"||O.village=="Sound"&&soundpriority=="Aggressiveness"||O.village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
		if(O.skillpowplus)damage=round(damage*(1.11+(0.03*(O.skillpowplus-1))))
		if(damage<1)damage=1
		if(M.shield||M.pines)damage=0
		if(M.sandshield)
			damage=0
			M.cha-=rand(1,8)
			if(M.cha<=0)
				M.cha=0
				M<<output("You have ran out of chakra!","infobox")
				M.shelloff()
		M.hp-=damage
		if(!M.busy)
			M.busy="frozen"
			spawn(T)M.busy=""
		new/obj/hit(M.loc)
		M.death(O)
		loc=locate(0,0,0)
		spawn(T*2)del(src)
	projectilep(var/mob/O,var/mob/M,var/G)
		if(O.inchunin!=4)if(M==O||O.village==M.village&&!M.pktoggle&&!O.pktoggle&&O.village!="None")
			loc=M.loc
			return
		if(M.isiron)
			loc=M.loc
			return
		loc=M.loc
		var/damage=G
		M.clothingboosts(O)
		damage=(damage*M.variable)+M.variable2
		if(O.village=="Leaf"&&leafpriority=="Aggressiveness"||O.village=="Sand"&&sandpriority=="Aggressiveness"||O.village=="Sound"&&soundpriority=="Aggressiveness"||O.village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
		if(O.skillpowplus)damage=round(damage*(1.11+(0.03*(O.skillpowplus-1))))
		if(damage<1)damage=1
		if(M.shield||M.pines)damage=0
		if(M.sandshield)
			damage=0
			M.cha-=rand(1,8)
			if(M.cha<=0)
				M.cha=0
				M<<output("You have ran out of chakra!","infobox")
				M.shelloff()
		M.hp-=damage
		new/obj/hit(M.loc)
		M.death(O)
	barrageproc(var/time)
		var/times=0
		density=1
		loop
			if(times<time)
				times++
				var/L=new/obj/breakable/Kunai(loc)
				L:owner=owner
				walk(L,dir)
				spawn(3)goto loop
			else
				spawn(15)
				del src
	burn2(var/mob/M)
		for(var/turf/T in oview(src,1))
			for(var/obj/fire/G in oview(T,0))continue
			var/V=new/obj/fire(locate(T.x,T.y,T.z))
			V:fire(15)
			T.burning(M,3)
		del src
	burn3(var/mob/M)
		for(var/turf/T in oview(src,1))
			for(var/obj/fire/G in oview(T,0))continue
			var/V=new/obj/fire(locate(T.x,T.y,T.z))
			V:fire(25)
			T.burning(M,5)
		del src
	burn4(var/mob/M)
		for(var/turf/T in oview(src,2))
			for(var/obj/fire/G in oview(T,0))continue
			var/V=new/obj/fire(locate(T.x,T.y,T.z))
			V:fire(40)
			T.burning(M,8)
		del src
	burnbomb(var/mob/M)
		for(var/turf/T in oview(src,2))
			for(var/obj/fire/G in oview(T,0))continue
			var/V=new/obj/fire(locate(T.x,T.y,T.z))
			V:fire(45)
			T.burning(M,9)
	burnharmless(var/mob/M)
		for(var/obj/beenest/T in oview(src,2))
			if(T.icon_state=="")
				var/B=new/mob/Bees(T.loc)
				B:owner=owner
				owner<<"<b>You have startled the swarm!"
			else
				for(var/obj/usable/Bee_Killing_Blaze_Bomb/M2 in owner)del M2
				owner<<"<b>You have burned the bee nest! Return to kage village to get your reward!"
				new/obj/items/Burned_Bee_Nest(owner)
				var/G=T.loc
				T.loc=locate(0,0,0)
				spawn(300)T.loc=G
		for(var/turf/T in oview(src,2))
			var/V=new/obj/fire(locate(T.x,T.y,T.z))
			V:fire(10)
	burn5(var/mob/M)
		for(var/turf/T in oview(src,3))
			for(var/obj/fire/G in oview(T,0))continue
			var/V=new/obj/fire(locate(T.x,T.y,T.z))
			V:fire(50)
			T.burning(M,10)
		del src
	burngreat(var/mob/M)
		for(var/mob/A in oview(src,3))
			if(M.inchunin!=4)if(M==A||A.village==M.village&&!M.pktoggle&&!A.pktoggle&&A.village!="None")continue
			if(M.isiron)continue
			var/damage=round(round(M.pow/1.2)-(round(A.def/3))+rand(10,13))
			A.clothingboosts(M)
			damage=(damage*A.variable)+A.variable2
			if(M.village=="Leaf"&&leafpriority=="Aggressiveness"||M.village=="Sand"&&sandpriority=="Aggressiveness"||M.village=="Sound"&&soundpriority=="Aggressiveness"||M.village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
			if(M.skillpowplus)damage=round(damage*(1.11+(0.03*(M.skillpowplus-1))))
			if(damage<1)damage=1
			if(A.shield||A.pines)damage=0
			if(A.sandshield)
				damage=0
				A.cha-=rand(1,8)
				if(A.cha<=0)
					A.cha=0
					A<<output("You have ran out of chakra!","infobox")
					A.shelloff()
			A.hp-=damage
			new/obj/hit(A.loc)
			A.death(M)
		for(var/turf/T in oview(src,3))
			for(var/obj/fire/G in oview(T,0))continue
			var/V=new/obj/fire(locate(T.x,T.y,T.z))
			if(M.pow>=190)
				V:fire(70)
				T.burning(M,14)
			else
				if(M.pow>=160)
					V:fire(60)
					T.burning(M,12)
				else
					V:fire(50)
					T.burning(M,10)
		del src
	burndragonfire(var/mob/M)
		if(M.clanskill4>=300)
			for(var/turf/T in oview(3))
				for(var/obj/fire/G in oview(T,0))continue
				var/V=new/obj/fire(locate(T.x,T.y,T.z))
				V:fire(40)
				T.burning(M,9)
		else
			for(var/turf/T in oview(src,2))
				for(var/obj/fire/G in oview(T,0))continue
				var/V=new/obj/fire(locate(T.x,T.y,T.z))
				if(M.clanskill4>=200)
					V:fire(35)
					T.burning(M,7)
				else
					V:fire(25)
					T.burning(M,5)
		del src
obj/blackfire
	icon='amaterasu.dmi'
	layer=50
	New()
		..()
		icon_state=pick("1","2")
		new/obj/bfire2(loc)
		if(prob(40))new/obj/bfire2(loc)
		if(prob(40))
			new/obj/bfire2(loc)
			new/obj/bfire2(loc)
		spawn(rand(40,120))del src
obj/blackfdmg
	New()
		spawn(rand(40,120))del src
		spawn(1)
			loop
				if(!owner)del src
				for(var/mob/M in loc)if(M!=owner&&!M.dead)
					if(owner:village==M.village&&!M.pktoggle&&!owner:pktoggle&&owner:village!="None")return
					var/damage=round(owner:pow*1.8-(round(M.def/3))+rand(33,55))
					M.clothingboosts(owner)
					damage=(damage*M.variable)+M.variable2
					if(owner:village=="Leaf"&&leafpriority=="Aggressiveness"||owner:village=="Sand"&&sandpriority=="Aggressiveness"||owner:village=="Sound"&&soundpriority=="Aggressiveness"||owner:village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
					if(owner:skillpowplus)damage=round(damage*(1.11+(0.03*(usr.skillpowplus-1))))
					if(damage<1)damage=1
					M.hp-=damage
					new/obj/hit(M.loc)
					M.death(owner)
				spawn(rand(5,12))goto loop
//mob/verb/amaterasujutsu()
	//var/T1=new/obj/amaterasu(loc)
	//T1:owner=src
turf/proc/burning(var/owner,var/time)
	var/times=0
	if(owner:shirt==/obj/uchihashirt)time+=3
	spawn(5)
	loop
		if(times<time)
			if(!owner)return
			times++
			for(var/mob/M in locate(x,y,z))if(M!=owner)
				if(owner:inchunin!=4)if(owner:village==M.village&&!M.pktoggle&&!owner:pktoggle&&owner:village!="None")return
				if(M.isiron)continue
				var/damage=round(owner:pow/2.5-(round(M.def/3))+rand(8,14))
				M.clothingboosts(owner)
				damage=(damage*M.variable)+M.variable2
				if(owner:village=="Leaf"&&leafpriority=="Aggressiveness"||owner:village=="Sand"&&sandpriority=="Aggressiveness"||owner:village=="Sound"&&soundpriority=="Aggressiveness"||owner:village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(owner:skillpowplus)damage=round(damage*(1.11+(0.03*(owner:skillpowplus-1))))
				if(damage<1)damage=1
				if(M.shield||M.pines)damage=0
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
				spawn(5)goto loop
obj/fire
	icon='flame.dmi'
	layer=15
	proc/fire(var/T)spawn(T)del src
	New()
		icon_state=pick("1","2")
		new/obj/fire2(loc)
		if(prob(80))
			new/obj/fire2(loc)
			if(prob(40))new/obj/fire2(loc)
		if(prob(40))new/obj/fire2(loc)
		spawn(100)del src
obj/fire2
	icon='flame.dmi'
	layer=15
	proc/firedie()
	New()
		spawn(rand(10,40))del src
		pixel_y=rand(-16,16)
		pixel_x=rand(-16,16)
		icon_state=pick("1","2")
		spawn(100)del src
obj/bfire2
	icon='amaterasu.dmi'
	layer=15
	proc/firedie()
		spawn(rand(0,5))del src
	New()
		pixel_y=rand(-16,16)
		pixel_x=rand(-16,16)
		icon_state=pick("1","2")
		spawn(100)del src
world/proc
	waterwalk()
		loop
			for(var/mob/M in world)if(!M.swim&&M.client&&M.con<100&&M.onwater&&M.pill!="control")
				if(prob(20))M.conexp()
				M.cha-=round((100-M.con)/10)-rand(1,3)
				if(M.cha<1&&!M.paralysed&&!M.imitated)
					M.swim=1
					M.icon_state="swim"
					M.cha=0
					M<<output("<b>You have ran out of chakra for waterwalking. You are now swimming. Make sure you don't run out of energy.","infobox")
			spawn(50)goto loop
client/proc
	screenproc()
		addmischud()
		screen+=new/obj/hotslot/hotslot1
		screen+=new/obj/hotslot/hotslot2
		screen+=new/obj/hotslot/hotslot3
		screen+=new/obj/hotslot/hotslot4
		screen+=new/obj/hotslot/hotslot5
		screen+=new/obj/hotslot/hotslot6
		screen+=new/obj/hotslot/hotslot7
		screen+=new/obj/hotslot/hotslot8
		screen+=new/obj/hotslot/hotslot9
		screen+=new/obj/hotslotnum/bar1
		screen+=new/obj/hotslotnum/bar2
		screen+=new/obj/hotslotnum/bar3
		screen+=new/obj/hotslotnum/bar4
		screen+=new/obj/hotslotnum/bar5
		screen+=new/obj/hotslotnum/bar6
		screen+=new/obj/hotslotnum/bar7
		screen+=new/obj/hotslotnum/bar8
		screen+=new/obj/hotslotnum/bar9
		addmischud()
		screen+=new/obj/hudbuttons/Attack
		screen+=new/obj/hudbuttons/Throw
		screen+=new/obj/hudbuttons/Rest
		screen+=new/obj/hudbuttons/Hide
		screen+=new/obj/hudbuttons/Skill_Tree
		screen+=new/obj/repbar/leaf
		screen+=new/obj/repbar/cloud
		screen+=new/obj/repbar/sand
		screen+=new/obj/repbar/sound
		var/A=new/obj/hudbuttons/Throwing_Weapon_Toggle
		if(mob.kstoggle=="Kunai")A:icon_state="kunai"
		else A:icon_state="shuriken"
		var/C=new/obj/hudbuttons/Betrayal
		if(mob.pktoggle==1)C:icon_state="betrayalon"
		else C:icon_state="betrayaloff"
		screen+=A
		screen+=C