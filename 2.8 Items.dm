obj/ryo
	name="Ryo"
	icon='items.dmi'
	icon_state="Ryo1"
	var/dropping=0
	var/dropped=0
	var/ryoamount=0
	proc
		ryofresh()
			name="[realnum(ryoamount)] Ryo"
			icon_state="Ryo1"
			if(ryoamount>=1000)icon_state="Ryo2"
			if(ryoamount>=10000)icon_state="Ryo3"
			if(ryoamount>=100000)icon_state="Ryo4"
			if(ryoamount>=1000000)icon_state="Ryo5"
	Click()
		if(dropped)
			for(var/mob/M in view(1))if(M==usr)
				usr<<output("You picked up [ryoamount] ryo.","infobox")
				usr.ryo+=ryoamount
				usr.ryorefresh()
				del src
		..()
	MouseDrag()if(loc==usr)mouse_drag_pointer=src
	MouseDrop(obj/overobject,srclocation,overlocation)
		if(loc==usr)
			if(usr.rank=="Academy Student")
				usr<<"<b>You should hold on to your ryo until you're Genin."
				return
			if(isturf(overobject))
				if(dropping)return
				dropping=1
				var/T=input(usr,"How much ryo do you want to drop?(Max [usr.ryo])") as num
				dropping=0
				if(T>usr.ryo)
					alert(usr,"You don't have that much ryo.")
					return
				if(T<=0)return
				var/E=new/obj/ryo(usr.loc)
				E:ryoamount=T
				E:dropped=1
				E:ryofresh()
				usr.ryo-=T
				usr.ryorefresh()
				return
mob/proc
	ryorefresh()
		for(var/obj/ryo/M in src)
			M.name="[ryo] Ryo"
			M.icon_state="Ryo1"
			if(ryo>=1000)M.icon_state="Ryo2"
			if(ryo>=10000)M.icon_state="Ryo3"
			if(ryo>=100000)M.icon_state="Ryo4"
			if(ryo>=1000000)M.icon_state="Ryo5"
