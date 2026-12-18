mob/cattemp
	rundelay=0
	icon='cat.dmi'
	New()
		..()
		spawn(4)del src
obj/items
	icon_state=""
	Lost_Cat
		icon='cat.dmi'
		verb
			Let_Free()
				switch(alert(usr,"Are you sure you want to let the cat go?","","Yes","No"))
					if("Yes")
						usr<<"You let the cat go. The cat zoomed past as soon as you loosen your grip."
						var/T=new/mob/cattemp(usr.loc)
						T:stepup(8)
						T:stepup(8)
						del src
	Empty_Water_Container
		icon='items.dmi'
		icon_state="Empty Water Container"
	Half_Full_Water_Container
		icon='items.dmi'
		icon_state="Half Full Water Container"
	Captured_Boar
		icon='items.dmi'
		icon_state="Captured Boar"
	Full_Water_Container
		icon='items.dmi'
		icon_state="Full Water Container"
	Babysitting_Mission_Proof
		icon='items.dmi'
		icon_state="Mission Proof"
	Burned_Bee_Nest
		icon='items.dmi'
		icon_state="Bee Nest"
	Paint
		icon='items.dmi'
		icon_state="Paint"
	Paint2
		name="Paint"
		icon='items.dmi'
		icon_state="Paint"
	One_Use_Tracker
		icon='items.dmi'
		icon_state="One Use Tracker"
		var/G=null
		verb
			Use()
				if(G==null)usr<<"<b>You need to set a target first."
				for(var/mob/player/M in world)
					if(M==G)
						var/F=new/obj/chakratarget(loc)
						var/image/I=image('chakratarget.dmi',F)
						usr<<I
						walk_towards(F,locate(M.x,M.y,z))
						del src
						break
			Set_Tracker()
				var/list/choose=list()
				for(var/mob/player/M in world)if(M.client)choose.Add(M)
				var/cancel="Cancel"
				choose+=cancel
				var/mob/M=input("Who do you want to set your tracker to track?") as null|anything in choose
				if(M=="Cancel")return
				G=M
				alert(usr,"You have set your tracker to [M].")
			Destroy()del src
	Tracker
		icon='items.dmi'
		icon_state="Tracker"
		var/G=null
		verb
			Use()
				if(G==null)usr<<"<b>You need to set a target first."
				for(var/mob/player/M in world)
					if(M==G)
						var/F=new/obj/chakratarget(loc)
						var/image/I=image('chakratarget.dmi',F)
						usr<<I
						walk_towards(F,locate(M.x,M.y,z))
						if(prob(10))
							usr<<"<b>Your tracker ran out of juice!"
							del src
						break
			Set_Tracker()
				var/list/choose=list()
				for(var/mob/player/M in world)if(M.client)choose.Add(M)
				var/cancel="Cancel"
				choose+=cancel
				var/mob/M=input("Who do you want to set your tracker to track?") as null|anything in choose
				if(M=="Cancel")return
				G=M
				alert(usr,"You have set your tracker to [M].")
			Destroy()del src
	Secret_Scroll_I
		icon='items.dmi'
		icon_state="Secret Scroll I"
		verb
			Use()
				if(usr.shadowclone<100)
					usr<<output("<b><font color=lime>You have learned Shadow Clone Jutsu!","infobox")
					new/obj/jutsu/Shadow_Clone_Jutsu(usr)
					usr.shadowclone=100
				else usr<<output("<b><font color=silver>The scroll disappears. Nothing happened.","infobox")
				var/list/K=list()
				for(var/obj/Spawn_Point/scroll1spawn/M in world)K+=M
				var/S=pick(K)
				loc=S:loc
				var/D=0
				for(var/obj/items/Secret_Scroll_I/M in world)D++
				if(D>=3)del src
			Drop()
				loc=locate(usr.x,usr.y,usr.z)
			Pick_Up()
				set src in oview(1)
				loc=usr
				usr<<output("You picked up a [src].","infobox")
	Secret_Scroll_IV
		icon='items.dmi'
		icon_state="Secret Scroll IV"
		verb
			Use()
				usr<<output("<b><font color=lime>You have learned Lightning Blade!","infobox")
				new/obj/jutsu/leafnon/Lightning_Blade(usr)
				del src
			Drop()
				loc=locate(usr.x,usr.y,usr.z)
			Pick_Up()
				set src in oview(1)
				loc=usr
				usr<<output("You picked up a [src].","infobox")

	Secret_Scroll_III
		icon='items.dmi'
		icon_state="Secret Scroll III"
		verb
			Use()
				usr<<output("<b><font color=lime>You have learned Storm Release Parayising Field Jutsu!","infobox")
				new/obj/jutsu/blacklightning/Storm_Release_Parayising_Field(src)
				del src
			Drop()
				loc=locate(usr.x,usr.y,usr.z)
			Pick_Up()
				set src in oview(1)
				loc=usr
				usr<<output("You picked up a [src].","infobox")
	Secret_Scroll_II
		icon='items.dmi'
		icon_state="Secret Scroll II"
		verb
			Use()
				usr<<output("<b><font color=lime>You have learned Rasengan!","infobox")
				new/obj/jutsu/Rasengan(usr)
				del src
			Drop()
				loc=locate(usr.x,usr.y,usr.z)
			Pick_Up()
				set src in oview(1)
				loc=usr
				usr<<output("You picked up a [src].","infobox")
	Coordinates
		icon='items.dmi'
		icon_state="Coordinates"
		Click()usr<<output("<b>Up the waterfall in the valley of the end, there is a dirt patch under a tree. From the patch, wander 6 steps south and 4 steps east. Halt for five and down the cave you shall be.","infobox")
	Escaper
		icon='items.dmi'
		icon_state="Escaper"
		Click()
			if(usr.weedpick<30)
				switch(alert(usr,"Would you like to escape from the hideout? You will fail the mission.","","Yes","No"))
					if("Yes")
						usr.missionfail("Missing-Nin Hideout","A")
						usr.z=2
						del src
			else
				usr.z=2
				del src
	equippable
		Face_Mask
			icon='Face Mask.dmi'
			armor="mask"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="mask")
							O.equipped=0
							invisibility=2
							O.suffix=""
						if(equ)usr.mask=0
						else
							usr.mask=/obj/facemask
							equipped=1
							suffix="Equipped - auto hide mastery(1)"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Shinobi_Headband
			icon='Shinobi Headband.dmi'
			armor="headband"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="headband")
							O.equipped=0
							invisibility=2
							O.suffix=""
						if(equ)usr.headband=0
						else
							usr.headband=usr.hstyle
							equipped=1
							suffix="Equipped - defense(2 damage) critical guard(20%)"
						usr.overlay()
			Click()Use()
			verb
				Change_Style()
					switch(input("Where do you want to wrap your shinobi headband around?")in list("Forehead(Under)","Forehead(Over)","Forehead(Sideways)","Left Arm","Right Arm","Right Leg","Waist"))
						if("Forehead(Under)")usr.headband=/obj/headband
						if("Forehead(Over)")usr.headband=/obj/headbando
						if("Forehead(Sideways)")usr.headband=/obj/headbandss
						if("Left Arm")usr.headband=/obj/headbandla
						if("Right Arm")usr.headband=/obj/headbandra
						//if("Right Leg")usr.headband=/obj/headbandrl
						if("Right Leg")usr.headband=/obj/headbandrl
						if("Waist")usr.headband=/obj/headbandws
					usr.hstyle=usr.headband
					usr.overlay()
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Black_Shinobi_Headband
			icon='Black Shinobi Headband.dmi'
			armor="headband"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="headband")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.headband=0
						else
							usr.headband=/obj/blackheadband
							equipped=1
							suffix="Equipped - defense(3 damage) critical guard(20%)"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Combat_Helmet
			icon='Combat Helmet.dmi'
			armor="headgear"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="headgear")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.headgear=0
						else
							usr.headgear=/obj/combathelmet
							equipped=1
							suffix="Equipped - defense(5 damage) critical guard(100%)"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Straw_Hat
			icon='Straw Hat.dmi'
			armor="headgear"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="headgear")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.headgear=0
						else
							usr.headgear=/obj/strawhat
							equipped=1
							suffix="Equipped - None"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Half_Helmet
			icon='Half Helmet.dmi'
			armor="headgear"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="headgear")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.headgear=0
						else
							usr.headgear=/obj/halfhelmet
							equipped=1
							suffix="Equipped - None"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Cloth_Mask
			icon='Cloth Mask.dmi'
			armor="headgear"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="headgear")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.headgear=0
						else
							usr.headgear=/obj/clothmask
							equipped=1
							suffix="Equipped - Can run in sandstorm"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Merchants_Hat
			name="Merchant's Hat"
			icon='Merchants Hat.dmi'
			armor="headgear"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="headgear")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.headgear=0
						else
							usr.headgear=/obj/merchantshat
							equipped=1
							suffix="Equipped"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Serpent_Belt
			icon='Serpent Belt.dmi'
			icon_state="inv"
			armor="belt"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="belt")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.belt=0
						else
							usr.belt=/obj/serpentbelt
							equipped=1
							suffix="Equipped - Reduce weapon cooldown penalties(50%)"
						usr.overlay()
			Click()Use()
		Waist_Scarf
			icon='Waist Scarf.dmi'
			icon_state="inv"
			armor="belt"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="belt")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.belt=0
						else
							usr.belt=/obj/waistscarf
							equipped=1
							suffix="Equipped"
						usr.overlay()
			Click()Use()
			verb
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
		Boxing_Gloves
			icon='Boxing Gloves.dmi'
			icon_state="inv"
			armor="weapon"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						usr.wdmg=0
						for(var/obj/items/O in usr.contents)if(O.armor=="weapon")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)
							usr.weaponsh=0
							usr.weapon=0
						else
							usr.weapon=/obj/boxinggloves
							usr.weaponsh=/obj/boxinggloves
							equipped=1
							suffix="Equipped - normal attack damage(-50%) melee defense(+25%)"
						usr.overlay()
			Click()Use()
			verb
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
		Handheld_Kunai
			icon='Handheld Kunai.dmi'
			icon_state="inv"
			armor="weapon"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						usr.wdmg=0
						for(var/obj/items/O in usr.contents)if(O.armor=="weapon")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)
							usr.weaponsh=0
							usr.weapon=0
						else
							usr.weapon=/obj/kunaiweap
							usr.weaponsh=/obj/kunaiweap
							equipped=1
							suffix="Equipped - melee damage(+3 damage) handseal speed(-25%)"
							usr.wdmg=3
						usr.overlay()
			Click()Use()
			verb
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
		Bone_Sword
			icon='bonesword.dmi'
			icon_state="inv"
			armor="weapon"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						usr.wdmg=0
						for(var/obj/items/O in usr.contents)if(O.armor=="weapon")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)
							usr.weaponsh=0
							usr.weapon=0
						else
							usr.weapon=/obj/bonesword
							usr.weaponsh=/obj/boneswordsh
							equipped=1
							suffix="Equipped - melee damage(+8 damage) handseal speed(-25%)"
							usr.wdmg=8
						usr.overlay()
			Click()Use()
			verb
				Pick_Up()
					set src in oview(1)
					if(usr.clan=="Kaguya")
						loc=usr
						usr<<output("You picked up a [src].","infobox")
		Katana
			icon='katana.dmi'
			icon_state="inv"
			armor="weapon"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						usr.wdmg=0
						for(var/obj/items/O in usr.contents)if(O.armor=="weapon")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)
							usr.weaponsh=0
							usr.weapon=0
						else
							usr.weapon=/obj/katana
							usr.weaponsh=/obj/katanash
							equipped=1
							suffix="Equipped - melee damage(+14 damage) handseal speed(-25%)"
							usr.wdmg=14
						usr.overlay()
			Click()Use()
			verb
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
		Sand_Gourd
			icon='Sand Gourd.dmi'
			icon_state="inv"
			armor="weapon"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="weapon")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.weapon=0
						else
							usr.weapon=/obj/gourd
							equipped=1
							suffix="Equipped - multiplier change(power->strength) melee damage(+4 damage) melee cooldown(+30%) melee defense pierce(50%)"
							usr.powexp+=0.50
						usr.overlay()
			Click()Use()
			verb
				Pick_Up()
					set src in oview(1)
					if(usr.clan=="Sand")
						loc=usr
						usr<<output("You picked up a [src].","infobox")
		Chakra_Blade
			icon='Chakra Blade.dmi'
			icon_state="inv"
			armor="weapon"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						usr.wdmg=0
						for(var/obj/items/O in usr.contents)if(O.armor=="weapon")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)
							usr.weaponsh=0
							usr.weapon=0
						else
							usr.weapon=/obj/chakrablade
							usr.weaponsh=/obj/chakrabladesh
							equipped=1
							suffix="Equipped - melee damage(+100 damage) multiplier change(power->strength) handseal speed(-25%)"
							usr.wdmg=100
							usr.powexp+=0.50
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Blue_Shinobi_Shirt
			icon='Leaf Shinobi Shirt.dmi'
			armor="shirt"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="shirt"||O.armor=="fullbody")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.shirt=0
						else
							usr.fullbody=0
							usr.shirt=/obj/leafunderup
							equipped=1
							suffix="Equipped - avoidability(+10%)"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Bandages
			icon='Bandages.dmi'
			armor="special"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="special")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.shirt=0
						else
							usr.fullbody=0
							usr.shirt=/obj/bandages
							equipped=1
							suffix="Equipped - +100% regen rate when critical"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Beige_Jacket
			icon='Beige Jacket.dmi'
			armor="shirt"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="shirt"||O.armor=="fullbody")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.shirt=0
						else
							usr.fullbody=0
							usr.shirt=/obj/beigejacket
							equipped=1
							suffix="Equipped - auto empty palm mastery(Hyuugas)"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Blue_Pants
			icon='Pants Blue.dmi'
			armor="pant"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="pant"||O.armor=="fullbody")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.pant=0
						else
							usr.fullbody=0
							usr.pant=/obj/pantsblue
							equipped=1
							suffix="Equipped"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Black_Cloak
			icon='Black Cloak.dmi'
			armor="cloak"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="cloak")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.cloak=0
						else
							usr.fullbody=0
							usr.cloak=/obj/blackcloak
							equipped=1
							suffix="Equipped - +1 body flicker steps"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Blue_Mist_Coat
			icon='Blue Mist Coat.dmi'
			armor="cloak"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="cloak")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.cloak=0
						else
							usr.fullbody=0
							usr.cloak=/obj/bluemistcoat
							equipped=1
							suffix="Equipped - Fire element protection(50%)"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Black_Pants
			icon='Pants Black.dmi'
			armor="pant"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="pant"||O.armor=="fullbody")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.pant=0
						else
							usr.fullbody=0
							usr.pant=/obj/pantsblack
							equipped=1
							suffix="Equipped"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Black_Shorts
			icon='Black Shorts.dmi'
			armor="pant"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="pant"||O.armor=="fullbody")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.pant=0
						else
							usr.fullbody=0
							usr.pant=/obj/blackshorts
							equipped=1
							suffix="Equipped"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Green_Pants
			icon='Pants Green.dmi'
			armor="pant"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="pant"||O.armor=="fullbody")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.pant=0
						else
							usr.fullbody=0
							usr.pant=/obj/pantsgreen
							equipped=1
							suffix="Equipped"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Orange_Pants
			icon='Pants Orange.dmi'
			armor="pant"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="pant"||O.armor=="fullbody")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.pant=0
						else
							usr.fullbody=0
							usr.pant=/obj/pantsorange
							equipped=1
							suffix="Equipped"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Grey_Pants
			icon='Pants Grey.dmi'
			armor="pant"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="pant")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.pant=0
						else
							usr.pant=/obj/pantsgrey
							equipped=1
							suffix="Equipped"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		White_Pants
			icon='Pants White.dmi'
			icon_state=""
			armor="pant"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="pant")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.pant=0
						else
							usr.pant=/obj/pantswhite
							equipped=1
							suffix="Equipped"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Leaf_Flak_Jacket
			icon='Leaf Flak Jacket.dmi'
			icon_state=""
			armor="armor"
			proc
				Use()
					if(usr)
						if(usr.henge||usr.village=="Sound"||usr.village=="Sand"||usr.village=="Cloud")return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="armor"||O.armor=="fullbody"&&usr.fullbody==/obj/bloodexilearmor)
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.armor=0
						else
							if(usr.fullbody==/obj/bloodexilearmor)usr.fullbody=0
							usr.armor=/obj/leafjacket
							equipped=1
							suffix="Equipped - damage defense(10%)"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Cloud_Flak_Jacket
			icon='Cloud Flak Jacket.dmi'
			icon_state=""
			armor="armor"
			proc
				Use()
					if(usr)
						if(usr.henge||usr.village=="Sound"||usr.village=="Sand"||usr.village=="Leaf")return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="armor"||O.armor=="fullbody"&&usr.fullbody==/obj/bloodexilearmor)
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.armor=0
						else
							if(usr.fullbody==/obj/bloodexilearmor)usr.fullbody=0
							usr.armor=/obj/cloudjacket
							equipped=1
							suffix="Equipped - damage defense(10%)"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Combat_Armor
			icon='Combat Armor.dmi'
			icon_state=""
			armor="armor"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="armor"||O.armor=="fullbody"&&usr.fullbody==/obj/bloodexilearmor)
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.armor=0
						else
							if(usr.fullbody==/obj/bloodexilearmor)usr.fullbody=0
							usr.armor=/obj/combatarmor
							equipped=1
							suffix="Equipped - damage defense(10%) damage defense(10 damage)"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Sand_Flak_Jacket
			icon='Sand Flak Jacket.dmi'
			icon_state=""
			armor="armor"
			proc
				Use()
					if(usr)
						if(usr.henge||usr.village=="Sound"||usr.village=="Leaf"||usr.village=="Cloud")return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="armor"||O.armor=="fullbody"&&usr.fullbody==/obj/bloodexilearmor)
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.armor=0
						else
							if(usr.fullbody==/obj/bloodexilearmor)usr.fullbody=0
							usr.armor=/obj/sandjacket
							equipped=1
							suffix="Equipped - damage defense(10%)"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Sound_Flak_Jacket
			icon='Sound Flak Jacket.dmi'
			icon_state=""
			armor="armor"
			proc
				Use()
					if(usr)
						if(usr.henge||usr.village=="Leaf"||usr.village=="Sand"||usr.village=="Cloud")return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="armor"||O.armor=="fullbody"&&usr.fullbody==/obj/bloodexilearmor)
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.armor=0
						else
							if(usr.fullbody==/obj/bloodexilearmor)usr.fullbody=0
							usr.armor=/obj/soundjacket
							equipped=1
							suffix="Equipped - damage defense(10%)"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Stealth_Suit
			icon='Stealth Suit.dmi'
			armor="fullbody"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="fullbody"||O.armor=="shirt"||O.armor=="pant")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)
							usr.invisibility=2
							usr.fullbody=0
							usr.shirt=0
							usr.pant=0
						else
							usr.shirt=0
							usr.pant=0
							usr.fullbody=/obj/stealthsuit
							equipped=1
							suffix="Equipped - auto hide mastery(2) invisible running, can run while hiding"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Mist_Demon_Suit
			icon='Mist Demon Suit.dmi'
			armor="fullbody"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="fullbody"||O.armor=="shirt"||O.armor=="pant")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)
							usr.fullbody=0
							usr.shirt=0
							usr.pant=0
						else
							usr.shirt=0
							usr.pant=0
							usr.fullbody=/obj/mistdemonsuit
							equipped=1
							suffix="Equipped - damage increase(10%) can run on water"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Green_Jump_Suit
			icon='Green Jump Suit.dmi'
			armor="fullbody"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="fullbody"||O.armor=="shirt"||O.armor=="pant")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)
							usr.fullbody=0
							usr.shirt=0
							usr.pant=0
						else
							usr.shirt=0
							usr.pant=0
							usr.fullbody=/obj/greenjumpsuit
							equipped=1
							suffix="Equipped - unarmed damage increase(10) unarmed cooldown decreate(0.4 second)"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Blood_Exile_Armor
			//icon='Blood Exile Armor.dmi'
			armor="fullbody"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="fullbody"||O.armor=="shirt"||O.armor=="pant"||O.armor=="armor")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)
							usr.fullbody=0
							usr.shirt=0
							usr.pant=0
							usr.armor=0
						else
							usr.shirt=0
							usr.pant=0
							usr.armor=0
							usr.fullbody=/obj/bloodexilearmor
							equipped=1
							suffix="Equipped - damage increase(10%) damage defense(33%) damage defense(15 damage) "
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Hokage_Hat
			icon='Hokage Hat.dmi'
			armor="headgear"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="headgear")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.headgear=0
						else
							usr.headgear=/obj/hokagehat
							equipped=1
							suffix="Equipped - chakra cost reduction(50%) OHKO protection(100%)"
						usr.overlay()
			Click()Use()
		Raikage_Hat
			icon='Raikage Hat.dmi'
			armor="headgear"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="headgear")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.headgear=0
						else
							usr.headgear=/obj/raikagehat
							equipped=1
							suffix="Equipped - chakra cost reduction(50%) OHKO protection(100%)"
						usr.overlay()
			Click()Use()
		Kazekage_Hat
			icon='Kazekage Hat.dmi'
			armor="headgear"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="headgear")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.headgear=0
						else
							usr.headgear=/obj/kazekagehat
							equipped=1
							suffix="Equipped - chakra cost reduction(50%) OHKO protection(100%)"
						usr.overlay()
			Click()Use()
		Hokage_Suit
			icon='Hokage Suit.dmi'
			armor="fullbody"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="fullbody"||O.armor=="shirt"||O.armor=="pant")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)
							usr.fullbody=0
							usr.shirt=0
							usr.pant=0
						else
							usr.shirt=0
							usr.pant=0
							usr.fullbody=/obj/hokagesuit
							equipped=1
							suffix="Equipped - damage increase(25%) damage defense(50%)"
						usr.overlay()
			Click()Use()
		Raikage_Suit
			icon='Raikage Suit.dmi'
			armor="fullbody"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="fullbody"||O.armor=="shirt"||O.armor=="pant")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)
							usr.fullbody=0
							usr.shirt=0
							usr.pant=0
						else
							usr.shirt=0
							usr.pant=0
							usr.fullbody=/obj/raikagesuit
							equipped=1
							suffix="Equipped - damage increase(25%) damage defense(50%)"
						usr.overlay()
			Click()Use()
		Kazekage_Suit
			icon='Kazekage Suit.dmi'
			armor="fullbody"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="fullbody"||O.armor=="shirt"||O.armor=="pant")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)
							usr.fullbody=0
							usr.shirt=0
							usr.pant=0
						else
							usr.shirt=0
							usr.pant=0
							usr.fullbody=/obj/kazekagesuit
							equipped=1
							suffix="Equipped - damage increase(25%) damage defense(50%)"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Sound_Leader_Suit
			icon='Sound Leader Suit.dmi'
			armor="fullbody"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="fullbody"||O.armor=="shirt"||O.armor=="pant")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)
							usr.fullbody=0
							usr.shirt=0
							usr.pant=0
						else
							usr.shirt=0
							usr.pant=0
							usr.fullbody=/obj/soundleadersuit
							equipped=1
							suffix="Equipped - damage increase(25%) damage defense(50%) OHKO protection(100%) regeneration boost(300%)"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Akatsuki_Suit
			icon='Akatsuki Suit.dmi'
			armor="fullbody"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="fullbody"||O.armor=="shirt"||O.armor=="pant")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)
							usr.fullbody=0
							usr.shirt=0
							usr.pant=0
						else
							usr.shirt=0
							usr.pant=0
							usr.fullbody=/obj/akatsukisuit
							equipped=1
							suffix="Equipped - damage increase(20%) damage defense(20%) enables advanced hiding outside of primary villages"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")

		Glasses
			icon='Glasses.dmi'
			armor="headgear"
			icon_state="inv"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="headgear")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.headgear=0
						else
							usr.headgear=/obj/glasses
							equipped=1
							suffix="Equipped - accuracy boost(100%) when hit chance is below 60%"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Sunglasses
			icon='Sunglasses.dmi'
			armor="headgear"
			icon_state="inv"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="headgear")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.headgear=0
						else
							usr.headgear=/obj/sunglasses
							equipped=1
							suffix="Equipped - genjutsu protection(50%) immunity from death viewing"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Shoes
			icon='Shoes.dmi'
			icon_state=""
			armor="shoes"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="shoes")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.shoes=0
						else
							usr.shoes=/obj/shoes
							equipped=1
							suffix="Equipped"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Black_Shirt
			icon='Shirt Black.dmi'
			armor="shirt"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="shirt"||O.armor=="fullbody")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.shirt=0
						else
							usr.fullbody=0
							usr.shirt=/obj/shirtblack
							equipped=1
							suffix="Equipped"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Green_Shirt
			icon='Shirt Green.dmi'
			armor="shirt"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="shirt"||O.armor=="fullbody")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.shirt=0
						else
							usr.fullbody=0
							usr.shirt=/obj/shirtgreen
							equipped=1
							suffix="Equipped"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Blue_Shirt
			icon='Shirt Blue.dmi'
			armor="shirt"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="shirt"||O.armor=="fullbody")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.shirt=0
						else
							usr.fullbody=0
							usr.shirt=/obj/shirtblue
							equipped=1
							suffix="Equipped"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Uchiha_Shirt
			icon='Uchiha Shirt.dmi'
			armor="shirt"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="shirt"||O.armor=="fullbody")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.shirt=0
						else
							usr.fullbody=0
							usr.shirt=/obj/uchihashirt
							equipped=1
							suffix="Equipped - longer flames(1.5 second)"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Narutos_Jacket
			name="Naruto's Jacket"
			icon='Narutos Jacket.dmi'
			armor="shirt"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="shirt"||O.armor=="fullbody")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.shirt=0
						else
							usr.fullbody=0
							usr.shirt=/obj/narutosjacket
							equipped=1
							suffix="Equipped - normal attack damage boost(25%) ineffective hide"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Grey_Shirt
			icon='Shirt Grey.dmi'
			armor="shirt"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="shirt"||O.armor=="fullbody")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.shirt=0
						else
							usr.fullbody=0
							usr.shirt=/obj/shirtgrey
							equipped=1
							suffix="Equipped"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Orange_Shirt
			icon='Shirt Orange.dmi'
			armor="shirt"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="shirt"||O.armor=="fullbody")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.shirt=0
						else
							usr.fullbody=0
							usr.shirt=/obj/shirtorange
							equipped=1
							suffix="Equipped"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Red_Shirt
			icon='Shirt Red.dmi'
			armor="shirt"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="shirt"||O.armor=="fullbody")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.shirt=0
						else
							usr.fullbody=0
							usr.shirt=/obj/shirtred
							equipped=1
							suffix="Equipped"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		Tan_Shirt
			icon='Shirt Tan.dmi'
			armor="shirt"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="shirt"||O.armor=="fullbody")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.shirt=0
						else
							usr.fullbody=0
							usr.shirt=/obj/shirttan
							equipped=1
							suffix="Equipped"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
		White_Shirt
			icon='Shirt White.dmi'
			armor="shirt"
			proc
				Use()
					if(usr)
						if(usr.henge)return
						var/equ=equipped
						for(var/obj/items/O in usr.contents)if(O.armor=="shirt"||O.armor=="fullbody")
							O.equipped=0
							usr.invisibility=2
							O.suffix=""
						if(equ)usr.shirt=0
						else
							usr.fullbody=0
							usr.shirt=/obj/shirtwhite
							equipped=1
							suffix="Equipped"
						usr.overlay()
			Click()Use()
			verb
				Drop()
					if(equipped==1)usr<<output("You must unequip this first.","infobox")
					else loc=locate(usr.x,usr.y,usr.z)
				Pick_Up()
					set src in oview(1)
					loc=usr
					usr<<output("You picked up a [src].","infobox")
