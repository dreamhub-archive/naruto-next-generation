mob
	invisibility=2
	see_invisible=3
	var/clickedplayer=0
	Click()
		if(name=="Tree")return
		if(istype(src,/mob/player))goto skip
		if(usr.clickedplayer)return
		usr.clickedplayer=1
		spawn(50)if(usr)usr.clickedplayer=0
		usr<<"-----------------------------------"
		usr<<"<b>[src]"
		if(!isanimal)usr<<"A [rank] of the [clan] clan from the [village] village."
		usr<<"Level: [level]"
		usr<<"Village: [village]"
		usr<<"Rank: [rank]"
		usr<<"-----------------------------------"
		return
		skip
		..()
	player
		animate_movement=2
		icon='base.dmi'
		Login()
			while(!initialized)sleep(20)
			if(client)
				skey=key
				name=savedname
				//if(!GM)for(var/mob/M in world)if(M.village==village)M<<output("<font color=yellow><B>Info:<font color=silver> [usr] has logged on the server.","worldbox")
				if(GM)world<<output("<font color=red><B>Info:<font color=silver> [usr.status] [usr] has logged on the server.","worldbox")
				if(rank=="Hokage")world<<output("<B><font color=red>The Hokage is now online.","worldbox")
				if(rank=="Kazekage")world<<output("<B><font color=gold>The Kazekage is now online.","worldbox")
				if(rank=="Sound Leader")world<<output("<B><font color=silver>The Sound Leader is now online.","worldbox")
				if(rank=="Akatsuki Leader")world<<output("<B><font color=green>The Akatsuki Leader is now online.","worldbox")
				if(rank=="Taka Leader")world<<output("<B><font color=blue> The Taka Leader is now online.","worldbox")
				if(village=="Leaf")world<<output("<B><font color=green> [usr.status] [usr] from the [village] village has logged on the server.","worldbox")
				if(village=="Sound")world<<output("<B><font color=silver> [usr.status] [usr] from the [village] village has logged on the server.","worldbox")
				if(village=="Sand")world<<output("<B><font color=gold> [usr.status] [usr] from the [village] village has logged on the server.","worldbox")
				if(village=="Taka")world<<output("<B><font color=blue> [usr.status] [usr] from the [village] village has logged on the server.","worldbox")
				if(village=="Akatsuki")world<<output("<B><font color=yellow> [usr.status] [usr] from the [village] village has logged on the server.","worldbox")
				if(village=="None")world<<output("<B><font color=red> [usr.status] [usr] from the [village] village has logged on the server.","worldbox")
				if(key=="981014"||key=="Tarundbz"||key=="Amad2")
					verbs+=typesof(/mob/Owner/verb)
					verbs+=typesof(/mob/GM/verb)
					verbs+=typesof(/mob/Mod/verb)
					status="Owner"
					GM=3
				else if(GM>=3)
					GM=0
					del src
				if(!henge)
					overlay()
					iconrefresh()
				if(GM==2)
					verbs+=typesof(/mob/GM/verb)
					verbs+=typesof(/mob/Mod/verb)
				if(GM==1)verbs+=typesof(/mob/Mod/verb)
				tmpclan=clan
				tmpvillage=village
				tmpstatus=status
				tmprank=rank
				invisibility=2
				if(clanskill1=="MASTERED")clanskill1=1000
				if(villskill1=="MASTERED")villskill1=1000
				timer()
				if(jailtime)jailtime()
				if(muted)muteproc()
				if(village=="None")
					spawn()
						var/before=world.GetMedal("Traitor",src)
						if(!before)spawn()world.SetMedal("Traitor",src)
				if(rank=="Hokage"||rank=="Kazekage"||rank=="Taka Leader"||rank=="Sound Leader"||rank=="Akatsuki Leader")
					verbs+=typesof(/mob/Kage/verb)
					spawn()
						var/before=world.GetMedal("Village Leader",src)
						if(!before)spawn()world.SetMedal("Village Leader",src)
				if(!updated3)
					updated3=1
					getbounty=0
					if(bounty>=1000000||maxbounty>=1000000)
						bounty=0
						maxbounty=0
						src<<"Your bounty has been cleared due to it being infected by the massive bounty virus."
					if(ryo>=1000000)ryo=300000
				if(loc==null)
					if(village=="Leaf")loc=locate(238,345,1)
					if(village=="Cloud")loc=locate(20,20,1)
					if(village=="Sand")loc=locate(100,166,1)
					if(village=="Sound")loc=locate(383,48,1)
					if(intut)loc=locate(104,97,1)
				spawn(1200)missioned=0
				variousbars()
				rundown()
				pkkills()
				for(var/mob/player/M in world)if(bountytarget==M)if(M.bounty==0)
					bountytarget=null
					src<<output("<b>Bounty Info: The bounty on [M] is off.","worldbox")
				for(var/mob/player/M in world)if(M.bountytarget==src)
					if(M.bounty==0)
						M.bountytarget=null
						M<<output("<b>Bounty Info: The bounty on [src] is off.","worldbox")
					else M<<output("<b>Bounty Info: [src] has logged on.","worldbox")
				var/G=0
				for(var/obj/ryo/D in src)G=1
				if(!G)
					new/obj/ryo(src)
					ryorefreshloop()
				client.autosave()
			..()
		New()
			spawn()
				intensedown()
				regen()
				bloodstep()
			..()
		MouseEntered()
			if(tmpvillage=="Leaf")mouse_over_pointer='cursorleaf.dmi'
			if(tmpvillage=="Cloud")mouse_over_pointer='cursorcloud.dmi'
			if(tmpvillage=="Sand")mouse_over_pointer='cursorsand.dmi'
			if(tmpvillage=="Sound")mouse_over_pointer='cursorsound.dmi'
		Click()
			..()
			if(name=="Tree")return
			if(usr.clickedplayer)return
			usr.clickedplayer=1
			spawn(50)usr.clickedplayer=0
			usr<<"-----------------------------------"
			usr<<"<b>[src]"
			usr<<"A [tmprank] of the [tmpclan] clan from the [tmpvillage] village."
			usr<<"Status: [tmpstatus]"
			usr<<"Bounty: [realnum(bounty)] Ryo"
			usr<<"-----------------------------------"
			usr<<"Kills: [kills]"
			usr<<"Deaths: [deaths]"
			usr<<"Village Influence Contribution: [repcontribute]%"
			var/T=(str+def+agi+vit+con+pow)/6
			var/Y=(usr.str+usr.def+usr.agi+usr.vit+usr.con+usr.pow)/6
			if(Y>T+80)usr<<"Killing him would be dishonorable."
			if(Y>T+40&&T+80>Y)usr<<"He is far weaker than you."
			if(Y>T+15&&T+40>Y)usr<<"He is weaker than you."
			if(Y>T+5&&T+15>Y)usr<<"He is slightly weaker than you."
			if(T>=Y&&Y+5>T||Y>T&&T+5<Y)usr<<"He is about the same strength as you."
			if(T>Y+5&&Y+15>T)usr<<"He is slightly stronger than you."
			if(T>Y+15&&Y+40>T)usr<<"He is stronger than you."
			if(T>Y+40&&Y+80>T)usr<<"He is far stronger than you."
			if(T>Y+80)usr<<"Do not try to fight him."
			usr<<"-----------------------------------"
		Bump()
			..()
			if(running)
				icon_state=null
				runstep=0
				running=0
				if(fullbody==/obj/stealthsuit)invisibility-=2
			for(var/obj/Chakra_Barrier/M in get_step(src,dir))
				if(M.owner)if(M.owner==src||village==M.owner:village&&!pktoggle&&!M.owner:pktoggle&&M.owner:village!="None")loc=M.loc
				return
			if(hengel<200)hengeback()
			for(var/mob/M in get_step(src,dir))
				if(M.henge)M.hengeback()
				if(M.cloaking)M.cloakoff()
			if(mission=="Finding Lost Cat (D Rank)")for(var/mob/Animal/Lost_Cat/M in get_step(src,dir))
				for(var/obj/items/Lost_Cat/M2 in src)goto skip
				new/obj/items/Lost_Cat(src)
				del M
				alert(src,"You have caught the lost cat! Return to the kage house to get your reward.")
				skip
			if(imitation||imitated)shadowoff()
			for(var/obj/rashoumonshield/M in get_step(src,dir))if(M.owner!=src&&!M.turns)
				if(village==M.owner:village&&!pktoggle&&!M.owner:pktoggle&&M.owner:village!="None")return
				new/obj/crater(loc)
				var/damage=round(M.owner:def*1.5)-(round(def/3))+rand(1,25)
				clothingboosts(M.owner)
				damage=(damage*variable)+variable2
				if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(damage<1)damage=1
				hp-=damage
				M.turns=1
				new/obj/hit(loc)
				stepback(5)
				sleep(5)
				M.turns=0
				death(M:owner)
			if(busy=="raikiri")
				for(var/mob/M in get_step(src,dir))
					if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")
						loc=M.loc
						return
					new/obj/crater(M.loc)
					var/damage=round(pow*4)-(round(M.def/6))+70
					M.clothingboosts(src,1)
					damage=(damage*M.variable)+M.variable2
					if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
					if(skillpowplus)damage=round(damage*(1.11+(0.03*(skillpowplus-1))))
					if(damage<1)damage=1
					M.hp-=damage
					new/obj/hit(M.loc)
					faceme(M)
					M.stepback(6)
					spawn(6)M.death(src)
				busy=null
				buttonjam=0
				icon_state=""
				overlays-=/obj/chidori
			if(busy=="blackraikiri")
				for(var/mob/M in get_step(src,dir))
					if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")
						loc=M.loc
						return
					new/obj/crater(M.loc)
					var/damage=round(pow*2)-(round(M.def/4.5))+70
					M.clothingboosts(src,1)
					damage=(damage*M.variable)+M.variable2
					if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Mist"&&mistpriority=="Aggressiveness"||village=="Snow"&&snowpriority=="Aggressiveness")damage=round(damage*1.15)
					if(skillpowplus)damage=round(damage*(1.11+(0.03*(skillpowplus-1))))
					if(damage<1)damage=1
					M.hp-=damage
					new/obj/hit(M.loc)
					faceme(M)
					M.stepback(6)
					spawn(6)M.death(src)
				busy=null
				buttonjam=0
				icon_state=""
				overlays-=/obj/blackraikiri
			if(busy=="chidori")
				for(var/mob/M in get_step(src,dir))
					if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None"&&!isiron)
						loc=M.loc
						return
					if(M.isiron)
						loc=M.loc
						return
					new/obj/crater(M.loc)
					var/J=1
					if(clanskill4>=200)J++
					if(clanskill4>=300)J++
					if(clanskill4>=400)J++
					var/damage=round(pow*1.5)-(round(M.def/3))+15
					switch(J)
						if(2)damage=round(pow*2)-(round(M.def/3))+25
						if(3)damage=round(pow*2.5)-(round(M.def/3))+35
						if(4)damage=round(pow*3)-(round(M.def/3))+50
					M.clothingboosts(src,1)
					damage=(damage*M.variable)+M.variable2
					if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
					if(skillpowplus)damage=round(damage*(1.11+(0.03*(skillpowplus-1))))
					if(damage<1)damage=1
					M.hp-=damage
					new/obj/hit(M.loc)
					faceme(M)
					switch(J)
						if(1)M.stepback(3)
						if(2)M.stepback(4)
						if(3)M.stepback(5)
						if(4)M.stepback(6)
					spawn(5)M.death(src)
				busy=null
				buttonjam=0
				icon_state=""
				overlays-=/obj/chidori
			if(busy=="camellia")
				for(var/mob/M in get_step(src,dir))
					if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")
						loc=M.loc
						return
					var/damage=round(usr.str/2)+wdmg-(round(M.def/3))+rand(6,14)
					M.clothingboosts(src,1)
					damage=(damage*M.variable)+M.variable2
					if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
					if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
					if(damage<1)damage=1
					if(M.pines)
						if(M.pines==2)
							hp-=damage
							new/obj/deflect(M.loc)
							death(M)
							loc=M.loc
							goto skipt
						if(M.pines==3)
							hp-=damage*2
							new/obj/deflect(M.loc)
							death(M)
							loc=M.loc
							goto skipt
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
					new/obj/hit(M.loc)
					faceme(M)
					M.stepback(3)
					spawn(3)M.death(src)
					skipt
				busy=null
			if(busy=="camellia")
				for(var/mob/M in get_step(src,dir))
					if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")
						loc=M.loc
						return
					var/damage=round(usr.str/2)+wdmg-(round(M.def/3))+rand(6,14)
					M.clothingboosts(src,1)
					damage=(damage*M.variable)+M.variable2
					if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
					if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
					if(damage<1)damage=1
					if(M.pines)
						if(M.pines==2)
							hp-=damage
							new/obj/deflect(M.loc)
							death(M)
							loc=M.loc
							goto skipt
						if(M.pines==3)
							hp-=damage*2
							new/obj/deflect(M.loc)
							death(M)
							loc=M.loc
							goto skipt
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
					new/obj/hit(M.loc)
					faceme(M)
					M.stepback(3)
					spawn(3)M.death(src)
					skipt
				busy=null
			if(busy=="drill")
				for(var/mob/M in get_step(src,dir))
					if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")
						loc=M.loc
						return
					var/damage=round(usr.str*1.6)+wdmg-(round(M.def/3))+rand(12,16)
					if(dir==M.dir)damage*=2
					M.clothingboosts(src,1)
					damage=(damage*M.variable)+M.variable2
					if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
					if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
					if(damage<1)damage=1
					if(M.pines)
						if(M.pines==2)
							hp-=damage
							new/obj/deflect(M.loc)
							death(M)
							loc=M.loc
							goto skipt
						if(M.pines==3)
							hp-=damage*2
							new/obj/deflect(M.loc)
							death(M)
							loc=M.loc
							goto skipt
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
					new/obj/hit(M.loc)
					M.death(src)
					skipt
					loc=M.loc
					stepup(1)
					busy=null
					icon_state=""
			if(busy=="rasenganhit")
				for(var/mob/M in get_step(src,dir))
					if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")
						loc=M.loc
						return
					new/obj/crater(M.loc)
					var/J=0
					if(con>=80)J++
					if(con>=100)J++
					if(con>=120)J++
					if(con>=140)J++
					var/damage=round(str/3)-(round(M.def/3))+rand(4,7)
					if(J==2)damage=round(str/2.6)-(round(M.def/3))+rand(5,6)
					if(J==3)damage=round(str/2.2)-(round(M.def/3))+7
					if(J==4)damage=round(str/1.75)-(round(M.def/3))+10
					M.clothingboosts(src,1)
					damage=(damage*M.variable)+M.variable2
					if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
					if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
					if(damage<1)damage=1
					M.hp-=damage*5
					new/obj/hit(M.loc)
					spawn(1)new/obj/hit(M.loc)
					spawn(2)new/obj/hit(M.loc)
					spawn(3)new/obj/hit(M.loc)
					spawn(4)new/obj/hit(M.loc)
					faceme(M)
					if(J==1)M.stepback(2)
					if(J==2)M.stepback(3)
					if(J==3)M.stepback(4)
					if(J==4)M.stepback(5)
					sleep(5)
					M.death(src)
		Stat()
			statpanel("Main")
			if(statpanel("Main"))
				stat("-----------------------------------")
				stat("[src]")
				stat("Rank: [tmprank]")
				stat("Status: [tmpstatus]")
				if(village=="Leaf")stat("Village Priority: [leafpriority]")
				if(village=="Cloud")stat("Village Priority: [cloudpriority]")
				if(village=="Sand")stat("Village Priority: [sandpriority]")
				if(village=="Sound")stat("Village Priority: [soundpriority]")
				stat("-----------------------------------")
				stat("Bounty: [realnum(bounty)]")
				stat("Bounty that can be collected: [realnum(getbounty)]")
				stat("Character Age: [hours] hours, [minutes] minutes and [seconds] seconds - [days] days, [weeks] weeks")
				stat("Village Influence Contribution: [repcontribute]%")
				stat("-----------------------------------")
			statpanel("Missions")
			if(statpanel("Missions"))
				stat("-----------------------------------")
				stat("Current Mission: [mission]")
				stat("-----------------------------------")
				stat("Mission Record")
				stat("")
				stat("D Rank: [mrankd]")
				stat("C Rank: [mrankc]")
				stat("B Rank: [mrankb]")
				stat("A Rank: [mranka]")
				stat("S Rank: [mranks]")
				stat("-----------------------------------")
			statpanel("Inventory")
			if(statpanel("Inventory"))
				for(var/obj/ryo/O in contents)stat(O)
				stat("-----------------------------------")
				stat("Weaponry Pack 1: [weap1]/[weapmax1]")
				stat("Weaponry Pack 2: [weap2]/[weapmax2]")
				stat("Weaponry Pack 3: [weap3]/[weapmax3]")
				stat("-----------------------------------")
				for(var/obj/usable/O in contents)stat(O)
				for(var/obj/items/O in contents)stat(O)
			statpanel("Jutsus")
			if(statpanel("Jutsus"))for(var/obj/jutsu/O in contents)stat(O)
		Del()
			for(var/obj/bars/M in world)if(M.barowner==src)del M
			for(var/obj/square/M in world)if(M.owner==usr)del M
			..()
	NPC
		StandNPC
			npc=1
			freeze=1
			icon='NPCs.dmi'
			New()
				..()
				var/B1=new/obj/bars/healthbar(loc)
				B1:barowner=src
				B1:standnpc()
				var/B2=new/obj/bars/chakrabar(loc)
				B2:barowner=src
				B2:standnpc()
			chuninexaminer1
				Ibiki
					name="Ibiki(Chunin Examiner NPC)"
					icon_state="ibiki"
					village="Leaf"
					rank="Special Jounin"
					mouse_over_pointer='cursorleaf.dmi'
				Baki
					name="Baki(Chunin Examiner NPC)"
					icon_state="Baki"
					village="Sand"
					rank="Jounin"
					mouse_over_pointer='cursorsand.dmi'
				Parapa
					name="Parapa(Chunin Examiner NPC)"
					icon_state="Parapa"
					village="Sound"
					rank="Jounin"
					mouse_over_pointer='cursorsound.dmi'
				 Bine
					name="Bine(Chunin Examiner NPC)"
					icon_state="Parapa"
					village="Cloud"
					rank="Jounin"
					mouse_over_pointer='cursorcloud.dmi'
				verb
					Talk()
						set src in oview(3)
						if(village!=usr.village)return
						if(chuninexam==1)if(usr.rank=="Genin")
							switch(alert(usr,"[src]: You. Genin. Are you here for the Chunin Exam?","Chunin Exam","Yes","No"))
								if("Yes")
									usr.inchunin=1
									usr.loc=locate(292,411,1)
									alert(usr,"[src]: Sit down and wait for the written exam to begin. Talk to me if you want to quit the exam. ")
						if(chuninexam==2)
							if(usr.rank=="Genin")
								alert(src,"[src]: Sorry. You're too late. I can't let you in.")
			chuninexaminer2
				name="Ibiki"
				village="Leaf"
				rank="ANBU"
				mouse_over_pointer='cursorleaf.dmi'
				icon_state="ibiki"
				verb
					Talk()
						set src in oview(3)
						switch(alert(usr,"Ibiki: What? Do you want to quit the Chunin Exam?","Chunin Exam","Yes","No"))
							if("Yes")
								usr.inchunin=0
								if(usr.village=="Leaf")usr.loc=locate(291,389,1)
								if(usr.village=="Cloud")usr.loc=locate(20,20,1)
								if(usr.village=="Sand")usr.loc=locate(138,191,1)
								if(usr.village=="Sound")usr.loc=locate(343,89,1)
								alert(usr,"Ibiki: Very well. ")
			SupplySeller
				Genma
					name="Genma(Supply NPC)"
					icon_state="Genma"
					village="Leaf"
					rank="Special Jounin"
					mouse_over_pointer='cursorleaf.dmi'
				Steve
					name="Steve(Supply NPC)"
					icon_state="Steve"
					village="Sand"
					rank="Chunin"
					mouse_over_pointer='cursorsand.dmi'
				John
					name="John(Supply NPC)"
					icon_state="Steve"
					village="Cloud"
					rank="Chunin"
					mouse_over_pointer='cursorcloud.dmi'
				Tsukasa
					name="Tsukasa(Supply NPC)"
					icon_state="Tsukasa"
					village="Sound"
					rank="ANBU"
					mouse_over_pointer='cursorsound.dmi'
				verb
					Buy()
						set src in oview(3)
						switch(input("What would you like to buy?")in list("Weaponry Packs - 1,500 to 100,000 Ryo","Radio - 2,500 Ryo","One Use Tracker - 2,000 Ryo","Tracker - 30,000 Ryo","Smoke Bomb - 1,000 Ryo","Gas Bomb - 3,500 Ryo","Fire Bomb - 2,500 Ryo","Handheld Kunai - 2,000 Ryo","Boxing Gloves - 25,000 Ryo","Katana - 500,000 Ryo","Blood Pill - 20,000 Ryo","Chakra Pill - 35,000 Ryo","Chakra Control Pill - 50,000 Ryo","Nevermind"))
							if("Radio - 2,500 Ryo")
								var/K=0
								for(var/obj/usable/Radio/M in usr)K++
								if(K>=1)
									usr<<output("<font color=silver>[src]: You can only hold one radio at a time.","infobox")
									return
								if(usr.ryo>=2500)
									usr.ryo-=2500
									new/obj/usable/Radio(usr)
								else
									alert(src,"[src]: You don't have enough ryo.")
									return
							if("One Use Tracker - 2,000 Ryo")
								var/K=0
								for(var/obj/usable/Advanced_Tracker/M in usr)K++
								for(var/obj/items/Tracker/M in usr)K++
								for(var/obj/items/One_Use_Tracker/M in usr)K++
								if(K>=1)
									usr<<output("<font color=silver>[src]: You can only hold one tracker at a time.","infobox")
									return
								if(usr.ryo>=2000)
									usr.ryo-=2000
									new/obj/items/One_Use_Tracker(usr)
								else
									alert(src,"[src]: You don't have enough ryo.")
									return
							if("Tracker - 30,000 Ryo")
								var/K=0
								for(var/obj/usable/Advanced_Tracker/M in usr)K++
								for(var/obj/items/Tracker/M in usr)K++
								for(var/obj/items/One_Use_Tracker/M in usr)K++
								if(K>=1)
									usr<<output("<font color=silver>[src]: You can only hold one tracker at a time.","infobox")
									return
								if(usr.ryo>=30000)
									usr.ryo-=30000
									new/obj/items/Tracker(usr)
								else
									alert(src,"[src]: You don't have enough ryo.")
									return
							if("Weaponry Packs - 1,500 to 100,000 Ryo")
								switch(input("Which weaponry pack do you wan't to buy?")in list("20 Pack Weaponry - 1,500 Ryo","50 Pack Weaponry - 5,000 Ryo","100 Pack Weaponry - 15,000 Ryo","250 Pack Weaponry - 40,000 Ryo","500 Pack Weaponry - 100,000 Ryo","Nevermind"))
									if("20 Pack Weaponry - 1,500 Ryo")
										var/K=0
										for(var/obj/usable/M in usr)if(M.isweap)K++
										if(K>=3)
											usr<<output("<font color=silver>[src]: You can only hold 3 packs at the same time!","infobox")
											return
										if(usr.ryo>=1500)
											usr.ryo-=1500
											new/obj/usable/Twenty_Pack_Weaponry(usr)
										else
											alert(src,"[src]: You don't have enough ryo.")
											return
									if("50 Pack Weaponry - 5,000 Ryo")
										var/K=0
										for(var/obj/usable/M in usr)if(M.isweap)K++
										if(K>=3)
											usr<<output("<font color=silver>[src]: You can only hold 3 packs at the same time!","infobox")
											return
										if(usr.ryo>=5000)
											usr.ryo-=5000
											new/obj/usable/Fifty_Pack_Weaponry(usr)
										else
											alert(src,"[src]: You don't have enough ryo.")
											return
									if("100 Pack Weaponry - 15,000 Ryo")
										var/K=0
										for(var/obj/usable/M in usr)if(M.isweap)K++
										if(K>=3)
											usr<<output("<font color=silver>[src]: You can only hold 3 packs at the same time!","infobox")
											return
										if(usr.ryo>=15000)
											usr.ryo-=15000
											new/obj/usable/One_Hundred_Pack_Weaponry(usr)
										else
											alert(src,"[src]: You don't have enough ryo.")
											return
									if("250 Pack Weaponry - 40,000 Ryo")
										var/K=0
										for(var/obj/usable/M in usr)if(M.isweap)K++
										if(K>=3)
											usr<<output("<font color=silver>[src]: You can only hold 3 packs at the same time!","infobox")
											return
										if(usr.ryo>=40000)
											usr.ryo-=40000
											new/obj/usable/Two_Hundred_and_Fifty_Pack_Weaponry(usr)
										else
											alert(src,"[src]: You don't have enough ryo.")
											return
									if("500 Pack Weaponry - 100,000 Ryo")
										var/K=0
										for(var/obj/usable/M in usr)if(M.isweap)K++
										if(K>=3)
											usr<<output("<font color=silver>[src]: You can only hold 3 packs at the same time!","infobox")
											return
										if(usr.ryo>=100000)
											usr.ryo-=100000
											new/obj/usable/Five_Hundred_Pack_Weaponry(usr)
										else
											alert(src,"[src]: You don't have enough ryo.")
											return
							if("Handheld Kunai - 2,000 Ryo")
								if(usr.ryo>=2000)
									usr.ryo-=2000
									new/obj/items/equippable/Handheld_Kunai(usr)
								else
									alert(src,"[src]: You don't have enough ryo.")
									return
							if("Boxing Gloves - 25,000 Ryo")
								if(usr.ryo>=25000)
									usr.ryo-=25000
									new/obj/items/equippable/Boxing_Gloves(usr)
								else
									alert(src,"[src]: You don't have enough ryo.")
									return
							if("Katana - 500,000 Ryo")
								if(usr.ryo>=500000)
									usr.ryo-=500000
									new/obj/items/equippable/Katana(usr)
								else
									alert(src,"[src]: You don't have enough ryo.")
									return
							if("Fire Bomb - 2,500 Ryo")
								if(usr.fireamount>=50)
									usr<<output("<font color=silver>[src]: You can only hold 50 fire bombs at the same time!","infobox")
									return
								var/T=50-fireamount
								if(T<=0)
									usr<<output("<font color=silver>[src]: You can only hold 20 fire bombs at the same time!","infobox")
									return
								var/U=input(usr,"How many fire bombs do you want to buy?(Can buy [T] max)","Fire Bombs") as num
								if(U*2500>usr.ryo)
									alert(src,"[src]: You don't have enough ryo.")
									return
								else
									switch(alert(usr,"Are you sure you want to buy [U] fire bombs?([U*2500] ryo)","Fire Bombs","Yes","No"))
										if("Yes")
											usr.ryo-=2500*U
											if(usr.fireamount<=0)new/obj/usable/Fire_Bomb(usr)
											usr.fireamount+=U
											usr<<"You bought [U] fire bombs. You have [ryo] ryo left."
							if("Smoke Bomb - 1,000 Ryo")
								if(usr.smokeamount>=50)
									usr<<output("<font color=silver>[src]: You can only hold 50 smoke bombs at the same time!","infobox")
									return
								var/T=50-smokeamount
								if(T<=0)
									usr<<output("<font color=silver>[src]: You can only hold 20 gas bombs at the same time!","infobox")
									return
								var/U=input(usr,"How many smoke bombs do you want to buy?(Can buy [T] max)","Smoke Bombs") as num
								if(U*1000>usr.ryo)
									alert(src,"[src]: You don't have enough ryo.")
									return
								else
									switch(alert(usr,"Are you sure you want to buy [U] smoke bombs?([U*1000] ryo)","Smoke Bombs","Yes","No"))
										if("Yes")
											usr.ryo-=1000*U
											if(usr.smokeamount<=0)new/obj/usable/Smoke_Bomb(usr)
											usr.smokeamount+=U
											usr<<"You bought [U] smoke bombs. You have [ryo] ryo left."
							if("Gas Bomb - 3,500 Ryo")
								if(usr.gasamount>=20)
									usr<<output("<font color=silver>[src]: You can only hold 20 gas bombs at the same time!","infobox")
									return
								var/T=20-gasamount
								if(T<=0)
									usr<<output("<font color=silver>[src]: You can only hold 20 gas bombs at the same time!","infobox")
									return
								var/U=input(usr,"How many gas bombs do you want to buy?(Can buy [T] max)","Gas Bombs") as num
								if(U*3500>usr.ryo)
									alert(src,"[src]: You don't have enough ryo.")
									return
								else
									switch(alert(usr,"Are you sure you want to buy [U] gas bombs?([U*3500] ryo)","Gas Bombs","Yes","No"))
										if("Yes")
											usr.ryo-=3500*U
											if(usr.gasamount<=0)new/obj/usable/Gas_Bomb(usr)
											usr.gasamount+=U
											usr<<"You bought [U] gas bombs. You have [ryo] ryo left."
							if("Blood Pill - 20,000 Ryo")
								var/K=0
								for(var/obj/usable/Blood_Pill/M in usr)K++
								if(K>=1)
									usr<<output("<font color=silver>[src]: You can only hold 1 blood pill at the same time!","infobox")
									return
								if(usr.ryo>=20000)
									usr.ryo-=20000
									new/obj/usable/Blood_Pill(usr)
								else
									alert(src,"[src]: You don't have enough ryo.")
									return
							if("Chakra Pill - 35,000 Ryo")
								var/K=0
								for(var/obj/usable/Chakra_Pill/M in usr)K++
								if(K>=2)
									usr<<output("<font color=silver>[src]: You can only hold 2 chakra pills at the same time!","infobox")
									return
								if(usr.ryo>=35000)
									usr.ryo-=35000
									new/obj/usable/Chakra_Pill(usr)
								else
									alert(src,"[src]: You don't have enough ryo.")
									return
							if("Chakra Control Pill - 50,000 Ryo")
								var/K=0
								for(var/obj/usable/Chakra_Control_Pill/M in usr)K++
								if(K>=3)
									usr<<output("<font color=silver>[src]: You can only hold 3 chakra control pills at the same time!","infobox")
									return
								if(usr.ryo>=50000)
									usr.ryo-=50000
									new/obj/usable/Chakra_Control_Pill(usr)
								else
									alert(src,"[src]: You don't have enough ryo.")
									return
							if("Nevermind")return
						usr.ryorefresh()
						usr<<output("<font color=silver>[src]: Here you go.","infobox")
			ClothingSeller
				var/F=0
				New()
					loop
						F=pick(1,2,3,4,5)
						spawn(3000)goto loop
				Ino
					name="Ino(Clothing NPC)"
					icon_state="Ino"
					village="Leaf"
					rank="Chunin"
					mouse_over_pointer='cursorleaf.dmi'
				Zabu
					name="Zabu(Clothing NPC)"
					icon_state="Zabu"
					village="Sand"
					rank="ANBU"
					mouse_over_pointer='cursorsand.dmi'
				Rin
					name="Rin(Clothing NPC)"
					icon_state="Zabu"
					village="Cloud"
					rank="ANBU"
					mouse_over_pointer='cursorcloud.dmi'
				Menik
					name="Menik(Clothing NPC)"
					icon_state="Menik"
					village="Sound"
					rank="Special Jounin"
					mouse_over_pointer='cursorsound.dmi'
				verb
					Buy()
						set src in oview(3)
						if(usr.tmpvillage!=village||usr.cloaking)return
						var/list/equip=list()
						equip.Add("Shirt - 2,000 Ryo")
						equip.Add("Pants - 1,500 Ryo")
						equip.Add("Shoes - 500 Ryo")
						if(F!=4&&F!=3)
							equip.Add("Glasses - 5,000 Ryo")
							equip.Add("Face Mask - 30,000 Ryo")
						if(F!=3&&F!=2)equip.Add("Green Jump Suit - 500,000 Ryo")
						if(F!=2)equip.Add("Cloth Mask - 30,000 Ryo")
						if(F!=1)equip.Add("Blue Undershirt - 15,000 Ryo")
						if(F!=3&&F!=1)
							equip.Add("Orange Jacket - 22,000 Ryo")
							equip.Add("Sunglasses - 8,000 Ryo")
						if(F!=2&&F!=4)
							equip.Add("Black Cloak - 50,000 Ryo")
							equip.Add("Beige Jacket - 35,000 Ryo")
						if(F!=1&&F!=4)
							equip.Add("Waist Scarf - 20,000 Ryo")
							equip.Add("Straw Hat - 8,000 Ryo")
						if(F==1)
							equip.Add("Bandages - 60,000 Ryo")
							equip.Add("Blue Mist Coat - 350,000 Ryo")
						if(F==5)
							equip.Add("Black Shorts - 7,000 Ryo")
							if(clan=="Uchiha")equip.Add("Uchiha Shirt - 35,000 Ryo")
							equip.Add("Combat Helmet - 80,000 Ryo")
						if(rank!="Genin"&&rank!="Academy Student")equip.Add("Village Flak Jacket - 55,000 Ryo")
						equip.Add("Nevermind")
						var/G=input("[src]: What clothing do you want to buy? We get a new shipment of clothings every 5 minutes.)") as null|anything in equip
						if(G=="Beige Jacket - 35,000 Ryo")
							if(usr.ryo>=35000)
								usr.ryo-=35000
								new/obj/items/equippable/Beige_Jacket(usr)
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
						if(G=="Black Cloak - 50,000 Ryo")
							if(usr.ryo>=50000)
								usr.ryo-=50000
								new/obj/items/equippable/Black_Cloak(usr)
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
						if(G=="Bandages - 60,000 Ryo")
							if(usr.ryo>=60000)
								usr.ryo-=60000
								new/obj/items/equippable/Bandages(usr)
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
						if(G=="Waist Scarf - 20,000 Ryo")
							if(usr.ryo>=20000)
								usr.ryo-=20000
								new/obj/items/equippable/Waist_Scarf(usr)
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
						if(G=="Orange Jacket - 22,000 Ryo")
							if(usr.ryo>=22000)
								usr.ryo-=22000
								new/obj/items/equippable/Narutos_Jacket(usr)
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
						if(G=="Blue Mist Coat - 350,000 Ryo")
							if(usr.ryo>=350000)
								usr.ryo-=350000
								new/obj/items/equippable/Blue_Mist_Coat(usr)
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
						if(G=="Black Shorts - 7,000 Ryo")
							if(usr.ryo>=7000)
								usr.ryo-=7000
								new/obj/items/equippable/Black_Shorts(usr)
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
						if(G=="Cloth Mask - 30,000 Ryo")
							if(usr.ryo>=30000)
								usr.ryo-=30000
								new/obj/items/equippable/Cloth_Mask(usr)
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
						if(G=="Face Mask - 30,000 Ryo")
							if(usr.ryo>=30000)
								usr.ryo-=30000
								new/obj/items/equippable/Face_Mask(usr)
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
						if(G=="Green Jump Suit - 500,000 Ryo")
							if(usr.ryo>=50000)
								usr.ryo-=500000
								new/obj/items/equippable/Green_Jump_Suit(usr)
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
						if(G=="Straw Hat - 8,000 Ryo")
							if(usr.ryo>=8000)
								usr.ryo-=80000
								new/obj/items/equippable/Straw_Hat(usr)
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
						if(G=="Shirt - 2,000 Ryo")
							if(usr.ryo>=2000)
								usr.ryo-=2000
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
							switch(input("[src]: Which colour?")in list("Red","Tan","White","Black","Green","Blue","Grey","Orange","Nevermind"))
								if("Nevermind")usr.ryo+=25
								if("Orange")new/obj/items/equippable/Orange_Shirt(usr)
								if("Blue")new/obj/items/equippable/Blue_Shirt(usr)
								if("Black")new/obj/items/equippable/Black_Shirt(usr)
								if("White")new/obj/items/equippable/White_Shirt(usr)
								if("Green")new/obj/items/equippable/Green_Shirt(usr)
								if("Grey")new/obj/items/equippable/Grey_Shirt(usr)
								if("Red")new/obj/items/equippable/Red_Shirt(usr)
								if("Tan")new/obj/items/equippable/Tan_Shirt(usr)
							return
						if(G=="Pants - 1,500 Ryo")
							if(usr.ryo>=1500)
								usr.ryo-=1500
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
							switch(input("[src]: Which colour?")in list("White","Black","Green","Blue","Grey","Orange","Nevermind"))
								if("Nevermind")usr.ryo+=25
								if("Orange")new/obj/items/equippable/Orange_Pants(usr)
								if("Blue")new/obj/items/equippable/Blue_Pants(usr)
								if("Black")new/obj/items/equippable/Black_Pants(usr)
								if("White")new/obj/items/equippable/White_Pants(usr)
								if("Green")new/obj/items/equippable/Green_Pants(usr)
								if("Grey")new/obj/items/equippable/Grey_Pants(usr)
							return
						if(G=="Shoes - 500 Ryo")
							if(usr.ryo>=500)
								usr.ryo-=500
								new/obj/items/equippable/Shoes(usr)
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
						if(G=="Glasses - 5,000 Ryo")
							if(usr.ryo>=500)
								usr.ryo-=500
								new/obj/items/equippable/Glasses(usr)
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
						if(G=="Sunglasses - 8,000 Ryo")
							if(usr.ryo>=500)
								usr.ryo-=500
								new/obj/items/equippable/Sunglasses(usr)
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
						if(G=="Uchiha Shirt - 35,000 Ryo")
							if(usr.clan!="Uchiha")
								alert(usr,"[src]: Uhh. You don't seem like a Uchiha.")
								return
							if(usr.ryo>=35000)
								usr.ryo-=35000
								new/obj/items/equippable/Uchiha_Shirt(usr)
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
						if(G=="Combat Helmet - 80,000 Ryo")
							if(usr.ryo>=80000)
								usr.ryo-=80000
								new/obj/items/equippable/Combat_Helmet(usr)
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
						if(G=="Village Flak Jacket - 55,000 Ryo")
							if(usr.rank=="Genin"||usr.rank=="Academy Student")
								alert(usr,"[src]: You must be at least a Chunin like me to buy this.")
								return
							if(usr.ryo>=55000)
								usr.ryo-=55000
								if(village=="Leaf")new/obj/items/equippable/Leaf_Flak_Jacket(usr)
								if(village=="Sand")new/obj/items/equippable/Sand_Flak_Jacket(usr)
								if(village=="Sound")new/obj/items/equippable/Sound_Flak_Jacket(usr)
								if(village=="Cloud")new/obj/items/equippable/Cloud_Flak_Jacket(usr)
								if(village!=usr.village&&usr.mission=="Stealing Enemy Vests (B Rank)"&&!usr.weedpick)
									usr.weedpick=1
									alert(src,"You have received the vest. Go back to the kage house to receive your reward.")
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
						if(G=="Blue Undershirt - 15,000 Ryo")
							if(usr.ryo>=15000)
								usr.ryo-=15000
								new/obj/items/equippable/Blue_Shinobi_Shirt(usr)
							else
								alert(src,"[src]: You don't have enough ryo.")
								return
						if(G=="Nevermind")return
						usr.ryorefresh()
						usr<<output("<font color=silver>[src]: Here you go.","infobox")
			SpecialClothingSeller
				Berlin
					name="Berlin(Clothing NPC)"
					icon_state="Berlin"
					village="Cloud"
					rank="Jounin"
				verb
					Buy()
						set src in oview(3)
						if(usr.rank=="Genin"||usr.rank=="Academy Student")
							alert(src,"[src]: Only Chuunins and up or defected shinobis can use my store.")
						switch(input("[src]: What do you want?")in list("Black Shinobi Headband - 75,000 Ryo","Mist Demon Suit - 150,000 Ryo","Combat Armor - 250,000 Ryo","Stealth Suit - 350,000 Ryo","Advanced Tracker - 800,000 Ryo","Nevermind"))
							if("Black Shinobi Headband - 75,000 Ryo")
								if(usr.ryo>=75000)
									usr.ryo-=75000
									new/obj/items/equippable/Black_Shinobi_Headband(usr)
								else
									alert(src,"[src]: You don't have enough ryo.")
									return
							if("Mist Demon Suit - 150,000 Ryo")
								if(usr.ryo>=150000)
									usr.ryo-=150000
									new/obj/items/equippable/Mist_Demon_Suit(usr)
								else
									alert(src,"[src]: You don't have enough ryo.")
									return
							if("Combat Armor - 250,000 Ryo")
								if(usr.ryo>=250000)
									usr.ryo-=250000
									new/obj/items/equippable/Combat_Armor(usr)
								else
									alert(src,"[src]: You don't have enough ryo.")
									return
							if("Stealth Suit - 350,000 Ryo")
								if(usr.ryo>=350000)
									usr.ryo-=350000
									new/obj/items/equippable/Stealth_Suit(usr)
								else
									alert(src,"[src]: You don't have enough ryo.")
									return
							if("Advanced Tracker - 800,000 Ryo")
								var/K=0
								for(var/obj/usable/Advanced_Tracker/M in usr)K++
								for(var/obj/items/Tracker/M in usr)K++
								for(var/obj/items/One_Use_Tracker/M in usr)K++
								if(K>=1)
									usr<<output("<font color=silver>[src]: You can only hold one tracker at a time.","infobox")
									return
								if(usr.ryo>=800000)
									usr.ryo-=800000
									new/obj/usable/Advanced_Tracker(usr)
								else
									alert(src,"[src]: You don't have enough ryo.")
									return
							if("Nevermind")return
						usr.ryorefresh()
						usr<<output("<font color=silver>[src]: Here you go.","infobox")
			Jiraiya
				name="(NPC)Jiraiya(Leaf/Neutral)"
				village="Leaf"
				rank="Sage"
				mouse_over_pointer='cursorleaf.dmi'
				icon_state="Jiraiya"
				clan=""
				level=73
			Konohamaru
				name="(NPC)Konohamaru(Leaf/Neutral)"
				village="Leaf"
				mouse_over_pointer='cursorleaf.dmi'
				icon_state="Konohamaru"
				clan="Sarutobi"
				rank="Academy Student"
				level=6
			Teuchi
				name="(NPC)Teuchi(Leaf)"
				village="Leaf"
				mouse_over_pointer='cursorleaf.dmi'
				icon_state="Teuchi"
				clan="None"
				rank="Civilian"
				level=8
			Ayame
				name="(NPC)Ayame(Leaf)"
				village="Leaf"
				mouse_over_pointer='cursorleaf.dmi'
				icon_state="Ayame"
				clan="None"
				rank="Civilian"
				level=3
			Kakuzu
				name="(NPC)Kakuzu(Akatsuki)"
				village="Akatsuki"
				clan="Grudge"
				icon='Akatsuki.dmi'
				icon_state="Kakuzu"
				rank="S-Ranked Criminal"
				level=79
			Hidan
				name="(NPC)Hidan(Akatsuki)"
				village="Akatsuki"
				clan="Jashin"
				icon='Akatsuki.dmi'
				icon_state="Hidan"
				rank="S-Ranked Criminal"
				level=64
			Kisame
				name="(NPC)Kisame(Akatsuki)"
				village="Akatsuki"
				clan="Shark"
				icon='Akatsuki.dmi'
				icon_state="Kisame"
				rank="S-Ranked Criminal"
				level=81
			Itachi
				name="(NPC)Itachi(Akatsuki)"
				village="Akatsuki"
				clan="Uchiha"
				icon='Akatsuki.dmi'
				icon_state="Itachi"
				rank="S-Ranked Criminal"
				level=87
			Pein
				name="(NPC)Pein(Akatsuki)"
				village="Akatsuki"
				clan="Six Paths"
				icon='Akatsuki.dmi'
				icon_state="Pein"
				rank="S-Ranked Criminal"
				level=118
			Konan
				name="(NPC)Konan(Akatsuki)"
				village="Akatsuki"
				clan="Origami"
				icon='Akatsuki.dmi'
				icon_state="Konan"
				rank="S-Ranked Criminal"
				level=83
			Sasori
				name="(NPC)Sasori(Akatsuki)"
				village="Akatsuki"
				clan="Puppeteer"
				icon='Akatsuki.dmi'
				icon_state="Sasori"
				rank="S-Ranked Criminal"
				level=77
			Deidara
				name="(NPC)Deidara(Akatsuki)"
				village="Akatsuki"
				clan="Clay"
				icon='Akatsuki.dmi'
				icon_state="Diedera"
				rank="S-Ranked Criminal"
				level=71
			Zetsu
				name="Zetsu(Mission NPC)"
				village="Akatsuki"
				clan="Flytrap"
				icon='Akatsuki.dmi'
				icon_state="Zetsu"
				rank="S-Ranked Criminal"
				level=59
			Tobi
				name="(NPC)Tobi(Akatsuki)"
				village="Akatsuki"
				clan="Uchiha"
				icon='Akatsuki.dmi'
				icon_state="Tobi"
				rank="S-Ranked Criminal"
				density=0
				level=121
				New()
					..()
					loop
						invisibility=0
						loc=locate(rand(100,500),rand(100,500),pick(1,2))
						spawn(30)
							invisibility=10
							spawn(6000)goto loop
		RandomNPC
			var/tmp/spawnowner
			cha=100000
			maxcha=100000
			weap1=100000
			weapmax1=100000
			var
				hp1
				hp2
				stat1
				stat2
			New()
				var/insertname=pick("Damien","Karuji","Kureno","Watanabe","Masaki","Ryuujin","Naritada","Mokuba","Kanou","Matsushita","Daishichirou","Myouji","Toshiyuki","Nikaidou","Kazutsune","Togourou","Jou","Lark","Suzuku","Lelouch","Suemasa","Ishida","Ryorokuro")
				name="(NPC)[insertname]([village])"
				hair=pick("Asuma","Kakashi","Deidara","Kimimaro","Neji","Naruto","Shikamaru","Dragonball Z","Berlin","Generic")
				icon=pick('base.dmi','basetan.dmi','baseblack.dmi')
				maxhp=rand(hp1,hp2)
				hp=maxhp
				str=rand(stat1,stat2)
				vit=rand(stat1,stat2)
				agi=rand(stat1,stat2)
				pow=rand(stat1,stat2)
				con=rand(stat1,stat2)
				def=rand(stat1,stat2)
				level=rand(22,34)
				if(village=="Sound")level+=rand(4,8)
				var/B1=new/obj/bars/healthbar(loc)
				B1:barowner=src
				B1:refresh()
				var/B2=new/obj/bars/chakrabar(loc)
				B2:barowner=src
				B2:refresh()
				..()
			Bump(A)
				..()
				if(ismob(A))
					if(attacking)return
					if(A:village==village&&!A:pktoggle)return
					var/damage=round(str/3)-(round(A:def/3))+rand(3,5)
					A:clothingboosts(src,1)
					damage=(damage*A:variable)+A:variable2
					if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
					if(damage<1)damage=1
					if(A:shield)damage=0
					if(A:pines)
						if(A:pines==2)
							hp-=damage
							new/obj/deflect(A:loc)
							death(A)
							loc=A:loc
							goto skipt
						if(A:pines==3)
							hp-=damage*2
							new/obj/deflect(A:loc)
							death(A)
							loc=A:loc
							goto skipt
						damage=0
					if(A:sandshield)
						damage=0
						A:cha-=rand(1,4)
						if(A:cha<=0)
							A:cha=0
							A<<output("You have ran out of chakra!","infobox")
							A:shelloff()
					A:hp-=damage
					new/obj/hit(A:loc)
					flick("attack",src)
					A:death(src)
					skipt
					attacking=1
					spawn(15)
					attacking=0
			Del()
				if(spawnowner)spawnowner:spawnproc()
				loc=locate(0,0,0)
				name="Void Dweller"
				spawn(2000)..()
			leafcombatguy
				icon='base.dmi'
				village="Leaf"
				hp1=220
				hp2=350
				stat1=25
				stat2=45
				rundelay=2
				rank="Chunin"
				mouse_over_pointer='cursorleaf.dmi'
				New()
					..()
					shirt=/obj/leafunderup
					armor=/obj/leafjacket
					pant=/obj/pantsblue
					overlay()
					combatproc()
			cloudcombatguy
				icon='base.dmi'
				village="Cloud"
				hp1=220
				hp2=350
				stat1=25
				stat2=45
				rundelay=2
				rank="Chunin"
				mouse_over_pointer='cursorcloud.dmi'
				New()
					..()
					shirt=/obj/shirtblack
					armor=/obj/cloudjacket
					pant=/obj/pantsblack
					overlay()
					combatproc()
			sandcombatguy
				icon='base.dmi'
				village="Sand"
				hp1=220
				hp2=350
				stat1=25
				stat2=45
				rank="Chunin"
				mouse_over_pointer='cursorsand.dmi'
				New()
					..()
					shirt=/obj/shirtblack
					armor=/obj/sandjacket
					pant=/obj/pantsblack
					overlay()
					combatproc()
			soundcombatguy
				icon='base.dmi'
				village="Sound"
				hp1=220
				hp2=350
				stat1=25
				stat2=45
				rank="Chunin"
				mouse_over_pointer='cursorsound.dmi'
				New()
					..()
					shirt=/obj/shirtblack
					armor=/obj/soundjacket
					pant=/obj/pantsblack
					overlay()
					combatproc()
			proc
				combatproc()
					loop
						if(dead)return
						walk(src,0)
						var/K=0
						for(var/obj/Safe_Zone/G in loc)goto peace
						if(worldpeace)goto peace
						for(var/mob/M in oview(8,src))
							if(paralysed||M.isiron||M.isanimal&&!M.aggressive||village==M.village&&!M.pktoggle||village==M.tmpvillage&&!M.pktoggle||M.name=="Tree")continue
							K=1
							var/Z=0
							if(y==M.y||x==M.x)Z=1
							if(Z&&prob(50))
								M.faceme2(src)
								if(prob(60))
									flick("attack",src)
									var/L=new/obj/breakable/Kunai(loc)
									L:owner=src
									walk(L,dir)
								else
									if(prob(75))
										if(village=="Leaf")fuumashuriken()
										if(village=="Sand")windpressureblast()
										if(village=="Sound")shadowsnake()
										if(village=="Cloud")fuumashuriken()
										//if(village=="None")
									else
										if(prob(75))
											if(village=="Leaf")fireballjutsu()
											if(village=="Cloud")windsword()
											if(village=="Sound")deathviewing()
											if(village=="Sand")windsword()
											//if(village=="None")
										else substitution()
							else
								if(village=="Sand")
									if(prob(10))
										sandclone()
										stepback(3)
										goto z
								var/c=100
								for(var/mob/G in oview(2,src))if(G==M)c=80
								if(prob(c))
									walk_to(src,M,1)
									for(var/mob/G in oview(1,src))if(G==M)walk_towards(src,M)
								else stepback(3)
								z
							break
						peace
						if(K)spawn(5)goto loop
						else
							var/G=0
							if(village=="Leaf")for(var/obj/Leaf_Zone/E in loc)G=1
							if(village=="Cloud")for(var/obj/Cloud_Zone/E in loc)G=1
							if(village=="Sand")for(var/obj/Sand_Zone/E in loc)G=1
							if(village=="Sound")for(var/obj/Sound_Zone/E in loc)G=1
							if(village=="None")G=1
							if(!spawnowner)G=1
							if(G)step_rand(src)
							else walk_towards(src,spawnowner)
							spawn(5)goto loop
			roguedude
				village="None"
				rank="B-Ranked Criminal"
				New()
					..()
					name="Rogue Shinobi(NPC)"
					icon='Rogue.dmi'
					spawn(10)rogueproc()
			proc
				rogueproc()
					loop
						if(dead)return
						if(!owner||owner:weedpick>30)del src
						walk(src,0)
						for(var/mob/M in oview(8,src))
							if(M!=owner)continue
							var/Z=0
							if(y==M.y||x==M.x)Z=1
							if(Z&&prob(50))
								M.faceme2(src)
								if(prob(65))
									flick("attack",src)
									var/L=new/obj/breakable/Shuriken(loc)
									L:owner=src
									walk(L,dir)
								else
									var/G=pick(1,2,3,4,5,6,7,8)
									switch(G)
										if(1)shadowsnake()
										if(2)fireballjutsu()
										if(3)deathviewing()
										if(4)sandstorm()
										if(5)airblast()
										if(6)zankuuha()
										if(7)ironspikes()
										if(8)dragonflames()
							else
								if(prob(10))
									sandclone()
									stepback(3)
									goto z
								var/c=100
								for(var/mob/G in oview(2,src))if(G==M)c=80
								if(prob(c))
									walk_to(src,M,1)
									for(var/mob/G in oview(1,src))if(G==M)walk_towards(src,M)
								else stepback(3)
								z
							break
						spawn(5)goto loop
		General_NPC
			var/tmp/spawnowner
			cha=100000
			maxcha=100000
			weap1=100000
			weapmax1=100000
			New()
				hp=maxhp
				var/B1=new/obj/bars/healthbar(loc)
				B1:barowner=src
				B1:refresh()
				var/B2=new/obj/bars/chakrabar(loc)
				B2:barowner=src
				B2:refresh()
				..()
			Bump(A)
				..()
				if(ismob(A))
					if(attacking)return
					if(A:isanimal&&!A:aggressive||A:village==village&&!A:pktoggle)return
					var/damage=round(str/3)-(round(A:def/3))+rand(3,5)
					A:clothingboosts(src,1)
					damage=(damage*A:variable)+A:variable2
					if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
					if(damage<1)damage=1
					if(A:shield)damage=0
					if(A:pines)
						if(A:pines==2)
							hp-=damage
							new/obj/deflect(A:loc)
							death(A)
							loc=A:loc
							goto skipt
						if(A:pines==3)
							hp-=damage*2
							new/obj/deflect(A:loc)
							death(A)
							loc=A:loc
							goto skipt
						damage=0
					if(A:sandshield)
						damage=0
						A:cha-=rand(1,4)
						if(A:cha<=0)
							A:cha=0
							A<<output("You have ran out of chakra!","infobox")
							A:shelloff()
					A:hp-=damage
					new/obj/hit(A:loc)
					flick("attack",src)
					A:death(src)
					skipt
					attacking=1
					spawn(15)
					attacking=0
			Del()
				if(spawnowner)spawnowner:spawnproc()
				name="Void Dweller"
				loc=locate(0,0,0)
				spawn(2000)..()
			irukaumino
				name="(NPC)Iruka Umino(Leaf)"
				icon='Iruka.dmi'
				village="Leaf"
				maxhp=350
				str=45
				def=39
				agi=55
				level=27
				con=30
				pow=55
				vit=60
				rank="Chunin"
				New()
					..()
					overlay()
					irukaproc()
			proc
				irukaproc()
					loop
						if(dead)return
						walk(src,0)
						var/K=0
						for(var/obj/Safe_Zone/G in loc)goto peace
						if(worldpeace)goto peace
						for(var/mob/M in oview(8,src))
							if(M.isanimal&&!M.aggressive||M.isiron||M.name=="Tree"||village==M.village&&!M.pktoggle||village==M.tmpvillage&&!M.pktoggle)continue
							K=1
							var/Z=0
							if(y==M.y||x==M.x)Z=1
							if(Z&&prob(50))
								M.faceme2(src)
								if(prob(50))
									flick("attack",src)
									var/L=new/obj/breakable/Kunai(loc)
									L:owner=src
									walk(L,dir)
									var/L2=new/obj/breakable/Kunai(locate(x+rand(-1,1),y+rand(-1,1),z))
									L2:owner=src
									walk(L2,dir)
								else
									if(prob(30))fuumashuriken()
									else fireballjutsu()
							else
								walk_to(src,M,1)
								if(prob(10))
									stepback(5)
									sleep(5)
									clonejutsu()
								for(var/mob/G in oview(1,src))if(G==M)walk_towards(src,M)
							break
						peace
						if(K)spawn(5)goto loop
						else
							var/G=0
							for(var/obj/Leaf_Zone/E in loc)G=1
							if(!spawnowner)G=1
							if(G)step_rand(src)
							else walk_towards(src,spawnowner)
							spawn(5)goto loop
			kakashihatake
				name="(NPC)Kakashi Hatake(Leaf)"
				icon='Kakashi.dmi'
				village="Leaf"
				maxhp=772
				str=85
				def=85
				agi=100
				con=70
				pow=100
				level=51
				vit=70
				villskill2=1000
				rank="Jounin"
				New()
					..()
					shirt=/obj/leafunderup
					armor=/obj/leafjacket
					pant=/obj/pantsblue
					headgear=/obj/headband
					mask=/obj/facemask
					shoes=/obj/shoes
					overlay()
					kakashiproc()
			proc
				kakashiproc()
					loop
						if(dead)return
						if(busy!="chidori")walk(src,0)
						var/K=0
						for(var/obj/Safe_Zone/G in loc)goto peace
						if(worldpeace)goto peace
						for(var/mob/M in oview(8,src))
							if(M.isiron||M.isanimal&&!M.aggressive||village==M.village&&!M.pktoggle||village==M.tmpvillage&&!M.pktoggle)continue
							K=1
							var/Z=0
							if(y==M.y||x==M.x)Z=1
							if(Z&&prob(50))
								M.faceme2(src)
								if(prob(50))
									flick("attack",src)
									var/L=new/obj/breakable/Kunai(loc)
									L:owner=src
									walk(L,dir)
									var/L2=new/obj/breakable/Kunai(locate(x+rand(-1,1),y+rand(-1,1),z))
									L2:owner=src
									walk(L2,dir)
								else
									if(prob(30))raikiri()
									else fireballjutsu()
							else
								walk_to(src,M,1)
								if(prob(10))
									shadowclonejutsu()
									stepback(3)
								for(var/mob/G in oview(1,src))if(G==M)walk_towards(src,M)
							break
						peace
						if(K)spawn(5)goto loop
						else
							var/G=0
							for(var/obj/Leaf_Zone/E in loc)G=1
							if(!spawnowner)G=1
							if(G)if(prob(30))step_rand(src)
							else walk_towards(src,spawnowner)
							spawn(5)goto loop
			momochizabuza
				name="(NPC)Momochi Zabuza(None)"
				icon='Zabuza.dmi'
				village="None"
				maxhp=821
				str=75
				def=50
				level=42
				agi=60
				con=80
				pow=50
				vit=50
				rank="A-Ranked Criminal"
				rundelay=0
				New()
					..()
					overlay()
					zabuza()
			proc
				zabuza()
					loop
						if(dead)return
						walk(src,0)
						var/K=0
						for(var/mob/M in oview(8,src))
							if(M.isanimal&&!M.aggressive||M.isiron)continue
							K=1
							var/Z=0
							if(y==M.y||x==M.x)Z=1
							if(Z&&prob(50))
								M.faceme2(src)
								if(prob(50))
									flick("attack",src)
									var/L=new/obj/breakable/Kunai(loc)
									L:owner=src
									walk(L,dir)
								else
									bodyflickertechnique()
							else
								walk_to(src,M,1)
								for(var/mob/G in oview(1,src))if(G==M)walk_towards(src,M)
							break
						if(K)spawn(5)goto loop
						else
							if(spawnowner)step_towards(src,spawnowner)
							spawn(5)goto loop
	Clone
		icon='base.dmi'
		clone
			hp=1
			maxhp=1
			clone=1
			rundelay=0
			New()
				..()
				new/obj/smoke(loc)
				loop
					spawn(1)
						if(cloneowner)icon_state=cloneowner:icon_state
						goto loop
			Move()
				if(cloneowner:moving)return
				..()
			Bump()
				..()
				del src
			Del()
				new/obj/smoke(loc)
				..()
		shadowclone
			hp=1
			maxhp=1
			clone=1
			New()new/obj/smoke(loc)
			Bump(A)
				..()
				if(ismob(A))
					if(attacking)return
					if(A:isanimal&&!A:aggressive||A==cloneowner||A:cloneowner==cloneowner||A:village==cloneowner:village&&!A:pktoggle&&!cloneowner:pktoggle&&cloneowner:village!="None")return
					var/damage=round(str/3)-(round(A:def/3))+rand(6,11)
					A:clothingboosts(src,1)
					damage=(damage*A:variable)+A:variable2
					if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
					if(damage<1)damage=1
					if(A:shield)damage=0
					if(A:pines)
						if(A:pines==2)
							hp-=damage
							new/obj/deflect(A:loc)
							death(A)
							loc=A:loc
							goto skipt
						if(A:pines==3)
							hp-=damage*2
							new/obj/deflect(A:loc)
							death(A)
							loc=A:loc
							goto skipt
						damage=0
					if(A:sandshield)
						damage=0
						A:cha-=rand(1,4)
						if(A:cha<=0)
							A:cha=0
							A<<output("You have ran out of chakra!","infobox")
							A:shelloff()
					A:hp-=damage
					new/obj/hit(A:loc)
					flick("attack",src)
					A:death(cloneowner)
					skipt
					attacking=1
					spawn(rand(15,20))
					attacking=0
			Del()
				new/obj/smoke(loc)
				..()
		sandclone
			hp=25
			maxhp=25
			New()new/obj/sandup(loc)
			Bump(A)
				..()
				if(ismob(A))
					if(attacking)return
					if(A:isanimal&&!A:aggressive||A==cloneowner||A:cloneowner==cloneowner||A:village==cloneowner:village&&!A:pktoggle&&!cloneowner:pktoggle&&cloneowner:village!="None")return
					var/damage=round(str/3)-(round(A:def/3))+rand(6,11)
					A:clothingboosts(src,1)
					damage=(damage*A:variable)+A:variable2
					if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
					if(damage<1)damage=1
					if(A:pines)
						if(A:pines==2)
							hp-=damage
							new/obj/deflect(A:loc)
						death(A)
						loc=A:loc
						goto skipt
					if(A:pines==3)
						hp-=damage*2
						new/obj/deflect(A:loc)
						death(A)
						loc=A:loc
						goto skipt
					if(A:shield)damage=0
					if(A:sandshield)
						damage=0
						A:cha-=rand(1,4)
						if(A:cha<=0)
							A:cha=0
							A<<output("You have ran out of chakra!","infobox")
							A:shelloff()
					A:hp-=damage
					new/obj/hit(A:loc)
					flick("attack",src)
					A:death(cloneowner)
					skipt
					attacking=1
					spawn(rand(15,20))
					attacking=0
			Del()
				new/obj/sanddown(loc)
				..()
	proc
		shadowclone()
			loop
				if(!src)return
				var/K=0
				walk(src,0)
				for(var/mob/M in oview(8,cloneowner))if(M!=cloneowner&&!M.cloneowner!=cloneowner)
					if(M.isanimal&&!M.aggressive||cloneowner:village==M.village&&!M.pktoggle&&!cloneowner:pktoggle&&cloneowner:village!="None"||M.isiron)continue
					K=1
					walk_to(src,M,1)
					for(var/mob/G in oview(1,src))if(G==M)
						walk(src,0)
						moving=0
						walk_towards(src,M)
				if(K)spawn(5)goto loop
				else
					var/G=0
					for(var/mob/H in oview(2,src))if(H==cloneowner)
						G=1
						walk(src,0)
						dir=cloneowner:dir
					if(!G)walk_to(src,cloneowner,1)
					spawn(5)goto loop
