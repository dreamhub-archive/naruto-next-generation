obj/kaitendense
	density=1
	New()
		..()
		spawn(50)del src
mob
	proc
		byakugan()
			hengeback()
			cloakoff()
			if(swim||paralysed||dead||addled||buttonjam||resting||caught||seals||moving||dous||busy)return
			dous=1
			for(var/obj/jutsu/hyuuga/Byakugan/M in src)M.overlays+='timer.dmi'
			spawn(30)
				for(var/obj/jutsu/hyuuga/Byakugan/M in src)M.overlays-='timer.dmi'
				dous=0
			if(!byakugan)
				new/obj/eyeac(loc)
				byakugan++
				client.byakrange=12
				view(8)<<output("<font color=silver><b>[usr]: Byakugan!","infobox")
				if(agi>=70&&con>=70)
					byakugan++
					client.byakrange+=4
				if(agi>=140&&con>=140)
					byakugan++
					client.byakrange+=4
				byakucreate()
				overlay()
				client.addbyakugan()
				client.byakuganupdate()
			else
				client.removebyakugan()
				new/obj/eyeac(loc)
				byakugan=0
				overlay()
				view(8)<<output("<font color=silver><b>[usr] deactivates his Byakugan.","infobox")
		empty()
			prejutsu()
			if(cdelay3||swim||paralysed||dead||addled||!byakugan||resting||caught||seals||busy)return
			cdelay3=1
			jutsulevelup(2,clanskill3,4)
			var/BL=clanskill3
			clanskill3+=variable
			if(BL<200&&clanskill3>=200)src<<output("<font size=2><b><font color=lime>Empty Palm is now level 2! The knockback and stun is increased.","infobox")
			if(BL<300&&clanskill3>=300)src<<output("<font size=2><b><font color=lime>Empty Palm level is now level 3! The knockback and stun is increased.","infobox")
			if(BL<400&&clanskill3>=400)
				clanskill3=1000
				src<<output("<font size=2><b><font color=lime>You have mastered Empty Palm! The stun and knock back is even higher and it now does punch damage no matter where they are!","infobox")
			for(var/obj/jutsu/hyuuga/Empty_Palm/M in src)M.overlays+='timer.dmi'
			flick("attack",usr)
			sleep(5)
			for(var/mob/M in get_step(usr,dir))
				if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")continue
				var/damage=round(str/1.5)-(round(M.def/3))+rand(5,10)
				M.clothingboosts(src,1)
				damage=(damage*M.variable)+M.variable2
				if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
				if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(damage<1)damage=1
				if(M.shield)damage=0
				if(M.pines)
					if(M.pines==2)
						hp-=damage
						new/obj/deflect(M.loc)
						death(M)
						goto skip
					if(M.pines==3)
						hp-=damage*2
						new/obj/deflect(M.loc)
						death(M)
						goto skip
					damage=0
				if(M.sandshield)
					damage=0
					M.cha-=rand(1,8)
					if(M.cha<=0)
						M.cha=0
						M<<output("You have ran out of chakra!","infobox")
						M.shelloff()
				M.hp-=damage
				new/obj/hit(M.loc)
				skip
			var/K=new/obj/empty(loc)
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
			var/sdelay=50
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/hyuuga/Empty_Palm/M in src)M.overlays-='timer.dmi'
				cdelay3=0
		mountain()
			prejutsu()
			if(cdelay5||swim||resting||caught||seals||paralysed||dead||addled||!byakugan||busy)return
			handseals(90,0,1)
			if(!sealpass)return
			cdelay5=1
			new/obj/crater(loc)
			view(8)<<output("<b><font color=aqua>[usr]: Mountain Crusher!","infobox")
			flick("attack",usr)
			for(var/mob/M in get_step(usr,dir))
				if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")continue
				jutsulevelup(4,clanskill5,4)
				var/BL=clanskill5
				clanskill5+=variable
				if(BL<200&&clanskill5>=200)src<<output("<font size=2><b><font color=lime>Mountain Crusher is now level 2! The damage of the jutsu is higher and it knocks back more.","infobox")
				if(BL<300&&clanskill5>=300)src<<output("<font size=2><b><font color=lime>Mountain Crusher level is now level 3! The knockback is even higher and it stuns the opponent briefly.","infobox")
				if(BL<400&&clanskill5>=400)
					clanskill5=1000
					src<<output("<font size=2><b><font color=lime>You have mastered Mountain Crusher! The damage and knockback is even higher now!","infobox")
				var/damage
				if(clanskill5<200)damage=round(str*1.2)-(round(M.def/3))+rand(15,20)
				if(clanskill5<300&&clanskill5>=200)damage=round(str*1.5)-(round(M.def/3))+rand(20,30)
				if(clanskill5>=400)damage=round(str*2)-(round(M.def/3))+rand(25,35)
				M.clothingboosts(src,1)
				damage=(damage*M.variable)+M.variable2
				if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
				if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(damage<1)damage=1
				if(M.shield)damage=0
				if(M.pines)
					if(M.pines==2)
						hp-=damage
						new/obj/deflect(M.loc)
						death(M)
						goto skip
					if(M.pines==3)
						hp-=damage*2
						new/obj/deflect(M.loc)
						death(M)
						goto skip
					damage=0
				if(M.sandshield)
					damage=0
					M.cha-=rand(1,8)
					if(M.cha<=0)
						M.cha=0
						M<<output("You have ran out of chakra!","infobox")
						M.shelloff()
				M.hp-=damage
				M.punchanimation()
				new/obj/hit(M.loc)
				faceme(M)
				if(clanskill5<200)M.stepback(3)
				if(clanskill5<300&&clanskill5>=200)M.stepback(4)
				if(clanskill5<400&&clanskill5>=300)M.stepback(5)
				if(clanskill5>=400)M.stepback(6)
				spawn(6)
					M.death(usr)
					if(clanskill5>=300)if(!M.dead)
						M.freeze=1
						spawn(15)M.freeze=0
				var/K=new/obj/mountainc(loc)
				K:owner=usr
				K:dir=dir
				var/N=16
				loop
					if(N>0)
						N--
						step(K,dir)
						if(K)
							K:moving=0
							goto loop
				sleep(1)
				for(var/obj/mountainc/G in world)if(G:owner==usr)
					G.dir=dir
					flick("c",G)
				for(var/obj/mountainc/G2 in usr.loc)if(G2:owner==usr)flick("e",G2)
			skip
			stepback(1)
			var/sdelay=300
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)cdelay5=0
		kaiten()
			prejutsu()
			if(swim||paralysed||dead||addled||!byakugan||cdelay2||imitated||resting||caught||seals||busy)return
			handseals(25,50,1)
			if(!sealpass)return
			var/BL=clanskill2
			clanskill2+=variable
			if(BL<200&&clanskill2>=200)src<<output("<font size=2><b><font color=lime>Rotation is now level 2! It now destroys all clones near you.","infobox")
			if(BL<300&&clanskill2>=300)
				clanskill2=1000
				src<<output("<font size=2><b><font color=lime>You have mastered Rotation! It now shields from ultimate jutsus!","infobox")
			cdelay2=1
			shield=1
			for(var/obj/jutsu/hyuuga/Rotation/M in src)M.overlays+='timer.dmi'
			busy="shield"
			view(8)<<output("<b><font color=aqua>[usr]: Rotation!","infobox")
			var/K=new/obj/kaiten(loc)
			K:kaitendense()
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
					new/obj/crater(M.loc)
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
					M.hp-=damage*3
					new/obj/hit(M.loc)
					spawn(1)if(M)new/obj/hit(M.loc)
					spawn(2)if(M)new/obj/hit(M.loc)
					M.death(usr)
			if(clanskill2>=200)for(var/mob/Clone/O in oview(3))del O
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/hyuuga/Rotation/M in src)M.overlays-='timer.dmi'
				cdelay2=0
			sleep(slast)
			del K
			busy=null
			shield=0
		sixtyfour()
			if(swim||paralysed||dead||cdelay6||cdelay4||addled||!byakugan||imitated||resting||caught||seals||busy)return
			prejutsu()
			handseals(100,0,1)
			if(!sealpass)return
			cdelay4=1
			for(var/obj/jutsu/hyuuga/One_Twenty_Eight_Palms/M in src)M.overlays+='timer.dmi'
			for(var/obj/jutsu/hyuuga/Sixty_Four_Palms/M in src)M.overlays+='timer.dmi'
			buttonjam=1
			busy="addled"
			icon_state="trigram"
			ring64create()
			var/L=1
			if(str>=60&&con>=70&&agi>=70)L++
			if(str>=100&&con>=110&&agi>=120)L++
			if(str>=135&&con>=135&&agi>=135)L++
			var/Cdelay=15
			if(L>=2)Cdelay-=5
			if(L==4)Cdelay-=3
			view(8)<<output("<b><font color=aqua>[usr]: Eight Trigrams...","infobox")
			sleep(Cdelay)
			view(8)<<output("<b><font color=aqua>[usr]: Sixty-Four Palms!","infobox")
			for(var/mob/M in oview(3))
				if(M.caught||seals||M==usr||village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")continue
				M.caught=1
				M.caughtby=usr
			sleep(5)
			icon_state=""
			var/list/view=view(3,usr)
			for(var/atom/A in view)if(!ismob(A))view-=A
			for(var/mob/A in view)if(A.caughtby!=usr)view-=A
			var/Y=0
			for(var/mob/A in view)Y=1
			if(Y==0)goto skip
			var/OL=loc
			/////////////////////////////////////////////////////////////////////////
			view(8)<<output("<b><font color=aqua>[usr]: Two Palms!","infobox")
			var/target=pick(view)
			var/damage=round((str/3-(round(target:def/3)))/2)+2
			if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
			if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
			if(damage<1)damage=1
			target:punchanimation()
			new/obj/hit(target:loc)
			target:strikeblow(usr,damage)
			spawn(3)
			if(L>2)
				target=pick(view)
				damage=round((str/3-(round(target:def/3)))/2)+2
				if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
				if(damage<1)damage=1
				target:punchanimation()
				new/obj/hit(target:loc)
				target:strikeblow(usr,damage)
			/////////////////////////////////////////////////////////////////////////
			sleep(5)
			/////////////////////////////////////////////////////////////////////////
			view(8)<<output("<b><font color=aqua>[usr]: Four Palms!","infobox")
			if(view==null)goto skip
			target=pick(view)
			damage=round((str/3-(round(target:def/3)))/2)+4
			if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
			if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
			if(damage<1)damage=1
			target:punchanimation()
			new/obj/hit(target:loc)
			target:strikeblow(usr,damage)
			/////////////////////////////////////////////////////////////////////////
			sleep(5)
			/////////////////////////////////////////////////////////////////////////
			view(8)<<output("<b><font color=aqua>[usr]: Eight Palms!","infobox")
			if(view==null)goto skip
			target=pick(view)
			if(L>1)
				target=pick(view)
				damage=round((str/3-(round(target:def/3)))/1,5)+6
				if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
				if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(damage<1)damage=1
				target:punchanimation()
				new/obj/hit(target:loc)
				target:strikeblow(usr,damage)
			/////////////////////////////////////////////////////////////////////////s
			sleep(5)
			/////////////////////////////////////////////////////////////////////////
			view(8)<<output("<b><font color=aqua>[usr]: Sixteen Palms!","infobox")
			if(view==null)goto skip
			target=pick(view)
			damage=round((str/3-(round(target:def/3)))/1)+8
			if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
			if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
			if(damage<1)damage=1
			target:punchanimation()
			new/obj/hit(target:loc)
			target:strikeblow(usr,damage)
			spawn(3)
			if(L>3)
				target=pick(view)
				damage=round((str/3-(round(target:def/3)))/1.5)+8
				if(damage<1)damage=1
				target:punchanimation()
				new/obj/hit(target:loc)
				target:strikeblow(usr,damage)
			/////////////////////////////////////////////////////////////////////////
			sleep(5)
			/////////////////////////////////////////////////////////////////////////
			view(8)<<output("<b><font color=aqua>[usr]: Thirty-Two Palms!","infobox")
			if(view==null)goto skip
			target=pick(view)
			damage=round((str/3-(round(target:def/3))))+10
			if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
			if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
			if(damage<1)damage=1
			target:punchanimation()
			new/obj/hit(target:loc)
			target:strikeblow(usr,damage)
			/////////////////////////////////////////////////////////////////////////
			sleep(5)
			/////////////////////////////////////////////////////////////////////////
			view(8)<<output("<b><font color=aqua>[usr]: Sixty-Four Palms!","infobox")
			if(view==null)goto skip
			target=pick(view)
			damage=round((str/3-(round(target:def/3)))*1.5)+14
			if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
			if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
			if(damage<1)damage=1
			target:punchanimation()
			new/obj/hit(target:loc)
			target:strikeblow(usr,damage)
			spawn(3)
			if(L>4)
				target=pick(view)
				damage=round((str/3-(round(target:def/3)))*1.5)+14
				if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
				if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(damage<1)damage=1
				target:punchanimation()
				new/obj/hit(target:loc)
				target:strikeblow(usr,damage)
			/////////////////////////////////////////////////////////////////////////
			sleep(5)
			target=pick(view)
			damage=round((str/1.5-(round(target:def/3)))*2.2)+25
			if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
			if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
			if(damage<1)damage=1
			target:punchanimation()
			new/obj/hit(target:loc)
			new/obj/crater(target:loc)
			target:strikeblow(usr,damage)
			target:stepback(5)
			sleep(5)
			loc=OL
			for(var/mob/M in view)
				M.caughtby=null
				M.caught=0
				M.death(usr)
			skip
			for(var/obj/sixtyfour/K in world)if(K.owner==usr)del K
			buttonjam=0
			busy=null
			var/sdelay=1800
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/hyuuga/One_Twenty_Eight_Palms/M in src)M.overlays-='timer.dmi'
				for(var/obj/jutsu/hyuuga/Sixty_Four_Palms/M in src)M.overlays-='timer.dmi'
				cdelay4=0
		onetwentyeight()
			if(swim||paralysed||dead||cdelay6||cdelay4||addled||!byakugan||imitated||resting||caught||seals||busy)return
			prejutsu()
			handseals(140,0,1)
			if(!sealpass)return
			cdelay6=1
			for(var/obj/jutsu/hyuuga/One_Twenty_Eight_Palms/M in src)M.overlays+='timer.dmi'
			for(var/obj/jutsu/hyuuga/Sixty_Four_Palms/M in src)M.overlays+='timer.dmi'
			busy="addled"
			buttonjam=1
			icon_state="trigram"
			ring64create()
			var/L=1
			if(agi>=160)L++
			if(agi>=200)L++
			var/Cdelay=15
			if(L==3)Cdelay-=5
			view(8)<<output("<b><font color=aqua>[usr]: Gentle Fist Art!","infobox")
			sleep(Cdelay)
			for(var/obj/sixtyfour/M in world)if(M.owner==usr)del M
			ring128create()
			view(8)<<output("<b><font color=aqua>[usr]: Eight Trigrams, One Hundred and Twenty-Eight Palms!","infobox")
			for(var/mob/M in oview(4))
				if(M.caught||M==usr||village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")goto skipp
				M.caught=1
				M.caughtby=usr
				skipp
			sleep(5)
			icon_state=""
			var/list/view=view(4,usr)
			for(var/atom/A in view)if(!ismob(A))view-=A
			for(var/mob/A in view)if(A.caughtby!=usr)view-=A
			var/Y=0
			for(var/mob/A in view)Y=1
			if(Y==0)goto skip
			var/OL=loc
			/////////////////////////////////////////////////////////////////////////
			view(8)<<output("<b><font color=aqua>[usr]: Two Palms!","infobox")
			var/target=pick(view)
			var/damage=round((str/3-(round(target:def/3)))/2)+2
			if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
			if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
			if(damage<1)damage=1
			target:punchanimation()
			new/obj/hit(target:loc)
			target:strikeblow(usr,damage)
			spawn(2)
			target=pick(view)
			damage=round((str/3-(round(target:def/3)))/2)+2
			if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
			if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
			if(damage<1)damage=1
			target:punchanimation()
			new/obj/hit(target:loc)
			target:strikeblow(usr,damage)
			spawn(4)
			if(L>2)
				target=pick(view)
				damage=round((str/3-(round(target:def/3)))/2)+2
				if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
				if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(damage<1)damage=1
				target:punchanimation()
				new/obj/hit(target:loc)
				target:strikeblow(usr,damage)
			/////////////////////////////////////////////////////////////////////////
			sleep(5)
			/////////////////////////////////////////////////////////////////////////
			view(8)<<output("<b><font color=aqua>[usr]: Four Palms!","infobox")
			if(view==null)goto skip
			target=pick(view)
			damage=round((str/3-(round(target:def/3)))/2)+4
			if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
			if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
			if(damage<1)damage=1
			target:punchanimation()
			new/obj/hit(target:loc)
			target:strikeblow(usr,damage)
			spawn(3)
			if(L>1)
				target=pick(view)
				damage=round((str/3-(round(target:def/3)))/2)+4
				if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
				if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(damage<1)damage=1
				target:punchanimation()
				new/obj/hit(target:loc)
				target:strikeblow(usr,damage)
			/////////////////////////////////////////////////////////////////////////
			sleep(5)
			/////////////////////////////////////////////////////////////////////////
			view(8)<<output("<b><font color=aqua>[usr]: Eight Palms!","infobox")
			if(view==null)goto skip
			target=pick(view)
			target=pick(view)
			damage=round((str/3-(round(target:def/3)))/1.5)+6
			if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
			if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
			if(damage<1)damage=1
			target:punchanimation()
			new/obj/hit(target:loc)
			target:strikeblow(usr,damage)
			spawn(3)
			if(L>2)
				target=pick(view)
				damage=round((str/3-(round(target:def/3)))/1.5)+6
				if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
				if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(damage<1)damage=1
				target:punchanimation()
				new/obj/hit(target:loc)
				target:strikeblow(usr,damage)
			/////////////////////////////////////////////////////////////////////////s
			sleep(5)
			/////////////////////////////////////////////////////////////////////////
			view(8)<<output("<b><font color=aqua>[usr]: Sixteen Palms!","infobox")
			if(view==null)goto skip
			target=pick(view)
			damage=round((str/3-(round(target:def/3))))+8
			if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
			if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
			if(damage<1)damage=1
			target:punchanimation()
			new/obj/hit(target:loc)
			target:strikeblow(usr,damage)
			spawn(3)
			target=pick(view)
			damage=round((str/3-(round(target:def/3))))+8
			if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
			if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
			if(damage<1)damage=1
			target:punchanimation()
			new/obj/hit(target:loc)
			target:strikeblow(usr,damage)
			/////////////////////////////////////////////////////////////////////////
			sleep(5)
			/////////////////////////////////////////////////////////////////////////
			view(8)<<output("<b><font color=aqua>[usr]: Thirty-Two Palms!","infobox")
			if(view==null)goto skip
			target=pick(view)
			damage=round((str/3-(round(target:def/3))))+10
			if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
			if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
			if(damage<1)damage=1
			target:punchanimation()
			new/obj/hit(target:loc)
			target:strikeblow(usr,damage)
			spawn(3)
			if(L>1)
				target=pick(view)
				damage=round((str/3-(round(target:def/3))))+10
				if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
				if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(damage<1)damage=1
				target:punchanimation()
				new/obj/hit(target:loc)
				target:strikeblow(usr,damage)
			/////////////////////////////////////////////////////////////////////////
			sleep(5)
			/////////////////////////////////////////////////////////////////////////
			view(8)<<output("<b><font color=aqua>[usr]: Sixty-Four Palms!","infobox")
			if(view==null)goto skip
			target=pick(view)
			damage=round((str/3-(round(target:def/3)))*1.5)+12
			if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
			if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
			if(damage<1)damage=1
			target:punchanimation()
			new/obj/hit(target:loc)
			target:strikeblow(usr,damage)
			spawn(2)
			target=pick(view)
			damage=round((str/3-(round(target:def/3)))*1.5)+12
			if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
			if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
			if(damage<1)damage=1
			target:punchanimation()
			new/obj/hit(target:loc)
			target:strikeblow(usr,damage)
			spawn(4)
			if(L>2)
				target=pick(view)
				damage=round((str/3-(round(target:def/3)))*1.5)+12
				if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
				if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(damage<1)damage=1
				target:punchanimation()
				new/obj/hit(target:loc)
				target:strikeblow(usr,damage)
			/////////////////////////////////////////////////////////////////////////
			sleep(5)
			/////////////////////////////////////////////////////////////////////////
			view(8)<<output("<b><font color=aqua>[usr]: One Hundred and Twenty-Eight Palms!","infobox")
			if(view==null)goto skip
			target=pick(view)
			damage=round((str/3-(round(target:def/3)))*2)+15
			if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
			if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
			if(damage<1)damage=1
			target:punchanimation()
			new/obj/hit(target:loc)
			target:strikeblow(usr,damage)
			spawn(3)
			if(L>1)
				target=pick(view)
				damage=round((str/3-(round(target:def/3)))*2)+15
				if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
				if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(damage<1)damage=1
				target:punchanimation()
				new/obj/hit(target:loc)
				target:strikeblow(usr,damage)
			/////////////////////////////////////////////////////////////////////////
			sleep(5)
			target=pick(view)
			damage=round((str/1.5-(round(target:def/3)))*3)+30
			if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
			if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
			if(damage<1)damage=1
			target:punchanimation()
			new/obj/hit(target:loc)
			new/obj/crater(target:loc)
			target:strikeblow(usr,damage)
			target:stepback(5)
			sleep(5)
			loc=OL
			for(var/mob/M in view)
				M.caughtby=null
				M.caught=0
				M.death(usr)
			skip
			for(var/obj/onetwentyeight/K in world)if(K.owner==usr)del K
			buttonjam=0
			busy=null
			var/sdelay=2400
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/hyuuga/One_Twenty_Eight_Palms/M in src)M.overlays-='timer.dmi'
				for(var/obj/jutsu/hyuuga/Sixty_Four_Palms/M in src)M.overlays-='timer.dmi'
				cdelay6=0