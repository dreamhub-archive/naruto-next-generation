obj/Kage_Papers
	name="Kage's Papers"
	icon='Inside Konoha.dmi'
	icon_state="paper"
	verb
		zd()
			set name="Write"
			set src in oview(1)
			if(usr.rank=="Hokage"||usr.rank=="Kazekage"||usr.rank=="Sound Leader")
				switch(alert(usr,"What would you like to do?","","Change Village Priority","Arrange Meeting","Cancel"))
					if("Change Village Priority")
						var/S=leafpriority
						if(usr.village=="Sand")S=sandpriority
						if(usr.village=="Cloud")S=sandpriority
						if(usr.village=="Sound")S=soundpriority
						if(S=="Currently Changing")return
						switch(input(usr,"Which priority do you want to switch into? It's currently [S]. Please do not log off when it's changing.") in list("Aggressiveness","Influence","Appearance","Wealth","Training","Missions","Cancel"))
							if("Aggressiveness")
								switch(alert(usr,"Are you sure you want to change the priority to Aggressiveness? It will take 10 minutes to get in effect.","","Yes","No"))
									if("Yes")
										for(var/mob/Z in world)if(Z.village==usr.village)Z<<output("<b><center><font size=2><font color=silver>The [usr.rank], [usr] has changed the village priority to Aggressiveness(+15% damage to all attacks). It will take 10 minutes to get in effect.","worldbox")
										if(usr.village=="Leaf")leafpriority="Currently Changing"
										if(usr.village=="Cloud")cloudpriority="Currently Changing"
										if(usr.village=="Sand")sandpriority="Currently Changing"
										if(usr.village=="Sound")soundpriority="Currently Changing"
										spawn(6000)
											if(usr.village=="Leaf")leafpriority="Aggressiveness"
											if(usr.village=="Cloud")cloudpriority="Aggressiveness"
											if(usr.village=="Sand")sandpriority="Aggressiveness"
											if(usr.village=="Sound")soundpriority="Aggressiveness"
											for(var/mob/Z in world)if(Z.village==usr.village)Z<<output("<b><center><font size=2><font color=silver>The village priority is now Aggressiveness(+15% damage to all attacks).","worldbox")
							if("Wealth")
								switch(alert(usr,"Are you sure you want to change the priority to Wealth? It will take 10 minutes to get in effect.","","Yes","No"))
									if("Yes")
										for(var/mob/Z in world)if(Z.village==usr.village)Z<<output("<b><center><font size=2><font color=silver>The [usr.rank], [usr] has changed the village priority to Wealth(+30% ryo gained from everything, bountys give +100% influence). It will take 10 minutes to get in effect.","worldbox")
										if(usr.village=="Leaf")leafpriority="Currently Changing"
										if(usr.village=="Cloud")cloudpriority="Currently Changing"
										if(usr.village=="Sand")sandpriority="Currently Changing"
										if(usr.village=="Sound")soundpriority="Currently Changing"
										spawn(6000)
											if(usr.village=="Leaf")leafpriority="Wealth"
											if(usr.village=="Cloud")cloudpriority="Wealth"
											if(usr.village=="Sand")sandpriority="Wealth"
											if(usr.village=="Sound")soundpriority="Wealth"
											for(var/mob/Z in world)if(Z.village==usr.village)Z<<output("<b><center><font size=2><font color=silver>The village priority is now Wealth(+30% ryo gained from everything, bountys give +100% influence).","worldbox")
							if("Influence")
								switch(alert(usr,"Are you sure you want to change the priority to Influence? It will take 10 minutes to get in effect.","","Yes","No"))
									if("Yes")
										for(var/mob/Z in world)if(Z.village==usr.village)Z<<output("<b><center><font size=2><font color=silver>The [usr.rank], [usr] has changed the village priority to Influence(+20% influence gain). It will take 10 minutes to get in effect.","worldbox")
										if(usr.village=="Leaf")leafpriority="Currently Changing"
										if(usr.village=="Cloud")cloudpriority="Currently Changing"
										if(usr.village=="Sand")sandpriority="Currently Changing"
										if(usr.village=="Sound")soundpriority="Currently Changing"
										spawn(6000)
											if(usr.village=="Leaf")leafpriority="Influence"
											if(usr.village=="Cloud")cloudpriority="Influence"
											if(usr.village=="Sand")sandpriority="Influence"
											if(usr.village=="Sound")soundpriority="Influence"
											for(var/mob/Z in world)if(Z.village==usr.village)Z<<output("<b><center><font size=2><font color=silver>The village priority is now Influence(+20% influence gain).","worldbox")
							if("Appearance")
								switch(alert(usr,"Are you sure you want to change the priority to Appearance? It will take 10 minutes to get in effect.","","Yes","No"))
									if("Yes")
										for(var/mob/Z in world)if(Z.village==usr.village)Z<<output("<b><center><font size=2><font color=silver>The [usr.rank], [usr] has changed the village priority to Appearance(-30% influence loss). It will take 10 minutes to get in effect.","worldbox")
										if(usr.village=="Leaf")leafpriority="Currently Changing"
										if(usr.village=="Cloud")cloudpriority="Currently Changing"
										if(usr.village=="Sand")sandpriority="Currently Changing"
										if(usr.village=="Sound")soundpriority="Currently Changing"
										spawn(6000)
											if(usr.village=="Leaf")leafpriority="Appearance"
											if(usr.village=="Cloud")cloudpriority="Appearance"
											if(usr.village=="Sand")sandpriority="Appearance"
											if(usr.village=="Sound")soundpriority="Appearance"
											for(var/mob/Z in world)if(Z.village==usr.village)Z<<output("<b><center><font size=2><font color=silver>The village priority is now Appearance(-30% influence loss).","worldbox")
							if("Training")
								switch(alert(usr,"Are you sure you want to change the priority to Training? It will take 10 minutes to get in effect.","","Yes","No"))
									if("Yes")
										for(var/mob/Z in world)if(Z.village==usr.village)Z<<output("<b><center><font size=2><font color=silver>The [usr.rank], [usr] has changed the village priority to Training(+20% training speed). It will take 10 minutes to get in effect.","worldbox")
										if(usr.village=="Leaf")leafpriority="Currently Changing"
										if(usr.village=="Cloud")cloudpriority="Currently Changing"
										if(usr.village=="Sand")sandpriority="Currently Changing"
										if(usr.village=="Sound")soundpriority="Currently Changing"
										spawn(6000)
											if(usr.village=="Leaf")leafpriority="Training"
											if(usr.village=="Cloud")cloudpriority="Training"
											if(usr.village=="Sand")sandpriority="Training"
											if(usr.village=="Sound")soundpriority="Training"
											for(var/mob/Z in world)if(Z.village==usr.village)Z<<output("<b><center><font size=2><font color=silver>The village priority is now Training(+20% training speed).","worldbox")
							if("Missions")
								switch(alert(usr,"Are you sure you want to change the priority to Missions? It will take 10 minutes to get in effect.","","Yes","No"))
									if("Yes")
										for(var/mob/Z in world)if(Z.village==usr.village)Z<<output("<b><center><font size=2><font color=silver>The [usr.rank], [usr] has changed the village priority to Missions(+1 rank mission rewards). It will take 10 minutes to get in effect.","worldbox")
										if(usr.village=="Leaf")leafpriority="Currently Changing"
										if(usr.village=="Cloud")cloudpriority="Currently Changing"
										if(usr.village=="Sand")sandpriority="Currently Changing"
										if(usr.village=="Sound")soundpriority="Currently Changing"
										spawn(6000)
											if(usr.village=="Leaf")leafpriority="Missions"
											if(usr.village=="Cloud")cloudpriority="Missions"
											if(usr.village=="Sand")sandpriority="Missions"
											if(usr.village=="Sound")soundpriority="Missions"
											for(var/mob/Z in world)if(Z.village==usr.village)Z<<output("<b><center><font size=2><font color=silver>The village priority is now Missions(+1 rank mission rewards).","worldbox")
			else
				alert(usr,"You can not write on this paper.")
