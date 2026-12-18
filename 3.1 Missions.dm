mob/var
	weedpick=0
	tmp/babysat=0
	babysitted=0

mob/proc/babysit()
	babysat=0
	src<<"<b>Stay in this room with the kid for one minutes without getting knocked outside!"
	loop
		if(babysat<=60)
			spawn(10)
				babysat++
				if(sz!=z)goto end
				goto loop
		else
			loc=savedloc
			src<<"<b>You have received a Babysitting Mission Proof! Go back to kage house to receive your reward."
			new/obj/items/Babysitting_Mission_Proof(src)
			babysitted=1
			return
	return
	end
	loc=savedloc
	src<<"<b>You failed! Go back in to try again!"
obj
	beenest
		icon='beehive.dmi'
		layer=50
		New()
			loop
				icon_state=""
				spawn(rand(100,300))
					icon_state="idle"
					spawn(rand(20,50))goto loop
	herbspawner
		icon='herb.dmi'
		invisibility=100
		New()
			loop
				sleep(rand(1200,6000))
				for(var/obj/herb/M in loc)del M
				new/obj/herb(loc)
				goto loop
	herb
		icon='herb.dmi'
		layer=30
		var/weeded=0
		Del()
			loc=null
			spawn(100)..()
		Click()
			for(src in oview(usr,1))
				if(!usr.freeze&&!weeded)
					if(usr.mission=="Herb Picking (C Rank)")
						usr.freeze=1
						weeded=1
						if(prob(10))usr.strexp()
						usr<<"<b>You are now picking the herb."
						spawn(90-usr.con)
							usr.freeze=0
							usr.weedpick++
							if(usr.weedpick<5)usr<<"<b>You carefully plucked out the right herbs. [5-usr.weedpick] left."
							else
								usr<<"You have picked out 5 herbs."
								usr<<"You have completed the mission. Go to your Kage house to get your reward."
							del src
		verb
			Pick()
				set src in oview(1)
				if(!usr.freeze&&!weeded)
					if(usr.mission=="Herb Picking (C Rank)")
						usr.freeze=1
						weeded=1
						if(prob(10))usr.strexp()
						usr<<"<b>You are now picking the herb."
						spawn(90-usr.con)
							usr.freeze=0
							usr.weedpick++
							if(usr.weedpick<5)usr<<"<b>You carefully plucked out the right herbs. [5-usr.weedpick] left."
							else
								usr<<"You have picked out 5 herbs."
								usr<<"You have completed the mission. Go to your Kage house to get your reward."
							del src
	weedspawner
		icon='weed.dmi'
		invisibility=100
		New()
			loop
				sleep(rand(600,6000))
				for(var/obj/weed/M in loc)del M
				new/obj/weed(loc)
				goto loop
	weed
		icon='weed.dmi'
		layer=30
		var/weeded=0
		Click()
			for(src in oview(usr,1))
				if(!usr.freeze&&!weeded)
					if(usr.mission=="Weed Picking (D Rank)")
						usr.freeze=1
						weeded=1
						if(prob(10))usr.strexp()
						usr<<"<b>You are now picking the weed."
						spawn(40-usr.str)
							usr.freeze=0
							usr.weedpick++
							if(usr.weedpick<15)usr<<"<b>[15-usr.weedpick] left."
							else
								usr<<"You have picked out 15 weeds."
								usr<<"You have completed the mission. Go to your Kage house to get your reward."
							del src
		verb
			Pick()
				set src in oview(1)
				if(!usr.freeze&&!weeded)
					if(usr.mission=="Weed Picking (D Rank)")
						usr.freeze=1
						weeded=1
						if(prob(10))usr.strexp()
						usr<<"<b>You are now picking the weed."
						spawn(40-usr.str)
							usr.freeze=0
							usr.weedpick++
							if(usr.weedpick<15)usr<<"<b>[15-usr.weedpick] left."
							else
								usr<<"You have picked out 15 weeds."
								usr<<"You have completed the mission. Go to your Kage house to get your reward."
							del src
		Del()
			loc=null
			spawn(100)..()
	graffitispawner
		icon='graffiti.dmi'
		invisibility=100
		icon_state="3"
		layer=50
		New()
			loop
				for(var/obj/graffiti/M in loc)del M
				new/obj/graffiti(loc)
				spawn(rand(1200,6000))goto loop
	graffiti
		icon='graffiti.dmi'
		layer=50
		pixel_y=6
		var/graffitied=0
		Del()
			loc=null
			spawn(100)..()
		Click()
			for(src in oview(usr,1))
				if(!usr.freeze&&!graffitied)
					if(usr.mission=="Graffiti Removing (D Rank)")
						usr.freeze=1
						graffitied=1
						usr<<"<b>You are now painting over the graffiti."
						spawn(150)
							if(!usr)
								graffitied=0
								return
							usr.freeze=0
							usr.graffiti++
							if(usr.graffiti<5)usr<<"<b>[5-usr.graffiti] left."
							else
								usr<<"You have painted over 5 graffito."
								for(var/obj/items/Paint/M in usr)
									new/obj/items/Paint2(usr)
									del M
								usr<<"You have completed the mission. Go to your Kage house to get your reward."
							del src
		New()
			..()
			icon_state=pick("1","2","3","4","5","6","7")
		verb
			Paint_Over()
				set src in oview(1)
				if(!usr.freeze&&!graffitied)
					if(usr.mission=="Graffiti Removing (D Rank)")
						usr.freeze=1
						graffitied=1
						usr<<"<b>You are now painting over the graffiti."
						spawn(150)
							if(!usr)
								graffitied=0
								return
							usr.freeze=0
							usr.graffiti++
							if(usr.graffiti<5)usr<<"<b>[5-usr.graffiti] left."
							else
								usr<<"You have painted over 5 graffito."
								for(var/obj/items/Paint/M in usr)
									new/obj/items/Paint2(usr)
									del M
								usr<<"You have completed the mission. Go to your Kage house to get your reward."
							del src
	tbillboard
		icon='missionbill.png'
		name="Mission Billboard"
		layer=25
		verb
			Take_Mission()

	billboard
		icon='missionbill.png'
		name="Mission Billboard"
		var/F=1
		var/billvillage="None"
		var/sabotaged=null
		layer=25
		leaf/billvillage="Leaf"
		akatsuki/billvillage="Akatsuki"
		sand/billvillage="Sand"
		sound/billvillage="Sound"
		New()
			..()
			loop
				F=rand(1,4)
				spawn(3000)goto loop
		Click()
			if(usr.village!=billvillage)
				if(usr.mission=="Sabotaging Mission Board (A Rank)"&&!usr.graffiti)
					for(src in oview(usr,1))
						if(usr.moving||usr.dir!=NORTH||usr.dead||usr.addled||usr.freeze||usr.buttonjam||usr.busy)return
						usr.busy="sabotaging"
						usr.freeze=1
						usr.cloakoff()
						usr<<output("<b>You are now sabotaging the mission board! Do not move or get hit for 10 seconds!","infobox")
						var/X=usr.loc
						var/Y=usr.hp
						var/g=0
						loop
							sleep(10)
							if(!usr)return
							g++
							if(usr.hp<Y||X!=usr.loc)
								usr<<output("<b>You have been interupted!","infobox")
								usr.busy=null
								usr.hengeback()
								usr.cloakoff()
								usr.freeze=0
								return
							usr<<output("<b>[g*10]/250","infobox")
							if(g<25)goto loop
						usr<<output("<b>You have successfully sabotaged the billboard!","infobox")
						usr.freeze=0
						usr.graffiti=1
						sabotaged=usr
						usr.busy=null
						break
			else
				if(usr.mclicked)return
				usr.mclicked=1
				if(usr.village=="None")goto mclickr
				if(usr.missioned)
					alert(usr,"There are no missions that needs asigning at the moment. Come back in a few minutes.")
					goto mclickr
				if(usr.mission)
					alert(usr,"You already have a mission active! If you can't complete it go to your village kage assistant to cancel them.")
					goto mclickr
				var/list/missions=list()
				if(F!=4)missions.Add("Weed Picking (Str)(Vit) (D)")
				if(F!=3)missions.Add("Finding Lost Cat (Agi)(Pow) (D)")
				if(F!=2)missions.Add("Babysitting (Con)(Def) (D)")
				if(usr.rank!="Academy Student")
					if(F!=1)missions.Add("Graffiti Removing (Vit)(Pow) (D)")
					if(F!=4)missions.Add("Bee Nest Burning (Agi)(Con) (D)")
					if(F!=3&&F!=1)missions.Add("Herb Picking (Pow)(Agi) (C)")
					if(F!=2&&F!=4)missions.Add("Waterfall Water (Con)(Def) (C)")
					if(F!=1&&F!=4)missions.Add("Capture A Boar (Str)(Vit) (C)")
					//if(usr.rank!="Genin")
						//if(F!=1&&F!=3&&F!=4)missions.Add("Boat Escort (Def)(Vit) (B)")
				missions.Add("Cancel")
				var/G=input("Which mission would you like to take? (Missions update every 5 minutes.)") as null|anything in missions
				if(G=="Return")goto mclickr
				if(G=="Weed Picking (Str)(Vit) (D)")
					alert(usr,"Weeds are a problem for farmers everywhere. Here in [usr.village] village however, they're getting out of control. Weeds is not only annoying to look at, but also slows movement down. Your job is to go around the village and pick and discard 15 weeds.")
					switch(alert(usr,"Would you like to take this mission?","Weed Picking","Yes","No"))
						if("Yes")
							if(sabotaged)
								usr.sabotaged=sabotaged
								sabotaged=null
							usr.missionreceive("Weed Picking","D")
							usr.weedpick=0
							goto mclickr
						if("No")goto mclickr
				if(G=="Finding Lost Cat (Agi)(Pow) (D)")
					alert(usr,"One of the resident's cat is missing. It's now running around in the village escaping from anyone that's trying to catch it. Your job is just that, to catch it and bring it back to it's owner.")
					switch(alert(usr,"Would you like to take this mission?","Finding Lost Cat","Yes","No"))
						if("Yes")
							if(sabotaged)
								usr.sabotaged=sabotaged
								sabotaged=null
							usr.missionreceive("Finding Lost Cat","D")
							goto mclickr
						if("No")goto mclickr
				if(G=="Bee Nest Burning (Agi)(Con) (D)")
					alert(usr,"There are bee nests around the village that gives the villagers a hard time. You will receive specialized fire bombs to take one of the nests out. The bees are not deadly but they are incredibly painful.")
					switch(alert(usr,"Would you like to take this mission?","Bee Nest Burning","Yes","No"))
						if("Yes")
							if(sabotaged)
								usr.sabotaged=sabotaged
								sabotaged=null
							usr.missionreceive("Bee Nest Burning","D")
							new/obj/usable/Bee_Killing_Blaze_Bomb(usr)
							alert(usr,"Use the blaze bomb on the nest when it's not shaking and is idle or you'll provoke the bees.")
							goto mclickr
						if("No")goto mclickr
				if(G=="Graffiti Removing (Vit)(Pow) (D)")
					alert(usr,"Those damned kids are ruining historic and important buildings with graffiti. Your job is to paint over five of them and then come back.")
					switch(alert(usr,"Would you like to take this mission?","Graffiti Removing","Yes","No"))
						if("Yes")
							usr.missionreceive("Graffiti Removing","D")
							usr.graffiti=0
							if(sabotaged)
								usr.sabotaged=sabotaged
								sabotaged=null
							new/obj/items/Paint(usr)
							goto mclickr
						if("No")goto mclickr
				if(G=="Babysitting (Con)(Def) (D)")
					alert(usr,"There are kid that needs babysitting. You need to stay with the kid in the same house for a while before his parents come back. Oh, and don't attack the kid in anger.")
					switch(alert(usr,"Would you like to take this mission?","Babysitting","Yes","No"))
						if("Yes")
							usr.babysitted=0
							if(sabotaged)
								usr.sabotaged=sabotaged
								sabotaged=null
							usr.missionreceive("Babysitting","D")
							alert(usr,"Find houses with a babysitting poster on it. Finish the quest when you have a mission proof.")
							goto mclickr
						if("No")goto mclickr
				if(G=="Herb Picking (Pow)(Agi) (C)")
					alert(usr,"There are herbs that grow in the deeper parts of the forests. They have excellent healing properties and it's needed to make things such as blood pills. Find and pick 5 of these herbs.")
					switch(alert(usr,"Would you like to take this mission?","Weed Picking","Yes","No"))
						if("Yes")
							usr.missionreceive("Herb Picking","C")
							usr.weedpick=0
							if(sabotaged)
								usr.sabotaged=sabotaged
								sabotaged=null
							goto mclickr
						if("No")goto mclickr
				if(G=="Waterfall Water (Con)(Def) (C)")
					alert(usr,"Water from waterfalls contains unique properties that many businessmen and merchants are sought after. You will receive a water container and you must fill it with the water from the waterfall.")
					switch(alert(usr,"Would you like to take this mission?","Waterfall Water","Yes","No"))
						if("Yes")
							if(sabotaged)
								usr.sabotaged=sabotaged
								sabotaged=null
							new/obj/items/Empty_Water_Container(usr)
							usr.missionreceive("Waterfall Water","C")
							alert(usr,"Find any waterfall and keep walking on it to get the purified water. Once you've got it make your way back to the village. Do not get knocked out as you'll have to do it over again.")
							goto mclickr
						if("No")goto mclickr
				if(G=="Hunting (Pow)(Vit) (C)")
					alert(usr,"Venison make for excellent food and deer fur is quite valuable. I would like you to hunt 7 deers for their meat and pelt and then come back.")
					switch(alert(usr,"Would you like to take this mission?","Hunting","Yes","No"))
						if("Yes")
							usr.missionreceive("Hunting","C")
							usr.weedpick=0
							if(sabotaged)
								usr.sabotaged=sabotaged
								sabotaged=null
							goto mclickr
						if("No")goto mclickr
				if(G=="Capture A Boar (Str)(Vit) (C)")
					alert(usr,"A merchant has asked for a boar to be captured. For you to get paid, find and defeat a boar to capture it. Do not get knocked out as the boar will escape. Wild boars are extremely aggresive, so you have to use all your arsenal to capture it before it rampages you into submission. This mission borderlines B rank, so you will receive a higher pay than normal.")
					switch(alert(usr,"Would you like to take this mission?","Capture A Boar","Yes","No"))
						if("Yes")
							usr.missionreceive("Capture A Boar","C")
							if(sabotaged)
								usr.sabotaged=sabotaged
								sabotaged=null
							goto mclickr
						if("No")goto mclickr
				mclickr
				usr.mclicked=0
