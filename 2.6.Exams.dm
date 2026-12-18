world/proc
	geninexam()
		set background=1
		loop
			for(var/mob/G in world)if(G.rank=="Academy Student")G<<output("<b><font color=red><u>Exam Info: The Genin Exam is starting in five minutes! The stairs to the examination room in the academy has opened up!","worldbox")
			geninexam=1
			sleep(3000)
			for(var/mob/G in world)if(G.rank=="Academy Student")G<<output("<b><font color=red><u>Exam Info: The Genin Exam has started! The stairs to the examination room has closed!","worldbox")
			geninexam=2
			for(var/mob/player/M in world)if(M.ingenin==1)if(M.rank=="Academy Student")M<<output("<b>You have two minutes to answer all the questions. If you get at least 7 out of 10 questions right you will pass this part of the exam. You may begin.","infobox")
			sleep(1200)
			geninexam=3
			for(var/mob/player/M in world)if(M.ingenin==3)M<<output("<b>You have passed the written test of the exam. The next task is to hit the moving target with your kunai three times in sixty seconds. This task will start in half a minute.","infobox")
			sleep(300)
			for(var/mob/player/M in world)if(M.ingenin==3)
				M<<output("<b>The target hitting task has begun.","infobox")
				M.ingenin=4
				if(M.village=="Leaf")M.loc=locate(254,351,3)
				if(M.village=="Cloud")M.loc=locate(20,20,3)
				if(M.village=="Sand")M.loc=locate(113,170,3)
				if(M.village=="Sound")M.loc=locate(394,54,3)
				for(var/mob/ironsand/M2 in world)if(M2.owner==M)del M2
			sleep(600)
			for(var/mob/player/M in world)if(M.ingenin==4)
				M<<output("<b>You have failed the Genin Exam.","infobox")
				M.ingenin=0
				if(M.village=="Leaf")M.loc=locate(238,345,1)
				if(M.village=="Cloud")M.loc=locate(20,20,1)
				if(M.village=="Sand")M.loc=locate(100,166,1)
				if(M.village=="Sound")M.loc=locate(383,48,1)
				for(var/mob/ironsand/M2 in world)if(M2.owner==M)del M2
			for(var/mob/player/M in world)if(M.ingenin==5)
				M<<output("<b><font color=yellow><font size=3>Congratulations! You have passed the Genin Exam! Your rank is now Genin!","infobox")
				for(var/mob/F in world)if(F.village==M.village)F<<output("<b><font color=yellow>[M], has passed the Genin Exam!","worldbox")
				M.ingenin=0
				M.rank="Genin"
				M.tmprank="Genin"
				spawn()
					var/beforenone=world.GetMedal("Genin",M)
					if(!beforenone)
						spawn()SetMedal("Genin",M)
						world<<output("<b><font color=yellow>Medal Info: [M]([M.key]) has earned the Genin medal!","worldbox")
				M.overlay()
				M<<output("<b>You have received a Shinobi Headband!","infobox")
				new/obj/items/equippable/Shinobi_Headband(M)
				if(M.village=="Leaf")M.loc=locate(238,345,1)
				if(M.village=="Cloud")M.loc=locate(20,20,1)
				if(M.village=="Sand")M.loc=locate(100,166,1)
				if(M.village=="Sound")M.loc=locate(383,48,1)
				for(var/mob/ironsand/M2 in world)if(M2.owner==M)del M2
			spawn(29400)goto loop
	chuninexam()
		set background=1
		loop
			for(var/mob/G in world)if(G.rank=="Genin")G<<output("<b><font color=red><u>Exam Info: The Chunin Exam is starting in ten minutes! If you wish to watch or partipicate, go to your village's Kage building and talk to the examiner!","worldbox")
			chuninexam=1
			sleep(3000)
			for(var/mob/G in world)if(G.rank=="Genin")G<<output("<b><font color=red><u>Exam Info: The Chunin Exam is starting in five minutes! If you wish to watch or partipicate, go to your village's Kage building and talk to the examiner!","worldbox")
			sleep(3000)
			for(var/mob/G in world)if(G.rank=="Genin")G<<output("<b><font color=red><u>Exam Info: The Chunin Exam has started! The option to enter the exam is now disabled!","worldbox")
			chuninexam=2
			for(var/mob/player/M in world)if(M.inchunin==1)if(M.rank=="Chunin")M<<"<b><font size=3>You have five minutes to answer all the questions. If you get at least 7 out of 10 questions right you will pass this part of the exam. You may begin."
			sleep(3000)
			chuninexam=3
			for(var/mob/player/M in world)if(M.inchunin==3)M<<"<b><font size=3>You have passed the written test of the exam. In 30 seconds you will enter the forest of death. You will be handed either a heaven scroll or a earth scroll. You must defeat and collect both the scrolls and head to a building in the center. There are two rules. Don't go in the building unless you have both the scrolls and do not open the scrolls."
			sleep(300)
			var/R=0
			var/Total=0
			for(var/mob/player/M in world)if(M.inchunin==3)Total++
			if(Total==1)
				for(var/mob/player/M in world)if(M.inchunin==3)
					M<<"Everyone but you failed the written part of the exam. I am sorry, but the exam has to come to an end."
					M.inchunin=0
					if(M.village=="Leaf")M.loc=locate(291,389,1)
					if(M.village=="Cloud")M.loc=locate(20,20,1)
					if(M.village=="Sand")M.loc=locate(138,191,1)
					if(M.village=="Sound")M.loc=locate(343,89,1)
					for(var/mob/ironsand/M2 in world)if(M2.owner==M)del M2
			for(var/mob/player/M in world)if(M.inchunin==3)
				if(R==0)
					R=1
					new/obj/usable/Heaven_Scroll(M)
					M<<"<b><font size=3>You have been handed a Heaven Scroll. You have another 30 seconds to get ready."
				else
					R=0
					new/obj/usable/Earth_Scroll(M)
					M<<"<b><font size=3>You have been handed a Earth Scroll. You have another 30 seconds to get ready."
				M.inchunin=4
				M.loc=locate(rand(556,594),rand(5,10),1)
				M<<"<b><center>Participants"
				for(var/mob/player/M2 in world)if(M2.inchunin)M<<"<center>[M2]"
				spawn(300)if(M)
					M<<"<b>The forest of death part of the exam now begins!"
					M.loc=locate(rand(556,594),rand(12,56),1)
					for(var/mob/ironsand/M2 in world)if(M2.owner==M)del M2
			sleep(4800)
			chuninexam=0
			for(var/mob/player/M in world)if(M.inchunin==4)
				M<<"<b>Time's up. You have failed the Chunin Exam."
				M.inchunin=0
				for(var/obj/usable/Earth_Scroll/M2 in world)del M2
				for(var/obj/usable/Heaven_Scroll/M2 in world)del M2
				if(M.village=="Leaf")M.loc=locate(291,389,1)
				if(M.village=="Cloud")M.loc=locate(20,20,1)
				if(M.village=="Sand")M.loc=locate(138,191,1)
				if(M.village=="Sound")M.loc=locate(343,89,1)
				for(var/mob/ironsand/M2 in world)if(M2.owner==M)del M2
			spawn(69400)goto loop