var/akatsuki_pass = "None"
mob/Kage/Akatsuki/verb
	Change_Password(msg as text)
		set category = "Akatsuki"
		if(!msg) return
		akatsuki_pass = msg
	Recruit_Member()
		set category = "Akatsuki"
		var/list/players = list()
		for(var/mob/M in view(src))
			if(M.village == "None") players += M
		var/mob/M = input("Who would you like to recruit into Akatsuki?") as null|anything in players
		if(!M) return
		M.village = "Akatsuki"
		M.tmpvillage = "Akatsuki"
		M.rank = "Member"
		M.tmprank = "Member"
		new/obj/items/equippable/Akatsuki_Suit(M)
		new/obj/jutsu/Advanced_Tracking(M)
		M<<output("<b><font color=lime>You have learned Advanced Tracking!","infobox")
		src.overlay()
		world<<"<b><font color=red>Akatsuki Info:<font color=silver> [M] is now apart of Akatsuki!"
	Decruit_Member()
		set category = "Akatsuki"
		var/list/players = list()
		for(var/mob/M in world)
			if(M.village == "Akatsuki") players += M
		players -= src
		var/mob/M = input("Who would you like to decruit from Akatsuki?") as null|anything in players
		if(!M) return
		M.village = "None"
		M.tmpvillage = "None"
		M.missingrank()
		for(var/obj/items/equippable/Akatsuki_Suit/A in src.contents) del(A)
		src.overlay()
		world<<"<b><font color=red>Akatsuki Info:<font color=silver> [src.name] has been kicked out of Akatsuki!"
