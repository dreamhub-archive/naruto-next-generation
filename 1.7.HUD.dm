obj/jutsu
	layer=95
	icon='jutsus.dmi'
	MouseDrag()
		mouse_drag_pointer=src
	MouseDrop(obj/overobject,srclocation,overlocation)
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
			switch(overobject.icon_state)
				if("1")usr.slot1=name
				if("2")usr.slot2=name
				if("3")usr.slot3=name
				if("4")usr.slot4=name
				if("5")usr.slot5=name
				if("6")usr.slot6=name
				if("7")usr.slot7=name
				if("8")usr.slot8=name
				if("9")usr.slot9=name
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
	Click()
		if(loc!=usr)del src
		..()
	Transformation
		icon_state="transformation"
		Click()usr.transformation()
	Body_Flicker_Technique
		icon_state="body flicker"
		Click()usr.bodyflickertechnique()
	Substitution
		icon_state="substitution"
		Click()usr.substitution()
	Mastered_Substitution
		icon_state="mastered substitution"
		Click()usr.substitutionmast()
	Clone_Jutsu
		icon_state="clone"
		Click()usr.clonejutsu()
	Shadow_Clone_Jutsu
		icon_state="shadow clone"
		Click()usr.shadowclonejutsu()
	Rasengan
		icon_state="rasengan"
		Click()usr.rasengan()
	Advanced_Tracking
		icon_state="advanced tracking"
		Click()usr.advancedtracking()
	Shuriken_Clone_Jutsu
		icon_state="shuriken clone"
		Click()usr.shurikenclonejutsu()
	troj
		Lightning_Spear
			icon_state="lightning spear"
			Click()usr.lightningspear()
		Demon_Soul_Transfer
			icon_state="demon soul transfer"
			Click()usr.demonsoultransfer()
		Lightning_Flash
			icon_state="lightning flash"
			Click()usr.lightningflash()
	leaf
		Fuuma_Shuriken
			icon_state="fuuma shuriken"
			Click()usr.fuumashuriken()
		Fireball_Jutsu
			icon_state="fireball"
			Click()usr.fireballjutsu()
		One_Thousand_Years_of_Death
			icon_state="one thousand years of death"
			Click()usr.constipation()
		Twin_Dragon_Weapon_Barrage
			icon_state="twin dragon weapon barrage"
			Click()usr.dragonweapon()
		Sexy_Jutsu
			icon_state="sexy"
			Click()usr.sexy()
		Sage_Mode
			icon_state="sage mode"
			Click()usr.sagemode()
		Kyuubi_Mode
			icon_state="kyuubi mode"
			Click()usr.kyuubimode()
	hyuuga
		Byakugan
			icon_state="byakugan"
			Click()usr.byakugan()
		Rotation
			icon='jutsus.dmi'
			icon_state="kaiten"
			Click()usr.kaiten()
		Sixty_Four_Palms
			icon_state="64 strikes"
			Click()usr.sixtyfour()
		One_Twenty_Eight_Palms
			icon_state="128 strikes"
			name="One Hundred and Twenty Eight Palms"
			Click()usr.onetwentyeight()
		Empty_Palm
			icon_state="empty palm"
			Click()usr.empty()
		Mountain_Crusher
			icon_state="mountain crusher"
			Click()usr.mountain()
	cloud
		Lightning_Shuriken
			icon_state="lightningshuriken"
			Click()usr.lightningshuriken()
	blacklightning
		Black_Lightning_Aura
			icon_state="black lightning aura"
			Click()usr.blacklightningaura()
		Dark_Piercing_Bolt
			icon_state="dark piercing bolt"
			Click()usr.darkpiercingbolt()
		Black_Bolt_Bomb
			icon_state="black bolt bomb"
			Click()usr.blackboltbomb()
		Black_Raikiri
			icon_state="black raikiri"
			Click()usr.blackraikiri()
		Black_Thunder_Dragon
			icon_state="black thunder dragon"
			Click()usr.blackthunderdragon()
		Storm_Release_Parayising_Field
			icon_state="storm release paralysing field"
			Click()usr.stormreleaseparayisingfield()
	wind
		Sickling_Wind
			icon_state="sickling wind"
			Click()usr.sicklingwind()
		Sandstorm
			icon='jutsus.dmi'
			icon_state="sandstorm"
			Click()usr.sandstorm()
		Air_Bullet
			icon_state="air bullet"
			Click()usr.airbullet()
		Great_Sickling_Wind
			icon_state="great sickling wind"
			Click()usr.greatsicklingwind()
		Ripping_Gale_Jutsu
			icon_state="ripping gale jutsu"
			Click()usr.rippinggalejutsu()
		Dragons_Storm
			name="Dragon's Storm"
			icon_state="dragons storm"
			Click()usr.dragonsstorm()
	uchiha
		Sharingan1
			name="Sharingan"
			icon_state="sharingan1"
			Click()usr.sharingan()
		Sharingan2
			name="Sharingan"
			icon_state="sharingan2"
			Click()usr.sharingan()
		Sharingan3
			name="Sharingan"
			icon_state="sharingan3"
			Click()usr.sharingan()
		Sharinganm
			name="Sharingan"
			icon_state="sharingan3"
			Click()usr.sharingan()
		Mangekyou_Sharingan
			icon_state="mangekyou"
			Click()usr.mangekyou()
		Eternal_Mangekyou_Sharingan
			icon_state="eternal"
			Click()usr.eternal()
		Amaterasu
			icon_state="amaterasu"
			Click()usr.amaterassu()
		Triple_Windmill
			icon_state="triplewindmill"
			Click()usr.triplewindmill()
		Phoenix_Flower_Jutsu
			icon_state="phoenix flower"
			Click()usr.phoenixflower()
		Chidori
			icon_state="chidori"
			Click()usr.chidori()
		Dragon_Flames_Jutsu
			icon_state="dragon flames"
			Click()usr.dragonflames()
		Great_Dragon_Flames
			icon_state="great dragon flames"
			Click()usr.greatdragonflames()
		Peregrine_Falcon_Drop
			icon_state="peregrine falcon drop"
			Click()usr.falcondrop()
		Izanagi
			icon_state="izanagi"
			Click()usr.izanagi()
		Distort
			icon_state="distort"
			Click()usr.spacetime()
	leafnon
		Shadow_Clone_Combo
			icon_state="shadow clone combo"
			Click()usr.shadowclonecombo()
		Fire_Dragon_Flame_Blast
			icon_state="fire dragon flame blast"
			Click()usr.firedragonflameblast()
		Lightning_Blade
			icon_state="lightning blade"
			Click()usr.raikiri()
	nara
		Shadow_Paralysis
			icon_state="shadow paralysis"
			Click()usr.paralysis()
		Shadow_Neck_Bind
			icon_state="shadow neck bind"
			Click()usr.neckbind()
		Shadow_Imitation
			icon_state="shadow imitation"
			Click()usr.imitation()
		Shadow_Fist_Jutsu
			icon_state="shadow fist"
			Click()usr.shadowfist()
		Shadow_Sewing_Jutsu
			icon_state="shadow sewing"
			Click()usr.shadowsewing()
		Shadow_Summoning
			icon_state="shadow summoning"
			Click()usr.shadowsummoning()
	kaguya
		Dance_of_the_Camellia
			icon_state="camellia"
			Click()usr.camellia()
		Dance_of_the_Willow
			icon_state="willow"
			Click()usr.willow()
		Dance_of_the_Pines
			icon_state="pines"
			Click()usr.pines()
		Dance_of_the_Clematis
			icon_state="clematis"
			Click()usr.clematis()
		Finger_Bullets
			icon_state="bonebullet"
			Click()usr.fingerbullets()
		Dance_of_the_Seedling_Ferns
			icon_state="seedling ferns"
			Click()usr.seedlingferns()
	sound
		Striking_Shadow_Snake
			icon_state="shadowsnake"
			Click()usr.shadowsnake()
		Shuriken_Barrage
			icon_state="shuriken barrage"
			Click()usr.shurikenbarrage()
		Massacre_Shadow_Snakes
			icon_state="massacresnakes"
			Click()usr.massacresnakes()
		Death_Viewing_Technique
			icon_state="deathviewing"
			Click()usr.deathviewing()
		Rashoumon
			icon_state="rashoumon"
			Click()usr.rashoumon()
		Curse_Bite
			icon_state="curse bite"
			Click()usr.cursebite()
		Curse_Seal
			icon_state="curse seal"
			Click()usr.curseseal()
	iron
		Iron_Sand_Spikes
			icon_state="iron sand spikes"
			Click()usr.ironspikes()
		Iron_Sand_Rain
			icon_state="iron rain"
			Click()usr.ironrain()
		Iron_Sand_Control
			icon_state="iron sand control"
			Click()usr.ironcontrol()
		Iron_Dissolve
			icon_state="iron sand dissolve"
			Click()usr.irondissolve()
		Iron_Sand_Spear
			icon_state="iron spear"
			Click()usr.ironspear()
		Iron_Sand_World
			icon_state="iron world"
			Click()usr.ironworld()
		Iron_Shield
			icon_state="iron shield"
			Click()usr.ironshield()
	soundnon
		Multiple_Attacks
			icon_state="multiattack"
			Click()usr.multiattack()
	spider
		Golden_Spider_Kunai
			icon_state="spiderkunai"
			Click()usr.spiderkunai()
		Spider_Sticking_Spit
			icon_state="spiderspit"
			Click()usr.spiderspit()
		Spider_Cocoon
			icon_state="spidercocoon"
			Click()usr.spidercocoon()
		Spider_War_Bow
			icon_state="spiderbow"
			Click()usr.spiderbow()
		Golden_Spider_Spike
			icon_state="spiderspikes"
			Click()usr.spiderspikes()
		Rain_Of_Spiders
			icon_state="rain of spiders"
			Click()usr.rainofspiders()
	soundc
		Air_Blast
			icon_state="airblast"
			Click()usr.airblast()
		Splicing_Sound_Wave
			icon_state="splicing"
			Click()usr.zankuuha()
		Chakra_Absorption
			icon_state="chakra absorb"
			Click()usr.chakraabsorb()
		Chakra_Barrier
			icon_state="chakra barrier"
			Click()usr.chakrabarrier()
		Vibrating_Sound_Drill
			icon_state="vibrating sound drill"
			Click()usr.vibratingsounddrill()
		Super_Sonic_Splicing_Wave
			icon_state="super sonic splicing"
			Click()usr.superzankuuha()
	sand
		Sand_Clone_Jutsu
			icon_state="sand clone"
			Click()usr.sandclone()
		Wind_Pressure_Blast
			icon_state="wind pressure blast"
			Click()usr.windpressureblast()
		Wind_Sword
			icon_state="wind sword"
			Click()usr.windsword()
		Violent_Wind_Palm
			icon_state="violent wind palm"
			Click()usr.violentwindpalm()
	sandc
		Sand_Shuriken
			icon_state="sandshuriken"
			Click()usr.sandshuriken()
		Sand_Shell
			icon_state="sand shell"
			Click()usr.sandshell()
		Shukakus_Spear
			name="Shukaku's Spear"
			icon_state="shukakusspear"
			Click()usr.shukakusspear()
		Sand_Tsunami
			icon_state="sand tsunami"
			Click()usr.sandtsunami()
		Sand_Coffin
			icon_state="sand coffin"
			Click()usr.sandcoffin()
		Sand_Burial
			icon_state="sand burial"
			Click()usr.sandburial()
