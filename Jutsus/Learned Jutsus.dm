mob/var/tmp/advtrack=0
mob
	proc
		advancedtracking()
			prejutsu()
			if(paralysed||advtrack||dead||caught||seals||buttonjam||jailtime||addled||imitated||imitation||busy)return
			if(rank!="ANBU"&&rank!="Hokage"&&rank!="Kazekage"&&rank!="Sound Leader"&&village!="Akatsuki")return
			for(var/mob/M in oview(10))if(village!=M.village)
				usr<<"<b>You must be away from danger to use this."
				return
			advtrack=1
			var/list/choose=list()
			for(var/mob/M in world)if(M.village==village&&M.client&&M.level>=3&&!M.jailtime)choose.Add(M)
			var/cancel="Cancel"
			choose+=cancel
			var/mob/M=input("Which villager would you like to track?") as null|anything in choose
			busy="tracking"
			usr<<output("<b>You are now tracking [M]! Do not move for 5 seconds!","infobox")
			var/X=loc
			var/Y=hp
			sleep(10)
			if(hp<Y||X!=loc)
				usr<<output("<b>You have been interupted!","infobox")
				busy=null
				advtrack=0
				return
			usr<<output("<b>20/100","infobox")
			sleep(10)
			if(hp<Y||X!=loc)
				usr<<output("<b>You have been interupted!","infobox")
				busy=null
				advtrack=0
				return
			usr<<output("<b>40/100","infobox")
			sleep(10)
			if(hp<Y||X!=loc)
				usr<<output("<b>You have been interupted!","infobox")
				busy=null
				advtrack=0
				return
			usr<<output("<b>60/100","infobox")
			sleep(10)
			if(hp<Y||X!=loc)
				usr<<output("<b>You have been interupted!","infobox")
				busy=null
				advtrack=0
				return
			usr<<output("<b>80/100","infobox")
			sleep(10)
			if(hp<Y||X!=loc)
				usr<<output("<b>You have been interupted!","infobox")
				busy=null
				advtrack=0
				return
			usr<<output("<b>100/100","infobox")
			new/obj/smoke(loc)
			if(M)loc=M.loc
			new/obj/smoke(loc)
			busy=null
			for(var/obj/jutsu/Advanced_Tracking/M2 in src)M2.overlays+='timer.dmi'
			new/obj/smoke(loc)
			var/sdelay=400
			spawn(sdelay)
				for(var/obj/jutsu/Advanced_Tracking/M2 in src)M2.overlays-='timer.dmi'
				advtrack=0
		substitutionmast()
			prejutsu()
			if(substitution||paralysed||dead||caught||seals||buttonjam||addled||imitated||imitation||busy)return
			substitution=1
			for(var/obj/jutsu/Substitution/M in src)M.overlays+='timer.dmi'
			new/obj/smoke(loc)
			stepback(5)
			invisibility=10
			subinvis=1
			spawn(50)
				subinvis=0
				invisibility=2
			var/sdelay=300
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/Substitution/M in src)M.overlays-='timer.dmi'
				substitution=0
		shadowclonejutsu()
			if(swim)return
			prejutsu()
			if(paralysed||dead||addled||resting||meditating||seals||busy)return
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
			if(clonedelay)return
			for(var/turf/T in oview(2))if(T.density)
				usr<<output("The space is too cramped to use.","infobox")
				return
			handseals(20,40)
			if(!sealpass)return
			jutsulevelup(3,shadowclone,3)
			var/BL=shadowclone
			shadowclone+=variable
			if(BL<200&&shadowclone>=200)src<<output("<font size=2><b><font color=lime>Your Shadow Clone Jutsu level is now level 2! You now create 4 clones with 33% of your original attack!","infobox")
			if(BL<300&&shadowclone>=300)src<<output("<font size=2><b><font color=lime>You have mastered Shadow Clone Jutsu! You now create 6 clones with 50% of your original attack!","infobox")
			clonedelay=1
			for(var/obj/jutsu/Clone_Jutsu/M in src)M.overlays+='timer.dmi'
			for(var/obj/jutsu/Shadow_Clone_Jutsu/M in src)M.overlays+='timer.dmi'
			for(var/obj/jutsu/sand/Sand_Clone_Jutsu/M in src)M.overlays+='timer.dmi'
			view(8)<<output("<b>[usr]: Shadow Clone Jutsu!","infobox")
			cloned=1
			buttonjam=1
			spawn(10)buttonjam=0
			new/obj/smoke(loc)
			var/K=new/mob/Clone/shadowclone(locate(x-2,y,z))
			K:cloneowner=usr
			var/K2=new/mob/Clone/shadowclone(locate(x+2,y,z))
			K2:cloneowner=usr
			if(shadowclone>=200)
				var/K3=new/mob/Clone/shadowclone(locate(x,y+2,z))
				K3:cloneowner=usr
				var/K4=new/mob/Clone/shadowclone(locate(x,y-2,z))
				K4:cloneowner=usr
			if(shadowclone>=300)
				var/K3=new/mob/Clone/shadowclone(locate(x,y-1,z))
				K3:cloneowner=usr
				var/K4=new/mob/Clone/shadowclone(locate(x,y+1,z))
				K4:cloneowner=usr
			for(var/mob/Clone/shadowclone/M in oview(2))
				if(M.cloneowner==usr)
					M.icon=icon
					M.dir=dir
					M.moving=0
					M.overlays=overlays
					M.animate_movement=2
					M.name=name
					M.village=village
					M.rundelay=2
					M.str=round(str/4)
					if(shadowclone>=200)M.str=round(str/3)
					if(shadowclone>=300)M.str=round(str/2)
					M.shadowclone()
					var/B1=new/obj/bars/healthbar(M.loc)
					B1:barowner=M
					B1:copy(src)
					var/B2=new/obj/bars/chakrabar(M.loc)
					B2:barowner=M
					B2:copy(src)
			spawn(600)
				for(var/obj/jutsu/Clone_Jutsu/M in src)M.overlays-='timer.dmi'
				for(var/obj/jutsu/Shadow_Clone_Jutsu/M in src)M.overlays-='timer.dmi'
				for(var/obj/jutsu/sand/Sand_Clone_Jutsu/M in src)M.overlays-='timer.dmi'
				clonedelay=0
		shurikenclonejutsu()
			prejutsu()
			if(sclonedelay||swim||paralysed||dead||addled||caught||seals||busy)return
			handseals(10,25,1)
			if(!sealpass)return
			jutsulevelup(2,shurikenclone,3)
			var/BL=shurikenclone
			shurikenclone+=variable
			if(BL<200&&shurikenclone>=200)src<<output("<font size=2><b><font color=lime>Your Shuriken Clone Jutsu level is now level 2! The range of the jutsu is now 4!","infobox")
			if(BL<300&&shurikenclone>=300)src<<output("<font size=2><b><font color=lime>You have mastered Shuriken Clone Jutsu! The range of the jutsu is now 6 and you now create a shuriken at both sides!","infobox")
			sclonedelay=1
			for(var/obj/jutsu/Shuriken_Clone_Jutsu/M in src)M.overlays+='timer.dmi'
			if(shurikenclone<200)
				for(var/obj/breakable/Shuriken/M in oview(2))if(M.owner==usr&&!M.newshur)
					var/L=new/obj/breakable/Shuriken(loc)
					L:owner=usr
					L:newshur=1
					spawn(1)walk(L,dir)
				goto skip
			if(shurikenclone>=200&&shurikenclone<300)
				for(var/obj/breakable/Shuriken/M in oview(4))if(M.owner==usr&&!M.newshur)
					var/L=new/obj/breakable/Shuriken(loc)
					L:owner=usr
					L:newshur=1
					spawn(1)walk(L,dir)
				goto skip
			if(shurikenclone>=300)
				for(var/obj/breakable/Shuriken/M in oview(6))if(M.owner==usr&&!M.newshur)
					var/L=new/obj/breakable/Shuriken(loc)
					L:owner=usr
					L:newshur=1
					var/L2=new/obj/breakable/Shuriken(loc)
					L2:owner=usr
					L2:newshur=1
					if(M.dir==NORTH||M.dir==SOUTH)
						L:loc=locate(M.x-1,M.y,M.z)
						L2:loc=locate(M.x+1,M.y,M.z)
					if(M.dir==EAST||M.dir==WEST)
						L:loc=locate(M.x,M.y+1,M.z)
						L2:loc=locate(M.x,M.y-1,M.z)
					walk(L,M.dir)
					walk(L2,M.dir)
			skip
			var/sdelay=15
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			sleep(sdelay)
			for(var/obj/jutsu/Shuriken_Clone_Jutsu/M in src)M.overlays-='timer.dmi'
			sclonedelay=0
		rasengan()
			prejutsu()
			if(rasengandelay||swim||paralysed||dead||addled||caught||seals||busy)return
			if(con<120)handseals(60,120,1)
			else handseals(40,90,1)
			if(!sealpass)return
			jutsulevelup(5,rasengan,3)
			var/BL=rasengan
			rasengan+=variable
			if(BL<200&&rasengan>=200)src<<output("<font size=2><b><font color=lime>Your Rasengan level is now level 2! It now lasts longer, have less charge time, and deal more damage!","infobox")
			if(BL<300&&rasengan>=300)src<<output("<font size=2><b><font color=lime>You have mastered Rasengan! It now lasts even longer, have no charge time, deal more damage and the chakra usage is lowered by 35%!","infobox")
			rasengandelay=1
			for(var/obj/jutsu/Rasengan/M in src)M.overlays+='timer.dmi'
			buttonjam=1
			busy="addled"
			var/ltime=30
			if(rasengan<200)
				dir=SOUTH
				var/a=new/obj/rasenclone1(loc)
				var/aa=new/obj/rasenclone2(loc)
				a:overlays=overlays
				aa:icon=icon
				a:icon=icon
				aa:overlays=overlays
				overlays+=/obj/rasengan
				sleep(10)
				del a
				del aa
				goto skip
			if(rasengan>=200&&rasengan<300)
				ltime=40
				dir=SOUTH
				var/a=new/obj/rasenclone1(loc)
				var/aa=new/obj/rasenclone2(loc)
				a:overlays=overlays
				aa:icon=icon
				a:icon=icon
				aa:overlays=overlays
				overlays+=/obj/rasengan
				sleep(5)
				del a
				del aa
				goto skip
			if(rasengan>=300)
				ltime=50
				overlays+=/obj/rasengan
				sleep(5)
				goto skip
			else
				ltime=60
				overlays+=/obj/rasengan
				goto skip
			skip
			buttonjam=0
			busy="rasengan"
			sleep(ltime)
			overlays-=/obj/rasengan
			if(busy=="rasengan")
				overlays-=/obj/rasengan
				busy=null
				src<<output("<b>You lost control of your Rasengan!","infobox")
			var/sdelay=600
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/Rasengan/M in src)M.overlays-='timer.dmi'
				rasengandelay=0