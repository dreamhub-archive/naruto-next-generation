mob
	proc
		fuumashuriken()
			prejutsu()
			if(busy||vdelay1||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			if(weap3>=5)
				weap3-=5
				if(weap3<=0)
					usr<<output("<b>Your first weaponry pack has ran out!","infobox")
					weap3=0
					weapmax3=0
			else
				if(weap2>=5)
					weap2-=5
					if(weap2<=0)
						usr<<output("<b>Your second weaponry pack has ran out!","infobox")
						weap2=0
						weapmax2=0
				else
					if(weap1>=5)
						weap1-=5
						if(weap1<=0)
							usr<<output("<b>Your last weaponry pack has ran out!","infobox")
							weap1=0
							weapmax1=0
					else
						usr<<output("<b>You need 5 weaponry!","infobox")
						return
			var/L=new/obj/ShurikenF(loc)
			for(var/obj/jutsu/leaf/Fuuma_Shuriken/M in src)M.overlays+='timer.dmi'
			buttonjam=1
			busy="addled"
			vdelay1=1
			L:owner=usr
			sleep(5)
			buttonjam=0
			busy=null
			walk(L,dir)
			spawn(35)
				for(var/obj/jutsu/leaf/Fuuma_Shuriken/M in src)M.overlays-='timer.dmi'
				vdelay1=0
			spawn(80)if(L)del L
		dragonweapon()
			prejutsu()
			if(vdelay4||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			if(villskill4<300)
				if(weap3>=150)
					weap3-=150
					if(weap3<=0)
						usr<<output("<b>Your first weaponry pack has ran out!","infobox")
						weap3=0
						weapmax3=0
				else
					if(weap2>=150)
						weap2-=150
						if(weap2<=0)
							usr<<output("<b>Your second weaponry pack has ran out!","infobox")
							weap2=0
							weapmax2=0
					else
						if(weap1>=150)
							weap1-=150
							if(weap1<=0)
								usr<<output("<b>Your last weaponry pack has ran out!","infobox")
								weap1=0
								weapmax1=0
						else
							usr<<output("<b>You need 150 weaponry!","infobox")
							return
			if(imitation)shadowoff()
			jutsulevelup(3,villskill4,3)
			var/BL=villskill4
			villskill4+=variable
			if(BL<200&&villskill4>=200)src<<output("<font size=2><b><font color=lime>Your Twin Dragon Weapon Barrage level is now level 2! You now fire 12 waves of kunais!","infobox")
			if(BL<300&&villskill4>=300)
				villskill4=1000
				src<<output("<font size=2><b><font color=lime>You have mastered Twin Dragon Weapon Barrage! You now fire 16 waves of kunais with 0 weaponry cost!","infobox")
			view(8)<<output("<b><font color=yellow>[usr]: Twin Dragon Weapon Barrage!","infobox")
			vdelay4=1
			for(var/obj/jutsu/leaf/Twin_Dragon_Weapon_Barrage/M in src)M.overlays+='timer.dmi'
			new/obj/weaponscroll(loc)
			var/B=new/obj/weaponscroll(loc)
			var/C=new/obj/weaponscroll(loc)
			B:icon_state="1"
			C:icon_state="2"
			for(var/obj/weaponscroll/M in loc)
				M.owner=usr
				step(M,dir)
			B:moving=0
			C:moving=0
			if(dir==NORTH)
				step(B,WEST)
				step(C,EAST)
			if(dir==SOUTH)
				step(B,WEST)
				step(C,EAST)
			if(dir==EAST)
				step(B,NORTH)
				step(C,SOUTH)
			if(dir==WEST)
				step(B,SOUTH)
				step(C,NORTH)
			for(var/obj/weaponscroll/M in oview(1))if(M.owner==usr)M.dir=dir
			if(str<150)
				for(var/obj/weaponscroll/M in world)if(M.owner==usr)M.barrageproc(8)
				goto skip
			if(str<200||agi<200)
				for(var/obj/weaponscroll/M in world)if(M.owner==usr)M.barrageproc(12)
				goto skip
			for(var/obj/weaponscroll/M in world)if(M.owner==usr)M.barrageproc(16)
			skip
			spawn(350)
				for(var/obj/jutsu/leaf/Twin_Dragon_Weapon_Barrage/M in src)M.overlays-='timer.dmi'
				vdelay4=0
		fireballjutsu()
			prejutsu()
			if(vdelay2||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			handseals(20,35)
			if(!sealpass)return
			jutsulevelup(3,villskill2,4)
			var/BL=villskill2
			villskill2+=variable
			if(BL<200&&villskill2>=200)src<<output("<font size=2><b><font color=lime>Your Fireball Jutsu level is now level 2! The flames now last longer and the charge time is reduced! Also the fireball size increased!","infobox")
			if(BL<300&&villskill2>=300)src<<output("<font size=2><b><font color=lime>Your Fireball Jutsu level is now level 3! The flame area increased and last even longer!","infobox")
			if(BL<400&&villskill2>=400)
				villskill2=1000
				src<<output("<font size=2><b><font color=lime>You have mastered Fireball Jutsu! The flame area is increased, the charge time is reduced and the flame lasting time is increased!","infobox")
			view(8)<<output("<b><font color=red>[usr]: Fire Style! Fireball Jutsu!","infobox")
			buttonjam=1
			busy="addled"
			vdelay2=1
			for(var/obj/jutsu/leaf/Fireball_Jutsu/M in src)M.overlays+='timer.dmi'
			if(villskill2<200)
				firecharge(10)
				sleep(10)
				var/L=new/obj/fireb/sfireball2(loc)
				L:owner=usr
				step(L,dir)
				sleep(5)
				if(L)walk(L,dir)
				goto skip
			if(villskill2<300)
				firecharge(10)
				sleep(5)
				var/J=new/obj(loc)
				J:icon='fireball.dmi'
				step(J,dir)
				sleep(5)
				del J
				var/L=new/obj/fireb/sfireball3(loc)
				L:owner=usr
				step(L,dir)
				sleep(5)
				if(L)walk(L,dir)
				goto skip
			if(villskill2<400)
				firecharge(8)
				sleep(4)
				var/J=new/obj(loc)
				J:icon='fireball.dmi'
				step(J,dir)
				sleep(4)
				del J
				var/L=new/obj/fireb/sfireball4(loc)
				L:owner=usr
				step(L,dir)
				sleep(2)
				if(L)walk(L,dir)
				goto skip
			var/J=new/obj(loc)
			J:icon='fireball.dmi'
			step(J,dir)
			sleep(2)
			del J
			var/H=new/obj/chargefireball(loc)
			step(H,dir)
			sleep(2)
			del H
			var/L=new/obj/fireb/sfireball5(loc)
			L:owner=usr
			step(L,dir)
			sleep(1)
			if(L)walk(L,dir)
			skip
			buttonjam=0
			busy=null
			spawn(100)
				for(var/obj/jutsu/leaf/Fireball_Jutsu/M in src)M.overlays-='timer.dmi'
				vdelay2=0
			spawn(80)if(L)del L
		constipation()
			prejutsu()
			if(vdelay3||swim||paralysed||dead||addled||imitated||imitation||resting||caught||seals||busy)return
			var/list/choose = list()
			for(var/mob/M in oview(5))
				if(inchunin!=4)if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")continue
				if(M.isiron)continue
				choose.Add(M)
			var/cancel="Cancel"
			choose+=cancel
			var/mob/M = input("Who do you want to use this jutsu on?","") as null|anything in choose
			var/O=0
			for(var/mob/G in oview(5))if(G==M)O=1
			if(M&&O)
				if(vdelay3)return
				jutsulevelup(3,villskill3,3)
				var/BL=villskill3
				villskill3+=variable
				if(BL<200&&villskill3>=200)src<<output("<font size=2><b><font color=lime>Your One Thousand Years of Death level is now level 2! The stun time increased!","infobox")
				if(BL<300&&villskill3>=300)
					villskill3=1000
					src<<output("<font size=2><b><font color=lime>You have mastered One Thousand Years of Death! The stun time increased and the punch is now instant!","infobox")
				for(var/obj/jutsu/leaf/One_Thousand_Years_of_Death/M1 in src)M1.overlays+='timer.dmi'
				buttonjam=1
				vdelay3=1
				busy="teleport"
				new/obj/smoke(loc)
				var/oldloc=loc
				loc=M.loc
				moving=0
				density=0
				teleport=1
				if(M.dir==NORTH)step(usr,SOUTH)
				if(M.dir==SOUTH)step(usr,NORTH)
				if(M.dir==EAST)step(usr,WEST)
				if(M.dir==WEST)step(usr,EAST)
				dir=M.dir
				new/obj/smoke(loc)
				view(8)<<output("<b><font color=silver>[usr]: Secret Jutsu!","infobox")
				sleep(2)
				for(var/mob/N in get_step(usr,dir))
					view(8)<<output("<b><font color=silver>[usr]: One Thousand Years of Death!","infobox")
					N.addled=1
					flick("attack",usr)
					var/damage=round(str/3)+wdmg-(round(N.def/3))+rand(4,9)
					N.clothingboosts(src,1)
					damage=(damage*N.variable)+N.variable2
					if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
					if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
					if(damage<1)damage=1
					if(N.shield)damage=0
					if(N.pines)damage=0
					if(N.sandshield)
						damage=0
						N.cha-=rand(1,8)
						if(N.cha<=0)
							N.cha=0
							N<<output("You have ran out of chakra!","infobox")
							N.shelloff()
					N.hp-=damage
					new/obj/hit(N.loc)
					N.death(usr)
					if(N)
						if(villskill3<200)
							N.stepup(2)
							spawn(15)N.addled=0
							goto skip
						if(villskill3<300)
							N.stepup(3)
							spawn(40)N.addled=0
							goto skip
						N.stepup(4)
						spawn(25)N.addled=0
						goto skip
				skip
				sleep(5)
				new/obj/smoke(loc)
				loc=oldloc
				busy=null
				teleport=0
				density=1
				new/obj/smoke(loc)
				buttonjam=0
				spawn(150)
					for(var/obj/jutsu/leaf/One_Thousand_Years_of_Death/M2 in src)M2.overlays-='timer.dmi'
					vdelay3=0