obj
	Spawn_Point
		icon='spawnpoint.dmi'
		icon_state="spawn"
		layer=150
		New()invisibility=10
		leafcombatspawn
			New()
				..()
				var/T=new/mob/NPC/RandomNPC/leafcombatguy(loc)
				T:spawnowner=src
			proc/spawnproc()
				spawn(rand(3000,20000))
					var/T=new/mob/NPC/RandomNPC/leafcombatguy(loc)
					T:spawnowner=src
		sandcombatspawn
			New()
				..()
				var/T=new/mob/NPC/RandomNPC/sandcombatguy(loc)
				T:spawnowner=src
			proc/spawnproc()
				spawn(rand(3000,20000))
					var/T=new/mob/NPC/RandomNPC/sandcombatguy(loc)
					T:spawnowner=src
		cloudcombatspawn
			New()
				..()
				var/T=new/mob/NPC/RandomNPC/cloudcombatguy(loc)
				T:spawnowner=src
			proc/spawnproc()
				spawn(rand(3000,20000))
					var/T=new/mob/NPC/RandomNPC/cloudcombatguy(loc)
					T:spawnowner=src
		soundcombatspawn
			New()
				..()
				var/T=new/mob/NPC/RandomNPC/soundcombatguy(loc)
				T:spawnowner=src
			proc/spawnproc()
				spawn(rand(3000,20000))
					var/T=new/mob/NPC/RandomNPC/soundcombatguy(loc)
					T:spawnowner=src
		kakashispawn
			New()
				..()
				var/T=new/mob/NPC/General_NPC/kakashihatake(loc)
				T:spawnowner=src
			proc/spawnproc()
				spawn(rand(6000,18000))
					var/T=new/mob/NPC/General_NPC/kakashihatake(loc)
					T:spawnowner=src
		irukaspawn
			New()
				..()
				var/T=new/mob/NPC/General_NPC/irukaumino(loc)
				T:spawnowner=src
			proc/spawnproc()
				spawn(rand(6000,18000))
					var/T=new/mob/NPC/General_NPC/irukaumino(loc)
					T:spawnowner=src
		zabuzatutspawn
			New()
				..()
				var/T=new/mob/NPC/General_NPC/momochizabuza(loc)
				T:spawnowner=src
			proc/spawnproc()
				spawn(rand(3000,20000))
					var/T=new/mob/NPC/RandomNPC/leafcombatguy(loc)
					T:spawnowner=src
		leaf/icon_state="leaf"
		sand/icon_state="sand"
		cloud/icon_state="cloud"
		sound/icon_state="sound"
		missing/icon_state="missing"
		scroll1spawn/icon_state="scroll1spawn"
		scroll1spawn/icon_state="scroll1spawn"
		scroll2spawn/icon_state="scroll2spawn"
		scroll3spawn/icon_state="scroll3spawn"
		scroll4spawn/icon_state="scroll4spawn"
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//----------------------------------------------------------------------------------------------------------------//
///////////////////////////////////////////////Animals//////////////////////////////////////////////////////////////
//----------------------------------------------------------------------------------------------------------------//
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
mob/var
	aggressive=0
	isanimal=0
	charge=0
