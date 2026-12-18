obj/stormreleaseparayisingfielddense
	density=1
	New()
		..()
		spawn(50)del src
mob
	var
		blacklightningaura=0
		blacklightningauradelay=0
		blacklightningauraused=0
		blacklightningauralevel=0
mob/proc/blackraikirieffect()
	loop
		if(!client)return
		if(busy=="blackraikiri")
			var/oldeye=client.eye
			client.eye=get_step(src,pick(NORTH,SOUTH,EAST,WEST))
			spawn(1)
				client.eye=oldeye
				goto loop
mob
	proc
		blacklightningaura()
			prejutsu()
			if(blacklightningaura)
				spawn(200)
				if(blacklightningaura==2)return
				range(8)<<"<b><font color='blue'>[src]'s black lightning aura deactivated!"
				blacklightningaura=0
				return
			if(blacklightningauradelay||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			blacklightningauradelay=1
			blacklightningaura=1
			range(8)<<"<b><font color='blue'>[src]'s black lightning aura activated."
			blacklightningauraused++
			overlay()
			if(blacklightningauralevel==1)
				src.pow *= 1.30
				src.def *= 0.40
				spawn(1800)
					for(var/obj/jutsu/blacklightning/Black_Lightning_Aura/M in src)M.overlays-='timer.dmi'
					blacklightningauradelay=0
			else
				spawn(50)
					for(var/obj/jutsu/blacklightning/Black_Lightning_Aura/M in src)M.overlays-='timer.dmi'
					blacklightningauradelay=0
		blacklightningauranow()
			if(!blacklightningaura&&!blacklightningauradelay&&!dead)
				if(blacklightningauralevel==1)
					blacklightningauralevel=1
					range(8)<<"<b><font color='blue'>[src]'s black lightning aura activated."
					if(village=="Sound"||village=="Leaf"||village=="Sand"||village=="Cloud")blacklightningauraused++
					else blacklightningauraused+=0.0
				overlay()
		darkpiercingbolt()
			hengeback()
			cloakoff()
			if(cdelay3||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			handseals(35,80)
			if(!sealpass)return
			cdelay3=1
			for(var/obj/jutsu/blacklightning/Dark_Piercing_Bolt/M in src)M.overlays+='timer.dmi'
			buttonjam=1
			icon_state=""
			busy="addled"
			var/K=new/obj/darkpiercingbolt(loc)
			K:owner=usr
			var/N=4
			K:powmin=4
			K:powmax=16
			if(pow>=65)N++
			if(pow>=80)
				N++
				K:powmin=50
				K:powmax=60
			if(pow>=100)
				N++
				K:powmin=50
				K:powmax=70
			if(pow>=120)
				N++
				K:powmin=65
				K:powmax=70
			K:dir=dir
			loop
				if(N>0)
					N--
					if(K)
						step(K,dir)
						K:moving=0
						goto loop
			for(var/obj/darkpiercingbolt/M in loc)del M
			for(var/obj/darkpiercingbolt/M in get_step(usr,dir))M.icon_state="blast"
			var/sdelay=100
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/blacklightning/Dark_Piercing_Bolt/M in src)M.overlays-='timer.dmi'
				cdelay3=0
			spawn(20)
				busy=null
				icon_state=""
				buttonjam=0
		blackboltbomb()
			prejutsu()
			if(cdelay3||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			handseals(15,40)
			if(!sealpass)return
			jutsulevelup(3,clanskill2,4)
			var/BL=clanskill2
			clanskill2+=variable
			if(BL<200&&clanskill3>=200)src<<"<font size=2><b><font color=lime>Your Black Bolt Bomb Jutsu level is now level 2! The power of the bolt bomb have increased"
			if(BL<300&&clanskill3>=300)src<<"<font size=2><b><font color=lime>Your Black Bolt Bomb Jutsu level is now level 3! The power of the bolt bomb have increased!"
			if(BL<400&&clanskill3>=400)
				clanskill2=1000
				src<<"<font size=2><b><font color=lime>You have mastered Black Bolt Bomb Jutsu! The power of the bolt bomb have increased!"
			view(8)<<"<b><font color=blue>[usr]: Lightning Style! Black Bolt Bomb Jutsu!"
			cdelay3=1
			for(var/obj/jutsu/blacklightning/Black_Bolt_Bomb/M in src)M.overlays+='timer.dmi'
			var/sdelay=100
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/blacklightning/Black_Bolt_Bomb/M in src)M.overlays-='timer.dmi'
				cdelay3=0
			var/L=new/obj/blackboltbomb(loc)
			L:owner=usr
			L:dir=dir
			walk(L,dir)
		blackraikiri()
			hengeback()
			cloakoff()
			if(cdelay4||swim||paralysed||dead||addled||caught||seals||busy)return
			handseals(130,180)
			if(!sealpass)return
			cdelay4=1
			for(var/obj/jutsu/blacklightning/Black_Raikiri/M in src)M.overlays+='timer.dmi'
			buttonjam=1
			busy="addled"
			view(8)<<output("<font color=blue>[usr]:Black Raikiri!","infobox")
			var/ltime=60
			overlays+=/obj/blackraikiri
			goto skip
			skip
			buttonjam=0
			busy="blackraikiri"
			icon_state="chidori"
			blackraikirimove()
			sleep(ltime)
			overlays-=/obj/blackraikiri
			if(busy=="blackraikiri")
				icon_state=""
				busy=null
				src<<output("<b>You lost control of your Black Raikiri !","infobox")
			var/sdelay=1200
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/blacklightning/Black_Raikiri/M in src)M.overlays-='timer.dmi'
				cdelay4=0
		blackthunderdragon()
			prejutsu()
			if(cdelay3||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			handseals(15,30,1)
			if(!sealpass)return
			jutsulevelup(2,clanskill3,5)
			var/BL=clanskill3
			clanskill3+=variable
			if(BL<200&&clanskill5>=200)src<<output("<font size=2><b><font color=lime>Your Black Thunder Dragon is now level 2! The range is now higher!","infobox")
			if(BL<300&&clanskill5>=300)src<<output("<font size=2><b><font color=lime>Your Black Thunder Dragon is now level 3! The range is now higher and it now does more damage!","infobox")
			if(BL<400&&clanskill5>=400)src<<output("<font size=2><b><font color=lime>Your Black Thunder Dragon is now level 4! The range is now higher and it now does more damage!","infobox")
			if(BL<500&&clanskill5>=500)
				clanskill3=1000
				src<<output("<font size=2><b><font color=lime>You have mastered Black Thunder Dragon! The range is now higher and it now does more damage!","infobox")
			cdelay3=1
			for(var/obj/jutsu/blacklightning/Black_Thunder_Dragon/M in src)M.overlays+='timer.dmi'
			buttonjam=1
			icon_state="jutsu"
			busy="addled"
			var/K=new/obj/blackthunderdragon(loc)
			K:owner=usr
			var/N=4
			K:powmin=10
			K:powmax=20
			if(clanskill3>=200)N++
			if(clanskill3>=300)
				N++
				K:powmin=20
				K:powmax=50
			if(clanskill3>=400)
				N++
				K:powmin=50
				K:powmax=70
			if(clanskill3>=500)
				N++
				K:powmin=70
				K:powmax=110
			K:dir=dir
			loop
				if(N>0)
					N--
					if(K)
						step(K,dir)
						if(K)K:moving=0
						goto loop
			for(var/obj/blackthunderdragont/M in loc)M.icon_state="blast"
			var/sdelay=60
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/blacklightning/Black_Thunder_Dragon/M in src)M.overlays-='timer.dmi'
				cdelay3=0
			spawn(20)
				busy=null
				icon_state=""
				buttonjam=0
		stormreleaseparayisingfield()
			prejutsu()
			if(swim||paralysed||dead||addled||cdelay2||imitated||resting||caught||seals||busy)return
			handseals(25,50,1)
			if(!sealpass)return
			var/BL=clanskill2
			clanskill2+=variable
			if(BL<200&&clanskill6>=200)src<<output("<font size=2><b><font color=lime>Storm Release Parayising Field is now level 2! It now destroys all clones near you.","infobox")
			if(BL<300&&clanskill6>=300)
				clanskill2=1000
				src<<output("<font size=2><b><font color=lime>You have mastered Storm Release Parayising Field!","infobox")
			cdelay2=1
			shield=1
			for(var/obj/jutsu/blacklightning/Storm_Release_Parayising_Field/M in src)M.overlays+='timer.dmi'
			busy="shield"
			view(8)<<output("<b><font color=blue>[usr]: Storm Release:Parayising Field!","infobox")
			var/K=new/obj/stormreleaseparayisingfield(loc)
			K:stormreleaseparayisingfielddense()
			var/sdelay=450
			var/slast=10
			if(clanskill2>=200)
				slast+=10
				sdelay-=150
			if(clanskill2>=300)
				slast+=10
				sdelay-=150
			for(var/mob/M in oview(1))
				if(inchunin!=4)if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")continue
				if(M.isiron)continue
				step_towards(M,usr)
				if(M)
					M.stepback(3)
					var/damage=round(str/2.5)+wdmg-(round(M.def/3))+rand(6,9)
					M.clothingboosts(src,1)
					damage=(damage*M.variable)+M.variable2
					if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
					if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
					if(damage<1)damage=1
					if(M.shield||M.pines)damage=0
					if(M.sandshield)
						damage=0
						M.cha-=rand(1,8)
						if(M.cha<=0)
							M.cha=0
							M<<output("You have ran out of chakra!","infobox")
							M.shelloff()
					M.hp-=damage*5
					new/obj/hit(M.loc)
					spawn(1)if(M)new/obj/hit(M.loc)
					spawn(2)if(M)new/obj/hit(M.loc)
					M.death(usr)
			if(clanskill2>=200)for(var/mob/Clone/O in oview(3))del O
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/blacklightning/Storm_Release_Parayising_Field/M in src)M.overlays-='timer.dmi'
				cdelay2=0
			sleep(slast)
			del K
			busy=null
			shield=0