obj/byakugan
	icon='HUDbyakugan.dmi'
	name="Byakugan"
	layer=101
obj/hudbuttons
	layer=99
	icon='hudbuttons.dmi'
	Attack
		screen_loc = "3,2"
		icon_state = "attack"
		Click()
			usr.attack()
			..()
	Throw
		screen_loc = "4,2"
		icon_state = "throw"
		Click()
			usr.throw_()
			..()
	Rest
		screen_loc = "7,2"
		icon_state = "rest"
		Click()
			usr.rest()
			..()
	Hide
		screen_loc = "8,2"
		icon_state = "hide"
		Click()
			usr.hide()
			..()
	Skill_Tree
		screen_loc = "16,2"
		icon_state = "skill tree"
		Click()
			usr.skilltree()
			..()
	Betrayal
		screen_loc = "13,2"
		Click()
			usr.betrayal()
			..()
	Throwing_Weapon_Toggle
		screen_loc = "6,2"
		Click()
			usr.throwingtoggle()
			..()
obj/hotslot
	name="Hotslots - Click to set a jutsu on this slot."
	icon = 'HUDnumbers.dmi'
	layer = 94
	hotslot1
		screen_loc = "17,16"
		icon_state = "1"
	hotslot2
		screen_loc = "17,15"
		icon_state = "2"
	hotslot3
		screen_loc = "17,14"
		icon_state = "3"
	hotslot4
		screen_loc = "17,13"
		icon_state = "4"
	hotslot5
		screen_loc = "17,12"
		icon_state = "5"
	hotslot6
		screen_loc = "17,11"
		icon_state = "6"
	hotslot7
		screen_loc = "17,10"
		icon_state = "7"
	hotslot8
		screen_loc = "17,9"
		icon_state = "8"
	hotslot9
		screen_loc = "17,8"
		icon_state = "9"