turf
	geninpaper
		name="Genin Exam"
		icon='Inside Konoha.dmi'
		icon_state="paper"
		density=1
		verb
			Take_Exam()
				set src in oview(1)
				if(geninexam==2)
					if(usr.ingenin==1)
						usr.ingenin=2
						var/score=0
						var/Q1=input("Ok, First question. What is your Key?")
						if(Q1==usr.key)score++
						switch(input("Second question. How do you set a jutsu to your hotslot?") in list("You drag the jutsu onto the slot.","You click the slot and set it.","Click the jutsu and it will give you options."))if("You drag the jutsu onto the slot.")score++
						switch(input("What is the button for attack?") in list("~","Esc","F","F10"))if("F")score++
						switch(input("What is the button for throwing a weapon?") in list("~","Esc","Insert","G"))if("G")score++
						switch(input("What does more damage? The kunai or the shuriken?") in list("Shuriken.","Kunai.","Depends on the situation.","They're both the same."))if("Kunai.")score++
						switch(input("How do you level up?") in list("Kill 10 people.","Regenerating health and chakra.","Gain stats."))if("Gain stats.")score++
						switch(input("If you ran out of chakra while on water, what will happen?") in list("You drown.","You swim.","You teleport to land."))if("You swim.")score++
						switch(input("If you attack a tree what will happen?") in list("You lose some energy.","Your strength experience will increase.","All of the Above.","Nothing."))if("All of the Above.")score++
						switch(input("What does toggle throwing weapon do?") in list("Switch between using a Shuriken or Kunai.","Equips your kunai to increase your physical attack.","Set the weapon you throw."))if("Switch between using a Shuriken or Kunai.")score++
						switch(input("What does Body Flicker Technique do?") in list("Dash forward.","Turn invisible for a few seconds.","Dodge all physical attacks for one second."))if("Dash forward.")score++
						if(geninexam==3)
							usr<<output("<b>Sorry, but you are too late to pass this part of the exam.","infobox")
							usr<<output("<b>You have failed the Genin Exam.","infobox")
							if(usr.village=="Leaf")usr.loc=locate(238,345,1)
							if(usr.village=="Cloud")usr.loc=locate(20,20,1)
							if(usr.village=="Sand")usr.loc=locate(100,166,1)
							if(usr.village=="Sound")usr.loc=locate(383,48,1)
							for(var/mob/ironsand/M2 in world)if(M2.owner==usr)del M2
							usr.ingenin=0
							return
						usr<<output("<b>Your score is [score]/10.","infobox")
						if(score>=7)
							usr.ingenin=3
							usr<<output("<b>Congratulations, you have passed the written exam. Please wait until further instructions.","infobox")
						else
							usr<<output("<b>You have failed the Genin Exam.","infobox")
							if(usr.village=="Leaf")usr.loc=locate(238,345,1)
							if(usr.village=="Cloud")usr.loc=locate(20,20,1)
							if(usr.village=="Sand")usr.loc=locate(100,166,1)
							if(usr.village=="Sound")usr.loc=locate(383,48,1)
							for(var/mob/ironsand/M2 in world)if(M2.owner==usr)del M2
							usr.ingenin=0
	chuninpaper
		name="Chunin Exam"
		icon='Inside Konoha.dmi'
		icon_state="paper"
		density=1
		verb
			Take_Exam()
				set src in oview(1)
				if(chuninexam==2)
					if(usr.inchunin==1)
						usr.inchunin=2
						var/score=0
						var/Q1=input("First question. What is your Key?")
						if(Q1==usr.key)score++
						switch(input("How many turns can Shadow Paralysis or Imitation do?") in list("It goes straight.","1","2","3","As many as you want."))if("2")score++
						switch(input("When Kaguyas use Dance of the Willow, how many copies of the Kaguya does it seem to make?") in list("1","2","3","4"))if("3")score++
						switch(input("What is the maximum amount of Gas Bombs you can buy?") in list("20","25","49","50","99","As much as you can buy"))if("20")score++
						switch(input("What does the Sand Gourd do?") in list("Enables sand jutsus.","Change melee attack.","Boosts power.","All of the above."))if("Change melee attack.")score++
						switch(input("How many total village jutsus does each village have?") in list("Depends on the village.","None. Everyone is unique.","2","3","4","5"))if("4")score++
						switch(input("How much skill points does learning all your clan jutsus cost?") in list("20","7","25","21","40"))if("25")score++
						switch(input("What question is this?") in list("5","7","8","10"))if("8")score++
						switch(input("How are you a Jounin?") in list("Jounin Exam","Recommendation from 3 kages","I'm not","Chosen by Kage with village influence penalty","After doing many A ranked missions and proving yourself"))if("I'm not")score++
						switch(input("At what level are you allowed to betray a fellow village member?") in list("Level 10","Level 15","Level 20","When you get Chunin","120 total stats"))if("Level 15")score++
						if(chuninexam==3)
							usr<<output("<b>Sorry, but you are too late to pass this part of the exam.","infobox")
							usr<<output("<b>You have failed the Chunin Exam.","infobox")
							if(usr.village=="Leaf")usr.loc=locate(291,389,1)
							if(usr.village=="Cloud")usr.loc=locate(20,20,1)
							if(usr.village=="Sand")usr.loc=locate(138,191,1)
							if(usr.village=="Sound")usr.loc=locate(343,89,1)
							usr.inchunin=0
							return
						usr<<output("<b>Your score is [score]/10.","infobox")
						if(score>=7)
							usr.inchunin=3
							usr<<output("<b>Congratulations, you have passed the written exam. Please wait until further instructions.","infobox")
						else
							usr<<output("<b>You have failed the Chunin Exam.","infobox")
							if(usr.village=="Leaf")usr.loc=locate(291,389,1)
							if(usr.village=="Cloud")usr.loc=locate(20,20,1)
							if(usr.village=="Sand")usr.loc=locate(138,191,1)
							if(usr.village=="Sound")usr.loc=locate(343,89,1)
							usr.inchunin=0
obj/projectiletrainingacad
	icon='training.dmi'
	icon_state="aim"
	density=1
	rundelay=2
	New()walk(src,WEST)
	Bump(A)
		..()
		if(istype(A,/obj/eKunai))del A
		else
			walk(src,0)
			if(dir==WEST)walk(src,EAST)
			else walk(src,WEST)
mob/var/tmp/geninkunaihit=0