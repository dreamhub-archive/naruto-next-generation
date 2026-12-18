obj/var/level="Level 1"
mob/var/tmp/transbusy=0
mob/var/tmp/transdelay=0
mob
	proc
		transformation()
			if(transdelay||transbusy||dead||paralysed||resting||swim||addled||imitated||imitation||caught||seals||busy)return
			prejutsu()
			handseals(5,35)
			if(!sealpass)return
			transdelay=1
			spawn(100)transdelay=0
			jutsulevelup(1,bodyflickl,2)
			var/BL=hengel
			hengel+=variable
			if(BL<100&&hengel>=200)src<<output("<font size=2><b><font color=lime>You have mastered Transformation jutsu! You are now harder to get reveiled and gained the ability to transform into trees!","infobox")
			transbusy=1
			var/list/choose = list()
			for(var/mob/M in oview(8))if(M.client||!M.npc||M.name=="Iruka")choose.Add(M)
			for(var/obj/deadbody/M in oview(8))choose.Add(M)
			var/tree="Tree"
			var/cancel="Cancel"
			choose+=cancel
			if(hengel>=200)choose+=tree
			var/mob/M=input("Who do you want to use this jutsu on?","") as null|anything in choose
			if(M=="Tree")
				spawn(10)transbusy=0
				new/obj/smoke(loc)
				henge=1
				savedoverlays=overlays.Copy()
				icon=null
				//icon_state=M.icon_state
				overlays=null
				overlays+=/obj/treeo/t1
				overlays+=/obj/treeo/t2
				overlays+=/obj/treeo/t3
				overlays+=/obj/treeo/t4
				overlays+=/obj/treeo/t5
				overlays+=/obj/treeo/t6
				overlays+=/obj/treeo/t7
				overlays+=/obj/treeo/t8
				overlays+=/obj/treeo/t9
				overlays+=/obj/treeo/t10
				overlays+=/obj/treeo/t11
				overlays+=/obj/treeo/t12
				overlays+=/obj/treeo/t13
				overlays+=/obj/treeo/t14
				overlays+=/obj/treeo/t15
				name="Tree"
			else
				var/O=0
				for(var/mob/G in oview(8))if(G==M)O=1
				for(var/obj/deadbody/G in oview(8))if(G==M)O=1
				spawn(10)transbusy=0
				if(M&&O)
					new/obj/smoke(loc)
					henge=1
					savedoverlays=overlays.Copy()
					icon=M.icon
					//icon_state=M.icon_state
					overlays=M.overlays
					name=M.name
					if(ismob(M))
						tmpvillage=M.village
						tmpstatus=M.status
						tmprank=M.rank
						tmpclan=M.clan
					if(intut==12)
						tj1=1
						if(tj1&&tj2&&tj3&&tj4)intut=13
		bodyflickertechnique()
			prejutsu()
			if(flicked||resting||paralysed||paralysed||dead||caught||seals||buttonjam||addled||swim||imitated||imitation||busy)return
			handseals(5,20,1)
			if(!sealpass)return
			jutsulevelup(1,bodyflickl,5)
			var/BL=bodyflickl
			bodyflickl+=variable
			if(BL<200&&bodyflickl>=200)src<<output("<font size=2><b><font color=lime>Your Body Flicker Jutsu level is now level 2! Its cooldown has decreased and the dash is now 5 squares!","infobox")
			if(BL<300&&bodyflickl>=300)src<<output("<font size=2><b><font color=lime>Your Body Flicker Jutsu level is now level 3! Its cooldown has decreased and the dash is now 6 squares!","infobox")
			if(BL<400&&bodyflickl>=400)src<<output("<font size=2><b><font color=lime>Your Body Flicker Jutsu level is now level 4! Its cooldown has decreased and the dash is now 7 squares!","infobox")
			if(BL<500&&bodyflickl>=500)src<<output("<font size=2><b><font color=lime>You have mastered Body Flicker Jutsu! Its cooldown has decreased and the dash is now 8 squares!","infobox")
			flicked=1
			for(var/obj/jutsu/Body_Flicker_Technique/M in src)M.overlays+='timer.dmi'
			var/sdelay=150
			var/dash=4
			if(bodyflickl>=200)
				sdelay-=20
				dash++
			if(bodyflickl>=300)
				dash++
				sdelay-=30
			if(bodyflickl>=400)
				dash++
				sdelay-=30
			if(bodyflickl>=500)
				dash++
				sdelay-=20
			if(cloak==/obj/blackcloak)dash++
			if(skillmoveplus)dash+=2
			stepup(dash)
			if(intut==12)
				tj2=1
				if(tj1&&tj2&&tj3&&tj4)intut=13
			spawn(sdelay)
				for(var/obj/jutsu/Body_Flicker_Technique/M in src)M.overlays-='timer.dmi'
				flicked=0
		substitution()
			prejutsu()
			if(substitution||paralysed||dead||caught||seals||buttonjam||addled||imitated||imitation||busy)return
			handseals(10,20,1)
			if(!sealpass)return
			jutsulevelup(2,subl,3)
			var/BL=subl
			subl+=variable
			if(BL<200&&subl>=200)src<<output("<font size=2><b><font color=lime>Your Substitution level is now level 2! Its cooldown has decreased!","infobox")
			if(BL<300&&subl>=300)src<<output("<font size=2><b><font color=lime>You have mastered Substitution! Its cooldown has decreased further and it now makes you temporarily invisible!","infobox")
			substitution=1
			for(var/obj/jutsu/Substitution/M in src)M.overlays+='timer.dmi'
			new/obj/log(loc)
			stepback(5)
			if(intut==12)
				tj3=1
				if(tj1&&tj2&&tj3&&tj4)intut=13
			var/sdelay=300
			if(subl>=200)sdelay-=100
			if(subl>=300)
				sdelay-=50
				invisibility=10
				subinvis=1
				spawn(30)
					subinvis=0
					invisibility=2
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/Substitution/M in src)M.overlays-='timer.dmi'
				substitution=0
		clonejutsu()
			if(swim)return
			prejutsu()
			if(paralysed||dead||addled||imitated||resting||caught||seals)return
			if(cloned)
				var/T=0
				for(var/mob/Clone/O in world)if(O.cloneowner==usr)
					T++
					del O
				if(!T)goto cloneless
				cloned=0
				usr<<output("You have destroyed your clones.","infobox")
				return
			cloneless
			for(var/turf/T in oview(2))if(T.density)
				usr<<output("The space is too cramped to use.","infobox")
				return
			for(var/obj/density/T in oview(2))
				usr<<output("The space is too cramped to use.","infobox")
				return
			if(clonedelay)return
			handseals(5,15)
			if(!sealpass)return
			jutsulevelup(1,clonel,3)
			var/BL=clonel
			clonel+=variable
			if(BL<200&&clonel>=200)src<<output("<font size=2><b><font color=lime>Your Clone Jutsu level is now level 2! You can now create three clones!","infobox")
			if(BL<300&&clonel>=300)src<<output("<font size=2><b><font color=lime>You have mastered Clone Jutsu! You can now create four clones!","infobox")
			clonedelay=1
			for(var/obj/jutsu/Clone_Jutsu/M in src)M.overlays+='timer.dmi'
			for(var/obj/jutsu/Shadow_Clone_Jutsu/M in src)M.overlays+='timer.dmi'
			for(var/obj/jutsu/sand/Sand_Clone_Jutsu/M in src)M.overlays+='timer.dmi'
			if(intut==12)
				tj4=1
				if(tj1&&tj2&&tj3&&tj4)intut=13
			range(8)<<output("<b>[usr]: Clone!","infobox")
			cloned=1
			buttonjam=1
			spawn(10)buttonjam=0
			new/obj/smoke(loc)
			var/K=new/mob/Clone/clone(locate(x-2,y,z))
			K:cloneowner=usr
			var/K2=new/mob/Clone/clone(locate(x+2,y,z))
			K2:cloneowner=usr
			var/n=4
			var/K3
			if(clonel>=200)
				K3=new/mob/Clone/clone(locate(x,y-2,z))
				K3:cloneowner=usr
			else n--
			var/K4
			if(clonel>=300)
				K4=new/mob/Clone/clone(locate(x,y+2,z))
				K4:cloneowner=usr
			else n--
			for(var/mob/Clone/clone/M in orange(2))
				if(M.cloneowner==usr)
					M.icon=icon
					M.dir=dir
					M.moving=0
					M.overlays=overlays
					M.animate_movement=3
					M.village=village
					M.name=name
					var/B1=new/obj/bars/healthbar(M.loc)
					B1:barowner=M
					B1:copy(src)
					var/B2=new/obj/bars/chakrabar(M.loc)
					B2:barowner=M
					B2:copy(src)
			var/random=rand(0,n)
			var/N=loc
			if(random==1)
				loc=K:loc
				K:loc=N
			if(random==2)
				loc=K2:loc
				K2:loc=N
			if(random==3)
				loc=K3:loc
				K3:loc=N
			if(random==4)
				loc=K4:loc
				K4:loc=N
			spawn(150)
				for(var/obj/jutsu/Clone_Jutsu/M in src)M.overlays-='timer.dmi'
				for(var/obj/jutsu/Shadow_Clone_Jutsu/M in src)M.overlays-='timer.dmi'
				for(var/obj/jutsu/sand/Sand_Clone_Jutsu/M in src)M.overlays-='timer.dmi'
				clonedelay=0
obj/treeo
	layer=30
	icon='treetr.dmi'
	t1
		icon_state="1"
		pixel_x=-32
		layer=14
	t2
		layer=14
		icon_state="2"
	t3
		layer=14
		icon_state="3"
		pixel_x=32
	t4
		icon_state="4"
		pixel_x=-32
		pixel_y=32
	t5
		icon_state="5"
		pixel_y=32
	t6
		icon_state="6"
		pixel_x=32
		pixel_y=32
	t7
		icon_state="7"
		pixel_x=-32
		pixel_y=64
	t8
		icon_state="8"
		pixel_y=64
	t9
		icon_state="9"
		pixel_x=32
		pixel_y=64
	t10
		icon_state="10"
		pixel_x=-32
		pixel_y=96
	t11
		icon_state="11"
		pixel_y=96
	t12
		icon_state="12"
		pixel_x=32
		pixel_y=96
	t13
		icon_state="13"
		pixel_x=-32
		pixel_y=128
	t14
		icon_state="14"
		pixel_y=128
	t15
		icon_state="15"
		pixel_x=32
		pixel_y=128