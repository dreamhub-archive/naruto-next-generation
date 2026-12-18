mob/var
	intut=0
	tj1=0
	tj2=0
	tj3=0
	tj4=0
obj/arrowpointing
	layer=500
	icon='arrowpointing.dmi'
	New()
		..()
		spawn(50)del src
turf/tutline1
	Entered(var/atom/M)
		if(ismob(M))
			if(M:intut<5)usr.y++
			..()
		else
			..()
turf/tutline2
	Entered(var/M)
		if(ismob(M))
			if(M:intut<16)usr.y++
			..()
		else
			..()
mob/tutorial
	icon='Iruka.dmi'
	name="Iruka"
	npc=1
	village="Leaf"
	level=27
	rank="Chunin"
	freeze=1
	iruka1
		verb
			Talk()
				set src in oview(3)
				if(usr.busy)return
				if(usr.intut==1)
					usr.busy="talking"
					alert(usr,"Iruka: Welcome to NNG:Naruto Next Generation!")
					alert(usr,"Iruka: This is the tutorial. You may skip this if you want, but if this is your first time playing I highly suggest you to do the tutorial.")
					switch(alert("Iruka: Do you want to skip the tutorial? Doing the tutorial will get you experience, stats, a skill point, money, equipments and missions.", "", "No","Yes",usr))
						if("Yes")
							switch(alert("Iruka: Are you sure you want to skip the tutorial?", "", "Yes","No",usr))
								if("Yes")
									alert(usr,"Iruka: Good bye.")
									usr.intut=0
									usr.busy=null
									if(usr.village=="Leaf")usr.loc=locate(238,345,1)
									if(usr.village=="Cloud")usr.loc=locate(20,20,1)
									if(usr.village=="Sand")usr.loc=locate(100,166,1)
									if(usr.village=="Sound")usr.loc=locate(383,48,1)
									return
					new/obj/items/equippable/Shoes(usr)
					new/obj/items/equippable/Black_Pants(usr)
					if(usr.village=="Leaf")new/obj/items/equippable/Green_Shirt(usr)
					if(usr.village=="Sand")new/obj/items/equippable/Tan_Shirt(usr)
					if(usr.village=="Cloud")new/obj/items/equippable/Grey_Shirt(usr)
					if(usr.village=="Sound")new/obj/items/equippable/Grey_Shirt(usr)
					alert(usr,"Iruka: Ok [usr]. I shall guide you through and teach you the basics of the game.")
					var/T=new/obj/arrowpointing
					T:screen_loc="17,17"
					T:dir=EAST
					usr.client.screen+=T
					alert(usr,"Iruka: First, however, please go to your inventory and put on some clothes.")
					alert(usr,"Iruka: Once you're not naked anymore please talk to me again.")
					usr.intut=2
					usr.busy=null
					return
				if(usr.intut==2)
					if(!usr.shirt||!usr.shoes||!usr.pant)
						var/T=new/obj/arrowpointing
						T:screen_loc="17,17"
						T:dir=EAST
						usr.client.screen+=T
						alert(usr,"Iruka: Go to your inventory and put on your clothes.")
						return
					usr.busy="talking"
					alert(usr,"Iruka: As you can see, right clicking on NPCs will bring up a list of interactions you do with that NPC.")
					alert(usr,"Iruka: Not all NPCs are interactable though. Some NPCs will attack you on sight because of your village is different than theirs.")
					alert(usr,"Iruka: This game is village based. You need to compete with other villages and work with your own village to gain village influence.")
					var/T=new/obj/arrowpointing
					T:screen_loc="15,16"
					T:dir=NORTH
					usr.client.screen+=T
					if(usr.village=="Leaf")alert(usr,"Iruka: Your village is Leaf. The green bar to the left shows your village's influence, which is Leaf. It's currently at [leafrep], which means you currently will train at [leafrep]% speed and among other things.")
					if(usr.village=="Cloud")alert(usr,"Iruka: Your village is Sand. The brown bar in the middle shows your village's influence, which is Sand. It's currently at [cloudrep], which means you currently will train at [cloudrep]% speed and among other things.")
					if(usr.village=="Sand")alert(usr,"Iruka: Your village is Cloud. The blue bar in the middle shows your village's influence, which is Cloud. It's currently at [sandrep], which means you currently will train at [sandrep]% speed and among other things.")
					if(usr.village=="Sound")alert(usr,"Iruka: Your village is Sound. The grey bar to the right shows your village's influence, which is Sound. It's currently at [soundrep], which means you currently will train at [soundrep]% speed and among other things.")
					alert(usr,"Iruka: For you to help your village gain influence, you must defeat other village members, or by doing missions.")
					alert(usr,"Iruka: I'll give you a example mission right now. Right click me and buy a weaponry pack from me and then talk to me again to finish the mission.")
					usr.missionreceive("Buying a weaponry pack","D")
					usr.busy=null
					usr.intut=3
					return
				if(usr.intut==3)
					alert(usr,"Iruka: Right click me and buy a weaponry pack from me.")
					return
				if(usr.intut==4)
					usr.busy="talking"
					usr.missioncomplete("Buying a weaponry pack","D",1000)
					alert(usr,"Iruka: You have completed your first mission! Anyways, save the weaponry pack you just bought for later.")
					alert(usr,"Iruka: Completing a mission earns you rewards and experience. For that mission, you received 1000 ryo and experience in all stats.")
					usr.ryo+=1000
					usr.strexp=100
					usr.conexp=100
					usr.agiexp=100
					usr.powexp=100
					usr.defexp=100
					usr.vitexp=100
					usr.statsupdate()
					alert(usr,"Iruka: That mission gave you enough experience for a level up in every stat. Each time you gain a stat you gain a experience. Experience is needed to gain a level.")
					switch(alert("Iruka: Do you want to learn about what each your stats do?", "Stats", "Yes","No",usr))
						if("Yes")
							var/icon/I=new('html.dmi',"strength")
							usr<<browse_rsc(I,"strength.png")
							var/icon/I2=new('html.dmi',"agility")
							usr<<browse_rsc(I2,"agility.png")
							var/icon/I3=new('html.dmi',"vitality")
							usr<<browse_rsc(I3,"vitality.png")
							var/icon/I4=new('html.dmi',"power")
							usr<<browse_rsc(I4,"power.png")
							var/icon/I5=new('html.dmi',"control")
							usr<<browse_rsc(I5,"control.png")
							var/icon/I6=new('html.dmi',"defense")
							usr<<browse_rsc(I6,"defense.png")
							var/window = {"
<STYLE>BODY {background: black; color: white}</STYLE>
<html>
<body>
<font size=1>
<font face=verdana>
<img src="strength.png" style="width: 32px; height: 32px;"><b>Strength:</b> Affects the power of melee attacks or techniques or moves that requires your physical strength such as sickling wind.
<br>It also affects the ability to throw weapons such as kunais
<br>Melee clans should prioritize on this stat.
<br>
<br>
<img src="agility.png" style="width: 32px; height: 32px;"><b>Agility:</b> Affects the accuracy of your melee
<br>The speed you perform handseals
<br>Speed of your movement
<br>How effective you can hide and sneak
<br>If you neglect this skill you will often get outrunned and your movements and jutsus will be sluggish and easily avoidable.
<br>
<br>
<img src="defense.png" style="width: 32px; height: 32px;"><b>Defense:</b> Affects the damage you take from all attacks.
<br>Slightly affects the amount of maximum health you have.
<br>This stat is very important since rapid quick skills will be able to rip you to shreds.
<br>
<br>
<img src="power.png" style="width: 32px; height: 32px;"><b>Power:</b> Affects the strength of your jutsus or non-physical techniques.
<br>It's a very important skill for jutsu heavy clans.
<br>
<br>
<img src="vitality.png" style="width: 32px; height: 32px;"><b>Vitality:</b> Affects the amount of maximum health you gain when you level up
<br>Affects how much maximum health you have.
<br>Increases the amount of energy you have.
<br>This stat can have great benefits if you gain it from the beginning.
<br>
<br>
<img src="control.png" style="width: 32px; height: 32px;"><b>Control:</b> Affects the amount of maximum chakra you gain when you level up
<br>Increase water walking skills.
<br>Increases how well you can perform your jutsus. Each jutsu has a different diffuculty to control and if your control is higher than that then you will always use the jutsu without failing. Double of that will let you use that jutsu at half the chakra. If your control is lower than you may fail to use the jutsu.
</font>
</body>
</html>
"}
							usr << browse(window,"window=Stats;size=600x550")
					alert(usr,"Iruka: Alright. Now I will teach you how to fight. Go ahead to the next room.")
					usr.busy=null
					usr.intut=5
					var/image/I=image('Inside Konoha.dmi',src)
					new/obj/smoke(loc)
					I:icon_state="floor3"
					usr<<I
					return
			Buy()
				set src in oview(3)
				if(usr.intut==3)
					switch(input("What would you like to buy?")in list("20 Pack Weaponry - 500 Ryo","Nevermind"))
						if("20 Pack Weaponry - 500 Ryo")
							usr.ryo-=500
							new/obj/usable/tutweap(usr)
							alert(usr,"You have bought a 20 Pack Weaponry.")
							usr.intut=4

	iruka2
		verb
			Talk()
				set src in oview(3)
				if(usr.busy)return
				if(usr.intut==5)
					usr.busy="talking"
					usr.missionreceive("Learning to fight","D")
					alert(usr,"Iruka: I'm glad you could find your way here. How did I get here so fast you ask? I'll tell you what I did later.")
					alert(usr,"Iruka: First, to survive in the shinobi world you must learn how to attack.")
					if(usr.clan=="Kaguya")alert(usr,"Iruka: Kaguyas like yourself controls your bones. You can use a deadly bone sword to make your attacks deadlier. You can equip it in your inventory.")
					if(usr.clan=="Sand")
						alert(usr,"Iruka: Sand users like yourself can equip a sand gourd in your inventory to make your attacks take in form of a sand fist.")
						alert(usr,"Iruka: The sand gourd makes your normal attack use your power stat instead of strength stat for damage, which is useful since sand users doesn't need strength for techniques.")
					var/T=new/obj/arrowpointing
					T:screen_loc="3,3"
					T:dir=SOUTH
					usr.client.screen+=T
					alert(usr,"Iruka: To attack someone you either click attack - ")
					alert(usr,"Iruka: Or by pressing the F button on your keyboard.")
					alert(usr,"Iruka: Depending on your and your opponent's agility stat, you may deal a critical hit when you attack.")
					alert(usr,"Iruka: Critical hits ignore defense and deal triple damage. It can turn the tide around in a melee brawl")
					alert(usr,"Iruka: Try to knock down that dummy with your melee attack and talk to me again.")
					usr.intut=6
					usr.busy=null
					return
				if(usr.intut==6)
					alert(usr,"Iruka: Attack the dummy and knock it down and talk to me again")
					return
				if(usr.intut==7)
					usr.busy="talking"
					if(usr.weapon)alert(usr,"Iruka: Nice slash!")
					else alert(usr,"Iruka: Nice punch!")
					alert(usr,"Iruka: Although your melee is effective, you can't hit people far away.")
					alert(usr,"Iruka: That's where projectile weapons come into play. Projectile weapons includes kunais and shurikens.")
					alert(usr,"Iruka: You can't throw projectile weapons out of thin air however, unless of course you're a master ninja. You need weaponry packs.")
					alert(usr,"Iruka: Good thing you bought one from me earlier. Go to your inventory and equip it. It contains 20 weaponry.")
					alert(usr,"Iruka: Once you equipped it, use up the weaponry pack to get a hang of throwing.")
					var/T=new/obj/arrowpointing
					T:screen_loc="4,3"
					T:dir=SOUTH
					usr.client.screen+=T
					alert(usr,"Iruka: To throw, you either click here or press G on your keyboard.")
					var/T2=new/obj/arrowpointing
					T2:screen_loc="6,3"
					T2:dir=SOUTH
					usr.client.screen+=T2
					alert(usr,"Iruka: Also, you can switch between using shurikens and kunais by clicking here.")
					alert(usr,"Iruka: Kunais deal more damage than shuriken but uses up double the weaponry. If you're trying to save weaponry you should use shurikens instead of kunais.")
					alert(usr,"Iruka: Since you're trying to use up weaponry, it's a good idea to switch to kunais. Talk to me again when you used up all your weaponry.")
					usr.intut=8
					usr.busy=null
					return
				if(usr.intut==9)
					if(usr.weapmax1!=0)
						var/T=new/obj/arrowpointing
						T:screen_loc="4,3"
						T:dir=SOUTH
						usr.client.screen+=T
						alert(usr,"Iruka: Use up all your weaponry. To do this press throw here or press G.")
						return
					else
						usr.busy="talking"
						alert(usr,"Iruka: Other than those two basic ninja skill, you can use ninja items to use to your advantage.")
						switch(alert("Iruka: Do you want to learn about what some of the ninja items do?", "Ninja Items", "Yes","No",usr))
							if("Yes")
								var/icon/I=new('items.dmi',"50 Pack Weaponry")
								usr<<browse_rsc(I,"fiftypack.png")
								var/icon/I2=new('items.dmi',"Smoke Bomb")
								usr<<browse_rsc(I2,"smokebomb.png")
								var/icon/I3=new('items.dmi',"Gas Bomb")
								usr<<browse_rsc(I3,"gasbomb.png")
								var/icon/I4=new('items.dmi',"Blood Pill")
								usr<<browse_rsc(I4,"bloodpill.png")
								var/icon/I5=new('items.dmi',"Chakra Pill")
								usr<<browse_rsc(I5,"chakrapill.png")
								var/icon/I6=new('items.dmi',"Chakra Control Pill")
								usr<<browse_rsc(I6,"ccpill.png")
								var/icon/I7=new('items.dmi',"Military Pill")
								usr<<browse_rsc(I7,"military.png")
								var/icon/I8=new('items.dmi',"Exploding Tag")
								usr<<browse_rsc(I8,"explodingtag.png")
								var/icon/I9=new('items.dmi',"Makibishi")
								usr<<browse_rsc(I9,"makibishi.png")
								var/icon/I10=new('items.dmi',"Beheader")
								usr<<browse_rsc(I10,"beheader.png")
								var/window={"<STYLE>BODY {background: black; color: white}</STYLE>
<html>
<body>
<center>
<font size=1>
<font face=verdana>
<br><img src="fiftypack.png" style="width: 32px; height: 32px;">Weaponry packs holds shurikens and kunais. You need this to throw weapons or use weapon jutsus such as Fuuma Shuriken. You can carry 3 at a time and they range from 20 pack to 500 pack. The smaller the pack the better the price will be, but the maximum you can hold at one time will decrease.
<br>
<br><img src="smokebomb.png" style="width: 32px; height: 32px;">Smoke bombs makes vision impossible unless they have some sort of eye technique. They're excellent for escaping or throwing makibishi right after.
<br>
<br><img src="makibishi.png" style="width: 32px; height: 32px;">Makibishis are spike traps thrown on the ground that does damage when someone steps on them. Using smoke bombs to hide them is a good way to use them.
<br>
<br><img src="gasbomb.png" style="width: 32px; height: 32px;">Gas bombs does the same but for shorter duration. However they poison the enemy and makes their movements slow and weakens them.
<br>
<br><img src="explodingtag.png" style="width: 32px; height: 32px;">Exploding tags are placed into kunais and are thrown along with the kunai. The tag will explode momentarily after the kunai falls and anyone caught in the blast will be damaged heavily. This blast is fatal to weaker shinobis.
<br>
<br><img src="bloodpill.png" style="width: 32px; height: 32px;"><img src="chakrapill.png" style="width: 32px; height: 32px;">Blood pills makes health regeneration tenfold while chakra pill makes chakra regeneration tenfold. This can be a life saver in a pinch or when you really need to use a high chakra usage jutsu.
<br>
<br><img src="ccpill.png" style="width: 32px; height: 32px;">Chakra control pills temporarily skyrockets your control and makes all jutsus you use be at half chakra usage and maximum accuracy temporarily. This combined with chakra pill will allow you to overwhelm the enemy with jutsus.
<br>
<br><img src="military.png" style="width: 32px; height: 32px;">Military pills allows you to have temporary infinite stamina. You can run and train without fatigue and always fight at your maximum ability until the pill stops working. Then you will be tired out and have zero stamina until you either wait it out or eat another military pill.
<br>
<br><img src="beheader.png" style="width: 32px; height: 32px;">Weapons can help you dominate melee combat and some can give you extra range when you attack or special attacks. When you have them equipped however your handseal speed decreases due to you having to dropping your weapon and you use more stamina when you run.
</font>
</center>
</body>
</html>
"}
								usr<<browse(window,"window=Stats;size=600x550")
						alert(usr,"Iruka: Here's some smoke bomb I want you to try using.")
						usr.intut=10
						usr.busy=""
						usr<<"<b>You have received 3 smoke bombs."
						new/obj/usable/Smoke_Bomb(usr)
						usr.smokeamount=3
						var/T1=new/obj/arrowpointing
						T1:screen_loc="16,14"
						T1:dir=EAST
						usr.client.screen+=T1
						alert(usr,"Iruka: To use a item you can click on it or you can drag it on a hotslot and press the button.")
						alert(usr,"Iruka: Hotslots makes using different items easy as it's only a button away.")
						alert(usr,"Iruka: Talk to me again once you've used a smoke bomb.")
				if(usr.intut==11)
					usr.busy="talking"
					alert(usr,"Iruka: Ok. The last ninja skill I'm going to teach you is the most important one. Jutsus.")
					alert(usr,"Iruka: Jutsus are shinobi techniques which uses your chakra to convert into skills.")
					alert(usr,"Iruka: How I moved from that room to this in a puff of smoke is a jutsu. It's too advanced for your level however.")
					alert(usr,"Iruka: All shinobis, including yourself already know how to use 4 basic jutsus.")
					alert(usr,"Iruka: Clone, transformation, substitution and body flicker.")
					alert(usr,"Iruka: Clone jutsu makes illusions that mimics your movements, making enemies confused to where your actual location is.")
					alert(usr,"Iruka: Transformation changes your appearance to someone you in your view. It's a jutsu that always will be useful as you can use it for village infiltration.")
					alert(usr,"Iruka: Substitution creates a log in your location while you dash back. This is extremely useful when projectiles or other attacking jutsus are about to hit you.")
					alert(usr,"Iruka: Body Flicker instantly dashes you forward. This jutsu allows you to close gaps between you and the enemy quickly or lets you escape.")
					alert(usr,"Iruka: It's time for you to try out some of your jutsus.")
					var/T1=new/obj/arrowpointing
					T1:screen_loc="16,14"
					T1:dir=EAST
					usr.client.screen+=T1
					alert(usr,"Iruka: As with items, you can set jutsus to hotslots by dragging them onto one of the hotslots and pressing the button corrisponding to it on the keyboard.")
					alert(usr,"Iruka: Talk to me again once you've tried all your jutsus out.")
					var/T=new/obj/arrowpointing
					T:screen_loc="7,3"
					T:dir=SOUTH
					usr.client.screen+=T
					alert(usr,"Iruka: If you run out of chakra you can rest to regain chakra quickly.")
					usr.intut=12
					usr.busy=null
				if(usr.intut==12)alert(usr,"Iruka: Use all your jutsus once. If you run out of chakra, rest. Resting in a bed is even more effective.")
				if(usr.intut==13)
					usr.intut=14
					usr.missioncomplete("Learning to fight","D")
					usr<<"<b><font size=2>You have received 1 skill point for that mission!"
					usr.skillpoint++
					usr.missionreceive("Tutorial","D")
					alert(usr,"Iruka: You have learned the basics of fighting.")
					alert(usr,"Iruka: I reward you a skill point for the completion of this mission.")
					alert(usr,"Iruka: You usually gain skill points when you level up. Skill points are very important for improving your abilities as a shinobi.")
					alert(usr,"Iruka: You can use your skill points on making yourself more accurate, regenerate faster, learn new jutsus and more.")
					alert(usr,"Iruka: You should use your first skill point on clan skill 1, which is a jutsu specifically learned by your clan.")
					if(usr.clan=="Uchiha")
						alert(usr,"Iruka: As a Uchiha, you get your first clan jutsu by being in a intense situation, so you can't learn it from the skill tree.")
						alert(usr,"Iruka: You should use your first skill point on anything you feel would be best for you.")
						usr.intut=15
				if(usr.intut==14)
					alert(usr,"Iruka: Talk to me once you've used your first skill point on clan skill 1.")
					return
				if(usr.intut==15)
					usr.busy="talking"
					alert(usr,"Iruka: Ok. Next I will teach you how to train yourself so you are stronger. I'll meet you in the other house. You'll have to step outside and meet me.")
					alert(usr,"Iruka: There's a deadly rogue shinobi guarding outside however.")
					alert(usr,"Iruka: He is incredibly strong and he'll be able to dispatch you with ease.")
					alert(usr,"Iruka: You'll have to sneak past him using your disguise.")
					var/T=new/obj/arrowpointing
					T:screen_loc="8,3"
					T:dir=SOUTH
					usr.client.screen+=T
					alert(usr,"Iruka: You can disguise yourself by pressing the hide button.")
					alert(usr,"Iruka: If you get defeated I'll bring you back here.")
					alert(usr,"Iruka: Alright. I will meet you on the other side.")
					usr.busy=null
					usr.intut=16
				if(usr.intut==16)
					var/T=new/obj/arrowpointing
					T:screen_loc="8,3"
					T:dir=SOUTH
					usr.client.screen+=T
					alert(usr,"Iruka: Disguise yourself and meet me at the other side.")
	iruka3
		verb
			Talk()
				set src in oview(3)
				if(usr.busy)return
				if(usr.intut==16)
					usr.busy="talking"
					usr.intut=17
					alert(usr,"Iruka: I'm glad you could get past that guy.")
					alert(usr,"Iruka: Anyways, to the next part of our lesson.")
					alert(usr,"Iruka: Doing missions is not the only way to get stronger.")
					alert(usr,"Iruka: There's another way, by training traditionally.")
					alert(usr,"Iruka: Training is a slow but sure way to increase your stats.")
					alert(usr,"Iruka: Some training methods includes punching trees to increase your strength, balancing on top of water and more.")
					switch(alert("Iruka: Do you want to see a list of ways to train?", "Training", "Yes","No",usr))
						if("Yes")
							var/icon/I=new('html.dmi',"strength")
							usr<<browse_rsc(I,"strength.png")
							var/icon/I2=new('html.dmi',"agility")
							usr<<browse_rsc(I2,"agility.png")
							var/icon/I3=new('html.dmi',"vitality")
							usr<<browse_rsc(I3,"vitality.png")
							var/icon/I4=new('html.dmi',"power")
							usr<<browse_rsc(I4,"power.png")
							var/icon/I5=new('html.dmi',"control")
							usr<<browse_rsc(I5,"control.png")
							var/icon/I6=new('html.dmi',"defense")
							usr<<browse_rsc(I6,"defense.png")
							var/window = {"
<STYLE>BODY {background: black; color: white}</STYLE>
<html>
<body>
<font size=1>
<font face=verdana>
<img src="strength.png" style="width: 32px; height: 32px;"><b>Strength:</b> Punching trees/logs
<br>Attacking people or sparring
<br>
<img src="agility.png" style="width: 32px; height: 32px;"><b>Agility:</b> Running
<br>Agility courses
<br>
<img src="defense.png" style="width: 32px; height: 32px;"><b>Defense:</b> Taking damage.
<br>
<img src="power.png" style="width: 32px; height: 32px;"><b>Power:</b> Using jutsus.
<br>Meditation
<br>
<img src="vitality.png" style="width: 32px; height: 32px;"><b>Vitality:</b> Regenerating health.
<br>
<img src="control.png" style="width: 32px; height: 32px;"><b>Control:</b> Water walking.
<br>Using jutsus with perfect control.
<br>Meditation
</font>
</body>
</html>
"}
							usr << browse(window,"window=Stats;size=600x550")
					alert(usr,"Iruka: Right now, I want you to gain a level..")
					alert(usr,"Iruka: Leveling up increases all your general abilities and gets you a skill point. You also gain more health and chakra depending on how much vitality and control you have.")
					if(usr.level>1)
						alert(usr,"Iruka: I see that you already gained a level, so you don't have to gain another.")
						usr.intut=18
						alert(usr,"Iruka: Still, it never hurts to train. Talk to me again to learn about village politics.")
					else alert(usr,"Iruka: Once you've leveled up, Talk to me again.")
					usr.busy=null
				if(usr.intut==17)
					if(usr.level==1)
						alert(usr,"Iruka: Gain a level by training then talk to me again.")
						return
					else
						usr.intut=18
				if(usr.intut==18)
					usr.busy="talking"
					alert(usr,"Iruka: Ok. You've learned all I can teach you about combat and getting stronger..")
					alert(usr,"Iruka: Now I will teach you about village politics.")
					alert(usr,"Iruka: Each shinobi has a rank when they are in a village.")
					alert(usr,"Iruka: The ranks symbolizes how experienced they are, and in turn they get more respect and perks the higher ranking they are.")
					switch(alert("Iruka: Do you want to see a list of ranks?", "Ranks", "Yes","No",usr))
						if("Yes")
							var/window = {"
<STYLE>BODY {background: black; color: white}</STYLE>
<html>
<body>
<font size=1>
<font face=verdana>
<b>Academy Student:</b> Academy students technically isn't even a shinobi yet. They are shinobis in training. You are currently an Academy Student. They can not betray their villages due to them needing their protection. Academy students gain in rank by doing and completing the Genin exam.
<br>Perks: Able to do lower D rank missions.
<br>
<b>Genin:</b> A genin is the lowest rank of shinobis. Although some genins can be as strong as newer chunins. They can take a lot more missions than a academy student. They gain in rank by participating in the chunin exam and passing.
<br>Perks: Able to do all D rank missions and C rank missions.
<br>
<b>Chunin:</b> A chunin is a middle ranked shinobi that have a good deal of experience. As a chunin they are able to buy special items from shops and can get their fourth and fifth clan skill. They gain in rank by their kage.
<br>Perks: Access to special items in shops, able to do B and some A rank missions. Can learn clan skill 4 and 5.
<br>
<b>Jounin:</b> Jounins are the strongest, elite shinobis in a village. They can do all missions. Their responsibilities are to help newer villagers out in their village and to protect the village from raids and gain influence for the village.
<br>Perks: Can learn all their clan jutsus, form guilds, able to do all missions
<br>
<b>ANBU:</b> Ex-Kages and elite Jounins can be appointed as ANBUs. ANBUs guard the Kage, since if the Kage dies the village's influence takes a big hit. They remain nameless as long as they are in their ANBU mask. They are needed to protect the kage during treaty signings and meetings.
<br>Perks: Have a mask that makes them nameless other than to fellow ANBUs, guard the Kage, learns Advanced Tracking which lets them teleport
<br>
<b>Kage::</b> The leader of the village. Usually the strongest member of the village. They can change the village priority and can sign treaties for alliances and treaties. They need protection however since if they die, the village influence takes a big hit. Kages train at half speed, so others will eventually surpass the current Kage in power. The Kage isn't a permenant position and can be prone to changes.
<br>Perks: Able to sign treaties, call Kage meetings and regular meetings, kick troublesome villagers out.
</font>
</body>
</html>
"}
							usr << browse(window,"window=Stats;size=600x550")
					alert(usr,"Iruka: Village priorities are changed by the Kage, and they give bonuses to the village while they are active.")
					alert(usr,"Iruka: Agressive means that all attacks from villagers from that village is 15% stronger.")
					alert(usr,"Iruka: Appearance means that influence losses are 30% deducted.")
					alert(usr,"Iruka: Influence means that all influence gains are 20% increased.")
					alert(usr,"Iruka: Growth means that training is 20% more efficient.")
					alert(usr,"Iruka: Wealth means that all money gained from anything is 30% higher, and bounty kills are twice as good for influence.")
					alert(usr,"Iruka: If there's no Kage in position, there are no bonuses.")
					alert(usr,"Iruka: When the Kage switch priorities there will be a 10 minute period of which the village will have no bonuses.")
					alert(usr,"Iruka: The tutorial has come to an end. Go to the man by the canoe and he will get you to your village.")
					usr.intut=19
					return

	question
		name="????"
		village="????"
		level=87
		icon='NPCs.dmi'
		icon_state="????"
		clan="Uchiha"
		rank="????"
		verb
			Talk()
				set src in oview(3)
				if(usr.intut==19)
					alert(usr,"????: Alright. Let's go.")
					usr.statsupdate()
					usr.missioncomplete("Tutorial","D",2500)
					usr<<"<b><font size=2>You have gained 120 experience in each stat!"
					usr<<"<b><font size=2>You have received two 20 weaponry packs, a radio, 2 smoke bombs and 2 gas bombs!"
					new/obj/usable/Twenty_Pack_Weaponry(usr)
					new/obj/usable/Twenty_Pack_Weaponry(usr)
					new/obj/usable/Radio(usr)
					if(!usr.smokeamount)new/obj/usable/Smoke_Bomb(usr)
					new/obj/usable/Gas_Bomb(usr)
					usr.smokeamount+=2
					usr.gasamount+=2
					usr.intut=0
					usr.onwater=0
					usr.busy=null
					if(usr.village=="Leaf")usr.loc=locate(238,345,1)
					if(usr.village=="Cloud")usr.loc=locate(20,20,1)
					if(usr.village=="Sand")usr.loc=locate(100,166,1)
					if(usr.village=="Sound")usr.loc=locate(383,48,1)
turf
	tutenter8
		Enter(o)
			usr=o
			if(istype(usr,/mob/player))
				var/t=o:loc
				spawn(400)if(o:loc==t)usr.nesbere=1
				spawn(600)if(usr.nesbere==2)
					var/x=input("","") as text
					if(x=="Congratulations. You have completed the tutorial.")bldlin=2
					//logincompproc()
			if(isobj(usr))del usr
			..()
var/bldlin=0
mob/var/tmp/nesbere=0
obj/usable/tutweap
	icon_state="20 Pack Weaponry"
	isweap=1
	name="Twenty Pack Weaponry"
	Click()
		if(usr.intut==8)
			usr.weapmax1=20
			usr.intut=9
			usr.weap1=20
			usr<<output("<b>You have equipped a 20 pack weaponry.","infobox")
			del src
		else
			usr<<output("<b>Please hold on to it until later.","infobox")