obj/hotslotnum
	icon_state = "1"
	name = ""
	icon = 'HUDnumbers.dmi'
	layer = 98
	bar1
		screen_loc = "17,16"
		icon_state = "h1"
	bar2
		icon_state = "h2"
		screen_loc = "17,15"
	bar3
		icon_state = "h3"
		screen_loc = "17,14"
	bar4
		icon_state = "h4"
		screen_loc = "17,13"
	bar5
		icon_state = "h5"
		screen_loc = "17,12"
	bar6
		icon_state = "h6"
		screen_loc = "17,11"
	bar7
		icon_state = "h7"
		screen_loc = "17,10"
	bar8
		icon_state = "h8"
		screen_loc = "17,9"
	bar9
		icon_state = "h9"
		screen_loc = "17,8"
obj/mischud
	icon='HUD.dmi'
	name="HUD"
	layer=99
client/proc/addmischud()
	var/C=0
	var/X=0
	var/Y=0
	while(C<544)
		sleep(-1)
		if(X>16)
			X=0
			Y++
		var/obj/mischud/A=new
		A.layer=100
		if(X>16)X=16
		if(Y>16)Y=16
		A.screen_loc="[X+1],[Y+1]"
		A.icon_state="[X],[Y]"
		screen+=A
		X++
		C++
