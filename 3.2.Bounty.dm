var/penison=0
obj/cumcannon
	name="Terrorizer"
	icon='Torturer.dmi'
	layer=10
	north/dir=NORTH
	south/dir=SOUTH
	east/dir=EAST
	west/dir=WEST
	density=1
	proc/penison()
		loop
			var/T=new/obj/cumshot(loc)
			walk(T,dir)
			flick("fire",src)
			if(penison)spawn(rand(2,40))goto loop
obj/cumshot
	icon='cumshot.dmi'
	rundelay=0
	density=1
	Bump(A)
		..()
		if(ismob(A))
			A:deaths++
			orange(src,16)<<output("[A] has been cummed on. He has been terminated and have lost 1000 ryo.","worldbox")
			A:ryo-=1000
			A:freeze=1
			A:invisibility=50
			loc=locate(0,0,0)
			spawn(10)
				A:freeze=0
				A:invisibility=3
				del src
		if(istype(A,/turf/))del(src)
		if(istype(A,/obj/))del(src)
mob
	StandNPC
		icon='NPCs.dmi'
		TempContractor
			name="Temporary Contractor"
			village="None"
			rank="Chunin"
			icon_state=""
			Anko
				name="Anko(Bounty NPC)"
				icon_state="Anko"
				village="Leaf"
				rank="Special Jounin"
				mouse_over_pointer='cursorleaf.dmi'
			Kankuro
				name="Kankuro(Bounty NPC)"
				icon_state="Kankuro"
				village="Sand"
				rank="Jounin"
				mouse_over_pointer='cursorsand.dmi'
			Fubar
				name="Fubar(Bounty NPC)"
				icon_state="Fubar"
				village="None"
				rank="Bounty Contractor"
			Click()
				if(name!="Fubar(Bounty NPC)")if(usr.village!=village)return
				if(usr.mzing)return
				usr.mzing=1
				for(src in oview(usr,8))
					var/list/options=list()
					if(!usr.bountytarget)options.Add("Take A Bounty")
					else options.Add("Cancel A Bounty")
					//options.Add("Place A Bounty")
					if(usr.getbounty)options.Add("Receive Bounty Reward")
					if(usr.bounty)options.Add("Remove Your Bounty")
					options.Add("Cancel")
					var/G=input("[src]: What do you want?)") as null|anything in options
					if(!G||G=="Cancel")goto mclickr
					if(G=="Take A Bounty")
						var/list/choose=list()
						for(var/mob/player/M in world)if(M.client&&M.bounty)if(M!=usr)if(village=="None"||village!=M.village)choose.Add(M)
						var/cancel="Cancel"
						choose+=cancel
						var/mob/M=input("Which person do you want to take a bounty on?") as null|anything in choose
						if(!M||M==cancel||!M.bounty)goto mclickr
						switch(alert(usr,"[src]: Are you sure you want to choose [M] as your bounty? (Level [M.level] - [M.ryo] Bounty - [M.village] Village)","Bounty","Yes","No"))
							if("Yes")
								usr.bountytarget=M
								var/T=0
								for(var/obj/items/One_Use_Tracker/F in usr)T=1
								for(var/obj/items/Tracker/F in usr)T=1
								for(var/obj/usable/Advanced_Tracker/F in usr)T=1
								if(T)alert(usr,"[src]: You chose [M] as your bounty.")
								else alert(usr,"[src]: You chose [M] as your bounty. It seems that you don't have a tracker. I suggest buying one from a supply shop.")
					if(G=="Cancel A Bounty")
						switch(alert(usr,"[src]: Are you sure you want to cancel [usr.bountytarget] as your bounty?","Bounty","Yes","No"))
							if("Yes")
								usr.bountytarget=null
								alert(usr,"[src]: You cancelled your bounty.")
					//if(G=="Place A Bounty")
					//	var/list/choose=list()
					//	for(var/mob/player/M in world)if(M.client)if(usr.village!="None"&&usr.village!=M.village)choose.Add("[M]")
					//	var/cancel="Cancel"
					//	choose+=cancel
					//	var/mob/M=input("Which person do you want to place a bounty on?") as null|anything in choose
					//	if(!M||!M.bounty||M=="Cancel")return
					//	var/F=input("How much ryo do you want to")
					//	switch(alert(usr,"[src]: Are you sure you want to choose [M] as your bounty? (Level [M.level] - [M.ryo] Bounty - [M.village] Village)","Bounty","Yes","No"))
					//		if("Yes")
					//			bountytarget="[M]"
					//			var/T=0
					//			for(var/obj/items/One_Use_Tracker/F in usr)T=1
					//			for(var/obj/items/Tracker/F in usr)T=1
					//			for(var/obj/usable/Advanced_Tracker/F in usr)T=1
					//			if(T)alert(usr,"[src]: You chose [M] as your bounty.")
					//			else alert(usr,"[src]: You chose [M] as your bounty. It seems that you don't have a tracker. I suggest buying one from a supply shop.")
					if(G=="Receive Bounty Reward")
						if(usr.getbounty)
							var/T=usr.getbounty
							usr.getbounty=0
							usr.ryo+=T
							usr.ryorefresh()
							alert(usr,"Here are the amount of ryo you get for the bounties you collected.")
							alert(usr,"You have received [T] ryo.")
					if(G=="Remove Your Bounty")
						switch(alert("Would you like to remove the bounty on your head by spending [round(usr.bounty/2)] ryos?","","Yes","No"))
							if("Yes")
								if(usr.ryo>round(usr.bounty/2))
									usr.ryo-=round(usr.bounty/2)
									usr.ryorefresh()
									usr.bounty=0
									for(var/mob/player/M in world)if(M.bountytarget==usr)
										M.bountytarget=null
										M<<output("<b>Bounty Info: The bounty on [usr] is off.","worldbox")
				mclickr
				usr.mzing=0
turf/Jail
	icon='jail.dmi'
	name="Jail"
	layer=40
	ground
		layer=1
		icon_state="ground"
	bar/icon_state="bar"
	bar2/icon_state="bar2"
	bar3/icon_state="bar3"
	bar4/icon_state="bar4"
	bar5/icon_state="bar5"
	light
		icon_state="light"
		layer=30
	light2
		icon_state="light2"
		layer=30
	light3
		icon_state="light3"
		layer=30
