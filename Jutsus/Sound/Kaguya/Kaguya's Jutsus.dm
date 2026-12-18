mob
	proc
		camellia()
			prejutsu()
			if(cdelay1||swim||paralysed||dead||addled||caught||seals||busy||weapon!=/obj/bonesword)return
			cdelay1=1
			for(var/obj/jutsu/kaguya/Dance_of_the_Camellia/M in src)M.overlays+='timer.dmi'
			busy="camellia"
			flick("attack",src)
			var/timen=3
			if(agi>=25)timen++
			if(agi>=40)timen++
			if(agi>=60)timen++
			stepup(timen)
			sleep(timen)
			busy=null
			var/sdelay=100
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/kaguya/Dance_of_the_Camellia/M in src)M.overlays-='timer.dmi'
				cdelay1=0
		willow()
			prejutsu()
			if(cdelay2||swim||paralysed||dead||addled||caught||seals||busy||weapon!=/obj/bonesword)return
			cdelay2=1
			for(var/obj/jutsu/kaguya/Dance_of_the_Willow/M in src)M.overlays+='timer.dmi'
			busy="addled"
			addled=1
			var/T1=new/obj/himage(loc)
			var/T2=new/obj/himage(loc)
			var/T3=new/obj/himage(loc)
			var/T4=new/obj/himage(loc)
			for(var/obj/himage/G in loc)
				G.owner=src
				G.icon=icon
				G.layer=15
				G.overlays=overlays
				spawn(5)del G
			T1:dir=WEST
			T2:dir=EAST
			T3:dir=NORTH
			T4:dir=SOUTH
			spawn(1)
				flick("attack",T1)
				flick("attack",T2)
				flick("attack",T3)
				flick("attack",T4)
			var/C=0
			if(agi>=90)C=1
			for(var/mob/M in oview(1))
				if(inchunin!=4)if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")continue
				if(M.isiron)continue
				var/damage=round(usr.str/2)+wdmg-(round(M.def/3))+rand(8,14)
				if(agi>=50)damage=round(usr.str/1.5)+wdmg-(round(M.def/3))+rand(12,18)
				M.clothingboosts(src,1)
				damage=(damage*M.variable)+M.variable2
				if(village=="Leaf"&&leafpriority=="Aggressiveness"||village=="Sand"&&sandpriority=="Aggressiveness"||village=="Sound"&&soundpriority=="Aggressiveness"||village=="Cloud"&&cloudpriority=="Aggressiveness")damage=round(damage*1.15)
				if(skillstrplus)damage=round(damage*(1.11+(0.03*(skillstrplus-1))))
				if(damage<1)damage=1
				if(M.pines)
					if(M.pines==2)
						hp-=damage
						death(M)
						continue
					if(M.pines==3)
						hp-=damage*2
						death(M)
						continue
					damage=0
				if(M.shield)damage=0
				if(M.sandshield)
					damage=0
					M.cha-=rand(1,8)
					if(M.cha<=0)
						M.cha=0
						M<<output("You have ran out of chakra!","infobox")
						M.shelloff()
				if(C)M.hp-=damage*2
				else M.hp-=damage
				new/obj/willowslash(M.loc)
				if(C)new/obj/willowslash(M.loc)
				new/obj/hit(M.loc)
				M.death(usr)
			spawn(5)
				busy=""
				addled=0
			var/sdelay=150
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(agi>=70)sdelay-=50
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/kaguya/Dance_of_the_Willow/M in src)M.overlays-='timer.dmi'
				cdelay2=0
		pines()
			prejutsu()
			if(swim||paralysed||dead||addled||cdelay3||imitated||resting||caught||seals||busy||freeze)return
			handseals(60,0,1)
			if(!sealpass)return
			cdelay3=1
			busy="shield"
			freeze=1
			pines++
			var/pine=25
			if(def>=70)
				pine=35
				pines++
			if(def>=90)
				pine=50
				pines++
			for(var/obj/jutsu/kaguya/Dance_of_the_Pines/M in src)M.overlays+='timer.dmi'
			var/K=new/obj/pines(loc)
			K:dir=dir
			flick("1",K)
			spawn(pine)
				busy=""
				pines=0
				freeze=0
			var/sdelay=300
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/kaguya/Dance_of_the_Pines/M in src)M.overlays-='timer.dmi'
				cdelay3=0
			busy=null
		fingerbullets()
			hengeback()
			cloakoff()
			if(cdelay4||swim||paralysed||dead||resting||addled||busy||moving)return
			handseals(50,0,1)
			if(!sealpass)return
			cdelay4=1
			for(var/obj/jutsu/kaguya/Finger_Bullets/M in src)M.overlays+='timer.dmi'
			flick("attack",usr)
			if(agi<80)
				var/L=new/obj/bonebullet(loc)
				L:owner=usr
				walk(L,dir)
			else
				var/L=new/obj/bonebullet2(loc)
				L:owner=usr
				walk(L,dir)
			if(agi>=100)
				spawn(3)
					var/L1=new/obj/bonebullet2(loc)
					L1:owner=usr
					walk(L1,dir)
			var/sdelay=150
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/kaguya/Finger_Bullets/M in src)M.overlays-='timer.dmi'
				cdelay4=0
		clematis()
			prejutsu()
			if(cdelay5||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			handseals(70,100,1)
			if(!sealpass)return
			jutsulevelup(5,clanskill5,2)
			var/BL=clanskill5
			villskill1+=variable
			if(BL<200&&clanskill5>=200)
				villskill1=1000
				src<<output("<font size=2><b><font color=lime>You have mastered Dance of the Clematis! You now do double damage if you constrict them from the back!","infobox")
			cdelay5=1
			for(var/obj/jutsu/kaguya/Dance_of_the_Clematis/M in src)M.overlays+='timer.dmi'
			buttonjam=1
			icon_state="jutsu"
			busy="snake"
			var/K=new/obj/bonewhip(loc)
			K:owner=usr
			K:dir=dir
			step(K,dir)
			walk(K,dir)
			for(var/obj/bonewhiptrail/M in loc)M.icon_state="begin"
			var/sdelay=600
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/kaguya/Dance_of_the_Clematis/M in src)M.overlays-='timer.dmi'
				cdelay5=0
			spawn(100)if(busy=="snake")
				busy=null
				icon_state=""
				buttonjam=0
		bonewhipped(var/whip,var/attacker)
			whip:freeze=1
			if(!freeze)freeze=1
			attacker:overlays+=/obj/bonedrill
			attacker:icon_state="spear"
			attacker:busy="drill"
			attacker:stepup(8)
			for(var/obj/bonewhiptrail/M in world)if(M.owner==attacker)del M
			spawn(8)
				attacker:busy=null
				attacker:overlays-=/obj/bonedrill
				attacker:icon_state=""
				attacker:buttonjam=0
			spawn(10)
				freeze=0
				death(attacker)
				del whip
		seedlingferns()
			prejutsu()
			if(cdelay6||swim||paralysed||dead||addled||caught||seals||busy)return
			handseals(300,0)
			if(!sealpass)return
			cdelay6=1
			for(var/obj/jutsu/kaguya/Dance_of_the_Seedling_Ferns/M in src)M.overlays+='timer.dmi'
			view(8)<<output("<b><font color=silver>[usr]: Dance....","infobox")
			buttonjam=1
			busy="addled"
			sleep(15)
			view(8)<<output("<b><font color=silver>[usr]: Dance of the Seedling Ferns!","infobox")
			buttonjam=0
			busy=null
			var/A=new/obj/Bone_Creation(loc)
			var/B=new/obj/Bone_Creation(loc)
			var/C=new/obj/Bone_Creation(loc)
			var/D=new/obj/Bone_Creation(loc)
			var/E=new/obj/Bone_Creation(loc)
			for(var/obj/Bone_Creation/M in loc)M.owner=usr
			A:loc=loc
			if(dir==NORTH||dir==SOUTH)
				B:loc=locate(x+1,y,z)
				C:loc=locate(x-1,y,z)
				D:loc=locate(x+2,y,z)
				E:loc=locate(x-2,y,z)
			if(dir==EAST||dir==WEST)
				B:loc=locate(x,y+1,z)
				C:loc=locate(x,y-1,z)
				D:loc=locate(x,y+2,z)
				E:loc=locate(x,y-2,z)
			for(var/obj/Bone_Creation/M in oview(2))if(M.owner==usr)walk(M,dir)
			if(con>=240)
				var/F=new/obj/Bone_Creation(loc)
				var/G=new/obj/Bone_Creation(loc)
				for(var/obj/Bone_Creation/M in loc)M.owner=usr
				if(dir==NORTH||dir==SOUTH)
					F:loc=locate(x+3,y,z)
					G:loc=locate(x-3,y,z)
				if(dir==EAST||dir==WEST)
					F:loc=locate(x,y+3,z)
					G:loc=locate(x,y-3,z)
			for(var/obj/Bone_Creation/M in oview(3))if(M.owner==usr)walk(M,dir)
			var/sdelay=1200
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/kaguya/Dance_of_the_Seedling_Ferns/M in src)M.overlays-='timer.dmi'
				cdelay6=0