mob/verb
	hotslot1()
		set hidden=1
		if(slot1)hotslotproc(slot1)
	hotslot2()
		set hidden=1
		if(slot2)hotslotproc(slot2)
	hotslot3()
		set hidden=1
		if(slot3)hotslotproc(slot3)
	hotslot4()
		set hidden=1
		if(slot4)hotslotproc(slot4)
	hotslot5()
		set hidden=1
		if(slot5)hotslotproc(slot5)
	hotslot6()
		set hidden=1
		if(slot6)hotslotproc(slot6)
	hotslot7()
		set hidden=1
		if(slot7)hotslotproc(slot7)
	hotslot8()
		set hidden=1
		if(slot8)hotslotproc(slot8)
	hotslot9()
		set hidden=1
		if(slot9)hotslotproc(slot9)
mob
	proc
		hotslotproc(var/A)
			var/k="[A]"
			switch(k)
				if("Clone Jutsu")clonejutsu()
				if("Transformation")transformation()
				if("Body Flicker Technique")bodyflickertechnique()
				if("Substitution")substitution()
				//
				if("Fuuma Shuriken")fuumashuriken()
				if("Fireball Jutsu")fireballjutsu()
				if("One Thousand Years of Death")constipation()
				if("Twin Dragon Weapon Barrage")dragonweapon()
				//
				if("Sixty Four Palms")sixtyfour()
				if("One Hundred and Twenty Eight Palms")onetwentyeight()
				if("Empty Palm")empty()
				if("Byakugan")byakugan()
				if("Mountain Crusher")mountain()
				if("Rotation")kaiten()
				//
				if("Dance of the Seedling Ferns")seedlingferns()
				if("Dance of the Camellia")camellia()
				if("Dance of the Willow")willow()
				if("Finger Bullets")fingerbullets()
				if("Dance of the Pines")pines()
				if("Dance of the Clematis")clematis()
				//
				if("Sickling Wind")sicklingwind()
				if("Sandstorm")sandstorm()
				if("Air Bullet")airbullet()
				if("Great Sickling Wind")greatsicklingwind()
				if("Dragon's Storm")dragonsstorm()
				if("Ripping Gale Jutsu")rippinggalejutsu()
				//
				if("Shadow Clone Jutsu")shadowclonejutsu()
				if("Advanced Tracking")advancedtracking()
				if("Shuriken Clone Jutsu")shurikenclonejutsu()
				if("Lightning Spear")lightningspear()
				if("Rasengan")rasengan()
				if("Lightning Flash")lightningflash()
				if("Mastered Substitution")substitutionmast()
				//
				if("Shadow Imitation")imitation()
				if("Shadow Paralysis")paralysis()
				if("Shadow Neck Bind")neckbind()
				if("Shadow Sewing Jutsu")shadowsewing()
				if("Shadow Summoning")shadowsummoning()
				if("Shadow Fist Jutsu")shadowfist()
				//
				if("Sand Shuriken")sandshuriken()
				if("Sand Shell")sandshell()
				if("Sand Tsunami")sandtsunami()
				if("Sand Burial")sandburial()
				if("Sand Coffin")sandcoffin()
				if("Shukaku's Spear")shukakusspear()
				//
				if("Black Lightning Aura")blacklightningaura()
				if("Dark Percing Bolt")darkpiercingbolt()
				if("Black Bolt Bomb")blackboltbomb()
				if("Black Raikiri")blackraikiri()
				if("Black Thunder Dragon")blackthunderdragon()
				if("Storm Release Parayising Field")stormreleaseparayisingfield()
				//
				if("Phoenix Flower Jutsu")phoenixflower()
				if("Sharingan")sharingan()
				if("Chidori")chidori()
				if("Mangekyou Sharingan")mangekyou()
				if("Eternal Mangekyou Sharingan")eternal()
				if("Triple Windmill")triplewindmill()
				if("Peregrine Falcon Drop")falcondrop()
				if("Amaterasu")amaterassu()
				if("Tsukiyomi")mangekyou()
				if("Dragon Flames Jutsu")dragonflames()
				if("Great Dragon Flames")greatdragonflames()
				if("Distort")spacetime()
				if("Izanagi")izanagi()
				//
				if("Shadow Clone Combo")shadowclonecombo()
				if("Sexy Jutsu")sexy()
				if("Fire Dragon Flame Blast")firedragonflameblast()
				if("Lightning Blade")raikiri()
				//
				if("Rashoumon")rashoumon()
				if("Striking Shadow Snake")shadowsnake()
				if("Shuriken Barrage")shurikenbarrage()
				if("Death Viewing Technique")deathviewing()
				if("Massacre Shadow Snakes")massacresnakes()
				//
				if("Multiple Attacks")multiattack()
				//
				if("Golden Spider Kunai")spiderkunai()
				if("Spider Sticking Spit")spiderspit()
				if("Golden Spider Spike")spiderspikes()
				if("Spider Cocoon")spidercocoon()
				if("Spider War Bow")spiderbow()
				if("Rain Of Spiders")rainofspiders()
				//
				if("Sand Clone Jutsu")sandclone()
				if("Wind Sword")windsword()
				if("Wind Pressure Blast")windpressureblast()
				if("Violent Wind Palm")violentwindpalm()
				//
				if("Air Blast")airblast()
				if("Splicing Sound Wave")zankuuha()
				if("Vibrating Sound Drill")vibratingsounddrill()
				if("Chakra Absorption")chakraabsorb()
				if("Chakra Barrier")chakrabarrier()
				if("Super Sonic Splicing Wave")superzankuuha()
				//
				if("Iron Sand Spikes")ironspikes()
				if("Iron Sand Rain")ironrain()
				if("Iron Sand Control")ironcontrol()
				if("Iron Dissolve")irondissolve()
				if("Iron Sand World")ironworld()
				if("Iron Sand Spear")ironspear()
				if("Iron Shield")ironshield()
				//
				if("Curse Seal")curseseal()
				if("Curse Bite")cursebite()
				//items
				if("20 Pack Weaponry")twentypack()
				if("50 Pack Weaponry")fiftypack()
				if("100 Pack Weaponry")hundredpack()
				if("250 Pack Weaponry")twofiftypack()
				if("500 Pack Weaponry")fivehundredpack()
				if("Blood Pill")bloodpill()
				if("Chakra Control Pill")ccpill()
				if("Chakra Pill")chakrapill()
				if("Hero's Water")heroswater()
				if("Smoke Bomb")smokebombthrow()
				if("Gas Bomb")gasbombthrow()
				if("Fire Bomb")firebombthrow()
				if("Bee Killing Blaze Bomb")blazebombthrow()
				if("Heaven Scroll")heavenearthscroll()
				if("Earth Scroll")heavenearthscroll()
				if("Radio")radio()
