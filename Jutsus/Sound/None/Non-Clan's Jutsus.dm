mob
	proc
		multiattack()
			prejutsu()
			if(cdelay1||swim||paralysed||dead||addled||caught||seals||busy)return
			cdelay1=1
			for(var/obj/jutsu/soundnon/Multiple_Attacks/M in src)M.overlays+='timer.dmi'
			var/Y=3
			if(agi>=50)Y+=2
			if(agi>=90)Y+=2
			var/T=0
			loop
				if(T<Y)
					T++
					flick("attack",usr)
					for(var/mob/M in get_step(usr,usr.dir))
						if(village==M.village&&!M.pktoggle&&!pktoggle&&village!="None")continue
						var/damage=round(usr.str/3)+wdmg-(round(M.def/3))+rand(4,9)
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
						M.hp-=damage
						M.punchanimation()
						new/obj/hit(M.loc)
						M.death(usr)
					spawn(2)
					goto loop
			var/sdelay=150
			if(skillspeedmast)sdelay=sdelay*(1-0.15*skillspeedmast)
			if(curseseal==2)sdelay=sdelay/1.5
			if(curseseal==3)sdelay=sdelay/2
			spawn(sdelay)
				for(var/obj/jutsu/soundnon/Multiple_Attacks/M in src)M.overlays-='timer.dmi'
				cdelay1=0