obj/usable
	icon='items.dmi'
	var/dropping=0
	var/dropped=0
	var/bombamount=1
	Click()
		if(dropped)
			for(var/mob/M in view(1))if(M==usr)
				if(istype(src,/obj/usable/Smoke_Bomb))
					if(bombamount==1)usr<<output("You picked up a smoke bomb.","infobox")
					else usr<<output("You picked up [bombamount] [src]s.","infobox")
					if(usr.smokeamount==0)
						loc=usr
						usr.smokeamount+=bombamount
					else
						usr.smokeamount+=bombamount
						del src
					return
				if(istype(src,/obj/usable/Gas_Bomb))
					if(bombamount==1)usr<<output("You picked up a gas bomb.","infobox")
					else usr<<output("You picked up [bombamount] [src]s.","infobox")
					if(usr.gasamount==0)
						loc=usr
						usr.gasamount+=bombamount
					else
						usr.gasamount+=bombamount
						del src
					return
				loc=usr
				usr<<output("You picked up a [src].","infobox")
				dropped=0
			return
		else
			..()
	MouseDrag()
		if(loc==usr)mouse_drag_pointer=src
	MouseDrop(obj/overobject,srclocation,overlocation)
		if(loc==usr)
			if(istype(src,/obj/usable/tutweap))
				if(usr.intut<8)
					usr<<"<b>Please hold on to it until later."
					return
			if(istype(src,/obj/usable/Bee_Killing_Blaze_Bomb))
				alert("Nice try, nest abuser")
				return
			if(istype(overobject,/obj/hotslot/))
				screen_loc=overobject.screen_loc
				usr.client.screen+=src
				if(name==usr.slot1)usr.slot1=null
				if(name==usr.slot2)usr.slot2=null
				if(name==usr.slot3)usr.slot3=null
				if(name==usr.slot4)usr.slot4=null
				if(name==usr.slot5)usr.slot5=null
				if(name==usr.slot6)usr.slot6=null
				if(name==usr.slot7)usr.slot7=null
				if(name==usr.slot8)usr.slot8=null
				if(name==usr.slot9)usr.slot9=null
				if(overobject.icon_state=="1")usr.slot1=name
				if(overobject.icon_state=="2")usr.slot2=name
				if(overobject.icon_state=="3")usr.slot3=name
				if(overobject.icon_state=="4")usr.slot4=name
				if(overobject.icon_state=="5")usr.slot5=name
				if(overobject.icon_state=="6")usr.slot6=name
				if(overobject.icon_state=="7")usr.slot7=name
				if(overobject.icon_state=="8")usr.slot8=name
				if(overobject.icon_state=="9")usr.slot9=name
				layer=overobject.layer+2
				return
			else
				usr.client.screen-=src
				if(name==usr.slot1)usr.slot1=null
				if(name==usr.slot2)usr.slot2=null
				if(name==usr.slot3)usr.slot3=null
				if(name==usr.slot4)usr.slot4=null
				if(name==usr.slot5)usr.slot5=null
				if(name==usr.slot6)usr.slot6=null
				if(name==usr.slot7)usr.slot7=null
				if(name==usr.slot8)usr.slot8=null
				if(name==usr.slot9)usr.slot9=null
			if(isturf(overobject))
				if(istype(src,/obj/usable/Radio))return
				if(istype(src,/obj/usable/Heaven_Scroll)||istype(src,/obj/usable/Earth_Scroll))
					loc=locate(usr.x,usr.y,usr.z)
					dropped=1
					if(usr.inchunin)
						if(usr.village=="Leaf")usr.loc=locate(291,389,1)
						if(usr.village=="Cloud")usr.loc=locate(20,20,1)
						if(usr.village=="Sand")usr.loc=locate(138,191,1)
						if(usr.village=="Sound")usr.loc=locate(343,89,1)
						usr.inchunin=0
						usr<<output("<b>You have failed the Chunin exam!","infobox")
					return
				if(istype(src,/obj/usable/Smoke_Bomb))
					if(dropping)return
					dropping=1
					var/T=input(usr,"How many smoke bombs do you want to drop?(Max [usr.smokeamount])") as num
					dropping=0
					if(T>usr.smokeamount)
						alert(usr,"You don't have that many to drop.")
						return
					if(T<=0)return
					var/E=new/obj/usable/Smoke_Bomb(usr.loc)
					E:bombamount=T
					E:dropped=1
					usr.smokeamount-=T
					if(usr.smokeamount<=0)for(var/obj/usable/Smoke_Bomb/M in usr)del M
					return
				if(istype(src,/obj/usable/Gas_Bomb))
					if(dropping)return
					dropping=1
					var/T=input(usr,"How many gas bombs do you want to drop?(Max [usr.gasamount])") as num
					dropping=0
					if(T>usr.gasamount)
						alert(usr,"You don't have that many to drop.")
						return
					if(T<=0)return
					var/E=new/obj/usable/Gas_Bomb(usr.loc)
					E:bombamount=T
					usr.gasamount-=T
					E:dropped=1
					if(usr.gasamount<=0)for(var/obj/usable/Gas_Bomb/M in usr)del M
					return
				if(istype(src,/obj/usable/Fire_Bomb))
					if(dropping)return
					dropping=1
					var/T=input(usr,"How many fire bombs do you want to drop?(Max [usr.fireamount])") as num
					dropping=0
					if(T>usr.fireamount)
						alert(usr,"You don't have that many to drop.")
						return
					if(T<=0)return
					var/E=new/obj/usable/Fire_Bomb(usr.loc)
					E:bombamount=T
					usr.fireamount-=T
					E:dropped=1
					if(usr.fireamount<=0)for(var/obj/usable/Fire_Bomb/M in usr)del M
					return
				loc=locate(usr.x,usr.y,usr.z)
				dropped=1
	Heaven_Scroll
		icon_state="Heaven Scroll"
		layer=70
		Click()usr.heavenearthscroll()
		verb
			Drop()
				loc=locate(usr.x,usr.y,usr.z)
				if(usr.inchunin)
					if(usr.village=="Leaf")usr.loc=locate(291,389,1)
					if(usr.village=="Cloud")usr.loc=locate(20,20,1)
					if(usr.village=="Sand")usr.loc=locate(138,191,1)
					if(usr.village=="Sound")usr.loc=locate(343,89,1)
					usr.inchunin=0
					usr<<output("<b>You have failed the Chunin exam!","infobox")
			Pick_Up()
				set src in oview(1)
				loc=usr
				usr<<output("You picked up a [src].","infobox")
	Advanced_Tracker
		icon='items.dmi'
		icon_state="Advanced Tracker"
		var/G=null
		Click()usr.advancedtracker(G)
		verb
			Set_Tracker()
				var/list/choose=list()
				for(var/mob/player/M in world)if(M.client)choose.Add(M)
				var/cancel="Cancel"
				choose+=cancel
				var/mob/M=input("Who do you want to set your tracker to track?") as null|anything in choose
				if(M=="Cancel")return
				G=M
				alert(usr,"You have set your tracker to [M].")
			Drop()loc=locate(usr.x,usr.y,usr.z)
			Pick_Up()
				set src in oview(1)
				loc=usr
				usr<<output("You picked up a [src].","infobox")
	Earth_Scroll
		icon_state="Earth Scroll"
		layer=70
		Click()usr.heavenearthscroll()
		verb
			Drop()
				loc=locate(usr.x,usr.y,usr.z)
				if(usr.inchunin)
					if(usr.village=="Leaf")usr.loc=locate(291,389,1)
					if(usr.village=="Cloud")usr.loc=locate(20,20,1)
					if(usr.village=="Sand")usr.loc=locate(138,191,1)
					if(usr.village=="Sound")usr.loc=locate(343,89,1)
					usr.inchunin=0
					usr<<output("<b>You have failed the Chunin exam!","infobox")
			Pick_Up()
				set src in oview(1)
				loc=usr
				usr<<output("You picked up a [src].","infobox")
	Twenty_Pack_Weaponry
		icon_state="20 Pack Weaponry"
		isweap=1
		Click()usr.twentypack(src)
		verb
			Drop()loc=locate(usr.x,usr.y,usr.z)
			Pick_Up()
				set src in oview(1)
				loc=usr
				usr<<output("You picked up a [src].","infobox")
	Fifty_Pack_Weaponry
		icon_state="50 Pack Weaponry"
		isweap=1
		Click()usr.fiftypack(src)
		verb
			Drop()loc=locate(usr.x,usr.y,usr.z)
			Pick_Up()
				set src in oview(1)
				loc=usr
				usr<<output("You picked up a [src].","infobox")
	One_Hundred_Pack_Weaponry
		icon_state="100 Pack Weaponry"
		isweap=1
		Click()usr.hundredpack(src)
		verb
			Drop()loc=locate(usr.x,usr.y,usr.z)
			Pick_Up()
				set src in oview(1)
				loc=usr
				usr<<output("You picked up a [src].","infobox")
	Two_Hundred_and_Fifty_Pack_Weaponry
		icon_state="250 Pack Weaponry"
		isweap=1
		Click()usr.twofiftypack(src)
		verb
			Drop()loc=locate(usr.x,usr.y,usr.z)
			Pick_Up()
				set src in oview(1)
				loc=usr
				usr<<output("You picked up a [src].","infobox")
	Radio
		icon_state="Radio"
		Click()usr.radio()
		verb
			Change_Channel()
				switch(alert(usr,"Which type of channel do you want your radio to set to?","Radio","Private Channel","Public Channel","Secret Channel"))
					if("Private Channel")
						var/list/choose=list()
						for(var/mob/player/M in world)for(var/obj/usable/Radio/G in M)choose.Add(M)
						var/cancel="Cancel"
						choose+=cancel
						var/mob/M=input("Who do you want to connect your radio to?") as null|anything in choose
						if(M=="Cancel")return
						if(M)
							usr.rchannel="[M.savedname]"
							alert(usr,"You have set your channel to [M]'s.")
					if("Private Channel")
						switch(alert(usr,"Which public channel do you want to set to?","Public Channel","Fire Fox","Trojan Horse","Cancel"))
							if("Fire Fox")
								alert(usr,"You have set your channel to Fire Fox.")
								usr.rchannel="Fire Fox"
							if("Trojan Horse")
								alert(usr,"You have set your channel to Trojan Horse.")
								usr.rchannel="Trojan Horse"
					if("Secret Channel")
						var/M=input("Which number do you want to set your channel to? (1-10000)") as num
						if(M<1||M>10000)return
						usr.rchannel="[M]"
						alert(usr,"You have set your channel to [M].")
			Destroy()
				usr.rchannel=null
				del src
	Five_Hundred_Pack_Weaponry
		icon_state="500 Pack Weaponry"
		isweap=1
		Click()usr.fivehundredpack(src)
		verb
			Drop()loc=locate(usr.x,usr.y,usr.z)
			Pick_Up()
				set src in oview(1)
				loc=usr
				usr<<output("You picked up a [src].","infobox")
	Smoke_Bomb
		icon_state="Smoke Bomb"
		Click()usr.smokebombthrow()
		verb
			Check_Amount()
				if(usr.smokeamount==1)usr<<"You have one smoke bomb."
				usr<<"You have [usr.smokeamount] smoke bombs."
			Drop()
				if(dropping)return
				dropping=1
				var/T=input(usr,"How many smoke bombs do you want to drop?(Max [usr.smokeamount])") as num
				dropping=0
				if(T>usr.smokeamount)
					alert(usr,"You don't have that many to drop.")
					return
				if(T<=0)return
				var/E=new/obj/usable/Smoke_Bomb(locate(x,y,z))
				E:bombamount=T
				usr.smokeamount-=T
				if(usr.smokeamount<=0)for(var/obj/usable/Smoke_Bomb/M in usr)del M
			Pick_Up()
				set src in oview(1)
				if(bombamount==1)usr<<output("You picked up a smoke bomb.","infobox")
				else usr<<output("You picked up [bombamount] [src]s.","infobox")
				if(usr.smokeamount<0)usr.smokeamount=0
				if(usr.smokeamount==0)
					loc=usr
					usr.smokeamount+=bombamount
				else
					usr.smokeamount+=bombamount
					del src
	Fire_Bomb
		icon_state="Fire Bomb"
		Click()usr.firebombthrow()
		verb
			Check_Amount()
				if(usr.fireamount==1)usr<<"You have one fire bomb."
				usr<<"You have [usr.fireamount] fire bombs."
			Drop()
				if(dropping)return
				dropping=1
				var/T=input(usr,"How many fire bombs do you want to drop?(Max [usr.fireamount])") as num
				dropping=0
				if(T>usr.fireamount)
					alert(usr,"You don't have that many to drop.")
					return
				if(T<=0)return
				var/E=new/obj/usable/Fire_Bomb(locate(x,y,z))
				E:bombamount=T
				usr.fireamount-=T
				if(usr.fireamount<=0)for(var/obj/usable/Fire_Bomb/M in usr)del M
			Pick_Up()
				set src in oview(1)
				if(bombamount==1)usr<<output("You picked up a fire bomb.","infobox")
				else usr<<output("You picked up [bombamount] [src]s.","infobox")
				if(usr.fireamount<0)usr.fireamount=0
				if(usr.fireamount==0)
					loc=usr
					usr.fireamount+=bombamount
				else
					usr.fireamount+=bombamount
					del src
	Bee_Killing_Blaze_Bomb
		icon_state="Fire Bomb"
		Click()usr.blazebombthrow()
	Gas_Bomb
		icon_state="Gas Bomb"
		Click()usr.gasbombthrow()
		verb
			Check_Amount()
				if(usr.gasamount==1)usr<<"You have one gas bomb."
				else usr<<"You have [usr.gasamount] gas bombs."
			Drop()
				if(dropping)return
				dropping=1
				var/T=input(usr,"How many gas bombs do you want to drop?(Max [usr.gasamount])") as num
				dropping=0
				if(T>usr.gasamount)
					alert(usr,"You don't have that many to drop.")
					return
				if(T<=0)return
				var/E=new/obj/usable/Gas_Bomb(locate(x,y,z))
				E:bombamount=T
				usr.gasamount-=T
				if(usr.gasamount<=0)for(var/obj/usable/Gas_Bomb/M in usr)del M
			Pick_Up()
				set src in oview(1)
				if(bombamount==1)usr<<output("You picked up a gas bomb.","infobox")
				else usr<<output("You picked up [bombamount] [src]s.","infobox")
				if(usr.gasamount<0)usr.gasamount=0
				if(usr.gasamount==0)
					loc=usr
					usr.gasamount+=bombamount
				else
					usr.gasamount+=bombamount
					del src
	Blood_Pill
		icon_state="Blood Pill"
		Click()usr.bloodpill(src)
		verb
			Drop()loc=locate(usr.x,usr.y,usr.z)
			Pick_Up()
				set src in oview(1)
				loc=usr
				usr<<output("You picked up a [src].","infobox")
	Chakra_Pill
		icon_state="Chakra Pill"
		Click()usr.chakrapill(src)
		verb
			Drop()loc=locate(usr.x,usr.y,usr.z)
			Pick_Up()
				set src in oview(1)
				loc=usr
				usr<<output("You picked up a [src].","infobox")
	Chakra_Control_Pill
		icon_state="Chakra Control Pill"
		Click()usr.ccpill(src)
		verb
			Drop()loc=locate(usr.x,usr.y,usr.z)
			Pick_Up()
				set src in oview(1)
				loc=usr
				usr<<output("You picked up a [src].","infobox")
	Heros_Water
		name="Hero's Water"
		icon_state="Hero's Water"
		Click()usr.heroswater(src)
		verb
			Drop()loc=locate(usr.x,usr.y,usr.z)
			Pick_Up()
				set src in oview(1)
				loc=usr
				usr<<output("You picked up a [src].","infobox")