mob/Kage/Taka/verb
	Recruit_Member()
		set category = "Taka"
		var/list/players = list()
		for(var/mob/M in view(src))
			if(M.village == "None") players += M
		var/mob/M = input("Who would you like to recruit into Taka?") as null|anything in players
		if(!M) return
		M.village = "Taka"
		M.tmpvillage = "Taka"
		M.rank = "Member"
		M.tmprank = "Member"
		new/obj/items/equippable/Akatsuki_Suit(M)
		new/obj/items/equippable/Serpent_Belt(M)
		new/obj/jutsu/Advanced_Tracking(M)
		M<<output("<b><font color=lime>You have learned Advanced Tracking!","infobox")
		src.overlay()
		world<<"<b><font color=red>Taka Info:<font color=silver> [M] is now apart of Taka!"
	Decruit_Member()
		set category = "Taka"
		var/list/players = list()
		for(var/mob/M in world)
			if(M.village == "Taka") players += M
		players -= src
		var/mob/M = input("Who would you like to decruit from Taka?") as null|anything in players
		if(!M) return
		M.village = "None"
		M.tmpvillage = "None"
		M.missingrank()
		for(var/obj/items/equippable/Akatsuki_Suit/A in src.contents) del(A)
		for(var/obj/items/equippable/Serpent_Belt/A in src.contents) del(A)
		src.overlay()
		world<<"<b><font color=red>Taka Info:<font color=silver> [src.name] has been kicked out of Taka!"