mob
	Bees
		icon='bees.dmi'
		npc=1
		rundelay=0
		New()
			..()
			spawn(100)del src
			loop
				spawn(1)
					step_towards(src,owner)
					goto loop
		Bump(T)
			..()
			if(istype(T,/mob/player))
				if(T==owner)
					T:freeze=0
					faceme(T)
					T:stepback(6)
		Move()
			..()
			var/T=0
			for(var/obj/beenest/F in oview(16))T=1
			if(!T)del src
	Animal
		var/tmp/spawnowner
		var
			hp1
			attack1=null
			attack2=null
			hp2
		isanimal=1
		New()
			maxhp=rand(hp1,hp2)
			hp=maxhp
			if(!istype(src,/mob/Animal/Lost_Cat))
				var/B1=new/obj/bars/healthbar(loc)
				B1:barowner=src
				B1:refresh()
			..()
		Bump(A)
			..()
			if(ismob(A))
				if(!aggressive||attacking||A:isiron)return
				var/damage=str/3-(round(A:def/3))+rand(attack1,attack2)
				A:clothingboosts(src,1)
				damage=(damage*A:variable)+A:variable2
				if(damage<1)damage=1
				if(A:shield)damage=0
				if(A:pines)
					if(A:pines==2)
						hp-=damage
						new/obj/deflect(A:loc)
						death(A)
						loc=A:loc
						goto skipt
					if(A:pines==3)
						hp-=damage*2
						new/obj/deflect(A:loc)
						death(A)
						loc=A:loc
						goto skipt
					damage=0
				if(A:sandshield)
					damage=0
					A:cha-=rand(1,4)
					if(A:cha<=0)
						A:cha=0
						A<<output("You have ran out of chakra!","infobox")
						A:shelloff()
				A:hp-=damage
				new/obj/hit(A:loc)
				//flick("attack",src)
				A:death(src)
				skipt
				if(!charge)
					attacking=1
					spawn(15)attacking=0
			else
				moving=0
				spawn(1)
					if(dir==NORTH||dir==SOUTH)step(src,pick(EAST,WEST))
					else step(src,pick(NORTH,SOUTH))
		Del()
			name="Void Animal"
			if(spawnowner)spawnowner:spawnproc()
			loc=locate(0,0,0)
			spawn(2000)..()
		Stray_Cat
			name="Stray Cat(Animal)"
			icon='straycat.dmi'
			village="None"
			hp1=25
			hp2=45
			str=5
			agi=52
			pow=3
			con=30
			def=5
			vit=9
			level=3
			rundelay=0
			rank="Weak Passive Animal"
			mouse_over_pointer='cursoranimal.dmi'
			New()
				..()
				straycatproc()
		Lost_Cat
			name="Lost Cat(Animal)"
			icon='cat.dmi'
			village="None"
			hp1=125
			hp2=160
			npc=1
			str=12
			agi=32
			pow=12
			con=30
			def=5
			vit=9
			level=9
			rundelay=2
			rank="Weak Passive Animal"
			mouse_over_pointer='cursoranimal.dmi'
			New()
				..()
				shitproc()
				overlays+=new/obj/catimage()
				runcatproc()
			proc
				shitproc()
					spawn(rand(5,18))
						new/obj/shitstep(loc)
						spawn()shitproc()
		Boar
			name="Boar(Animal)"
			icon='boar.dmi'
			village="None"
			hp1=280
			hp2=400
			str=24
			agi=20
			pow=0
			con=30
			def=5
			vit=35
			level=16
			attack1=6
			attack2=14
			rundelay=2
			aggressive=1
			rank="Strong Aggressive Animal"
			mouse_over_pointer='cursoranimal.dmi'
			New()
				..()
				boarproc()
		Deer
			name="Deer(Animal)"
			icon='deer.dmi'
			village="None"
			hp1=150
			hp2=250
			str=15
			agi=33
			pow=12
			con=15
			def=12
			vit=22
			level=14
			rundelay=2
			rank="Medium Passive Animal"
			mouse_over_pointer='cursoranimal.dmi'
			New()
				..()
				deerproc()
		proc
			boarproc()
				loop
					if(dead)return
					for(var/obj/NPC_Block/M in oview(4))
						if(M.x>x)dir=EAST
						if(M.x<x)dir=WEST
						if(M.y>y)dir=NORTH
						if(M.y<y)dir=SOUTH
						stepback(4)
					walk(src,0)
					var/K=0
					for(var/mob/M in oview(4))
						if(M.isanimal&&!M.aggressive||M.isiron)continue
						K=1
						var/Z=0
						if(y==M.y||x==M.x)Z=1
						if(Z&&prob(20))
							M.faceme2(src)
							freeze=1
							flick(src,"charge")
							spawn(5)
								freeze=0
								charge=1
								stepup(8)
								spawn(8)charge=0
						else
							walk_to(src,M,1)
							for(var/mob/G in oview(1))if(G==M)walk_towards(src,M)
						break
					if(K)spawn(5)goto loop
					else
						step_rand(src)
						if(prob(30))stepup(4)
						spawn(5)goto loop
			deerproc()
				var/z=0
				var/x=pick(NORTH,SOUTH,EAST,WEST)
				loop
					z++
					if(z>=10)
						z=0
						x=pick(NORTH,SOUTH,EAST,WEST)
					if(dead)return
					walk(src,0)
					var/K=0
					for(var/mob/M in oview(2))
						K=1
						if(M.isanimal||M.isiron)continue
						step_away(src,M,3)
						if(prob(40))stepup(3)
						break
					if(K)spawn(10)goto loop
					else
						walk(src,x,2)
						spawn(20)goto loop
			straycatproc()
				var/z=0
				var/x=pick(NORTH,SOUTH,EAST,WEST)
				loop
					z++
					if(z>=10)
						z=0
						x=pick(NORTH,SOUTH,EAST,WEST)
					if(dead)return
					walk(src,0)
					var/K=0
					for(var/mob/M in oview(2))
						K=1
						if(M.isanimal)continue
						step_away(src,M,3)
						if(prob(40))stepup(3)
						break
					if(K)spawn(10)goto loop
					else
						walk(src,x)
						spawn(20)goto loop
			runcatproc()
				var/z=0
				var/x=pick(NORTH,SOUTH,EAST,WEST)
				loop
					if(dead)return
					z++
					if(z>=10)
						z=0
						x=pick(NORTH,SOUTH,EAST,WEST)
					if(dead)return
					walk(src,0)
					var/K=0
					for(var/mob/player/M in oview(8))
						if(mission=="Finding Lost Cat (D Rank)")
							step_away(src,M)
							walk(src,dir)
							break
					if(K)spawn(10)goto loop
					else
						walk(src,x)
						spawn(20)goto loop