mob/proc
	radio()
		if(rchannel==null)
			alert("You need to set your radio to a channel first.")
			return
		var/T=0
		for(var/mob/player/M in world)if(M.rchannel==rchannel||rchannel=="[M.savedname]")T++
		var/say=input("What would you like to say to your radio? ([T] in channel)") as text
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
		if(!usr)return
		if(talknum<5)
			talknum++
			spawn(13)if(usr)talknum--
		else
			talknum+=15
			spawn(200)if(usr)talknum-=20
		for(var/mob/player/M in world)
			if("[M.rchannel]"=="[rchannel]"||"[rchannel]"=="[M.savedname]")M<<output("[src] radios: [html_encode(say)]","worldbox")
			if(M.tapping)M<<output("<u>[src]([rchannel]): [html_encode(say)]","worldbox")
	chakrapill(var/o)
		if(usr.pill!="")return
		usr<<output("<b>You ate a chakra pill! Your chakra regeneration has been boosted by 5 for one minute!","infobox")
		usr.pill="chakra"
		if(o)o:loc=locate(0,0,0)
		spawn(600)
			usr.pill=null
			for(var/obj/usable/Chakra_Pill/M in client.screen)del M
			del o
	heroswater(var/o)
		if(usr.pill!="")return
		usr<<output("<b>You drank from the hero's water! Your chakra regeneration has been boosted by 1000 for three minutes!","infobox")
		usr.pill="hero"
		if(o)o:loc=locate(0,0,0)
		spawn(3000)
			usr.pill=null
			for(var/obj/usable/Heros_Water/M in client.screen)del M
			del o
	bloodpill(var/o)
		if(usr.pill!="")return
		usr<<output("<b>You ate a blood pill! Your health regeneration has been boosted by 10 for one minute!","infobox")
		usr.pill="blood"
		if(o)o:loc=locate(0,0,0)
		spawn(600)
			usr.pill=null
			for(var/obj/usable/Blood_Pill/M in client.screen)del M
			del o
	ccpill(var/o)
		if(usr.pill!="")return
		usr<<output("<b>You ate a chakra control pill! Your control has been maximized for two minutes!","infobox")
		usr.pill="control"
		if(o)o:loc=locate(0,0,0)
		spawn(1200)
			usr.pill=null
			for(var/obj/usable/Chakra_Control_Pill/M in client.screen)del M
			del o
	heavenearthscroll()
		src<<"<b>You opened up the scroll and it transported you back."
		if(src.inchunin)
			src.loc=locate(52,89,3)
			src.inchunin=0
			src<<"<b>You have failed the Chunin Exam!"
		for(var/obj/usable/Heaven_Scroll/M in client.screen)del M
		for(var/obj/usable/Earth_Scroll/M in client.screen)del M
		for(var/obj/usable/Heaven_Scroll/M in src)del M
		for(var/obj/usable/Earth_Scroll/M in src)del M
	twentypack(var/o)
		if(usr.weapmax1)
			if(usr.weapmax2)
				if(!usr.weapmax3)
					usr.weapmax3=20
					usr.weap3=20
					usr<<output("<b>You have equipped a 20 pack weaponry.","infobox")
					for(var/obj/usable/Twenty_Pack_Weaponry/M in client.screen)del M
					del o
				else
					usr<<output("<b>You have no more room to use this!","infobox")
			else
				usr.weapmax2=20
				usr.weap2=20
				usr<<output("<b>You have equipped a 20 pack weaponry.","infobox")
				for(var/obj/usable/Twenty_Pack_Weaponry/M in client.screen)del M
				del o
		else
			usr.weapmax1=20
			usr.weap1=20
			usr<<output("<b>You have equipped a 20 pack weaponry.","infobox")
			for(var/obj/usable/Twenty_Pack_Weaponry/M in client.screen)del M
			del o
	fiftypack(var/o)
		if(usr.weapmax1)
			if(usr.weapmax2)
				if(!usr.weapmax3)
					usr.weapmax3=50
					usr.weap3=50
					usr<<output("<b>You have equipped a 50 pack weaponry.","infobox")
					for(var/obj/usable/Fifty_Pack_Weaponry/M in client.screen)del M
					del o
				else
					usr<<output("<b>You have no more room to use this!","infobox")
			else
				usr.weapmax2=50
				usr.weap2=50
				usr<<output("<b>You have equipped a 50 pack weaponry.","infobox")
				for(var/obj/usable/Fifty_Pack_Weaponry/M in client.screen)del M
				del o
		else
			usr.weapmax1=50
			usr.weap1=50
			usr<<output("<b>You have equipped a 50 pack weaponry.","infobox")
			for(var/obj/usable/Fifty_Pack_Weaponry/M in client.screen)del M
			del o
	hundredpack(var/o)
		if(usr.weapmax1)
			if(usr.weapmax2)
				if(!usr.weapmax3)
					usr.weapmax3=100
					usr.weap3=100
					usr<<output("<b>You have equipped a 100 pack weaponry.","infobox")
					for(var/obj/usable/One_Hundred_Pack_Weaponry/M in client.screen)del M
					del o
				else
					usr<<output("<b>You have no more room to use this!","infobox")
			else
				usr.weapmax2=100
				usr.weap2=100
				usr<<output("<b>You have equipped a 100 pack weaponry.","infobox")
				for(var/obj/usable/One_Hundred_Pack_Weaponry/M in client.screen)del M
				del o
		else
			usr.weapmax1=100
			usr.weap1=100
			usr<<output("<b>You have equipped a 100 pack weaponry.","infobox")
			for(var/obj/usable/One_Hundred_Pack_Weaponry/M in client.screen)del M
			del o
	twofiftypack(var/o)
		if(usr.weapmax1)
			if(usr.weapmax2)
				if(!usr.weapmax3)
					usr.weapmax3=250
					usr.weap3=250
					usr<<output("<b>You have equipped a 250 pack weaponry.","infobox")
					for(var/obj/usable/Two_Hundred_and_Fifty_Pack_Weaponry/M in client.screen)del M
					del o
				else
					usr<<output("<b>You have no more room to use this!","infobox")
			else
				usr.weapmax2=250
				usr.weap2=250
				usr<<output("<b>You have equipped a 250 pack weaponry.","infobox")
				for(var/obj/usable/Two_Hundred_and_Fifty_Pack_Weaponry/M in client.screen)del M
				del o
		else
			usr.weapmax1=250
			usr.weap1=250
			usr<<output("<b>You have equipped a 250 pack weaponry.","infobox")
			for(var/obj/usable/Two_Hundred_and_Fifty_Pack_Weaponry/M in client.screen)del M
			del o
	fivehundredpack(var/o)
		if(usr.weapmax1)
			if(usr.weapmax2)
				if(!usr.weapmax3)
					usr.weapmax3=500
					usr.weap3=500
					usr<<output("<b>You have equipped a 500 pack weaponry.","infobox")
					for(var/obj/usable/Five_Hundred_Pack_Weaponry/M in client.screen)del M
					del o
				else
					usr<<output("<b>You have no more room to use this!","infobox")
			else
				usr.weapmax2=500
				usr.weap2=500
				usr<<output("<b>You have equipped a 500 pack weaponry.","infobox")
				for(var/obj/usable/Five_Hundred_Pack_Weaponry/M in client.screen)del M
				del o
		else
			usr.weapmax1=500
			usr.weap1=500
			usr<<output("<b>You have equipped a 500 pack weaponry.","infobox")
			for(var/obj/usable/Five_Hundred_Pack_Weaponry/M in client.screen)del M
			del o
	smokebombthrow()
		if(smokeamount<=0||bombed||seals||dead||attacking||busy||freeze||addled)return
		if(smokeamount)smokeamount--
		bombed=1
		spawn(50)bombed=0
		if(intut==10)intut=11
		if(usr.subinvis)
			usr.subinvis=0
			usr.invisibility=2
		usr.invisibility+=10
		spawn(30)usr.invisibility-=10
		if(!usr.skillweapmast)
			var/T=0
			loop
				if(T<150)
					T++
					new/obj/smokebomb(usr.loc)
					goto loop
		else
			var/T=0
			loop
				if(T<220)
					T++
					new/obj/smokebomb(usr.loc)
					goto loop
		usr.stepback(5)
		if(smokeamount<=0)
			for(var/obj/usable/Smoke_Bomb/M in client.screen)del M
			for(var/obj/usable/Smoke_Bomb/M in src)del M
	gasbombthrow()
		if(smokeamount<=0||bombed)return
		if(gasamount)gasamount--
		bombed=1
		spawn(50)bombed=0
		if(usr.subinvis)
			usr.subinvis=0
			usr.invisibility=2
		var/U=usr.loc
		usr.stepback(5)
		spawn(5)
			if(!usr.skillweapmast)
				var/T=0
				loop
					if(T<150)
						T++
						new/obj/gasbomb(U)
						goto loop
			else
				var/T=0
				loop
					if(T<200)
						T++
						new/obj/gasbomb(U)
						goto loop
		if(gasamount<=0)
			for(var/obj/usable/Gas_Bomb/M in client.screen)del M
			for(var/obj/usable/Gas_Bomb/M in src)del M
	advancedtracker(var/G)
		if(G==null)usr<<"<b>You need to set a target first."
		for(var/mob/player/M in world)
			if(M==G)
				var/F=new/obj/chakratarget(loc)
				var/image/I=image('chakratarget.dmi',F)
				usr<<I
				walk_towards(F,locate(M.x,M.y,z))
				break
	firebombthrow()
		if(seals||bombed||dead||attacking||busy||freeze||addled)return
		bombed=1
		spawn(50)bombed=0
		if(fireamount)fireamount--
		flick(usr,"attack")
		var/T=new/obj/firebomb(loc)
		T:owner=usr
		walk(T,dir)
		if(fireamount<=0)
			for(var/obj/usable/Fire_Bomb/M in client.screen)del M
			for(var/obj/usable/Fire_Bomb/M in src)del M
	blazebombthrow()
		if(freeze)return
		freeze=1
		spawn(30)freeze=0
		flick(usr,"attack")
		var/T=new/obj/blazebomb(loc)
		T:owner=usr
		walk(T,dir)
mob/var/bombed=0