mob/var
	tmp/mclicked=0
	mzing=0
	sabotaged=null
mob/MissonMob
	name="Mission NPC(Temp)"
	icon='NPCs.dmi'
	layer=15
	npc=1
	var/F=1
	New()
		..()
		loop
			F=rand(1,3)
			spawn(600)goto loop
	Shizune
		name="Shizune(Mission NPC)"
		icon_state="Shizune"
		village="Leaf"
		rank="Jounin"
		mouse_over_pointer='cursorleaf.dmi'
	Zetsu
		name="Zetsu(Mission NPC)"
		village="Akatsuki"
		icon_state="Zetsu"
		rank="S-Ranked Criminal"
	Temari
		name="Temari(Mission NPC)"
		icon_state="Temari"
		village="Sand"
		rank="Jounin"
	Kabuto
		name="Kabuto(Mission NPC)"
		icon_state="Kabuto"
		village="Sound"
		rank="Genin"
	Click()
		if(village!=usr.village||usr.cloaking)return
		if(usr.mzing)return
		usr.mzing=1
		for(src in oview(usr,8))
			switch(input(usr,"[src]: Yes? What do you need?","[src]") in list ("Take A Mission","Complete A Mission","Cancel A Mission","Nevermind"))
				if("Take A Mission")
					if(usr.rank=="Genin"||usr.rank=="Academy Student")
						alert(usr,"[src]: I have no missions for you. Go use the mission billboard to take missions more suited for your level.")
						goto mclickr
					else
						if(usr.missioned)
							alert(usr,"You just did a mission. I have nothing for you right now.")
							goto mclickr
						if(usr.mission)
							alert(usr,"You need to cancel your current mission first.")
							goto mclickr
						var/list/missions=list()
						if(F==1)
							missions.Add("Stealing Enemy Vests (Agi)(Con) (B)")
							if(village!="Sound")missions.Add("Marauding Sound Village (Str)(Agi) (B)")
						if(F==2)
							//missions.Add("Defeating Rain Ninjas (Str)(Vit) (B)")
							missions.Add("Missing-Nin Hideout (Vit)(Def) (A)")
							if(village!="Sand")missions.Add("Marauding Sand Village (Pow)(Con) (B)")
						if(F==3)
							missions.Add("Sabotaging Mission Board (Agi)(Con) (A)")
							if(village!="Leaf")missions.Add("Marauding Leaf Village (Vit)(Con) (B)")
						var/G=input("Which mission would you like to take? (Missions update every 10 minutes.)") as null|anything in missions
						if(G=="Return")goto mclickr
						if(G=="Stealing Enemy Vests (Agi)(Con) (B)")
							if(usr.ryo<55000)
								alert(usr,"[src]: You need over 55,000 ryo for this mission.")
								goto mclickr
							alert(usr,"[src]: Stealing enemie's vests is simple. Sneaking into another village and disguise as one of them and then buy a vest. However. This mission requires you to go deep into a enemy village and getting reveiled will be potentially fatal. This is what separates this mission from a C rank. You also need to get ready 55,000 ryo.")
							switch(alert(usr,"Would you like to take this mission?","Weed Picking","Yes","No"))
								if("Yes")
									usr.missionreceive("Stealing Enemy Vests","B")
									usr.weedpick=0
									goto mclickr
								if("No")goto mclickr
						if(G=="Sabotaging Mission Board (Agi)(Con) (A)")
							alert(usr,"[src]: By sabotaging another village's mission board, we could gain influence and money with them doing all the work. Your mission is to sneak into a enemie's kage house and sabotage it. Once you have done so, the next person who does a mission on that billboard will basically be doing the mission for us.")
							switch(alert(usr,"Would you like to take this mission?","Sabotaging Mission Board","Yes","No"))
								if("Yes")
									usr.missionreceive("Sabotaging Mission Board","A")
									alert(usr,"When you are next to the billboard, click on it and wait until you have successfully sabotaged it..")
									goto mclickr
								if("No")goto mclickr
						if(G=="Marauding Leaf Village (Vit)(Con) (B)")
							alert(usr,"[src]: The leaf village is filled with potential enemies that could overwhelm our forces with sheer numbers. Their village is also hard to infiltrate due to all the eye jutsu users. The mission is to take down three non-academy students in their village and come back without getting killed.")
							switch(alert(usr,"Would you like to take this mission?","Marauding Leaf Village","Yes","No"))
								if("Yes")
									usr.missionreceive("Marauding Leaf Village","B")
									goto mclickr
								if("No")goto mclickr
						if(G=="Marauding Sand Village (Pow)(Con) (B)")
							alert(usr,"[src]: The sand village is a powerful village that should not be taken lightly. Their shinobis are strong and their attacks are deadly. The mission is to take down three non-academy students in their village and come back without getting killed.")
							switch(alert(usr,"Would you like to take this mission?","Marauding Sand Village","Yes","No"))
								if("Yes")
									usr.missionreceive("Marauding Sand Village","B")
									goto mclickr
								if("No")goto mclickr
						if(G=="Marauding Sound Village (Str)(Agi) (B)")
							alert(usr,"The sound village is a fierce competitor for the village's power. With their deadly close range shinobis and shinobis that can mess up our movements. The mission is to take down three non-academy students in their village and come back without getting killed.")
							switch(alert(usr,"Would you like to take this mission?","Marauding Sound Village","Yes","No"))
								if("Yes")
									usr.missionreceive("Marauding Sound Village","B")
									goto mclickr
								if("No")goto mclickr
						if(G=="Missing-Nin Hideout (Vit)(Def) (A)")
							alert(usr,"Our intels just got the location of a well known group of missing-nins. The leader and the higher ups are currently away so all that's left are the lower ranked missing-nins. I want you to follow the coordinates and then defeat all the missing-nins that are inside. They are weak, but there are many of them. Be prepared to fight upwards of 20 missing-nins.")
							switch(alert(usr,"Would you like to take this mission?","Missing-Nin Hideout","Yes","No"))
								if("Yes")
									new/obj/items/Coordinates(usr)
									weedpick=0
									usr.missionreceive("Missing-Nin Hideout","A")
									alert(usr,"The coordinates are: Above the valley of the end's waterfall there should be a dusty tree. Move 6 steps down and 4 steps to the right of the dirt patch and wait for 5 seconds to get dropped into a cave.")
									goto mclickr
								if("No")goto mclickr
				if("Complete A Mission")
					if(usr.weedpick>=15&&usr.mission=="Weed Picking (D Rank)")
						alert(usr,"You have completed the mission: Weed Picking")
						usr.missioncomplete("Weed Picking","D",rand(650,1500))
						usr.statmissionup("str","vit",2,1)
						usr.weedpick=0
					var/t=0
					for(var/obj/items/Lost_Cat/M in usr)
						t++
						del M
						if(t==1)
							alert(usr,"You have completed the mission: Finding Lost Cat")
							if(prob(95))usr.missioncomplete("Finding Lost Cat","D",rand(500,1200))
							else
								usr<<"<b><font size=2><font color=yellow>The mission was requested by a rich feudal lord. You have been given a huge bonus."
								usr.missioncomplete("Finding Lost Cat","D",25000)
							usr.statmissionup("agi","pow",2,1)
					for(var/obj/items/Babysitting_Mission_Proof/M in usr)
						del M
						alert(usr,"You have completed the mission: Babysitting")
						usr.missioncomplete("Babysitting","D",rand(1000,1300))
						usr.statmissionup("def","con",2,1)
					for(var/obj/items/Paint2/M in usr)
						del M
						alert(usr,"You have completed the mission: Graffiti Removing")
						usr.missioncomplete("Graffiti Removing","D",rand(1600,2000))
						usr.statmissionup("pow","vit",3,1)
						usr.graffiti=0
					for(var/obj/items/Burned_Bee_Nest/M in usr)
						del M
						alert(usr,"You have completed the mission: Bee Nest Burning")
						usr.missioncomplete("Bee Nest Burning","D",rand(500,2800))
						usr.statmissionup("agi","con",3,1)
					for(var/obj/items/Captured_Boar/M in usr)
						del M
						alert(usr,"You have completed the mission: Capture A Boar")
						usr.missioncomplete("Capture A Boar","C",rand(5000,8000))
						usr.statmissionup("str","vit",5,3)
					for(var/obj/items/Full_Water_Container/M in usr)
						del M
						alert(usr,"You have completed the mission: Waterfall Water")
						usr.missioncomplete("Waterfall Water","C",rand(3000,6000))
						usr.statmissionup("agi","con",4,2)
					if(usr.weedpick>=7&&usr.mission=="Hunting (C Rank)")
						alert(usr,"You have completed the mission: Hunting")
						usr.missioncomplete("Hunting","C",rand(4000,6000))
						usr.statmissionup("pow","vit",4,2)
						usr.weedpick=0
					if(usr.weedpick>=3&&usr.mission=="Marauding Sound Village (B Rank)"||usr.weedpick>=3&&usr.mission=="Marauding Sand Village (B Rank)"||usr.weedpick>=3&&usr.mission=="Marauding Leaf Village (B Rank)")
						var/y=copytext(usr.mission,11,length(usr.mission)-16)
						alert(usr,"You have completed the mission: [copytext(usr.mission,1,length(usr.mission)-8)]")
						usr.missioncomplete("[copytext(usr.mission,1,length(usr.mission)-8)]","B",rand(24000,34000))
						var/a="vit"
						var/b="con"
						if(y=="Sand")
							a="pow"
							b="con"
						if(y=="Sound")
							a="str"
							b="agi"
						usr.statmissionup(a,b,6,3)
						usr.weedpick=0
					if(usr.graffiti==1&&usr.mission=="Sabotaging Mission Board (A Rank)")
						alert(usr,"You have completed the mission: Sabotaging Mission Board")
						usr.missioncomplete("Sabotaging Mission Board","A",rand(45000,65000))
						usr.statmissionup("agi","con",8,5)
						usr.graffiti=0
					if(usr.weedpick==1&&usr.mission=="Stealing Enemy Vests (B Rank)")
						alert(usr,"You have completed the mission: Stealing Enemy Vests")
						usr.missioncomplete("Stealing Enemy Vests","B",rand(72000,83000))
						usr.statmissionup("agi","con",8,5)
						if(usr.village!="Leaf")for(var/obj/items/equippable/Leaf_Flak_Jacket/M in usr)
							del M
							goto done
						if(usr.village!="Sand")for(var/obj/items/equippable/Sand_Flak_Jacket/M in usr)
							del M
							goto done
						if(usr.village!="Sound")for(var/obj/items/equippable/Sound_Flak_Jacket/M in usr)
							del M
							goto done
						if(usr.village!="Cloud")for(var/obj/items/equippable/Cloud_Flak_Jacket/M in usr)
							del M
							goto done
						done
						usr.weedpick=0
					if(usr.weedpick>=5&&usr.mission=="Herb Picking (C Rank)")
						alert(usr,"You have completed the mission: Herb Picking")
						usr.missioncomplete("Herb Picking","C",rand(3500,5000))
						usr.statmissionup("pow","agi",4,2)
						usr.weedpick=0
						if(prob(30))
							usr<<"<b><font color=aqua>As a reward for the mission, you have received a blood pill."
							new/obj/usable/Blood_Pill(usr)
					if(usr.weedpick>=30&&usr.mission=="Missing-Nin Hideout (A Rank)")
						alert(usr,"You have completed the mission: Missing-Nin Hideout")
						usr.missioncomplete("Missing-Nin Hideout","A",rand(50000,85000))
						usr.statmissionup("vit","def",8,5)
						usr.weedpick=0
					usr.graffiti=0
					usr.mzing=0
				if("Cancel A Mission")
					switch(input(usr,"[src]: Are you sure you would like to cancel your current mission? ([usr.mission])") in list ("Yes","No"))
						if("Yes")
							if(!usr.mission)
								alert(usr,"You don't have a active mission.")
								usr.mzing=0
								return
							usr<<"<b>You have canceled [usr.mission]."
							usr.mission=null
							usr.weedpick=0
							usr.graffiti=0
							for(var/obj/items/Lost_Cat/M in usr)del M
							for(var/obj/items/Babysitting_Mission_Proof/M in usr)del M
							for(var/obj/items/Paint2/M in usr)del M
							for(var/obj/items/Burned_Bee_Nest/M in usr)del M
							for(var/obj/items/Captured_Boar/M in usr)del M
							for(var/obj/items/Full_Water_Container/M in usr)del M
							for(var/obj/items/Paint/M in usr)del M
							for(var/obj/usable/Bee_Killing_Blaze_Bomb/M in usr)del M
							for(var/obj/items/Half_Full_Water_Container/M in usr)del M
							for(var/obj/items/Empty_Water_Container/M in usr)del M
							for(var/obj/items/Coordinates/M in usr)del M
							for(var/obj/items/Escaper/M in usr)del M
							usr.mzing=0
			usr.mzing=0
		mclickr
		usr.mzing=0
