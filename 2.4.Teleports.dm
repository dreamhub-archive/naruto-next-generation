mob/var/tmp/sz=0
turf/warp
	var
		guard=null
		tox=1
		toy=1
		toz=1
		isx=0
		isy=0
		isz=0
		babysit=0
	tolocation
		layer=80
		Enter(o)
			usr=o
			if(istype(usr,/mob/player))
				if(babysit&&usr.client&&!usr.babysitted)
					if(usr.mission=="Babysitting (D Rank)")
						for(var/obj/items/Babysitting_Mission_Proof/M in usr)goto skip
						usr.savedloc=locate(x,y-2,z)
						usr.sz=toz
						usr.babysit()
				skip
				if(guard)if(usr.village!=guard||usr.pktoggle)return
				if(isx)tox=usr.x
				if(isy)toy=usr.y
				if(isz==1)
					tox=usr.x
					toy=usr.y+2
				if(isz==2)
					tox=usr.x
					toy=usr.y-2
				usr.loc=locate(tox,toy,toz)
				for(var/mob/ironsand/M in world)if(M.owner==usr)del M
				for(var/mob/Clone/clone/M in world)if(M.cloneowner==usr)del M
				for(var/mob/Clone/shadowclone/M in world)if(M.cloneowner==usr)M.loc=loc
				for(var/mob/Clone/sandclone/M in world)if(M.cloneowner==usr)M.loc=loc
			if(isobj(o))del o
			..()
		icon='mapeasy.dmi'
		New()
			..()
			icon=null
			icon=null
		akatsuki
			icon_state = "enter"
			isz=2
			toz=1
		akatsuki_leave
			icon_state = "exit"
			isz=1
			toz=2
		indoortele
			icon_state="enter"
			isz=1
			toz=1
		guardteleleaf
			icon_state="enterg"
			isz=1
			toz=1
			guard="Leaf"
		guardtelecloud
			icon_state="enterg"
			isz=1
			toz=1
			guard="cloud"
		guardtelesand
			icon_state="enterg"
			isz=1
			toz=1
			guard="Sand"
		guardtelesound
			icon_state="enterg"
			isz=1
			toz=1
			guard="Sound"
		indoortelebaby
			icon_state="babysit"
			isz=1
			toz=1
			babysit=1
		outdoortele
			icon_state="exit"
			isz=2
			toz=2
		upstairtele
			icon_state="upstairs"
			isz=1
			toz=3
		downstairtele
			icon_state="downstairs"
			isz=2
			toz=1

turf
	taka
		Enter(o)
			usr=o
			if(istype(usr,/mob/player))
				if(usr.village=="Taka")usr.loc=locate(179,409,1)
turf
	taka_exit
		Enter(o)
			usr=o
			if(istype(usr,/mob/player))
				if(usr.village=="Taka")usr.loc=locate(449,377,2)

turf
	akat
		Enter(o)
			usr=o
			if(istype(usr,/mob/player))
				if(usr.village=="Akatsuki")usr.loc=locate(128,416,1)
turf
	akat_exit
		Enter(o)
			usr=o
			if(istype(usr,/mob/player))
				if(usr.village=="Akatsuki")usr.loc=locate(110,434,2)


turf
	leaf
		Enter(o)
			usr=o
			if(istype(usr,/mob/player))
				if(usr.village=="Leaf")usr.loc=locate(242,337,1)
turf
	leaf_exit
		Enter(o)
			usr=o
			if(istype(usr,/mob/player))
				if(usr.village=="Leaf")usr.loc=locate(242,335,2)









turf
	geninexamenter
		icon='mapeasy.dmi'
		icon_state="upstairs"
		New()
			..()
			icon=null
		Enter(o)
			usr=o
			if(geninexam==1)
				if(istype(usr,/mob/player))
					if(usr.rank=="Academy Student")
						usr.loc=locate(usr.x,usr.y+1,3)
						for(var/mob/ironsand/M in world)if(M.owner==usr)del M
						usr.ingenin=1
			else
				if(istype(usr,/mob/player))
					usr<<output("There is no Genin Exam at the moment.","infobox")
			if(isobj(usr))del usr
			..()
	geninexamexit
		icon='mapeasy.dmi'
		icon_state="downstairs"
		New()
			..()
			icon=null
		Enter(o)
			usr=o
			if(istype(usr,/mob/player))
				usr.loc=locate(usr.x,usr.y-1,1)
				for(var/mob/ironsand/M in world)if(M.owner==usr)del M
				usr.ingenin=0
			if(isobj(usr))del usr
			..()
	deathforestbuilding
		Enter(o)
			usr=o
			if(istype(usr,/mob/player))
				if(usr.village=="Leaf")usr.loc=locate(291,389,1)
				if(usr.village=="Cloud")usr.loc=locate(20,20,1)
				if(usr.village=="Sand")usr.loc=locate(138,191,1)
				if(usr.village=="Sound")usr.loc=locate(343,89,1)
				usr.inchunin=0
				for(var/mob/ironsand/M in world)if(M.owner==usr)del M
				var/O=0
				for(var/obj/usable/Earth_Scroll/M in usr)
					O++
					del M
				for(var/obj/usable/Heaven_Scroll/M in usr)
					O++
					del M
				if(O>=2)
					spawn()
						var/beforenone=world.GetMedal("Chunin",usr)
						if(!beforenone)
							spawn()world.SetMedal("Chunin",usr)
					usr<<"<b><font color=yellow><font size=3>Congratulations! You have passed the Chunin Exam! Your rank is now Chunin!"
					world<<output("<b><font color=yellow>[usr], from the [usr.village] has passed the Chunin Exam!","worldbox")
					usr.rank="Chunin"
					usr.tmprank="Chunin"
					usr.repgain(4,"Passed the chunin exam.")
					if(usr.village=="Leaf")usr.loc=locate(291,389,1)
					if(usr.village=="Cloud")usr.loc=locate(20,20,1)
					if(usr.village=="Sand")usr.loc=locate(138,191,1)
					if(usr.village=="Sound")usr.loc=locate(343,89,1)
					for(var/mob/ironsand/M in world)if(M.owner==usr)del M
				else
					usr<<"<b>You do not have both the scrolls."
			if(isobj(usr))del usr
			..()