client/var/byakrange=12
var/tmp/radar_ignoreNPC=0
client
	var/tmp/obj/radar/grid/rgrid=new
	proc/addbyakugan()
		if(!(rgrid in screen))screen+=rgrid
		rgrid.screen_loc = "[2],[2]\to [4],[4]"
	proc/removebyakugan()
		if(rgrid in screen)screen -= rgrid
		for(var/obj/byakugan/M in screen)del M
		for(var/obj/radar/blit/M in screen)del M
	proc/byakuganupdate()
		var/list/reusables = list()
		var/list/mobs
		while(src && rgrid && (rgrid in screen))
			for(var/obj/radar/blit/O in screen)
				reusables += O
				screen -= O
			mobs=orange(byakrange,mob)
			for(var/mob/M in mobs)
				if(M.skillhidemast>=3&&M.cloaking||M.clone) continue
				var/obj/radar/blit/O = locate(/obj/radar/blit/) in reusables
				if(!O)O=new
				else reusables -= O
				O.icon_state=""
				switch(M.village)
					if("Leaf")O.icon_state="leaf"
					if("Cloud")O.icon_state="cloud"
					if("Sand")O.icon_state="sand"
					if("Sound")O.icon_state="sound"
				if(M.isanimal)O.icon_state="animal"
				var/scale=96/(byakrange*64)
				var/px=(mob.x+byakrange-M.x)*32*scale
				var/py=(mob.y+byakrange-M.y)*32*scale
				O.screen_loc="[4-round(px/32)]:[-(px%32)+31],\
				[4-round(py/32)]:[-(py%32)+34]"
				screen+=O
				sleep()
			sleep(5)
	proc/sharinganupdate()
		var/list/reusables = list()
		var/list/mobs
		while(src && rgrid && (rgrid in screen))
			for(var/obj/radar/blit/O in screen)
				reusables += O
				screen -= O
			mobs=orange(8,mob)
			for(var/mob/M in mobs)
				if(M.skillhidemast>=3&&M.cloaking||M.clone) continue
				var/obj/radar/blit/O = locate(/obj/radar/blit/) in reusables
				if(!O)O=new
				else reusables -= O
				O.icon_state=""
				switch(M.village)
					if("Leaf")O.icon_state="leaf"
					if("Sand")O.icon_state="sand"
					if("Sound")O.icon_state="sound"
				if(M.clone)
					del O
					goto skip
				var/scale=96/512
				var/px=(mob.x+8-M.x)*32*scale
				var/py=(mob.y+8-M.y)*32*scale
				O.screen_loc="[4-round(px/32)]:[-(px%32)+31],\
				[4-round(py/32)]:[-(py%32)+34]"
				screen+=O
				sleep()
				skip
			sleep(5)
obj/radar
	Write()return 0
	grid
	blit
		icon='radar.dmi'
		layer=180