obj
	catimage
		icon='cat.dmi'
		icon_state="image"
		layer=60
	Animal_Spawn_Point
		icon='spawnpoint.dmi'
		icon_state="animalspawn"
		layer=150
		New()invisibility=10
		straycatspawn
			New()
				..()
				var/T=new/mob/Animal/Stray_Cat(loc)
				T:spawnowner=src
			proc/spawnproc()
				spawn(rand(1000,5000))
					var/T=new/mob/Animal/Stray_Cat(loc)
					T:spawnowner=src
		runcatspawn
			New()
				..()
				var/T=new/mob/Animal/Lost_Cat(loc)
				T:spawnowner=src
			proc/spawnproc()
				spawn(300)
					var/T=new/mob/Animal/Lost_Cat(loc)
					T:spawnowner=src
		deerspawn
			New()
				..()
				var/T=new/mob/Animal/Deer(loc)
				T:spawnowner=src
			proc/spawnproc()
				spawn(rand(800,1200))
					var/T=new/mob/Animal/Deer(loc)
					T:spawnowner=src
		boarspawn
			New()
				..()
				var/T=new/mob/Animal/Boar(loc)
				T:spawnowner=src
			proc/spawnproc()
				spawn(rand(1000,1600))
					var/T=new/mob/Animal/Boar(loc)
					T:spawnowner=src
//mob/proc/interact()
	//for(var/mob/M in )