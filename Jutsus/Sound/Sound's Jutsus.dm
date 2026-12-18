mob
	var
		cursing=0
		bitedelay=0
		curseseal=0
		cursedelay=0
		curseused=0
		curselevel=0
	proc
		cursenow()
			if(!curseseal&&!cursedelay&&!dead)
				var/onechance=0
				var/twochance=0
				if(curselevel==1)
					if(village=="Leaf"||village=="Sand"||village=="Cloud")onechance=100
					else
						onechance=60
						twochance=40
				if(curselevel==2)
					if(village=="Leaf"||village=="Sand"||village=="Cloud")onechance=70
					else
						onechance=35
						twochance=80
				if(curselevel>=3)twochance=100
				if(prob(onechance))
					curseseal=1
					range(8)<<"<b><font color='#990099'>[src]'s curse seal fatally activated!"
					spawn(200)
						curseseal=0
						range(8)<<"<b><font color='#990099'>[src]'s curse seal calmed down!"
						cursedelay=1
						spawn(600)cursedelay=0
						overlay()
				else
					if(prob(twochance))
						curseseal=2
						range(8)<<"<b><font color='#990099'>[src]'s curse seal activated."
						if(village=="Sound"||village=="Leaf"||village=="Sand"||village=="Cloud")curseused++
						else curseused+=0.5
						hp+=round(maxhp/2)
						if(curseused==5)
							curselevel=2
							src<<"<b>You feel like your curse seal is not as unstable anymore."
						if(curseused==15)
							curselevel=2
							src<<"<b>You feel like you can partially control your curse seal now."
							new/obj/jutsu/sound/Curse_Seal(src)
						if(curseused==50)
							curselevel=2
							src<<"<b>You have mastered your curse seal."
						spawn(600)
							curseseal=0
							range(8)<<"<b><font color='#990099'>[src]'s curse seal deactivated!"
							overlay()
					else
						curseseal=3
						range(8)<<"<b><font color='#990099'>[src]'s curse seal unstably activated."
						spawn(600)
							curseseal=0
							range(8)<<"<b><font color='#990099'>[src]'s curse seal calmed down!"
							overlay()
				curseregen()
				overlay()
		cursetest(var/M)
			src<<"<b>You have been bitten by [M]!"
			curseseal=4
			curseregen()
			spawn(300)
				if(curseseal)
					curseseal=0
					if(prob(50))
						src<<"The bite stopped it's pain. The dark chakra seems to be contained inside you however."
						curselevel=1
					else src<<"The bite stopped it's pain. The dark chakra expelled from your body."
		cursebite()
			if(rank!="Sound Leader")return
			prejutsu()
			if(bitedelay||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			if(curseseal)
				src<<"<b>You must deactivate your own curse seal for the curse to work."
				return
			for(var/obj/jutsu/sound/Curse_Bite/M in src)M.overlays+='timer.dmi'
			buttonjam=1
			bitedelay=1
			icon_state="jutsu"
			busy="snake"
			var/K=new/obj/cursesnake(loc)
			K:owner=usr
			K:dir=dir
			step(K,dir)
			walk(K,dir)
			curseseal=1
			overlay()
			curseregen()
			spawn(1200)if(curseseal)curseseal=0
			for(var/obj/cursesnaketrail/M in loc)M.icon_state="begin"
			spawn(6000)
				for(var/obj/jutsu/sound/Curse_Bite/M in src)M.overlays-='timer.dmi'
				bitedelay=0
			spawn(100)if(busy=="snake")
				busy=null
				icon_state=""
				buttonjam=0
		curseseal()
			prejutsu()
			if(curseseal)
				if(curseseal==4)return
				range(8)<<"<b><font color='#990099'>[src]'s curse seal deactivated!"
				curseseal=0
				return
			if(cursedelay||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			cursedelay=1
			if(curselevel==3)if(hp*2.5>maxhp&&prob(50))
				src<<"<b>You failed to activate your curse seal."
				goto fail
			for(var/obj/jutsu/sound/Curse_Seal/M in src)M.overlays+='timer.dmi'
			curseseal=2
			range(8)<<"<b><font color='#990099'>[src]'s curse seal activated."
			curseused++
			curseregen()
			overlay()
			hp+=round(maxhp/2)
			if(curseused==50)
				curselevel=2
				src<<"<b>You have mastered your curse seal."
			fail
			if(curselevel==3)
				spawn(1800)
					for(var/obj/jutsu/sound/Curse_Seal/M in src)M.overlays-='timer.dmi'
					cursedelay=0
			else
				spawn(50)
					for(var/obj/jutsu/sound/Curse_Seal/M in src)M.overlays-='timer.dmi'
					cursedelay=0
		constrict(var/snake,var/attacker,var/bindtime,var/damagebind)
			snake:freeze=1
			if(!freeze)freeze=1
			var/damage=round(attacker:pow/2-def/3+rand(6,12))
			clothingboosts(attacker)
			damage=(damage*variable)+variable2
			if(attacker:skillpowplus)damage=round(damage*(1.11+(0.03*(attacker:skillpowplus-1))))
			if(damage<1)damage=1
			if(shield||pines)damage=0
			if(sandshield)
				damage=0
				cha-=rand(1,8)
				if(cha<=0)
					cha=0
					src<<output("You have ran out of chakra!","infobox")
					shelloff()
			hp-=damage
			new/obj/hit(loc)
			spawn(bindtime)
				freeze=0
				if(damagebind)hp-=18
				death(attacker)
				for(var/obj/snakeclone/M in world)if(M.owner==attacker)del M
				del snake
		bittencurse(var/snake,var/attacker)
			snake:freeze=1
			if(!freeze)freeze=1
			cursetest(attacker)
			spawn(50)
				freeze=0
				del snake
		massacresnakes()
		shadowsnake()
			prejutsu()
			if(vdelay1||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			handseals(15,30,1)
			if(!sealpass)return
			jutsulevelup(2,villskill1,4)
			var/BL=villskill1
			villskill1+=variable
			if(BL<200&&villskill1>=200)src<<output("<font size=2><b><font color=lime>Your Striking Shadow Snake is now level 2! You now constrict for 3x the length!","infobox")
			if(BL<300&&villskill1>=300)src<<output("<font size=2><b><font color=lime>Your Striking Shadow Snake is now level 3! Constriction now does damage!","infobox")
			if(BL<400&&villskill1>=400)
				villskill1=1000
				src<<output("<font size=2><b><font color=lime>You have mastered Striking Shadow Snake! You now create a clone in your place when you constrict!","infobox")
			vdelay1=1
			for(var/obj/jutsu/sound/Striking_Shadow_Snake/M in src)M.overlays+='timer.dmi'
			if(villskill1<400)
				buttonjam=1
				icon_state="jutsu"
				busy="snake"
			else
				var/T=new/obj/snakeclone(loc)
				T:icon=icon
				T:dir=dir
				T:overlays=overlays
				T:icon_state="jutsu"
				T:owner=src
				new/obj/smoke(loc)
			var/K=new/obj/strikingsnake(loc)
			K:owner=usr
			K:dir=dir
			step(K,dir)
			walk(K,dir)
			for(var/obj/strikesnaketrail/M in loc)M.icon_state="begin"
			var/sdelay=160
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/sound/Striking_Shadow_Snake/M in src)M.overlays-='timer.dmi'
				vdelay1=0
			spawn(100)if(busy=="snake")
				busy=null
				icon_state=""
				buttonjam=0
		deathviewing()
			prejutsu()
			if(vdelay2||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			handseals(25,45)
			if(!sealpass)return
			jutsulevelup(4,villskill2,3)
			var/BL=villskill2
			villskill2+=variable
			if(BL<200&&villskill2>=200)src<<output("<font size=2><b><font color=lime>Your Death Viewing Technique is now level 2! The vision now lasts longer!","infobox")
			if(BL<300&&villskill2>=300)
				villskill2=1000
				src<<output("<font size=2><b><font color=lime>You have mastered Death Viewing Technique! The attack is now invisible!","infobox")
			vdelay2=1
			for(var/obj/jutsu/sound/Death_Viewing_Technique/M in src)M.overlays+='timer.dmi'
			buttonjam=1
			icon_state="jutsu"
			busy="addled"
			new/obj/Death_Viewing(loc)
			var/L2=new/obj/Death_Viewing(loc)
			var/L3=new/obj/Death_Viewing(loc)
			if(dir==NORTH||dir==SOUTH)
				L2:loc=locate(x+1,y,z)
				L3:loc=locate(x-1,y,z)
			if(dir==EAST||dir==WEST)
				L2:loc=locate(x,y-1,z)
				L3:loc=locate(x,y+1,z)
			for(var/obj/Death_Viewing/M in view(1))
				M.dir=dir
				M.owner=usr
				walk(M,dir)
			var/sdelay=600
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/sound/Death_Viewing_Technique/M in src)M.overlays-='timer.dmi'
				cdelay3=0
			spawn(20)
				busy=null
				icon_state=""
				buttonjam=0
		shurikenbarrage()
			prejutsu()
			if(vdelay3||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			if(villskill4<300)
				if(weap3>=15)
					weap3-=15
					if(weap3<=0)
						usr<<output("<b>Your first weaponry pack has ran out!","infobox")
						weap3=0
						weapmax3=0
				else
					if(weap2>=15)
						weap2-=15
						if(weap2<=0)
							usr<<output("<b>Your second weaponry pack has ran out!","infobox")
							weap2=0
							weapmax2=0
					else
						if(weap1>=15)
							weap1-=15
							if(weap1<=0)
								usr<<output("<b>Your last weaponry pack has ran out!","infobox")
								weap1=0
								weapmax1=0
						else
							usr<<output("<b>You need 15 weaponry!","infobox")
							return
			jutsulevelup(3,villskill4,3)
			var/BL=villskill4
			villskill4+=variable
			if(BL<200&&villskill4>=200)src<<output("<font size=2><b><font color=lime>Your Shuriken Barrage level is now level 2! You now shoot three waves of shurikens!","infobox")
			if(BL<300&&villskill4>=300)
				villskill4=1000
				src<<output("<font size=2><b><font color=lime>You have mastered Shuriken Barrage! It now costs no weaponry!","infobox")
			vdelay3=1
			var/F=0
			var/T=2
			if(villskill3>=200)T++
			loop
				F++
				var/L=new/obj/breakable/Shuriken(loc)
				L:owner=usr
				var/L2=new/obj/breakable/Shuriken(loc)
				L2:owner=usr
				var/L3=new/obj/breakable/Shuriken(loc)
				L3:owner=usr
				var/L4=new/obj/breakable/Shuriken(loc)
				L4:owner=usr
				var/L5=new/obj/breakable/Shuriken(loc)
				L5:owner=usr
				if(dir==NORTH||dir==SOUTH)
					L2:x++
					L3:x+=2
					L4:x--
					L5:x-=2
				if(dir==EAST||dir==WEST)
					L2:y++
					L3:y+=2
					L4:y--
					L5:y-=2
				walk(L,dir)
				walk(L2,dir)
				walk(L3,dir)
				walk(L4,dir)
				walk(L5,dir)
				if(F<T)spawn(2)goto loop
			spawn(150)
				for(var/obj/jutsu/sound/Shuriken_Barrage/M in src)M.overlays-='timer.dmi'
				vdelay3=0
		rashoumon()
			prejutsu()
			if(vdelay4||swim||paralysed||dead||addled||caught||seals||busy)return
			handseals(40,80)
			if(!sealpass)return
			vdelay4=1
			for(var/obj/jutsu/sound/Rashoumon/M in src)M.overlays+='timer.dmi'
			view(8)<<output("<b><font color=silver>[usr]: Rashoumon!","infobox")
			var/A=new/obj/rashoumon(loc)
			step(A,usr.dir)
			if(A:dir==NORTH)A:layer=3
			var/A1=new/obj/rashoumonshield(loc)
			var/A2=new/obj/rashoumonshield(loc)
			var/A3=new/obj/rashoumonshield(loc)
			for(var/obj/rashoumonshield/M in loc)M.owner=usr
			if(dir==NORTH||dir==SOUTH)
				A2:loc=locate(x+1,y,z)
				A3:loc=locate(x-1,y,z)
			if(dir==EAST||dir==WEST)
				A2:loc=locate(x,y+1,z)
				A3:loc=locate(x,y-1,z)
			for(var/obj/rashoumonshield/M in oview(2))if(M.owner==usr)step(M,dir)
			spawn(150)
				if(A)del A
				if(A1)del A1
				if(A2)del A2
				if(A3)del A3
			var/sdelay=600
			//if(skillspeedplus&&!skilldelayhalf)sdelay=(sdelay*0.8)
			//if(skilldelayhalf)sdelay=(sdelay/2)
			spawn(sdelay)
				for(var/obj/jutsu/sound/Rashoumon/M in src)M.overlays-='timer.dmi'
				vdelay4=0