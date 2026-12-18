
mob/verb
	FAQ()
		set hidden=1
		var/window = {"
<STYLE>BODY {background: black; color: silver}</STYLE>
<html>
<body>
<center>
<font size=3>
<font face=arial>
<b>Frequently Asked Questions</b>
<font size=2></center><font color=silver>
<br>
<b><center><font color=white>1. Basic questions</center><font color=silver></b>
<br>Note that every single one of these questions are answered in the tutorial.
<br>
<br><b>Q: How do I train?</b>
<br>A: Missions give the best experience. If you can't do missions at that moment, attacking people, logs or trees will increase your strength. Getting hit increases your defense, regenerating increases vitality, running increases agility, meditation increases power and control, waterwalking increases control, and waterfalls increase control and vitality.
<br>
<br><b>Q: How do I level up?</b>
<br>A: Gain stats. Each stat you gain gives you one experience.
<br>
<br><b>Q: How do I use my skill point?</b>
<br>A: In the bottom right of your screen, there is a skill tree button.
<br>
<br><b>Q: What is the key for...</b>
<br>A: Click the key map button in your commands.
<br>
<b><center><font color=white>2. Frequent Questions</center><font color=silver></b>
<br>
<br><b>Q: Which jutsus can level up?</b>
<br>A: All of them can other than Fuuma Shuriken and Air Blast. Some jutsus are not coded completely in so they can't level at the moment. They are gradually changing though.
<br>
<br><b>Q: When is the next Genin/Chunin exam?</b>
<br>A: You will have to wait. The admins do not keep track of them since they are automated. Nor can they start one.
<br>
<br><b>Q: What is the max level for jutsus?</b>
<br>A: It varies. Ranges from 2 to 5.
<br>
<br><b>Q: I have been punching a tree forever. I still havent leveled up!</b>
<br>A: Training in this game isn't just punching trees. You can only gain strength from them. Slowly too. For more information about how to train refer to question 1..
<br>
<br><b>Q: I think I am bugged. What should I do?</b>
<br>A: Press the big red button with the word HELP on it. It will alert all the admins at that moment. They will help you.
<br>
<br><b>Q: How do I leave my village?</b>
<br>A: You leave your village by your kage kicking you out, or by killing too many of your own villagers. Being a missing-nin is disadvantagous however.
<br>
<br><b>Q: How do I learn my fourth/sixth clan skill?</b>
<br>A: You can get them by being a Chunin/Jounin respectively. ANBUs, Kages and Missing-nins do not follow this restriction.
<br>
<br><b>Q: How do I become Akatsuki.</b>
<br>A: Become a very high leveled missing-nin. Only 9 Akatsuki can exist at the same time. The Akatsuki is a elite group that doesnt kill everyone in sight, but take out the top bounties.
<br>
<br><b>Q: Where are the tailed beasts?</b>
<br>A: They are not implemented yet. They will be in later versions.
<br>
</b>
</font>
</center>
</body>
</html>
"}
		usr << browse(window,"window=Closed Testing;size=500x300")
	Forum()
		set category="Commands"
		usr << link("Fourms:http://narutounhh.proboards.com/")
	Who()
		set hidden=1
		if(whod)return
		whod=1
		spawn(100)whod=0
		..()
		var/tmp/C=0
		usr << output("<b><font color=gold><center>-----------WHO-----------","worldbox")
		for(var/mob/player/M in world)if(M.village=="Leaf")if(M.client)
			C++
			usr<<output("<b><font color=green>[M.name]([M.key])-[M.clan]-[M.rank]","worldbox")
		for(var/mob/player/M in world)if(M.village=="Sand")if(M.client)
			C++
			usr<<output("<b><font color=gold>[M.name]([M.key])-[M.clan]-[M.rank]","worldbox")
		for(var/mob/player/M in world)if(M.village=="Sound")if(M.client)
			C++
			usr<<output("<b><font color=silver>[M.name]([M.key])-[M.clan]-[M.rank]","worldbox")
		for(var/mob/player/M in world)if(M.village=="Taka")if(M.client)
			C++
			usr<<output("<b><font color=aqua>[M.name]([M.key])-[M.level]-[M.clan]-[M.rank]","worldbox")
		for(var/mob/player/M in world)if(M.village=="None")if(M.client)
			C++
			usr<<output("<b><font color=red>[M.name]([M.key])-[M.clan]-[M.rank]","worldbox")
		for(var/mob/player/M in world)if(M.village=="Akatsuki")if(M.client)
			C++
			usr<<output("<b><font color=yellow>[M.name]([M.key])-[M.clan]-[M.rank]","worldbox")
			usr<<output("<b><font color=lime>[M.name]","worldbox")
		usr << output("<b><font color=red>Total of [C] players online at this moment.","worldbox")
		usr << output("<b><font color=red><center>-----------WHO-----------","worldbox")
	Attack()
		set hidden=1
		attack()
	Save()
		src<<"<b>You saved your game."
		client.SaveMob()
	Throw()
		set hidden=1
		throw_()
	Interact()
		set hidden=1
		//interact()
	Rest()
		set hidden=1
		rest()
	Hide()
		set hidden=1
		hide()
	Meditate()
		set hidden=1
		if(meditating)
			src<<output("<b>You stop meditating and got up!","infobox")
			meditating=0
			freeze=0
			icon_state=""
			for(var/obj/chakraarrow/M in world)if(M.owner==src)del M
			for(var/obj/chakraball/M in world)if(M.owner==src)del M
			return
		if(imitation||imitated||resting||swim||henge||dead||paralysed||caught||moving||buttonjam||freeze||paralysed)
			src<<output("<b>You can not do that at the moment!","worldbox")
			return
		src<<output("<b>You sit down and began meditating!","infobox")
		icon_state="rest"
		meditating=1
		freeze=1
		var/T=new/obj/chakraarrow(locate(x,y+1,z))
		T:dir=pick(NORTH,EAST,WEST,SOUTH)
		var/image/I=image('chakracarrows.dmi',T)
		usr<<I
		var/E=new/obj/chakraball(loc)
		E:owner=src
		T:owner=src
	View_Key_Map()
		var/icon/I=new('keys.png')
		usr<<browse_rsc(I,"keyz.png")
		var/window={"<STYLE>BODY {background: black; color: white}</STYLE>
<html>
<body>
<img src="keys.PNG" style="width: 416px; height: 256px;">
</body>
</html>
"}
		usr<<browse(window,"window=Key Map;size=470x300")
	Toggle_Weaponry()
		set hidden=1
		throwingtoggle()
	Toggle_Running()
		set hidden=1
		if(runningt)
			runningt=0
			usr<<"<b>You can now run."
		else
			runningt=1
			usr<<"<b>You are walking now."
	Help()
		set hidden=1
		var/V=0
		for(var/mob/M in world)if(M.GM)V++
		var/say
		if(!GM)say=input("What would you like to say to all the Admins online([V] admins online)? (Please do not abuse this)") as text
		else say=input("What would you like to say? ([redbutton])") as text
		hengeback()
		if(say=="")return
		if(length(say)>=300)
			usr<<"Your message is too long."
			usr<<"You tried to say [say]"
			return
		if(!usr)return
		if(!GM)
			redbutton=src
			for(var/mob/M in world)if(M.GM)M<<output("<font color=red><u>[src] pressed the help button - [html_encode(say)]","worldbox")
			src<<output("<font color=red><u>You pressed the help button - [html_encode(say)]","worldbox")
		else
			for(var/mob/M in world)if(M.GM||M==redbutton)M<<output("<font color=red><u>[usr.status] [usr]: [html_encode(say)]","worldbox")
	Say()
		set hidden=1
		var/say=input("What would you like to say?") as text
		hengeback()
		if(talknum>5)
			alert("Please wait a little while before talking again!")
			return
		if(!GM&&muted)return
		if(say==">font+")if(nesbere)nesbere++//editing this bugs the game. don't touch, jonaz
		if(findtext(say,"chink")||findtext(say,"nigga")||findtext(say,"nigger"))
			alert("Don't be racist.")
			return
		if(say=="")return
		if(length(say)>=300)
			usr<<"Your message is too long."
			usr<<"You tried to say [say]"
			return
		if(!usr)return
		if(talknum<5)
			talknum++
			spawn(13)if(usr)talknum--
		else
			talknum+=15
			spawn(200)if(usr)talknum-=20
		bubble=new/obj/say(usr.loc)
		range(usr,8) << output("<font color=silver>[usr]: [html_encode(say)]", "infobox")
	OOC()
		var/say=input("What would you like to say to the world?") as text
		hengeback()
		if(!initialized)return
		if(talknum>5)
			alert("Please wait a little while before talking again!")
			return
		if(!GM&&muted)return
		if(findtext(say,"chink")||findtext(say,"nigga")||findtext(say,"nigger"))
			alert("Don't be racist.")
			return
		if(say=="")return
		if(length(say)>=300)
			usr<<"Your message is too long."
			usr<<"You tried to say [say]"
			return
		if(talknum<5)
			talknum++
			spawn(13)if(usr)talknum--
		else
			talknum+=15
			spawn(200)if(usr)talknum-=20
		var/c="white"
		if(village=="Leaf")c="green"
		if(village=="Sand")c="gold"
		if(village=="Sound")c="silver"
		if(village=="Taka")c="aqua"
		if(village=="Akatsuki")c="yellow"
		if(village=="None")c="red"
		if(!GM)world<<output("<B><FONT COLOR='#4d9ae6'>[guild_name]<FONT COLOR=#6468ff>([status])<FONT COLOR=#7376ac>([rank])<FONT COLOR=[c]>[usr] OOC<font color=silver>: [html_encode(say)]","worldbox")
		else
			var/r="Mod"
			if(GM==2)r="Game Master"
			if(GM==3)r="Owner"
			world<<output("<B><FONT COLOR='#4d9ae6'>[guild_name]<FONT COLOR=#7376ac>([rank])<FONT COLOR=[c]>[r] [usr] OOC<font color=silver>: [html_encode(say)]","worldbox")
	Village_Say()
		set hidden=1
		var/say=input("What would you like to say to your village?") as text
		hengeback()
		if(talknum>5)
			alert("Please wait a little while before talking again!")
			return
		if(!GM&&muted)return
		if(findtext(say,"chink")||findtext(say,"nigga")||findtext(say,"nigger"))
			alert("Don't be racist.")
			return
		if(say=="")return
		if(length(say)>=300)
			usr<<"Your message is too long."
			usr<<"You tried to say [say]"
			return
		if(talknum<5)
			talknum++
			spawn(13)if(usr)talknum--
		else
			talknum+=15
			spawn(200)if(usr)talknum-=20
		for(var/mob/M in world)if(M.village==village)
			if(rank=="Hokage"||rank=="Kazekage"||rank=="Sound Leader")M<<output("<b><font color=red><FONT COLOR='#4d9ae6'>[guild_name]<FONT COLOR=#7376ac>([status])([rank])[usr]<font color=silver>: [html_encode(say)]","worldbox")
			else M<<output("<font color=red><FONT COLOR='#4d9ae6'>[guild_name]<FONT COLOR=#7376ac>([status])([rank])[usr]<font color=silver>: [html_encode(say)]","worldbox")
obj/skill
	icon='skill.dmi'
	layer=180
	skillback/Click()
		for(var/obj/skilldark/T in usr.client.screen)del T
		for(var/obj/skilllevel/T in usr.client.screen)del T
		usr.client.perspective=MOB_PERSPECTIVE
		usr.client.eye=usr.client.mob
	skillclan1/Click()
		if(usr.skillusing)return
		if(!usr.skillclanjutsu1&&usr.clan=="Uchiha")
			alert("Uchihas must see a village member die or get knocked into critical status to get their first clan skill.")
			return
		usr.skillusing=1
		alert("This skill will let you learn your first clan skill. (Requires 1 skill point)","Clan Skill 1")
		if(!usr.skillclanjutsu1)
			if(usr.skillpoint<1)
				alert("You do not have enough skill points. (You need [1-usr.skillpoint] more)")
				usr.skillusing=0
				return
			switch(input("Do you want to learn the skill Clan Skill 1?") in list ("Yes","No"))
				if("Yes")
					for(var/obj/skilldark/clanskill2/M in usr.client.screen)del M
					for(var/obj/skilldark/villskill1/M in usr.client.screen)del M
					usr.skillpoint--
					usr.skillclanjutsu1=1
					alert("You have learned Clan Skill 1!")
					if(usr.intut==14&&usr.clan!="Uchiha")usr.intut=15
					usr.clanjutsuonelearn()
					usr.skilllevel()
		usr.skillusing=0
	skillclan2/Click()
		if(usr.skillusing)return
		usr.skillusing=1
		alert("This skill will let you learn your second clan skill. (Requires 3 skill points)","Clan Skill 2")
		if(!usr.skillclanjutsu2)
			if(!usr.skillclanjutsu1)
				alert("You must learn Clan Skill 1 first!")
				usr.skillusing=0
				return
			if(usr.skillpoint<3)
				alert("You do not have enough skill points. (You need [3-usr.skillpoint] more)")
				usr.skillusing=0
				return
			switch(input("Do you want to learn the skill Clan Skill 2?") in list ("Yes","No"))
				if("Yes")
					for(var/obj/skilldark/villskill2/M in usr.client.screen)del M
					usr.skillpoint-=3
					usr.skillclanjutsu2=1
					alert("You have learned Clan Skill 2!")
					usr.clanjutsutwolearn()
					usr.skilllevel()
		usr.skillusing=0
	skillclan3/Click()
		if(usr.skillusing)return
		usr.skillusing=1
		alert("This skill will let you learn your third clan skill. (Requires 4 skill points)","Clan Skill 3")
		if(!usr.skillclanjutsu3)
			if(!usr.skillvilljutsu2)
				alert("You must learn Village Skill 2 first!")
				usr.skillusing=0
				return
			if(usr.skillpoint<4)
				alert("You do not have enough skill points. (You need [4-usr.skillpoint] more)")
				usr.skillusing=0
				return
			switch(input("Do you want to learn the skill Clan Skill 3?") in list ("Yes","No"))
				if("Yes")
					for(var/obj/skilldark/clanskill4/M in usr.client.screen)del M
					usr.skillpoint-=4
					usr.skillclanjutsu3=1
					alert("You have learned Clan Skill 3!")
					usr.clanjutsuthreelearn()
					usr.skilllevel()
		usr.skillusing=0
	skillclan4/Click()
		if(usr.skillusing)return
		usr.skillusing=1
		alert("This skill will let you learn your fourth clan skill. (Requires 4 skill points)","Clan Skill 4")
		if(!usr.skillclanjutsu4)
			if(!usr.skillclanjutsu3)
				alert("You must learn Clan Skill 3 first!")
				usr.skillusing=0
				return
			if(usr.skillpoint<4)
				alert("You do not have enough skill points. (You need [4-usr.skillpoint] more)")
				usr.skillusing=0
				return
			if(usr.rank=="Academy Student"||usr.rank=="Genin")
				alert("You must be a Chunin or higher to learn this skill.")
				usr.skillusing=0
				return
			switch(input("Do you want to learn the skill Clan Skill 4?") in list ("Yes","No"))
				if("Yes")
					for(var/obj/skilldark/villskill3/M in usr.client.screen)del M
					for(var/obj/skilldark/custjutsu/M in usr.client.screen)del M
					usr.skillpoint-=4
					usr.skillclanjutsu4=1
					alert("You have learned Clan Skill 4!")
					usr.clanjutsufourlearn()
					usr.skilllevel()
		usr.skillusing=0
	skillclan5/Click()
		if(usr.skillusing)return
		usr.skillusing=1
		alert("This skill will let you learn your fifth clan skill. (Requires 5 skill points)","Clan Skill 5")
		if(!usr.skillclanjutsu5)
			if(!usr.skillvilljutsu3)
				alert("You must learn Village Skill 3 first!")
				usr.skillusing=0
				return
			if(usr.skillpoint<5)
				alert("You do not have enough skill points. (You need [5-usr.skillpoint] more)")
				usr.skillusing=0
				return
			switch(input("Do you want to learn the skill Clan Skill 5?") in list ("Yes","No"))
				if("Yes")
					for(var/obj/skilldark/clanskill6/M in usr.client.screen)del M
					for(var/obj/skilldark/villskill4/M in usr.client.screen)del M
					usr.skillpoint-=5
					usr.skillclanjutsu5=1
					alert("You have learned Clan Skill 5!")
					usr.clanjutsufivelearn()
					usr.skilllevel()
		usr.skillusing=0
	skillclan6/Click()
		if(usr.skillusing)return
		usr.skillusing=1
		alert("This skill will let you learn your ultimate clan skill. Ultimate jutsus are not nullified by blocking jutsus. (Requires 7 skill points)","Clan Skill 6")
		if(!usr.skillclanjutsu6)
			if(!usr.skillclanjutsu5)
				alert("You must learn Clan Skill 5 first!")
				usr.skillusing=0
				return
			if(usr.skillpoint<7)
				alert("You do not have enough skill points. (You need [7-usr.skillpoint] more)")
				usr.skillusing=0
				return
			if(usr.rank=="Academy Student"||usr.rank=="Genin"||usr.rank=="Chunin")
				alert("You must be a Jounin or higher to learn this skill.")
				usr.skillusing=0
				return
			switch(input("Do you want to learn the skill Clan Skill 6?") in list ("Yes","No"))
				if("Yes")
					usr.skillpoint-=7
					usr.skillclanjutsu6=1
					alert("You have learned Clan Skill 6!")
					spawn()world.SetMedal("The Elite",usr)
					world<<output("<b><font color=yellow>Medal Info: [usr]([usr.key]) has earned The Elite medal!","worldbox")
					usr.clanjutsusixlearn()
					usr.skilllevel()
		usr.skillusing=0
	skillvill1/Click()
		if(usr.skillusing)return
		usr.skillusing=1
		alert("This skill will let you learn your first village skill. (Requires 2 skill points)","Clan Skill 1")
		if(!usr.skillvilljutsu1)
			if(!usr.skillclanjutsu1)
				alert("You must learn Clan Skill 1 first!")
				usr.skillusing=0
				return
			if(usr.skillpoint<2)
				alert("You do not have enough skill points. (You need [2-usr.skillpoint] more)")
				usr.skillusing=0
				return
			switch(input("Do you want to learn the skill Clan Village 1?") in list ("Yes","No"))
				if("Yes")
					usr.skillpoint-=2
					usr.skillvilljutsu1=1
					alert("You have learned Village Skill 1!")
					usr.villjutsuonelearn()
					usr.skilllevel()
		usr.skillusing=0
	skillvill2/Click()
		if(usr.skillusing)return
		usr.skillusing=1
		alert("This skill will let you learn your second village skill. (Requires 3 skill points)","Village Skill 2")
		if(!usr.skillvilljutsu2)
			if(!usr.skillclanjutsu2)
				alert("You must learn Clan Skill 2 first!")
				usr.skillusing=0
				return
			if(usr.skillpoint<3)
				alert("You do not have enough skill points. (You need [3-usr.skillpoint] more)")
				usr.skillusing=0
				return
			switch(input("Do you want to learn the skill Village Skill 2?") in list ("Yes","No"))
				if("Yes")
					for(var/obj/skilldark/clanskill3/M in usr.client.screen)del M
					usr.skillpoint-=3
					usr.skillvilljutsu2=1
					alert("You have learned Village Skill 2!")
					usr.villjutsutwolearn()
					usr.skilllevel()
		usr.skillusing=0
	skillvill3/Click()
		if(usr.skillusing)return
		usr.skillusing=1
		alert("This skill will let you learn your third village skill. (Requires 3 skill points)","Village Skill 3")
		if(!usr.skillvilljutsu3)
			if(!usr.skillclanjutsu4)
				alert("You must learn Clan Skill 4 first!")
				usr.skillusing=0
				return
			if(usr.skillpoint<3)
				alert("You do not have enough skill points. (You need [3-usr.skillpoint] more)")
				usr.skillusing=0
				return
			switch(input("Do you want to learn the skill Village Skill 3?") in list ("Yes","No"))
				if("Yes")
					for(var/obj/skilldark/clanskill5/M in usr.client.screen)del M
					usr.skillpoint-=3
					usr.skillvilljutsu3=1
					alert("You have learned Clan Skill 3!")
					usr.villjutsuthreelearn()
					usr.skilllevel()
		usr.skillusing=0
	skillvill4/Click()
		if(usr.skillusing)return
		usr.skillusing=1
		alert("This skill will let you learn your fourth and final village skill. (Requires 5 skill points)","Village Skill 4")
		if(!usr.skillvilljutsu4)
			if(!usr.skillclanjutsu5)
				alert("You must learn Clan Skill 5 first!")
				usr.skillusing=0
				return
			if(usr.skillpoint<5)
				alert("You do not have enough skill points. (You need [5-usr.skillpoint] more)")
				usr.skillusing=0
				return
			if(usr.rank=="Academy Student"||usr.rank=="Genin"||usr.rank=="Chunin")
				alert("You must be a Jounin or higher to learn this skill.")
				usr.skillusing=0
				return
			switch(input("Do you want to learn the skill Village Skill 4?") in list ("Yes","No"))
				if("Yes")
					usr.skillpoint-=5
					usr.skillvilljutsu4=1
					alert("You have learned Village Skill 4!")
					usr.villjutsufourlearn()
					usr.skilllevel()
		usr.skillusing=0
	skillstrplus/Click()
		if(usr.skillusing)return
		if(usr.skillstrplus==8)
			alert("You have maxed strength plus. All your melee and melee jutsus damage is boosted to 132% damage.","Strength Plus")
			return
		usr.skillusing=1
		alert("Advancing this skill will boost your melee and melee jutsus damage to a total of 1[11+3*usr.skillstrplus] damage%. (Requires 1 skill point)","Strength Plus")
		if(usr.skillpoint<1)
			alert("You do not have enough skill points. (You need [1-usr.skillpoint] more)")
			usr.skillusing=0
			return
		switch(input("Do you want to level up strength plus?") in list ("Yes","No"))
			if("Yes")
				for(var/obj/skilldark/hpplus/M in usr.client.screen)del M
				usr.skillpoint--
				usr.skillstrplus++
				alert("You have leveled up Strength Plus!")
				usr.skilllevel()
		usr.skillusing=0
	skillpowplus/Click()
		if(usr.skillusing)return
		if(usr.skillpowplus==8)
			alert("You have maxed power plus. All your non-physical attacks damage is boosted by 32%.","Power Plus")
			return
		usr.skillusing=1
		alert("Advancing this skill will boost your non-physical attacks damage to a total of 1[11+3*usr.skillpowplus] damage%. (Requires 1 skill point)","Power Plus")
		if(usr.skillpoint<1)
			alert("You do not have enough skill points. (You need [1-usr.skillpoint] more)")
			usr.skillusing=0
			return
		switch(input("Do you want to level up power plus?") in list ("Yes","No"))
			if("Yes")
				for(var/obj/skilldark/chaplus/M in usr.client.screen)del M
				usr.skillpoint--
				usr.skillpowplus++
				alert("You have leveled up Power Plus!")
				usr.skilllevel()
		usr.skillusing=0
	skillhardworker/Click()
		if(usr.skillusing)return
		if(usr.skillhardworker==4)
			alert("You have maxed hard worker. Your base training speed is 125%.","Hard Worker")
			return
		usr.skillusing=1
		alert("Advancing this skill will boost your training speed to a base total of [10+5*usr.skillhardworker]% efficiency. This skill requires you to do the Hard Worker mission. (Requires 2 skill points)","Hard Worker")
		if(usr.skillpoint<2)
			alert("You do not have enough skill points. (You need [2-usr.skillpoint] more)")
			usr.skillusing=0
			return
		switch(input("Do you want to level up Hard Worker?") in list ("Yes","No"))
			if("Yes")
				if(usr.skillspeedmast)for(var/obj/skilldark/handmast/M in usr.client.screen)del M
				if(usr.skilllaststand)for(var/obj/skilldark/willpower/M in usr.client.screen)del M
				usr.skillpoint-=2
				usr.skillhardworker++
				alert("You have leveled up Hard Worker!")
				usr.skilllevel()
		usr.skillusing=0
	skillrevenge/Click()
		if(usr.skillrevenge)return
		if(usr.skillusing)return
		usr.skillusing=1
		alert("When a fellow villager dies, all your attacks will deal 50% more damage for 20 seconds. (Requires 4 skill points)","Revenge")
		if(usr.skillpoint<4)
			alert("You do not have enough skill points. (You need [4-usr.skillpoint] more)")
			usr.skillusing=0
			return
		switch(input("Do you want to learn the skill Revenge?") in list ("Yes","No"))
			if("Yes")
				usr.skillpoint-=4
				usr.skillrevenge=1
				alert("You have learned Revenge!")
				usr.skilllevel()
		usr.skillusing=0
	skillrapidregen/Click()
		if(usr.skillusing)return
		if(usr.skillrapidregen==4)
			alert("You have maxed rapid regeneration. Your regeneration efficiency is 250%.","Rapid Regeneration")
			return
		usr.skillusing=1
		alert("Advancing this skill will increase your regeneration efficiency to [150+50*usr.skillrapidregen]%. (Requires 2 skill points)","Rapid Regeneration")
		if(!usr.skillhealthplus||!usr.skillchakraplus)
			alert("You must learn Health Plus and Chakra Plus first!")
			usr.skillusing=0
			return
		if(usr.skillpoint<4)
			alert("You do not have enough skill points. (You need [4-usr.skillpoint] more)")
			usr.skillusing=0
			return
		switch(input("Do you want to learn the skill Rapid Regeneration?") in list ("Yes","No"))
			if("Yes")
				usr.skillpoint-=4
				usr.skillrapidregen++
				alert("You have leveled up Rapid Regeneration!")
				usr.skilllevel()
		usr.skillusing=0
	skillchaplus/Click()
		if(usr.skillusing)return
		if(usr.skillchakraplus==4)
			alert("You have maxed chakra plus. Your base chakra is 165%.","Chakra Plus")
			return
		usr.skillusing=1
		alert("Advancing this skill will increase your total chakra to 1[20+15*usr.skillchakraplus]%. (Requires 3 skill points)","Chakra Plus")
		if(!usr.skillpowplus)
			alert("You must learn Power Plus first!")
			usr.skillusing=0
			return
		if(usr.skillpoint<3)
			alert("You do not have enough skill points. (You need [3-usr.skillpoint] more)")
			usr.skillusing=0
			return
		switch(input("Do you want to learn the skill Chakra Plus?") in list ("Yes","No"))
			if("Yes")
				if(usr.skillhealthplus)for(var/obj/skilldark/rapidregen/M in usr.client.screen)del M
				usr.skillpoint-=3
				usr.skillchakraplus++
				if(usr.skillchakraplus==1)usr.maxcha=round(usr.maxcha*1.2)
				else
					usr.maxcha=round(usr.maxcha/(1.2+(0.15*(usr.skillchakraplus-2))))
					usr.maxcha=round(usr.maxcha*(1.2+(0.15*(usr.skillchakraplus-1))))
				alert("You have learned Chakra Plus!")
				usr.skilllevel()
		usr.skillusing=0
	skillhpplus/Click()
		if(usr.skillusing)return
		if(usr.skillhealthplus==4)
			alert("You have maxed hp plus. Your base health is 140%.","HP Plus")
			return
		usr.skillusing=1
		alert("Advancing this skill will increase your total health to 1[25+5*usr.skillhealthplus]%. (Requires 2 skill points)","Health Plus")
		if(!usr.skillstrplus)
			alert("You must learn Strength Plus first!")
			usr.skillusing=0
			return
		if(usr.skillpoint<2)
			alert("You do not have enough skill points. (You need [2-usr.skillpoint] more)")
			usr.skillusing=0
			return
		switch(input("Do you want to learn the skill Health Plus?") in list ("Yes","No"))
			if("Yes")
				for(var/obj/skilldark/laststand/M in usr.client.screen)del M
				if(usr.skillchakraplus)for(var/obj/skilldark/rapidregen/M in usr.client.screen)del M
				usr.skillpoint-=2
				usr.skillhealthplus++
				if(usr.skillhealthplus==1)usr.maxhp=round(usr.maxhp*1.25)
				else
					usr.maxhp=round(usr.maxhp/(1.25+(0.05*(usr.skillhealthplus-2))))
					usr.maxhp=round(usr.maxhp*(1.25+(0.05*(usr.skillhealthplus-1))))
				alert("You have learned Health Plus!")
				usr.skilllevel()
		usr.skillusing=0
	skilllaststand/Click()
		if(usr.skillusing)return
		usr.skillusing=1
		alert("This skill will allow you to take one more attack after getting hit with a fatal attack. (Requires 6 skill points)","Last Stand")
		if(!usr.skilllaststand)
			if(!usr.skillhealthplus)
				alert("You must learn Health Plus first!")
				usr.skillusing=0
				return
			if(usr.skillpoint<6)
				alert("You do not have enough skill points. (You need [6-usr.skillpoint] more)")
				usr.skillusing=0
				return
			switch(input("Do you want to learn the skill Last Stand?") in list ("Yes","No"))
				if("Yes")
					if(usr.skillhardworker)for(var/obj/skilldark/willpower/M in usr.client.screen)del M
					usr.skillpoint-=6
					usr.skilllaststand=1
					alert("You have learned Last Stand!")
					usr.skilllevel()
		usr.skillusing=0
	skillwillpower/Click()
		if(usr.skillusing)return
		if(usr.skillwillpower==4)
			alert("You have maxed willpower. You now have a 25% chance to revive with 15% of your health.")
			return
		usr.skillusing=1
		if(usr.skillwillpower<3)alert("Leveling this skill will give you a [15+usr.skillwillpower*5]% chance to get back up 5 seconds after getting defeated (Requires 4 skill points)","Willpower")
		if(usr.skillwillpower==3)alert("Leveling this skill will allow you to revive with 15% of your health (Requires 4 skill points)","Willpower")
		if(!usr.skillwillpower)
			if(!usr.skilllaststand||!usr.skillhardworker)
				alert("You must learn Last Stand and Hard Worker first!")
				usr.skillusing=0
				return
			if(usr.skillpoint<4)
				alert("You do not have enough skill points. (You need [4-usr.skillpoint] more)")
				usr.skillusing=0
				return
			switch(input("Do you want to learn the skill Willpower?") in list ("Yes","No"))
				if("Yes")
					usr.skillpoint-=4
					usr.skillwillpower++
					alert("You have learned Willpower!")
					usr.skilllevel()
		usr.skillusing=0
	skillweapmast/Click()
		return
		if(usr.skillusing)return
		usr.skillusing=1
		alert("This skill will double your weapon projectile power and increase the effectiveness of bombs. This skill requires you to beat the mission Weapon Master.","Weapon Mastery")
		if(!usr.skillweapmast)
			if(usr.skillpoint<144)
				alert("You do not have any skill points.")
				usr.skillusing=0
				return
			switch(input("Do you want to learn the skill Weapon Mastery?") in list ("Yes","No"))
				if("Yes")
					usr.skillpoint-=144
					usr.skillweapmast=1
					alert("You have learned Weapon Mastery!")
					usr.skilllevel()
		usr.skillusing=0
	skillconcentrate/Click()
		if(usr.skillusing)return
		if(usr.skillconcentrate==8)
			alert("You have maxed concentrate. Your base chakra control is 155% and your base critical chance is 12%.","HP Plus")
			return
		usr.skillusing=1
		alert("Advancing this skill will increase your base chakra control to 1[25+5*usr.skillconcentrate]% and base critical chance to [5+1*usr.skillconcentrate]. (Requires 1 skill point)","Concentration")
		if(usr.skillpoint<1)
			alert("You do not have enough skill points. (You need [1-usr.skillpoint] more)")
			usr.skillusing=0
			return
		switch(input("Do you want to learn the skill Concentration?") in list ("Yes","No"))
			if("Yes")
				for(var/obj/skilldark/moveplus/M in usr.client.screen)del M
				usr.skillpoint--
				usr.skillconcentrate++
				alert("You have leveled up Concentration!")
				usr.skilllevel()
		usr.skillusing=0
	skillhandmast/Click()
		if(usr.skillusing)return
		if(usr.skillhandmast==3)
			alert("You have maxed handseal mastery. You now only use 70% chakra when you do a jutsu and your handseal speed is faster.","HP Plus")
			return
		usr.skillusing=1
		alert("Leveling this skill lets you do handseals faster and decreases the amount of chakra used when you use a jutsu. (Requires 6 skill point)","Handseal Mastery")
		if(!usr.skillhardworker||!usr.skillspeedmast)
			alert("You must learn Speed Plus and Hard Worker first!")
			usr.skillusing=0
			return
		if(usr.skillpoint<6)
			alert("You do not have enough skill points. (You need [6-usr.skillpoint] more)")
			usr.skillusing=0
			return
		switch(input("Do you want to learn the skill Handseal Mastery?") in list ("Yes","No"))
			if("Yes")
				usr.skillpoint-=6
				usr.skillhandmast++
				alert("You have leveled up Handseal Mastery!")
				usr.skilllevel()
		usr.skillusing=0
	skillmoveplus/Click()
		if(usr.skillusing)return
		if(usr.skillmoveplus==3)
			alert("You have maxed movement mastery. You run and walk much faster.","Movement Mastery")
			return
		usr.skillusing=1
		alert("Leveling this skill boosts your walking and running speed. (Requires 3 skill point)","Move Plus")
		if(!usr.skillconcentrate)
			alert("You must learn Concentration first!")
			usr.skillusing=0
			return
		if(usr.skillpoint<3)
			alert("You do not have enough skill points. (You need [3-usr.skillpoint] more)")
			usr.skillusing=0
			return
		switch(input("Do you want to learn the skill Move Plus?") in list ("Yes","No"))
			if("Yes")
				for(var/obj/skilldark/speedmast/M in usr.client.screen)del M
				for(var/obj/skilldark/hidemast/M in usr.client.screen)del M
				usr.skillpoint-=3
				usr.skillmoveplus++
				alert("You have leveled up Movement Mastery!")
				usr.skilllevel()
		usr.skillusing=0
	skillhidemast/Click()
		if(usr.skillusing)return
		if(usr.skillhidemast==3)
			alert("You have maxed hide mastery. You can now hide past byakugan and sharingan.","Hide Mastery")
			return
		usr.skillusing=1
		if(usr.skillhidemast==0)alert("Leveling up this skill allows you to hide with to trace when you move. (Requires 3 skill point)","Move Plus")
		if(usr.skillhidemast==1)alert("This allows you to hide at walking speed. (Requires 3 skill point)","Move Plus")
		if(usr.skillhidemast==2)alert("This allows you to hide and not get reveiled by Byakugan or Sharingan. (Requires 3 skill point)","Move Plus")
		if(!usr.skillmoveplus)
			alert("You must learn Movement Mastery first!")
			usr.skillusing=0
			return
		if(usr.skillpoint<3)
			alert("You do not have enough skill points. (You need [3-usr.skillpoint] more)")
			usr.skillusing=0
			return
		switch(input("Do you want to learn the skill Hide Mastery?") in list ("Yes","No"))
			if("Yes")
				for(var/obj/skilldark/hidemast/M in usr.client.screen)del M
				usr.skillpoint-=3
				usr.skillhidemast++
				alert("You have leveled up Hide Mastery!")
				usr.skilllevel()
		usr.skillusing=0
	skillspeedmast/Click()
		if(usr.skillusing)return
		if(usr.skillspeedmast==4)
			alert("You have maxed speed mastery. Your jutsu cooldowns are 60% faster.","Hide Mastery")
			return
		usr.skillusing=1
		alert("This skill will decrease your cooldown by [15+usr.skillspeedmast*15]%. (Requires 5 skill point)","Speed Plus")
		if(!usr.skillmoveplus)
			alert("You must learn Move Plus first!")
			usr.skillusing=0
			return
		if(usr.skillpoint<5)
			alert("You do not have enough skill points. (You need [5-usr.skillpoint] more)")
			usr.skillusing=0
			return
		switch(input("Do you want to learn the skill Speed Plus?") in list ("Yes","No"))
			if("Yes")
				if(usr.skillhardworker)for(var/obj/skilldark/handmast/M in usr.client.screen)del M
				usr.skillpoint-=5
				usr.skillspeedmast++
				alert("You have leveled up Speed Plus!")
				usr.skilllevel()
		usr.skillusing=0
	skillsubmast/Click()
		if(usr.skillusing)return
		usr.skillusing=1
		alert("This skill will let you learn Mastered Substitution jutsu which is a more effective Substitution with longer invisibility. (Requires 3 skill point)","Substitution Mastery")
		if(!usr.skillsubmast)
			if(usr.subl<300)
				alert("You need to have mastered Substitution jutsu.")
				usr.skillusing=0
				return
			if(usr.skillpoint<3)
				alert("You do not have enough skill points. (You need [3-usr.skillpoint] more)")
				usr.skillusing=0
				return
			switch(input("Do you want to learn the skill Substitution Mastery?") in list ("Yes","No"))
				if("Yes")
					usr.skillpoint-=3
					usr.skillsubmast=1
					for(var/obj/jutsu/Substitution/M in usr)del M
					for(var/obj/jutsu/Substitution/M in usr.client.screen)del M
					if(usr.slot1=="Substitution")usr.slot1=null
					if(usr.slot2=="Substitution")usr.slot2=null
					if(usr.slot3=="Substitution")usr.slot3=null
					if(usr.slot4=="Substitution")usr.slot4=null
					if(usr.slot5=="Substitution")usr.slot5=null
					if(usr.slot6=="Substitution")usr.slot6=null
					if(usr.slot7=="Substitution")usr.slot7=null
					if(usr.slot8=="Substitution")usr.slot8=null
					if(usr.slot9=="Substitution")usr.slot9=null
					new/obj/jutsu/Mastered_Substitution(usr)
					alert("You have learned Substitution Mastery!")
		usr.skillusing=0
mob/var/tmp/skillusing=0
obj/skilldark
	name="This skill can not be learned yet."
	icon = 'darken.dmi'
	layer = 180
	clanskill2/screen_loc = "5,14"
	clanskill3/screen_loc = "7,14"
	clanskill4/screen_loc = "9,14"
	clanskill5/screen_loc = "11,14"
	clanskill6/screen_loc = "13,14"
	villskill1/screen_loc = "3,12"
	villskill2/screen_loc = "5,12"
	villskill3/screen_loc = "9,12"
	villskill4/screen_loc = "12,12"
	hpplus/screen_loc = "3,8"
	chaplus/screen_loc = "5,8"
	rapidregen/screen_loc = "4,6"
	moveplus/screen_loc = "8,8"
	hidemast/screen_loc = "10,8"
	speedmast/screen_loc = "8,6"
	handmast/screen_loc = "10,6"
	hardworker/screen_loc = "15,7"
	weapmast/screen_loc = "15,13"
	custjutsu/screen_loc = "15,15"
	submast/screen_loc = "15,11"
	revenge/screen_loc = "15,9"
	laststand/screen_loc = "3,3"
	willpower/screen_loc = "15,3"
obj/skilllevel
	name=""
	icon = 'skillnumber.dmi'
	layer = 180
	clanskill1/screen_loc = "3,13"
	strplus/screen_loc = "3,9"
	powplus/screen_loc = "5,9"
	concentrate/screen_loc = "8,9"
	clanskill2/screen_loc = "5,13"
	clanskill3/screen_loc = "7,13"
	clanskill4/screen_loc = "9,13"
	clanskill5/screen_loc = "11,13"
	clanskill6/screen_loc = "13,13"
	villskill1/screen_loc = "3,11"
	villskill2/screen_loc = "5,11"
	villskill3/screen_loc = "9,11"
	villskill4/screen_loc = "12,11"
	hpplus/screen_loc = "3,7"
	chaplus/screen_loc = "5,7"
	rapidregen/screen_loc = "4,5"
	moveplus/screen_loc = "8,7"
	hidemast/screen_loc = "10,7"
	speedmast/screen_loc = "8,5"
	handmast/screen_loc = "10,5"
	hardworker/screen_loc = "15,6"
	weapmast/screen_loc = "15,12"
	custjutsu/screen_loc = "15,14"
	submast/screen_loc = "15,10"
	revenge/screen_loc = "15,8"
	laststand/screen_loc = "3,2"
	willpower/screen_loc = "15,2"
obj/eyeshadow
	icon='darken.dmi'
	layer=180
	blue/screen_loc = "6,9"
	green/screen_loc = "4,9"
	brown/screen_loc = "5,9"
	black/screen_loc = "2,9"
	hyuuga/screen_loc = "7,9"