obj
	shoes
		layer=MOB_LAYER+2
		icon='Shoes.dmi'
	headband
		layer=MOB_LAYER+2
		icon='Shinobi Headband.dmi'
	facemask
		layer=MOB_LAYER+1
		icon='Face Mask.dmi'
	glasses
		layer=MOB_LAYER+3
		icon='Glasses.dmi'
	combathelmet
		layer=MOB_LAYER+8
		icon='Combat Helmet.dmi'
	strawhat
		layer=MOB_LAYER+8
		icon='Straw Hat.dmi'
	hokagehat
		layer=MOB_LAYER+8
		icon='Hokage Hat.dmi'
	raikagehat
		layer=MOB_LAYER+8
		icon='Raikage Hat.dmi'
	clothmask
		layer=MOB_LAYER+8
		icon='Cloth Mask.dmi'
	halfhelmet
		layer=MOB_LAYER+8
		icon='Half Helmet.dmi'
	kazekagehat
		layer=MOB_LAYER+8
		icon='Kazekage Hat.dmi'
	merchantshat
		layer=MOB_LAYER+8
		icon='Merchants Hat.dmi'
	sunglasses
		layer=MOB_LAYER+3
		icon='Sunglasses.dmi'
	bonesword
		layer=MOB_LAYER+6
		icon='bonesword.dmi'
	boneswordsh
		layer=MOB_LAYER+6
		icon='boneswordsh.dmi'
	katana
		layer=MOB_LAYER+6
		icon='katana.dmi'
	katanash
		layer=MOB_LAYER+6
		icon='katanash.dmi'
	stealthsuit
		layer=MOB_LAYER+1
		icon='Stealth Suit.dmi'
	gourd
		layer=MOB_LAYER
		icon='Sand Gourd.dmi'
	gourdov
		layer=MOB_LAYER+5
		icon='Sand Gourd Overlay.dmi'
	chakrablade
		layer=MOB_LAYER+6
		icon='Chakra Blade.dmi'
	chakrabladesh
		layer=MOB_LAYER+6
		icon='Chakra Bladesh.dmi'
	leafjacket
		layer=MOB_LAYER+3
		icon='Leaf Flak Jacket.dmi'
	cloudjacket
		layer=MOB_LAYER+3
		icon='Cloud Flak Jacket.dmi'
	soundjacket
		layer=MOB_LAYER+3
		icon='Sound Flak Jacket.dmi'
	sandjacket
		layer=MOB_LAYER+3
		icon='Sand Flak Jacket.dmi'
	leafunderup
		layer=MOB_LAYER+1
		icon='Leaf Shinobi Shirt.dmi'
	shirtblack
		layer=MOB_LAYER+1
		icon='Shirt Black.dmi'
	shirtorange
		layer=MOB_LAYER+1
		icon='Shirt Orange.dmi'
	shirtgrey
		layer=MOB_LAYER+1
		icon='Shirt Grey.dmi'
	shirtblue
		layer=MOB_LAYER+1
		icon='Shirt Blue.dmi'
	beigejacket
		layer=MOB_LAYER+1
		icon='Beige Jacket.dmi'
	bandages
		layer=MOB_LAYER+1
		icon='Bandages.dmi'
	shirtgreen
		layer=MOB_LAYER+1
		icon='Shirt Green.dmi'
	shirtred
		layer=MOB_LAYER+1
		icon='Shirt Red.dmi'
	shirttan
		layer=MOB_LAYER+1
		icon='Shirt Tan.dmi'
	serpentbelt
		layer=MOB_LAYER+6
		icon='Serpent Belt.dmi'
	waistscarf
		layer=MOB_LAYER+6
		icon='Waist Scarf.dmi'
	shirtwhite
		layer=MOB_LAYER+1
		icon='Shirt White.dmi'
	pantsblue
		layer=MOB_LAYER+1
		icon='Pants Blue.dmi'
	pantsorange
		layer=MOB_LAYER+1
		icon='Pants Orange.dmi'
	pantswhite
		layer=MOB_LAYER+1
		icon='Pants White.dmi'
	pantsgrey
		layer=MOB_LAYER+1
		icon='Pants Grey.dmi'
	blackshorts
		layer=MOB_LAYER+1
		icon='Black Shorts.dmi'
	pantsgreen
		layer=MOB_LAYER+1
		icon='Pants Green.dmi'
	pantsblack
		layer=MOB_LAYER+1
		icon='Pants Black.dmi'
	akatsukisuit
		layer=MOB_LAYER+1
		icon='Akatsuki Suit.dmi'
	hokagesuit
		layer=MOB_LAYER+3
		icon='Hokage Suit.dmi'
	raikagesuit
		layer=MOB_LAYER+3
		icon='Raikage Suit.dmi'
	blackcloak
		layer=MOB_LAYER+5
		icon='Black Cloak.dmi'
	bluemistcoat
		layer=MOB_LAYER+5
		icon='Blue Mist Coat.dmi'
	kazekagesuit
		layer=MOB_LAYER+3
		icon='Kazekage Suit.dmi'
	soundleadersuit
		layer=MOB_LAYER+1
		icon='Sound Leader Suit.dmi'
	kunaiweap
		layer=MOB_LAYER+6
		icon='Handheld Kunai.dmi'
	boxinggloves
		layer=MOB_LAYER+6
		icon='Boxing Gloves.dmi'
	bloodexilearmor
		layer=MOB_LAYER+1
		//icon='Shirt White.dmi'
	mistdemonsuit
		layer=MOB_LAYER+1
		icon='Mist Demon Suit.dmi'
	greenjumpsuit
		layer=MOB_LAYER+1
		icon='Green Jump Suit.dmi'
	uchihashirt
		layer=MOB_LAYER+1
		icon='Uchiha Shirt.dmi'
	narutosjacket
		layer=MOB_LAYER+1
		icon='Narutos Jacket.dmi'
	combatarmor
		layer=MOB_LAYER+3
		icon='Combat Armor.dmi'
	headbando
		layer=MOB_LAYER+7
		icon='Shinobi Headband.dmi'
	headbandll
		layer=MOB_LAYER+4
		//icon='Left Leg Headband Style.dmi'
	headbandrl
		layer=MOB_LAYER+4
		icon='Right Leg Headband Style.dmi'
	headbandla
		layer=MOB_LAYER+4
		icon='Left Arm Headband Style.dmi'
	headbandra
		layer=MOB_LAYER+4
		icon='Right Arm Headband Style.dmi'
	headbandss
		layer=MOB_LAYER+7
		icon='Sideway Style Headband.dmi'
	blackheadband
		layer=MOB_LAYER+7
		icon='Black Shinobi Headband.dmi'
	headbandws
		layer=MOB_LAYER+4
		icon='Waist Style Headband.dmi'