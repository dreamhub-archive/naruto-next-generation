client/proc
	SaveMob()
		if(!src||!mob)return
		if(!mob.initialized||!istype(mob,/mob/player))return
		var/firstletter=copytext(ckey,1,2)
		var/savefile/F = new("Saves/[firstletter]/[ckey].sav")
		if(mob)
			var/char_ckey = ckeyEx(mob.savedname)
			F.cd = "/[ckey]/[char_ckey]/"
			var/mob/x=mob
			var/savex=x.x
			var/savey=x.y
			var/savez=x.z
			var/list/savedverbs=x.verbs
			F["level"]<<x.level
			F["hp"]<<x.hp
			F["maxhp"]<<x.maxhp
			F["maxexp"]<<x.maxexp
			F["exp"]<<x.exp
			F["cha"]<<x.cha
			F["maxcha"]<<x.maxcha
			F["clanskill7"]<<x.clanskill7
			F["spacetime"]<<x.spacetime
			F["str"]<<x.str
			F["vit"]<<x.vit
			F["pow"]<<x.pow
			F["eye"]<<x.eye
			F["hstyle"]<<x.hstyle
			F["gasamount"]<<x.gasamount
			F["curselevel"]<<x.curselevel
			F["smokeamount"]<<x.smokeamount
			F["babysitted"]<<x.babysitted
			F["mission"]<<x.mission
			F["mranks"]<<x.mranks
			F["mranka"]<<x.mranka
			F["mrankb"]<<x.mrankb
			F["curseused"]<<x.curseused
			F["mrankc"]<<x.mrankc
			F["mrankd"]<<x.mrankd
			F["def"]<<x.def
			F["con"]<<x.con
			F["jutsutoggle"]<<x.jutsutoggle
			F["status"]<<x.status
			F["agi"]<<x.agi
			F["blind"]<<x.blind
			F["mangekyousecs"]<<x.mangekyousecs
			F["seconds"]<<x.seconds
			F["hours"]<<x.hours
			F["bounty"]<<x.bounty
			F["maxbounty"]<<x.maxbounty
			F["jailtime"]<<x.jailtime
			F["muted"]<<x.muted
			F["bountykills"]<<x.bountykills
			F["setbounty"]<<x.setbounty
			F["getbounty"]<<x.getbounty
			F["bountytarget"]<<x.bountytarget
			F["repcontribute"]<<x.repcontribute
			F["minutes"]<<x.minutes
			F["days"]<<x.days
			F["weeks"]<<x.weeks
			F["strexp"]<<x.strexp
			F["vitexp"]<<x.vitexp
			F["graffiti"]<<x.graffiti
			F["powexp"]<<x.powexp
			F["tapping"]<<x.tapping
			F["defexp"]<<x.defexp
			F["conexp"]<<x.conexp
			F["fireamount"]<<x.fireamount
			F["agiexp"]<<x.agiexp
			F["ryo"]<<x.ryo
			F["kills"]<<x.kills
			F["deaths"]<<x.deaths
			F["clan"]<<x.clan
			F["rank"]<<x.rank
			F["village"]<<x.village
			F["wdmg"]<<x.wdmg
			F["armor"]<<x.armor
			F["dead"]<<x.dead
			F["npc"]<<x.npc
			F["GM"]<<x.GM
			F["oldtrack"]<<x.oldtrack
			F["onwater"]<<x.onwater
			F["swim"]<<x.swim
			F["byakugan"]<<x.byakugan
			F["hair"]<<x.hair
			F["hair_red"]<<x.hair_red
			F["hair_blue"]<<x.hair_blue
			F["hair_green"]<<x.hair_green
			F["pktoggle"]<<x.pktoggle
			F["savedoverlays"]<<x.savedoverlays
			F["savedname"]<<x.savedname
			F["in_guild"]<<x.in_guild
			F["guild_name"]<<x.guild_name
			F["guild_rank"]<<x.guild_rank
			F["equipping"]<<x.equipping
			F["icon_name"]<<x.icon_name
			F["atktype"]<<x.atktype
			F["name"]<<x.name
			F["special"]<<x.special
			F["gloves"]<<x.gloves
			F["shoes"]<<x.shoes
			F["pant"]<<x.pant
			F["shirt"]<<x.shirt
			F["runningt"]<<x.runningt
			F["cloak"]<<x.cloak
			F["headgear"]<<x.headgear
			F["headband"]<<x.headband
			F["armor"]<<x.armor
			F["mask"]<<x.mask
			F["kstoggle"]<<x.kstoggle
			F["pant2"]<<x.pant2
			F["shirt2"]<<x.shirt2
			F["weapon"]<<x.weapon
			F["weaponsh"]<<x.weaponsh
			F["slot1"]<<x.slot1
			F["slot2"]<<x.slot2
			F["slot3"]<<x.slot3
			F["weedpick"]<<x.weedpick
			F["slot4"]<<x.slot4
			F["slot5"]<<x.slot5
			F["slot6"]<<x.slot6
			F["slot7"]<<x.slot7
			F["intut"]<<x.intut
			F["slot8"]<<x.slot8
			F["slot9"]<<x.slot9
			F["weap1"]<<x.weap1
			F["weap2"]<<x.weap2
			F["weap3"]<<x.weap3
			F["belt"]<<x.belt
			F["fullbody"]<<x.fullbody
			F["weapmax1"]<<x.weapmax1
			F["weapmax2"]<<x.weapmax2
			F["weapmax3"]<<x.weapmax3
			F["hengel"]<<x.hengel
			F["bodyflickl"]<<x.bodyflickl
			F["clonel"]<<x.clonel
			F["subl"]<<x.subl
			F["flashing"]<<x.flashing
			F["shadowclone"]<<x.shadowclone
			F["shurikenclone"]<<x.shurikenclone
			F["rasengan"]<<x.rasengan
			F["sexyh"]<<x.sexyh
			F["inchunin"]<<x.inchunin
			F["ingenin"]<<x.ingenin
			F["summoninglevel"]<<x.summoninglevel
			F["villskill1"]<<x.villskill1
			F["villskill2"]<<x.villskill2
			F["villskill3"]<<x.villskill3
			F["villskill4"]<<x.villskill4
			F["clanskill1"]<<x.clanskill1
			F["clanskill2"]<<x.clanskill2
			F["clanskill3"]<<x.clanskill3
			F["clanskill4"]<<x.clanskill4
			F["clanskill5"]<<x.clanskill5
			F["clanskill6"]<<x.clanskill6
			F["skillpoint"]<<x.skillpoint
			F["skillclanjutsu1"]<<x.skillclanjutsu1
			F["skillclanjutsu2"]<<x.skillclanjutsu2
			F["skillclanjutsu3"]<<x.skillclanjutsu3
			F["skillclanjutsu4"]<<x.skillclanjutsu4
			F["skillclanjutsu5"]<<x.skillclanjutsu5
			F["skillclanjutsu6"]<<x.skillclanjutsu6
			F["skillvilljutsu1"]<<x.skillvilljutsu1
			F["skillvilljutsu2"]<<x.skillvilljutsu2
			F["skillvilljutsu3"]<<x.skillvilljutsu3
			F["skillvilljustu4"]<<x.skillvilljutsu4
			F["skillstrplus"]<<x.skillstrplus
			F["skillpowplus"]<<x.skillpowplus
			F["skillconcentrate"]<<x.skillconcentrate
			F["skillhardworker"]<<x.skillhardworker
			F["curseused"]<<x.curseused
			F["skillhealthplus"]<<x.skillhealthplus
			F["skillchakraplus"]<<x.skillchakraplus
			F["skillrapidregen"]<<x.skillrapidregen
			F["skilllaststand"]<<x.skilllaststand
			F["skillwillpower"]<<x.skillwillpower
			F["skillmoveplus"]<<x.skillmoveplus
			F["skillhandmast"]<<x.skillhandmast
			F["rchannel"]<<x.rchannel
			F["skillspeedmast"]<<x.skillspeedmast
			F["pkkills"]<<x.pkkills
			F["skillcustjutsu"]<<x.skillcustjutsu
			F["skillwilloffire"]<<x.skillwilloffire
			F["skillhidemast"]<<x.skillhidemast
			F["updated3"]<<x.updated3
			F["skillweapmast"]<<x.skillweapmast
			F["skillsubmast"]<<x.skillsubmast
			F["skillrevenge"]<<x.skillrevenge
			var/itemlist[]=new
			var/jutsus[]=new
			var/usable[]=new
			for(var/obj/usable/o in x.contents)usable+=o
			for(var/obj/items/o in x.contents)itemlist+=o
			for(var/obj/ryo/o in x.contents)itemlist+=o
			for(var/obj/jutsu/o in x.contents)jutsus+=o
			F["verbs"]<<savedverbs
			F["jutsus"]<<jutsus
			F["usable"]<<usable
			F["itemlist"]<<itemlist
			F["last_x"]<<savex
			F["last_y"]<<savey
			F["last_z"]<<savez
	LoadMob(char_ckey)
		var/firstletter=copytext(ckey, 1, 2)
		var/savefile/F = new("Saves/[firstletter]/[ckey].sav")
		F.cd = "/[ckey]/[char_ckey]/"
		var/newx
		var/newy
		var/newz
		var/list/loadedverbs
		F["last_x"]>>newx
		F["last_y"]>>newy
		F["last_z"]>>newz
		var/mob/x=new/mob/player(locate(newx,newy,newz))
		x.loc=locate(newx,newy,newz)
		for(var/area/A in oview(0,x))A.Entered(x)
		F["GM"]>>x.GM
		if(key!="Truezdale 69"&&key!=""&&key!="")
			if(privacy)
				var/P
				F["GM"]>>P
				if(P==0)
					del x
					del src
					return
		F["level"]>>x.level
		F["hp"]>>x.hp
		F["maxhp"]>>x.maxhp
		F["maxexp"]>>x.maxexp
		F["exp"]>>x.exp
		F["runningt"]>>x.runningt
		F["cha"]>>x.cha
		F["tapping"]>>x.tapping
		F["maxcha"]>>x.maxcha
		F["inchunin"]>>x.inchunin
		F["ingenin"]>>x.ingenin
		F["clanskill7"]>>x.clanskill7
		F["spacetime"]>>x.spacetime
		F["str"]>>x.str
		F["vit"]>>x.vit
		F["pkkills"]>>x.pkkills
		F["rchannel"]>>x.rchannel
		F["pow"]>>x.pow
		F["def"]>>x.def
		F["fireamount"]>>x.fireamount
		F["con"]>>x.con
		F["gasamount"]>>x.gasamount
		F["smokeamount"]>>x.smokeamount
		F["curseused"]>>x.curseused
		F["curselevel"]>>x.curselevel
		F["curseused"]<<x.curseused
		F["agi"]>>x.agi
		F["strexp"]>>x.strexp
		F["vitexp"]>>x.vitexp
		F["powexp"]>>x.powexp
		F["muted"]>>x.muted
		F["jailtime"]>>x.jailtime
		F["belt"]>>x.belt
		F["defexp"]>>x.defexp
		F["fullbody"]>>x.fullbody
		F["conexp"]>>x.conexp
		F["blind"]>>x.blind
		F["mangekyousecs"]>>x.mangekyousecs
		F["agiexp"]>>x.agiexp
		F["ryo"]>>x.ryo
		F["kills"]>>x.kills
		F["jutsutoggle"]>>x.jutsutoggle
		F["deaths"]>>x.deaths
		F["clan"]>>x.clan
		F["rank"]>>x.rank
		F["village"]>>x.village
		F["wdmg"]>>x.wdmg
		F["armor"]>>x.armor
		F["dead"]>>x.dead
		F["npc"]>>x.npc
		F["oldtrack"]>>x.oldtrack
		F["onwater"]>>x.onwater
		F["eye"]>>x.eye
		F["swim"]>>x.swim
		F["hair"]>>x.hair
		F["setbounty"]>>x.setbounty
		F["verbs"]>>loadedverbs
		F["hair_red"]>>x.hair_red
		F["hair_blue"]>>x.hair_blue
		F["hair_green"]>>x.hair_green
		F["graffiti"]>>x.graffiti
		F["savedoverlays"]>>x.savedoverlays
		F["savedname"]>>x.savedname
		F["special"]>>x.special
		F["gloves"]>>x.gloves
		F["shoes"]>>x.shoes
		F["pant"]>>x.pant
		F["shirt"]>>x.shirt
		F["mask"]>>x.mask
		F["cloak"]>>x.cloak
		F["headband"]>>x.headband
		F["headgear"]>>x.headgear
		F["seconds"]>>x.seconds
		F["hours"]>>x.hours
		F["status"]>>x.status
		F["minutes"]>>x.minutes
		F["bounty"]>>x.bounty
		F["maxbounty"]>>x.maxbounty
		F["bountykills"]>>x.bountykills
		F["babysitted"]>>x.babysitted
		F["bountytarget"]>>x.bountytarget
		F["getbounty"]>>x.getbounty
		F["repcontribute"]>>x.repcontribute
		F["days"]>>x.days
		F["weeks"]>>x.weeks
		F["armor"]>>x.armor
		F["mission"]>>x.mission
		F["mranks"]>>x.mranks
		F["mranka"]>>x.mranka
		F["mrankb"]>>x.mrankb
		F["mrankc"]>>x.mrankc
		F["mrankd"]>>x.mrankd
		F["pant2"]>>x.pant2
		F["shirt2"]>>x.shirt2
		F["kstoggle"]>>x.kstoggle
		F["weaponsh"]>>x.weaponsh
		F["weapon"]>>x.weapon
		F["in_guild"]>>x.in_guild
		F["guild_name"]>>x.guild_name
		F["guild_rank"]>>x.guild_rank
		F["equipping"]>>x.equipping
		F["atktype"]>>x.atktype
		F["name"]>>x.name
		F["icon_name"]>>x.icon_name
		F["hstyle"]>>x.hstyle
		F["slot1"]>>x.slot1
		F["slot2"]>>x.slot2
		F["slot3"]>>x.slot3
		F["slot4"]>>x.slot4
		F["pktoggle"]>>x.pktoggle
		F["slot5"]>>x.slot5
		F["slot6"]>>x.slot6
		F["slot7"]>>x.slot7
		F["slot8"]>>x.slot8
		F["slot9"]>>x.slot9
		F["hengel"]>>x.hengel
		F["bodyflickl"]>>x.bodyflickl
		F["clonel"]>>x.clonel
		F["subl"]>>x.subl
		F["shadowclone"]>>x.shadowclone
		F["shurikenclone"]>>x.shurikenclone
		F["weap1"]>>x.weap1
		F["weap2"]>>x.weap2
		F["weap3"]>>x.weap3
		F["weapmax1"]>>x.weapmax1
		F["weapmax2"]>>x.weapmax2
		F["weapmax3"]>>x.weapmax3
		F["rasengan"]>>x.rasengan
		F["sexyh"]>>x.sexyh
		F["summoninglevel"]>>x.summoninglevel
		F["villskill1"]>>x.villskill1
		F["villskill2"]>>x.villskill2
		F["villskill3"]>>x.villskill3
		F["villskill4"]>>x.villskill4
		F["clanskill1"]>>x.clanskill1
		F["clanskill2"]>>x.clanskill2
		F["clanskill3"]>>x.clanskill3
		F["clanskill4"]>>x.clanskill4
		F["clanskill5"]>>x.clanskill5
		F["weedpick"]>>x.weedpick
		F["clanskill6"]>>x.clanskill6
		F["intut"]>>x.intut
		F["flashing"]>>x.flashing
		F["skillpoint"]>>x.skillpoint
		F["skillclanjutsu1"]>>x.skillclanjutsu1
		F["skillclanjutsu2"]>>x.skillclanjutsu2
		F["skillclanjutsu3"]>>x.skillclanjutsu3
		F["skillclanjutsu4"]>>x.skillclanjutsu4
		F["skillclanjutsu5"]>>x.skillclanjutsu5
		F["skillclanjutsu6"]>>x.skillclanjutsu6
		F["skillvilljutsu1"]>>x.skillvilljutsu1
		F["skillvilljutsu2"]>>x.skillvilljutsu2
		F["skillvilljutsu3"]>>x.skillvilljutsu3
		F["skillvilljustu4"]>>x.skillvilljutsu4
		F["skillstrplus"]>>x.skillstrplus
		F["skillpowplus"]>>x.skillpowplus
		F["skillconcentrate"]>>x.skillconcentrate
		F["skillhardworker"]>>x.skillhardworker
		F["skillhealthplus"]>>x.skillhealthplus
		F["skillchakraplus"]>>x.skillchakraplus
		F["skillrapidregen"]>>x.skillrapidregen
		F["skilllaststand"]>>x.skilllaststand
		F["skillwillpower"]>>x.skillwillpower
		F["updated3"]>>x.updated3
		F["skillmoveplus"]>>x.skillmoveplus
		F["skillwilloffire"]>>x.skillwilloffire
		F["skillhidemast"]>>x.skillhidemast
		F["skillhandmast"]>>x.skillhandmast
		F["skillspeedmast"]>>x.skillspeedmast
		F["skillcustjutsu"]>>x.skillcustjutsu
		F["skillweapmast"]>>x.skillweapmast
		F["skillsubmast"]>>x.skillsubmast
		F["skillrevenge"]>>x.skillrevenge
		var/list/itemlist
		var/list/jutsus
		var/list/usable
		F["jutsus"]>>jutsus
		F["itemlist"]>>itemlist
		F["usable"]>>usable
		for(var/obj/items/K in itemlist)
			K.loc=x
			if(K.equipped)spawn(20)if(K)K:Use(x)
		if(x.ingenin)
			x.ingenin=0
			if(x.village=="Leaf")x.loc=locate(238,345,1)
			if(x.village=="Cloud")x.loc=locate(20,20,1)
			if(x.village=="Sand")x.loc=locate(100,166,1)
			if(x.village=="Sound")x.loc=locate(383,48,1)
		if(x.inchunin)
			x.inchunin=0
			if(x.village=="Leaf")x.loc=locate(238,345,1)
			if(x.village=="Cloud")x.loc=locate(20,20,1)
			if(x.village=="Sand")x.loc=locate(100,166,1)
			if(x.village=="Sound")x.loc=locate(383,48,1)
		for(var/obj/usable/Heaven_Scroll/M in usable)del M
		for(var/obj/usable/Earth_Scroll/M in usable)del M
		for(var/obj/usable/K in usable)
			K.loc=x
			if(K.name==x.slot1||K.name==x.slot2||K.name==x.slot3||K.name==x.slot4||K.name==x.slot5||K.name==x.slot6||K.name==x.slot7||K.name==x.slot8||K.name==x.slot9)screen+=K
			if(K.name==x.slot1)
				K.screen_loc = "17,16"
				for(var/obj/hotslot/hotslot1/M in screen)M.icon_state=""
			if(K.name==x.slot2)
				K.screen_loc = "17,15"
				for(var/obj/hotslot/hotslot2/M in screen)M.icon_state=""
			if(K.name==x.slot3)
				K.screen_loc = "17,14"
				for(var/obj/hotslot/hotslot3/M in screen)M.icon_state=""
			if(K.name==x.slot4)
				K.screen_loc = "17,13"
				for(var/obj/hotslot/hotslot4/M in screen)M.icon_state=""
			if(K.name==x.slot5)
				K.screen_loc = "17,12"
				for(var/obj/hotslot/hotslot5/M in screen)M.icon_state=""
			if(K.name==x.slot6)
				K.screen_loc = "17,11"
				for(var/obj/hotslot/hotslot6/M in screen)M.icon_state=""
			if(K.name==x.slot7)
				K.screen_loc = "17,10"
				for(var/obj/hotslot/hotslot7/M in screen)M.icon_state=""
			if(K.name==x.slot8)
				K.screen_loc = "17,9"
				for(var/obj/hotslot/hotslot8/M in screen)M.icon_state=""
			if(K.name==x.slot9)
				K.screen_loc = "17,8"
				for(var/obj/hotslot/hotslot9/M in screen)M.icon_state=""
		for(var/K in loadedverbs)if(K)x.verbs+=K
		for(var/obj/jutsu/K in jutsus)
			K.loc=x
			K.overlays=0
			if(K.name==x.slot1||K.name==x.slot2||K.name==x.slot3||K.name==x.slot4||K.name==x.slot5||K.name==x.slot6||K.name==x.slot7||K.name==x.slot8||K.name==x.slot9)screen+=K
			if(K.name==x.slot1)
				K.screen_loc = "17,16"
				for(var/obj/hotslot/hotslot1/M in screen)M.icon_state=""
			if(K.name==x.slot2)
				K.screen_loc = "17,15"
				for(var/obj/hotslot/hotslot2/M in screen)M.icon_state=""
			if(K.name==x.slot3)
				K.screen_loc = "17,14"
				for(var/obj/hotslot/hotslot3/M in screen)M.icon_state=""
			if(K.name==x.slot4)
				K.screen_loc = "17,13"
				for(var/obj/hotslot/hotslot4/M in screen)M.icon_state=""
			if(K.name==x.slot5)
				K.screen_loc = "17,12"
				for(var/obj/hotslot/hotslot5/M in screen)M.icon_state=""
			if(K.name==x.slot6)
				K.screen_loc = "17,11"
				for(var/obj/hotslot/hotslot6/M in screen)M.icon_state=""
			if(K.name==x.slot7)
				K.screen_loc = "17,10"
				for(var/obj/hotslot/hotslot7/M in screen)M.icon_state=""
			if(K.name==x.slot8)
				K.screen_loc = "17,9"
				for(var/obj/hotslot/hotslot8/M in screen)M.icon_state=""
			if(K.name==x.slot9)
				K.screen_loc = "17,8"
				for(var/obj/hotslot/hotslot9/M in screen)M.icon_state=""
		x.initialized=1
		if(x.dead)x.deathclean(3)
		var/B1=new/obj/bars/healthbar(x.loc)
		B1:barowner=x
		B1:refresh()
		var/B2=new/obj/bars/chakrabar(x.loc)
		B2:barowner=x
		B2:refresh()
		if(x.village=="Sound")
			var/tempx=0
			for(var/obj/items/equippable/Serpent_Belt/M in x)tempx=1
			if(!tempx)new/obj/items/equippable/Serpent_Belt(x)
		mob=x
		screenproc()