mob/proc/missingrampage()
	loop
		spawn(10)
			if(weedpick>=30)
				src<<"<b>You have defeated all the missing-nins. Use your escaper to get back."
				return
			var/G=0
			for(var/mob/NPC/RandomNPC/roguedude/M in world)if(M.owner==src&&M.z==1)G++
			if(G<3)
				var/A=new/mob/NPC/RandomNPC/roguedude()
				A:owner=src
				A:maxhp=maxhp*0.35
				A:hp=A:maxhp
				A:con=con*0.5
				A:str=str*0.5
				A:def=def*0.5
				A:agi=agi*0.5
				A:pow=pow*0.5
				A:vit=vit*0.5
				A:loc=pick(locate(470,433,1),locate(477,434,1),locate(484,428,1))
			goto loop
mob/proc/statmissionup(var/s1,var/s2,var/r1,var/r2)
	var/strup=r2
	var/defup=r2
	var/vitup=r2
	var/conup=r2
	var/agiup=r2
	var/powup=r2
	if(village=="Leaf"&&leafpriority=="Missions"||village=="Sand"&&sandpriority=="Missions"||village=="Sound"&&soundpriority=="Missions")
		strup++
		defup++
		vitup++
		conup++
		agiup++
		powup++
	switch(str)
		if(0 to 20)strup+=2
		if(20 to 30)strup+=1
		if(30 to 45)strup+=strup
		if(45 to 60)strup-=1
		if(60 to 75)strup-=2
		if(75 to 100)strup-=3
		if(100 to 125)strup-=4
		if(125 to 150)strup-=5
		else strup-=6
	if(strup<=0)strup=1
	switch(agi)
		if(0 to 20)agiup+=2
		if(20 to 30)agiup+=1
		if(30 to 45)agiup+=agiup
		if(45 to 60)agiup-=1
		if(60 to 75)agiup-=2
		if(75 to 100)agiup-=3
		if(100 to 125)agiup-=4
		if(125 to 150)agiup-=5
		else agiup-=6
	if(agiup<=0)agiup=1
	switch(vit)
		if(0 to 20)vitup+=2
		if(20 to 30)vitup+=1
		if(30 to 45)vitup+=vitup
		if(45 to 60)vitup-=1
		if(60 to 75)vitup-=2
		if(75 to 100)vitup-=3
		if(100 to 125)vitup-=4
		if(125 to 150)vitup-=5
		else vitup-=6
	if(vitup<=0)vitup=1
	switch(pow)
		if(0 to 20)powup+=2
		if(20 to 30)powup+=1
		if(30 to 45)powup+=powup
		if(45 to 60)powup-=1
		if(60 to 75)powup-=2
		if(75 to 100)powup-=3
		if(100 to 125)powup-=4
		if(125 to 150)powup-=5
		else powup-=6
	if(powup<=0)powup=1
	switch(con)
		if(0 to 20)conup+=2
		if(20 to 30)conup+=1
		if(30 to 45)conup+=conup
		if(45 to 60)conup-=1
		if(60 to 75)conup-=2
		if(75 to 100)conup-=3
		if(100 to 125)conup-=4
		if(125 to 150)conup-=5
		else conup-=6
	if(conup<=0)conup=1
	switch(def)
		if(0 to 20)defup+=2
		if(20 to 30)defup+=1
		if(30 to 45)defup+=defup
		if(45 to 60)defup-=1
		if(60 to 75)defup-=2
		if(75 to 100)defup-=3
		if(100 to 125)defup-=4
		if(125 to 150)defup-=5
		else defup-=6
	if(defup<=0)defup=1
	//
	if(s1=="str"||s2=="str")strup=strup-r2+r1
	if(s1=="vit"||s2=="vit")vitup=vitup-r2+r1
	if(s1=="pow"||s2=="pow")powup=powup-r2+r1
	if(s1=="con"||s2=="con")conup=conup-r2+r1
	if(s1=="def"||s2=="def")defup=defup-r2+r1
	if(s1=="agi"||s2=="agi")agiup=agiup-r2+r1
	if(powup<=0)powup=1
	if(powup>10)powup=10
	if(conup<=0)conup=1
	if(conup>10)conup=10
	if(agiup<=0)agiup=1
	if(agiup>10)agiup=10
	if(strup<=0)strup=1
	if(strup>10)strup=10
	if(defup<=0)defup=1
	if(defup>10)defup=10
	if(vitup<=0)vitup=1
	if(vitup>10)vitup=10
	//
	var/strexpup=9
	switch(strup)
		if(2)strexpup=18
		if(3)strexpup=38
		if(4)strexpup=65
		if(5)strexpup=90
		if(6)strexpup=140
		if(7)strexpup=200
		if(8)strexpup=240
		if(9)strexpup=300
		if(10)strexpup=340
	var/defexpup=9
	switch(defup)
		if(2)defexpup=18
		if(3)defexpup=38
		if(4)defexpup=65
		if(5)defexpup=90
		if(6)defexpup=140
		if(7)defexpup=200
		if(8)defexpup=240
		if(9)defexpup=300
		if(10)defexpup=340
	var/vitexpup=9
	switch(vitup)
		if(2)vitexpup=18
		if(3)vitexpup=38
		if(4)vitexpup=65
		if(5)vitexpup=90
		if(6)vitexpup=140
		if(7)vitexpup=200
		if(8)vitexpup=240
		if(9)vitexpup=300
		if(10)vitexpup=340
	var/powexpup=9
	switch(powup)
		if(2)powexpup=18
		if(3)powexpup=38
		if(4)powexpup=65
		if(5)powexpup=90
		if(6)powexpup=140
		if(7)powexpup=200
		if(8)powexpup=240
		if(9)powexpup=300
		if(10)powexpup=340
	var/conexpup=9
	switch(conup)
		if(2)conexpup=18
		if(3)conexpup=38
		if(4)conexpup=65
		if(5)conexpup=90
		if(6)conexpup=140
		if(7)conexpup=200
		if(8)conexpup=240
		if(9)conexpup=300
		if(10)conexpup=340
	var/agiexpup=9
	switch(agiup)
		if(2)agiexpup=18
		if(3)agiexpup=38
		if(4)agiexpup=65
		if(5)agiexpup=90
		if(6)agiexpup=140
		if(7)agiexpup=200
		if(8)agiexpup=240
		if(9)agiexpup=300
		if(10)agiexpup=340
	var/infchange=100
	if(village=="Leaf")infchange=leafrep
	if(village=="Cloud")infchange=cloudrep
	if(village=="Sand")infchange=sandrep
	if(village=="Sound")infchange=soundrep
	agiexpup=round(agiexpup*(infchange/100))*5
	conexpup=round(conexpup*(infchange/100))*5
	powexpup=round(powexpup*(infchange/100))*5
	strexpup=round(strexpup*(infchange/100))*5
	defexpup=round(defexpup*(infchange/100))*5
	vitexpup=round(vitexpup*(infchange/100))*5
	if(rank=="Hokage"||rank=="Kazekage"||rank=="Sound Leader")
		agiexpup=round(agiexpup*0.75)
		conexpup=round(conexpup*0.75)
		powexpup=round(powexpup*0.75)
		strexpup=round(strexpup*0.75)
		defexpup=round(defexpup*0.75)
		vitexpup=round(vitexpup*0.75)
	if(s1=="str"||s2=="str")usr<<"<b>You have gained [strexpup] strength experience."
	usr<<"You have gained [strexpup] strength experience."
	if(s1=="vit"||s2=="vit")usr<<"<b>You have gained [vitexpup] vitality experience."
	else usr<<"You have gained [vitexpup] vitality experience."
	if(s1=="pow"||s2=="pow")usr<<"<b>You have gained [powexpup] power experience."
	else usr<<"You have gained [powexpup] power experience."
	if(s1=="con"||s2=="con")usr<<"<b>You have gained [conexpup] control experience."
	else usr<<"You have gained [conexpup] control experience."
	if(s1=="def"||s2=="def")usr<<"<b>You have gained [defexpup] defense experience."
	else usr<<"You have gained [defexpup] defense experience."
	if(s1=="agi"||s2=="agi")usr<<"<b>You have gained [agiexpup] agility experience."
	else usr<<"You have gained [agiexpup] agility experience."
	strexp+=strexpup
	defexp+=defexpup
	vitexp+=vitexpup
	agiexp+=agiexpup
	conexp+=conexpup
	powexp+=powexpup
	statsupdate()
mob/Kid
	icon='Kid.dmi'
	village="None"
	level=3
	npc=1
	rank="Child"
	rundelay=0
	New()
		kidproc()
		..()
	proc
		kidproc()
			loop
				walk(src,pick(SOUTH,NORTH,EAST,WEST))
				spawn(rand(3,12))goto loop
	Bump(A)
		if(ismob(A))
			faceme(A)
			A:stepback(4)
		walk(src,0)
		walk(src,pick(SOUTH,NORTH,EAST,WEST))
		..()