mob/Kage/verb
	Mute()
		set category="Kage"
		var/list/choose=list()
		for(var/mob/M in world)if(village==M.village)choose.Add(M)
		var/cancel="Cancel"
		choose+=cancel
		var/mob/M=input("Which character do you want to mute?") as null|anything in choose
		if(!M)return
		var/input=input("Why are you muting [M]? You may skip this if you want.")as null|text
		if(!input)input="not stated"
		var/input2=input("How many seconds do you want to mute him for?(Upwards of 36000 means permenant)")as num
		if(input2<=0||input2==null)return
		if(input2>=1)input2=input2
		if(input2>36000)input2=36001
		if(input2<=36000)
			if(!M.muted)
				for(var/mob/M2 in world)if(village==M2.village)M2<<output("<b><font color=white>[M]<font color=red> has been muted by <font color=white>[usr]<font color=red>. He is muted for <font color=white>[input2]<font color=red> seconds and the reason is <font color=white>[input]<font color=red>.","worldbox")
				M.muted=input2
				M.muteproc()
			else
				M.muted+=input2
				for(var/mob/M2 in world)if(village==M2.village)M2<<output("<b><font color=white>[M]<font color=red>'s mute time has been extended by <font color=white>[usr]<font color=red>. He has <font color=white>[M.muted]<font color=red> seconds of being muted left and the reason for the extension is <font color=white>[input]<font color=red>.","worldbox")
		else
			M.muted=1
			for(var/mob/M2 in world)if(village==M2.village)M2<<output("<b><font color=white>[M]<font color=red> has been muted by <font color=white>[usr]<font color=red>. He is muted for an indefinite amount of time and the reason is <font color=white>[input]<font color=red>.","worldbox")
	Unmute()
		set category="Kage"
		var/list/choose=list()
		for(var/mob/M in world)if(village==M.village)if(M.muted)choose.Add(M)
		var/cancel="Cancel"
		choose+=cancel
		var/mob/M=input("Which character do you want to unmute?") as null|anything in choose
		if(!M)return
		M.muted=0
		for(var/mob/M2 in world)if(village==M2.village)M2<<output("<b><font color=white>[M]<font color=red> has been unmuted by <font color=white>[usr]<font color=red>.","worldbox")
	Boot_From_Village()
		set category="Kage"
		var/list/choose=list()
		for(var/mob/M in world)if(M.village==village)if(M.client)choose.Add(M)
		var/cancel="Cancel"
		choose+=cancel
		var/mob/M=input("Which character do you want to boot from the village? Make sure you have a good reason for this as this costs 2.5 influence.") as null|anything in choose
		if(M=="Cancel"||M==null)return
		var/T="not stated"
		T=input("Why are you booting [M] from the village?","Boot") as text|null
		for(var/mob/Z in world)if(Z.village==village)Z<<output("<b><font color=silver>Village Info: <font color=white>[M]<font color=silver> has been booted from the village by <font color=white>the [rank], [usr]<font color=silver>. The reason is <font color=white>[T]","worldbox")
		M.village="None"
		M.tmpvillage="None"
		M.missingrank()
		spawn()
			var/before=world.GetMedal("Traitor",M)
			if(!before)
				spawn()world.SetMedal("Traitor",M)
				world<<output("<b><font color=yellow>Medal Info: [M]([M.key]) has earned the Traitor medal!","worldbox")
		M.bounty+=50000
		M<<"<b>You have been kicked out of your village and is now a [rank]! You have also gained a 50000 dollar price on your head!"
		reploss(2.5,"Created a missing-nin")
	Promote_To_Jounin()
		set category="Kage"
		var/list/choose=list()
		for(var/mob/M in oview(8))if(M.village==village&&M.client&&M.rank=="Chunin")choose.Add(M)
		var/cancel="Cancel"
		choose+=cancel
		var/mob/M=input("Who do you want to promote to Jounin? Make sure they are worthy as promoting costs 5 influence.") as null|anything in choose
		for(var/mob/Z in world)if(Z.village==village)Z<<output("<b><font color=silver>Village Info: <font color=white>[M]<font color=silver> has been promoted to Jounin by <font color=white>the [rank], [usr]<font color=silver>.","worldbox")
		if(M=="Cancel"||M==null)return
		reploss(5,"Promoted someone to Jounin")
		M<<output("<b><font color=yellow><font size=3>Congratulations! You have been promoted to Jounin!","infobox")
		M.rank="Jounin"
		M.tmprank="Jounin"
		spawn()
			var/jouninbefore=world.GetMedal("Jounin",M)
			if(!jouninbefore)
				spawn()world.SetMedal("Jounin",M)
				world<<output("<b><font color=yellow>Medal Info: [M]([M.key]) has earned the Jounin medal!","worldbox")
	Promote_To_ANBU()
		set category="Kage"
		var/list/choose=list()
		for(var/mob/M in oview(8))if(M.village==village&&M.client&&M.rank=="Jounin")choose.Add(M)
		var/cancel="Cancel"
		choose+=cancel
		var/mob/M=input("Who do you want to promote to ANBU? They must be Jounins. Their sole job is to ensure your safety and do what you instruct them to(assassinations). They need to obey your commands.") as null|anything in choose
		if(M=="Cancel"||M==null)return
		alert(src,"You have sent the invitation to be an ANBU to [M].")
		switch(alert(M,"[M]. Do you want to be an ANBU? As an member of ANBU your job is to follow the Kage's orders directly and ensure his protection. You will receive a mask that renders you anonymous.","Joining ANBU","Yes","No"))
			if("Yes")
				for(var/mob/Z in world)if(Z.village==village)Z<<output("<b><font color=silver>Village Info: <font color=white>[M]<font color=silver> has been promoted to ANBU by <font color=white>the [rank], [usr]<font color=silver>.","worldbox")
				M<<output("<b><font color=yellow><font size=3>Congratulations! You have been promoted to ANBU!","infobox")
				M.rank="ANBU"
				M.tmprank="ANBU"
				var/S=0
				for(var/obj/jutsu/Advanced_Tracking/M2 in M)S=1
				if(!S)
					new/obj/jutsu/Advanced_Tracking(M)
					M<<output("<b><font color=lime>You have learned Advanced Tracking!","infobox")
			if("No")
				alert(src,"[M] refused your offer.")
	Demote_An_ANBU()
		set category="Kage"
		var/list/choose=list()
		for(var/mob/M in world)if(M.village==village&&M.client&&M.rank=="ANBU")choose.Add(M)
		var/cancel="Cancel"
		choose+=cancel
		var/mob/M=input("Who do you want to demote from ANBU to Jounin?") as null|anything in choose
		if(M=="Cancel"||M==null)return
		for(var/mob/Z in world)if(Z.village==village)Z<<output("<b><font color=silver>Village Info: <font color=white>[M]<font color=silver> has been demoted to Jounin by <font color=white>the [rank], [usr]<font color=silver>.","worldbox")
		M<<output("<b><font color=silver><font size=3>You have been demoted to Jounin.","infobox")
		M.rank="Jounin"
		M.tmprank="Jounin"
		for(var/obj/jutsu/Advanced_Tracking/M2 in M)del M2
		for(var/obj/jutsu/Advanced_Tracking/M2 in M.client.screen)del M2
		if(M.slot1=="Advanced Tracking")M.slot1=null
		if(M.slot2=="Advanced Tracking")M.slot2=null
		if(M.slot3=="Advanced Tracking")M.slot3=null
		if(M.slot4=="Advanced Tracking")M.slot4=null
		if(M.slot5=="Advanced Tracking")M.slot5=null
		if(M.slot6=="Advanced Tracking")M.slot6=null
		if(M.slot7=="Advanced Tracking")M.slot7=null
		if(M.slot8=="Advanced Tracking")M.slot8=null
		if(M.slot9=="Advanced Tracking")M.slot9=null
		M<<output("<b><font color=lime>You have lost the ability to use Advanced Tracking!","infobox")
	Recruit_Missing_Nin()
		set name="Recruit Missing-Nin"
		set category="Kage"
		var/list/choose=list()
		for(var/mob/M in oview(8))if(M.village=="None")choose.Add(M)
		var/cancel="Cancel"
		choose+=cancel
		var/mob/M=input("Which missing-nin would you like to recruit as a Jounin? Make sure they are worthy as recruiting costs 5 influence.") as null|anything in choose
		switch(alert(M,"Would you like to be recruited to the [village] village as a Jounin?","Recruitment","Yes","No"))
			if("Yes")
				if(M.village=="None")
					for(var/mob/Z in world)if(Z.village==village)Z<<output("<b><font color=silver>Village Info: <font color=white>[M]<font color=silver> has been recruited into the village by <font color=white>the [rank], [usr]<font color=silver>.","worldbox")
					reploss(5,"Recruiting a missing-nin")
					M<<output("<b><font color=yellow><font size=3>Congratulations! You have been promoted to Jounin!","infobox")
					world<<output("<b><font color=yellow>[M] has been recruited to the [village] village by the [rank], [src]!","worldbox")
					M.pkkills=0
					M.rank="Jounin"
					M.tmprank="Jounin"
					M.village=village
					M.tmpvillage=tmpvillage
					M.pktoggle=0
					spawn()
						var/jouninbefore=world.GetMedal("Jounin",M)
						if(!jouninbefore)
							spawn()world.SetMedal("Jounin",M)
							world<<output("<b><font color=yellow>Medal Info: [M]([M.key]) has earned the Jounin medal!","worldbox")
			if("No")
				alert(src,"[M] has refused your offer! Beware!")
	Request_ANBU_Assistance()
		set category="Kage"
		usr<<"<b>You have called the ANBUs for help."
		for(var/mob/M in world)if(M.village==village&&M.rank=="ANBU")M<<output("<b><font color=red><font size=3>The [rank], [usr] requires your assistance. Use your advanced tracking on him.", "infobox")
	Request_Owner_Assistance()
		set category="Kage"
		usr<<"<b>You have called the owner for help."
		for(var/mob/M in world)if(M.GM>=3)M<<output("<b><font color=white><font size=2>The [rank], [usr] requires your assistance.", "infobox")
mob/proc/missingrank()
	if(village=="None")
		switch(kills)
			if(0 to 70)
				rank="C-Ranked Criminal"
				tmprank="C-Ranked Criminal"
			if(70 to 140)
				rank="B-Ranked Criminal"
				tmprank="B-Ranked Criminal"
			if(140 to 250)
				rank="A-Ranked Criminal"
				tmprank="A-Ranked Criminal"
			else
				rank="S-Ranked Criminal"
				tmprank="S-Ranked Criminal"