client/New()
	if(copytext(ckey,1,6)=="guest")
		//key="Truezdale 69"
		src<<"Guest keys are not allowed."
		del(src)
		return
	..()
mob/charactermenu
	Login()
		name="File in Title Screen"
		client.view=8
		/*if(key!="Truezdale 69"&&key!="")
			var/password=input("What's the password?")as text
			if(password!="hold on")
				src<<"Access Denied."
				del src
		src<<"Access Granted."*/
		var/t=rand(1,3)
		if(t==1)loc=locate(9,9,1)
		if(t==2)loc=locate(9,26,1)
		if(t==3)loc=locate(9,43,1)
	//	spawn(10000)if(src)del src
		var/window = {"
<STYLE>BODY {background: black; color: white}</STYLE>
<html>
<body>
<center>
<font size=3>
<font face=arial>
<b>
Welcome to NNG:Naruto Next Generation. Training speed is at 500%.
<br><font size=3>Version 1.91</b>
<font size=2></center><font color=silver>
<br>
<br>Secret Scroll II added (Rasengan)
<br>Akatsuki completed
<br>The level Cap Is Now 250
<br>
<br><font size=3>Version 1.9</b>
<font size=2></center><font color=silver>
<br>
<br>New jutsus
<br>New clothings
<br>Curse Seal
<br>New missions
<br>
<br>
<br><font size=3>Version 1.8</b>
<font size=2></center><font color=silver>
<br>
<br>***Removed OHKO. Spider War Bow now does 2x damage from back instead of OHKO.
<br>**How should I say this. Anyone who had hp+ or chakra+ before this update has a disadvantage due to a error in the level up code.
<br>**Anti-Aliased hud.
<br>**All fire jutsu's animation effect updates. It's pretty cool.
<br>**Fixed herbs. And btw graffiti wasn't even bugged. Noobs.
<br>*Added B/A rank missions. They are gotten from Shizune/Kabuto/Temari. They are quite sexy.
<br>*Buffed sound clan. Vibrating sound drill does 2x more damage and lasts longer. Chakra absorb now steals 30% energy. Splicing does more.
<br>*Made it so you automatically get booted from the village under certain conditions(such as too many betrayals)
<br>*Added ANBU. Their masks rendered them anonymous other than their number.
<br>*Added droppable ryo.
<br>*To GMs: Red button will communicate to all GMs plus the last player that used it. Making it so you can use it to communicate to the person who used it without having to teleport or having all GMs using radio on one person.
<br>*You now need to take a bounty to get the reward. You can buy from the supply shop a one use tracker(cheap) randomly breakable tracker(pricier) or a infinite use tracker(very fucking expensive) to track your bounty down. The trackers can also be used for general tracking use. Kages are immune to them though and Jounins are immune to the one use ones. They also will have a x marker to you.
<br>*You can now set a bounty or someone through the bounty NPC.
<br>*Unfading made some sexy armors.
<br>*Fixed the Concentrate branch of the skill tree only abling to level once.
<br>*Fixed nood Kakashi. Fixed nakedness for anyone that's bald for that matter.
<br>*Pretty decent update for Naras. They can now level all their jutsus other than paralysis/imitation.
<br>Added only the exterior of safe town(the place above sound village). Do not go around asking why you can't get in any buildings.
<br>Most skills are added
<br>Added some NPCs
<br>Added 4 and 5 clan jutsu for wind
<br>Fixed when you eat a pill it deletes every single one of those pills in your inventory.

<br><font size=3>Version 1.75</b>
<font size=2></center><font color=silver>
<br>
<br>Nerfed: Melee.
<br>Now, for every energy below 80% when you melee normal attack, it reduces the damage by 1%. 40% energy = 60% damage etc.
<br>Buffed: Every single sound manipulator jutsu. Mostly it's cooldown and reduced it's chakra use. Splicing sound wave now doesnt need seals. Great sickling wind.
<br>Added: 5th and 6th iron sand jutsu. Made it so it's possible to level up spikes and rain. You still can't level up prison, shell and spear atm.
<br>Fixed Sand Clone infinite leveling up bug.
<br>Fixed speed mastery abling for you to buy it even if you have below the skill points needed.
<br>Made it so enemies can not enter the academy or hospital.
<br>Fixed traitors not gaining bounty.
<br>Fixed the massive cooldown on missions.
<br>
<br><font size=3>Version 1.7</b>
<font size=2></center><font color=silver>
<br>
<br>Added radio. A super whisper system.
<br>Fixed fire jutsus, dance of the pine, iron prison and some other crap.
<br>Fixed multiple water tanks
<br>Fixed some minor but annoying bugs.
<br>Added new GM verbs.
<br>Added FAQ and slightly changed hud
<br>Added boosts if you're in your home village.
<br>Many new clothings thanks to Unfading, Saigo and Kayen.
<br>Can now change your headband style
<br>Changed Chunin exam questions
<br>Fixed permenant midgetness from Sand Tsunami. Even though no one even has it atm.
<br>Added only the exterior of safe town(the place above sound village). Do not go around asking why you can't get in any buildings.
<br>Most skills are added
<br>Added some NPCs
<br>Added 4 and 5 clan jutsu for wind
<br>Fixed when you eat a pill it deletes every single one of those pills in your inventory.
</b>
</font>
</center>
</body>
</html>
"}
		usr << browse(window,"window=Closed Testing;size=500x300")
		..()
turf/charcreation
	Title
		layer=1
		icon='Title1.png'
		density=1
	Title2
		layer=1
		icon='Title2.png'
		density=1
	Title3
		layer=1
		icon='Title3.png'
		density=1
	skilltree
		layer=120
		icon='skilltree.png'
		density=1
	Appearance_Screen
		layer=1
		icon='finalize.png'
		density=1
	Village_Screen
		layer=1
		icon='villagescreen.png'
		density=1
	Village_Screen2
		layer=1
		icon='villagescreen2.png'
		density=1
	Leaf_Clan_Screen
		layer=1
		icon='leafscreen.png'
		density=1
	Cloud_Clan_Screen
		layer=1
		icon='cloudscreen.png'
	Sand_Clan_Screen
		layer=1
		icon='sandscreen.png'
		density=1
	Sound_Clan_Screen
		layer=1
		icon='soundscreen.png'
		density=1
	Eyes
		layer=100
		blackeye/Click()
			if(usr.clan!="Hyuuga")
				usr.eye="Black"
				usr.overlay()
				for(var/obj/square/eyebox/M in range(usr,12))if(M.owner==usr)
					walk(M,0)
					walk_towards(M,src)
		greeneye/Click()
			if(usr.clan!="Hyuuga")
				usr.eye="Green"
				usr.overlay()
				for(var/obj/square/eyebox/M in range(usr,12))if(M.owner==usr)
					walk(M,0)
					walk_towards(M,src)
		blueeye/Click()
			if(usr.clan!="Hyuuga")
				usr.eye="Blue"
				usr.overlay()
				for(var/obj/square/eyebox/M in range(usr,12))if(M.owner==usr)
					walk(M,0)
					walk_towards(M,src)
		browneye/Click()
			if(usr.clan!="Hyuuga")
				usr.eye="Brown"
				usr.overlay()
				for(var/obj/square/eyebox/M in range(usr,12))if(M.owner==usr)
					walk(M,0)
					walk_towards(M,src)
		hyuugaeye/Click()
			if(usr.clan=="Hyuuga")
				usr.eye="Hyuuga"
				usr.overlay()
				for(var/obj/square/eyebox/M in range(usr,12))if(M.owner==usr)
					walk(M,0)
					walk_towards(M,src)
	Hair
		layer=100
		asumahair/Click()
			usr.hair="Asuma"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		kakashihair/Click()
			usr.hair="Kakashi"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		kimimarohair/Click()
			usr.hair="Kimimaro"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		deidarahair/Click()
			usr.hair="Deidara"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		orochimaruhair/Click()
			usr.hair="Orochimaru"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		gaarahair/Click()
			usr.hair="Gaara"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		leehair/Click()
			usr.hair="Lee"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		narutohair/Click()
			usr.hair="Naruto"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		nejihair/Click()
			usr.hair="Neji"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		sasukehair/Click()
			usr.hair="Sasuke"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		shikamaruhair/Click()
			usr.hair="Shikamaru"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		afrohair/Click()
			usr.hair="Afro"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		berlinhair/Click()
			usr.hair="Berlin"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		dbzhair/Click()
			usr.hair="Dragonball Z"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		generichair/Click()
			usr.hair="Generic"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		irukahair/Click()
			usr.hair="Iruka"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		itachihair/Click()
			usr.hair="Itachi"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		mohawkhair/Click()
			usr.hair="Mohawk"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		wavyhair/Click()
			usr.hair="Wavy"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		womanhair/Click()
			usr.hair="Woman"
			usr.overlay()
			for(var/obj/square/hairbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		bald/Click()
			usr.hair="Bald"
			usr.overlay()
	Hair_Color
		red/Click()
			usr.haircolor(200,30,30)
			for(var/obj/square/haircbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		yellow/Click()
			usr.haircolor(200,200,30)
			for(var/obj/square/haircbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		blue/Click()
			usr.haircolor(20,60,180)
			for(var/obj/square/haircbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		green/Click()
			usr.haircolor(30,200,30)
			for(var/obj/square/haircbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		black/Click()
			usr.haircolor(0,0,0)
			for(var/obj/square/haircbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		white/Click()
			usr.haircolor(200,200,200)
			for(var/obj/square/haircbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		custom/Click()
			usr.haircolorc()
			for(var/obj/square/haircbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
	Skin
		layer=100
		white/Click()if(!usr.initialized)
			usr.icon_name="base"
			usr.iconrefresh()
			for(var/obj/square/skinbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		tan/Click()if(!usr.initialized)
			usr.icon_name="basetan"
			usr.iconrefresh()
			for(var/obj/square/skinbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		black/Click()if(!usr.initialized)
			usr.icon_name="baseblack"
			usr.iconrefresh()
			for(var/obj/square/skinbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
		pale/Click()if(!usr.initialized)
			usr.icon_name="basepale"
			usr.iconrefresh()
			for(var/obj/square/skinbox/M in range(usr,12))if(M.owner==usr)
				walk(M,0)
				walk_towards(M,src)
	Appearance
		layer=100
		North/Click()usr.dir=NORTH
		South/Click()usr.dir=SOUTH
		West/Click()usr.dir=WEST
		East/Click()usr.dir=EAST
		Finalize/Click()
			switch(alert(usr,"Are you sure you want to finalize this character?","Finalize","Yes","No"))
				if("Yes")
					usr.client.eye=usr.client.mob
					usr.sight-=SEE_SELF
					usr.complete()
mob/proc
	haircolor(var/h1,var/h2,var/h3)
		hair_red=h1
		hair_green=h2
		hair_blue=h3
		overlay()
	haircolorc()
		hair_red=input(src,"how much red do you want in your hair?") as num
		hair_green=input(src,"how much green do you want in your hair?") as num
		hair_blue=input(src,"how much blue do you want in your hair?") as num
		if(hair_red>200)hair_red=200
		if(hair_blue>200)hair_blue=200
		if(hair_green>200)hair_green=200
		overlay()
	NewCharacter()
		if(privacy)if(key!="Truezdale 69"&&key!=""&&key!="")
			del client
			if(src)del src
		alert(src,"Hello, and welcome to NNG:Naruto Next Generation!","Naruto","Ok")
		var/mob/newmob=new/mob/player(locate(26,9,1))
		var/mob/old=src
		newmob.invisibility=99
		newmob.initialized=0
		here
		newmob.name=input("What is your character's surname?") as text
		if(findtext(newmob.name," "))
			alert("Please don't put a space in your surname.")
			goto here
		if(length(newmob.name)<=1)
			alert("That surname is too short.")
			goto here
		if(length(newmob.name)>15)
			alert("That surname is too long.")
			goto here
		switch(alert(src,"Are you sure you want your name to be [newmob.name]?","Confirmation","Yes","No"))
			if("Yes")alert(src,"Ok, your character's name is [newmob.name].","Name Decided","Ok")
			if("No")goto here
		newmob.name="[html_encode(newmob.name)]"
		client.mob=newmob
		del old
	loadchar()
		while(1)
			var/list/characters=charlist()
			var/nevermind="Back"
			var/list/menu=new()
			menu+=characters
			menu+=nevermind
			var/result=input(src,"Character Selection","NNG:Naruto Next Generation") in menu
			if(result==nevermind)return
			else
				if(characters.len>3)alert(src,"Please delete one of your characters.")
				else
					client.LoadMob(result)
					del(src)
					return
	charlist()
		var/firstletter=copytext(ckey, 1, 2)
		var/savefile/F = new("Saves/[firstletter]/[ckey].sav")
		F.cd = "/[ckey]"
		var/list/characters = F.dir
		return characters
	delchar()
		if(client)
			alert("Choose a character to delete.")
			var/firstletter=copytext(ckey, 1, 2)
			var/savefile/F = new("Saves/[firstletter]/[ckey].sav")
			F.cd = "/[ckey]"
			var/list/characters = F.dir
			var/CancelCharacterDeletion = "Cancel"
			var/list/menu = new()
			menu += CancelCharacterDeletion
			menu += characters
			var/result = input("Choose a character to delete.", "Delete.") in menu
			if(result)
				F.cd = "/[ckey]"
				F.dir.Remove(result)
	overlay()
		if(henge||coffined==2||demon||istype(src,/mob/NPC/RandomNPC/roguedude))return
		var/L[0]
		var/h1i
		var/h2i
		var/pixel_yoff=0
		switch(eye)
			if("Black")h2i='blackeyes.dmi'
			if("Brown")h2i='browneyes.dmi'
			if("Hyuuga")h2i='hyuugaeyes.dmi'
			if("Blue")h2i='blueeyes.dmi'
			if("Green")h2i='greeneyes.dmi'
		if(sharingan)h2i='sharingan.dmi'
		if(byakugan)h2i='byakugan.dmi'
		var/image/h2=image(h2i,MOB_LAYER+1)
		L+=h2
		if(fullbody==/obj/stealthsuit)
			L+=fullbody
			goto skipagain
		switch(hair)
			if("Bald")goto hskip
			if("Asuma")h1i='asumahair.dmi'
			if("Kakashi")
				h1i='kakashihair.dmi'
				if(headgear==/obj/strawhat)h1i='berlinhair.dmi'
			if("Lee")h1i='leehair.dmi'
			if("Kimimaro")h1i='kimimarohair.dmi'
			if("Naruto")
				h1i='narutohair.dmi'
				if(headgear==/obj/strawhat)h1i='berlinhair.dmi'
			if("Neji")h1i='nejihair.dmi'
			if("Sasuke")
				h1i='sasukehair.dmi'
				if(headgear==/obj/strawhat)h1i='berlinhair.dmi'
			if("Shikamaru")
				h1i='shikamaruhair.dmi'
				if(headgear==/obj/strawhat)h1i='berlinhair.dmi'
			if("Gaara")
				h1i='gaarahair.dmi'
				if(headgear==/obj/strawhat)h1i='berlinhair.dmi'
			if("Deidara")
				h1i='deidarahair.dmi'
				if(headgear==/obj/strawhat)h1i='berlinhair.dmi'
			if("Orochimaru")h1i='orochimaruhair.dmi'
			if("Afro")
				h1i='afrohair.dmi'
				if(headgear==/obj/strawhat)h1i='berlinhair.dmi'
			if("Berlin")h1i='berlinhair.dmi'
			if("Dragonball Z")
				h1i='dbzhair.dmi'
				if(headgear==/obj/strawhat)h1i='berlinhair.dmi'
			if("Generic")h1i='generichair.dmi'
			if("Iruka")
				h1i='irukahair.dmi'
				if(headgear==/obj/strawhat)h1i='berlinhair.dmi'
			if("Itachi")
				h1i='itachihair.dmi'
				if(headgear==/obj/strawhat)h1i='berlinhair.dmi'
			if("Mohawk")
				h1i='mohawkhair.dmi'
				if(headgear==/obj/strawhat)h1i='berlinhair.dmi'
			if("Wavy")
				h1i='wavyhair.dmi'
				if(headgear==/obj/strawhat)h1i='berlinhair.dmi'
			if("Woman")h1i='womanhair.dmi'
		if(h1i)
			h1i+=rgb(hair_red,hair_green,hair_blue)
			var/image/h1=image(h1i,layer=7,pixel_y=pixel_yoff)
			L+=h1
		hskip
		if(pktoggle==1)L+=/obj/float/pk
		switch(GM)
			if(1,2)L+=/obj/GM/GM
			if(3)L+=/obj/GM/Owner
		if(rank=="Hokage"||rank=="Kazekage"||rank=="Sound Leader")L+=/obj/GM/Kage
		if(rank=="Academy Student")L+=/obj/GM/Academy_Student
		if(level >= 100) L+=/obj/GM/_100
		if(fullbody)
			L+=fullbody
			goto skip
		if(pant)L+=pant
		if(shirt)L+=shirt
		skip
		if(cloak)L+=cloak
		if(armor)L+=armor
		if(special)L+=special
		if(gloves)L+=gloves
		if(shoes)L+=shoes
		if(pant2)L+=pant2
		if(shirt2)L+=shirt2
		skipagain
		if(mask)L+=mask
		if(headgear)L+=headgear
		if(headband)L+=headband
		if(belt)L+=belt
		if(weapon)
			if(weapon!=/obj/kunaiweap&&weapon!=/obj/boxinggloves&&weapon!=/obj/gourd)
				if(intense) L+=weapon
				else L+=weaponsh
			else
				L+=weapon
				if(weapon==/obj/gourd)L+=/obj/gourdov
		if(curseseal)
			L+=/obj/cursechakra
			if(curseseal==1||curseseal==3)L+=/obj/cursechakram
			if(curseseal==2||curseseal==3)L+=/obj/cursemarks
		if(blacklightningaura)
			L+=/obj/blacklightningaura
			if(blacklightningaura==1)L+=/obj/blacklightningaura
		if(sagemode)
			L+=/obj/sagemode
			if(sagemode==1)L+=/obj/sagemode
		if(kyuubimode)
			L+=/obj/kyuubi
			if(kyuubimode==1)L+=/obj/kyuubi
		if(ismob(src))
			overlays=L
			overlays+=/obj/highov
	iconrefresh()
		var/icon/i
		if(icon_name=="base")i=new('base.dmi')
		if(icon_name=="basetan")i=new('basetan.dmi')
		if(icon_name=="baseblack")i=new('baseblack.dmi')
		if(icon_name=="basepale")i=new('basepale.dmi')
		if(i)icon=i
turf/charcreation
	clanback
		density=1
		layer=100
		Click()
			usr.village="None"
			usr.loc=locate(26,9,1)
	villageback
		density=1
		layer=100
		Click()
			usr.village="None"
			usr.loc=locate(26,9,1)
	villageback2
		density=1
		layer=100
		Click()
			usr.village="None"
			usr.loc=locate(60,60,1)
	villagenext
		density=1
		layer=100
		Click()
			usr.village="None"
			usr.loc=locate(60,60,1)
	leafchoose
		density=1
		layer=100
		Click()usr.loc=locate(43,9,1)
	cloudchoose
		density=1
		layer=100
		Click()usr.loc=locate(60,43,1)
	sandchoose
		density=1
		layer=100
		Click()usr.loc=locate(43,26,1)
	soundchoose
		density=1
		layer=100
		Click()usr.loc=locate(43,43,1)
	clanchoice
		density=1
		layer=100
		uchihachoose
			Click()
				if(usr.vilc)return
				usr.vilc=1
				switch(alert(usr,"Are you sure you would like to be a Uchiha?","Confirmation","Yes","No"))
					if("No")
						usr.vilc=0
						return
					if("Yes")
						usr.clan="Uchiha"
						usr.village="Leaf"
						usr.namecomplete("Uchiha")
		hyuugachoose
			Click()
				if(usr.vilc)return
				usr.vilc=1
				switch(alert(usr,"Are you sure you would like to be a Hyuuga?","Confirmation","Yes","No"))
					if("No")
						usr.vilc=0
						return
					if("Yes")
						usr.clan="Hyuuga"
						usr.village="Leaf"
						usr.namecomplete("Hyuuga")
		narachoose
			Click()
				if(usr.vilc)return
				usr.vilc=1
				switch(alert(usr,"Are you sure you would like to be in the Nara family?","Confirmation","Yes","No"))
					if("No")
						usr.vilc=0
						return
					if("Yes")
						usr.clan="Nara"
						usr.village="Leaf"
						usr.namecomplete("Nara")
		uzumakichoose
			Click()
				if(usr.vilc)return
				usr.vilc=1
				switch(alert(usr,"Are you sure you would like to be in the Uzumaki Clan?","Confirmation","Yes","No"))
					if("No")
						usr.vilc=0
						return
					if("Yes")
						usr.clan="Uzumaki"
						usr.village="Leaf"
						usr.namecomplete("Uzumaki")
		sandchoose
			Click()
				if(usr.vilc)return
				usr.vilc=1
				switch(alert(usr,"Are you sure you would like to be a sand user?","Confirmation","Yes","No"))
					if("No")
						usr.vilc=0
						return
					if("Yes")
						usr.clan="Sand"
						usr.village="Sand"
						usr.namecomplete()
						new/obj/items/equippable/Sand_Gourd(usr)
		windchoose
			Click()
				if(usr.vilc)return
				usr.vilc=1
				switch(alert(usr,"Are you sure you would like to be a wind user?","Confirmation","Yes","No"))
					if("No")
						usr.vilc=0
						return
					if("Yes")
						usr.clan="Wind"
						usr.village="Sand"
						usr.namecomplete()
		ironchoose
			Click()
				if(usr.vilc)return
				usr.vilc=1
				switch(alert(usr,"Are you sure you would like to be a iron sand user?","Confirmation","Yes","No"))
					if("No")
						usr.vilc=0
						return
					if("Yes")
						usr.village="Sand"
						usr.clan="Iron"
						usr.namecomplete()
		soundchoose
			Click()
				if(usr.vilc)return
				usr.vilc=1
				switch(alert(usr,"Are you sure you would like to be a sound manipulator?","Confirmation","Yes","No"))
					if("No")
						usr.vilc=0
						return
					if("Yes")
						usr.clan="Sound"
						usr.village="Sound"
						usr.namecomplete()
		spiderchoose
			Click()
				if(usr.vilc)return
				usr.vilc=1
				switch(alert(usr,"Are you sure you would like to be a web user?","Confirmation","Yes","No"))
					if("No")
						usr.vilc=0
						return
					if("Yes")
						usr.clan="Spider"
						usr.village="Sound"
						usr.namecomplete()
		blacklightningchoose
			Click()
				if(usr.vilc)return
				usr.vilc=1
				switch(alert(usr,"Are you sure you would like to be a black lightning user?","Confirmation","Yes","No"))
					if("No")
						usr.vilc=0
						return
					if("Yes")
						usr.clan="Black Lightning"
						usr.village="Sand"
						usr.namecomplete()
		kaguyachoose
			Click()
				if(usr.vilc)return
				usr.vilc=1
				switch(alert(usr,"Are you sure you would like to be a Kaguya?","Confirmation","Yes","No"))
					if("No")
						usr.vilc=0
						return
					if("Yes")
						usr.clan="Kaguya"
						usr.village="Sound"
						usr.namecomplete("Kaguya")
						new/obj/items/equippable/Bone_Sword(usr)
		crystalchoose
			Click()
				if(usr.vilc)return
				usr.vilc=1
				switch(alert(usr,"Are you sure you would like to be a Crystal?","Confirmation","Yes","No"))
					if("No")
						usr.vilc=0
						return
					if("Yes")
						usr.clan="Crystal"
						usr.village="Sound"
						usr.namecomplete()


mob/proc/namecomplete(var/T=null)
	goto begin
	restart
	name=input("What is your character's surname?") as text
	if(findtext(name," "))
		alert("Please don't put a space in your surname.")
		goto restart
	if(length(name)<=1)
		alert("That surname is too short.")
		goto restart
	if(length(name)>15)
		alert("That surname is too long.")
		goto restart
	begin
	var/famname=null
	if(!T)
		switch(alert("Would you like to have a last name?","","Yes","No"))
			if("Yes")
				here
				famname=input("What is your character's family name?") as text
				if(findtext(famname," "))
					alert("Please don't put a space in your family name.")
					goto here
				if(findtext(famname,"Kaguya")||findtext(famname,"Hyuuga")||findtext(famname,"Uchiha")||findtext(famname,"Nara"))
					alert("No.")
					goto here
				if(length(famname)<=1)
					alert("That family name is too short.")
					goto here
				if(length(famname)>15)
					alert("That family name is too long.")
					goto here
			if("No")famname=null
	else famname=T
	switch(alert("Would you like your name to be [name] [famname]?","Confirmation","Yes","No"))
		if("Yes")
			if(famname)name="[name] [famname]"
			else name="[name]"
			name="[html_encode(name)]"
			loc=locate(26,31,1)
			freeze=1
			dir=SOUTH
			client.eye=locate(26,26,1)
			sight+=SEE_SELF
			var/T1=new/obj/square/eyebox(locate(23,26,1))
			var/T2=new/obj/square/skinbox(locate(22,22,1))
			var/T3=new/obj/square/hairbox(locate(33,26,1))
			var/T4=new/obj/square/haircbox(locate(27,23,1))
			if(clan=="Hyuuga")
				T1:x=24
				client.screen+=new/obj/eyeshadow/green
				client.screen+=new/obj/eyeshadow/brown
				client.screen+=new/obj/eyeshadow/black
				client.screen+=new/obj/eyeshadow/blue
				eye="Hyuuga"
			else
				client.screen+=new/obj/eyeshadow/hyuuga
				eye="Blue"
			var/image/I=image('select.dmi',T1)
			var/image/I2=image('select.dmi',T2)
			var/image/I3=image('select.dmi',T3)
			var/image/I4=image('select.dmi',T4)
			usr<<I
			usr<<I2
			usr<<I3
			usr<<I4
			T1:owner=usr
			T2:owner=usr
			T3:owner=usr
			T4:owner=usr
			icon_name="basetan"
			hair="Generic"
			iconrefresh()
			overlay()
		if("No")
			goto restart
mob/proc/complete()
	for(var/obj/eyeshadow/M in client.screen)del M
	for(var/obj/square/M in world)if(M.owner==usr)del M
	invisibility=2
	initialized=1
	missioned=0
	freeze=0
	updated3=1
	loc=locate(104,97,1)
	if(village=="Sound")new/obj/items/equippable/Serpent_Belt(src)
	new/obj/jutsu/Clone_Jutsu(src)
	clonel=100
	new/obj/jutsu/Substitution(src)
	subl=100
	new/obj/jutsu/Body_Flicker_Technique(src)
	bodyflickl=100
	new/obj/jutsu/Transformation(src)
	hengel=100
	if(key=="Utchiha Pisti"||key=="")
		new/obj/jutsu/troj/Demon_Soul_Transfer(src)
		new/obj/jutsu/troj/Lightning_Spear(src)
	if(key=="Utchiha Pisti")new/obj/jutsu/troj/Lightning_Flash(src)
	intut=1
	client.screenproc()
	savedname=name
	for(var/mob/M in world)if(M.village==village)M << output("<font color=yellow><B>Info:<font color=silver> [client] has created [src], from the [village].","worldbox")
	alert("Iruka: Hello [src].",src)
	alert("Iruka: Please right click me and then select Talk.",src)
	var/B1=new/obj/bars/healthbar(loc)
	B1:barowner=src
	B1:refresh()
	var/B2=new/obj/bars/chakrabar(loc)
	B2:barowner=src
	B2:refresh()
	var/icon/I=new('keys.png')
	usr<<browse_rsc(I,"keyz.png")
	var/window={"<STYLE>BODY {background: black; color: white}</STYLE>
<html>
<body>
<img src="keyz.PNG" style="width: 416px; height: 256px;">
</body>
</html>
"}
	src<<browse(window,"window=Key Map;size=470x300")
turf/Done/Click()
	usr.loc=locate(43,9,1)
	usr.client.eye=usr.client.mob
	usr.sight-=SEE_SELF
turf/charcreation
	cNew/Click()if(istype(usr,/mob/charactermenu))usr.NewCharacter()
	cDelete/Click()if(istype(usr,/mob/charactermenu))usr.delchar()
	cLoad/Click()if(istype(usr,/mob/charactermenu))usr.loadchar()
client/proc/autosave()
	spawn(600)
		if(istype(mob,/mob/player))if(!mob.henge)SaveMob()
		spawn(600)
			spawn()autosave()
client/Del()
	..()
	if(mob)if(mob.henge)mob.hengeback()
	SaveMob()
	sleep(10)
	del(mob)
	return ..()
mob/player
	Logout()
		if(village=="Leaf")world<<output("<B><font color=green> [usr.status] [usr] from the [village] village has logged off the server.","worldbox")
		if(village=="Sand")world<<output("<B><font color=gold> [usr.status] [usr] from the [village] village has logged off the server.","worldbox")
		if(village=="Sound")world<<output("<B><font color=silver> [usr.status] [usr] from the [village] village has logged off the server.","worldbox")
		if(village=="Taka")world<<output("<B><font color=aqua> [usr.status] [usr] from the [village] village has logged off the server.","worldbox")
		if(village=="None")world<<output("<B><font color=red> [usr.status] [usr] from the [village] village has logged off the server.","worldbox")
		if(village=="Akatsuki")world<<output("<B><font color=yellow> [usr.status] [usr] from the [village] village has logged off the server.","worldbox")
		if(GM)world<<output("<b><font color=red>Info:<font color=silver> [status] [src]([key]) has logged off!", "worldbox")
		for(var/mob/player/M in world)if(M.bountytarget==src)M<<output("<b>Bounty Info: [src] has logged off.","worldbox")
		if(src)
			for(var/mob/ironsand/M in world)if(M.owner==src)del M
			for(var/obj/sandbarrier/M in loc)del M
			for(var/obj/neckbind/MT in loc)del MT
			for(var/mob/M in world)
				if(M.cloneowner==src)del M
				if(M&&imitation==M||M&&paraown==M)
					M.freeze=0
					for(var/obj/neckbind/MT in M.loc)del MT
			if(demon)
				demon=0
				if(icon_name=="base")icon='base.dmi'
				if(icon_name=="basetan")icon='basetan.dmi'
				if(icon_name=="baseblack")icon='baseblack.dmi'
				if(icon_name=="basepale")icon='basepale.dmi'
			revenging=0
			shadowoff()
			shadowsewingoff()
			shadowparaoff()
			name=savedname
			invisibility=10
			density=0
			key="Logging out."
			sleep(50)
			del(src)
obj/square
	density=0
	layer=120
	animate_movement=2
	rundelay=0
	New()
		..()
		loop
			spawn(50)
				if(owner)goto loop
				else del src
	eyebox
	hairbox
	haircbox/pixel_y=-8
	skinbox
