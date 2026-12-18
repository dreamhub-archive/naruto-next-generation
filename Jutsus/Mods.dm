obj/rasenwinddense
	density=1
	New()
		..()
		spawn(50)del src
mob
	var
		sagemode=0
		sagedelay=0
		sageused=0
		sagelevel=0

		kyuubimode=0
		kyuubidelay=0
		kyuubiused=0
		kyuubilevel=0
mob
	proc
		sagemode()
			prejutsu()
			if(sagemode)
				spawn(200)
				if(sagemode==2)return
				range(8)<<"<b><font color='yellow'>[src]'s sage mode deactivated!"
				sagemode=0
				return
			if(sagedelay||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			sagedelay=1
			sagemode=1
			range(8)<<"<b><font color='yellow'>[src]'s sage mode activated."
			sageused++
			sageregen()
			overlay()
			if(sagelevel==1)
				src.str *= 6.50
				src.def *= 5.50
				spawn(1800)
					for(var/obj/jutsu/leaf/Sage_Mode/M in src)M.overlays-='timer.dmi'
					sagedelay=0
			else
				spawn(50)
					for(var/obj/jutsu/leaf/Sage_Mode/M in src)M.overlays-='timer.dmi'
					sagedelay=0
		sagenow()
			if(!sagemode&&!sagedelay&&!dead)
				if(sagelevel==1)
					sagelevel=1
					range(8)<<"<b><font color='yellow'>[src]'s sage mode activated."
					if(village=="Sound"||village=="Leaf"||village=="Sand"||village=="Cloud")sageused++
					else sageused+=0.0
				sageregen()
				overlay()
		kyuubimode()
			prejutsu()
			if(kyuubimode)
				spawn(200)
				if(kyuubimode==2)return
				range(8)<<"<b><font color='red'>[src]'s kyuubi  mode deactivated!"
				kyuubimode=0
				return
			if(kyuubidelay||swim||paralysed||dead||addled||resting||caught||seals||busy)return
			kyuubidelay=1
			kyuubimode=1
			range(8)<<"<b><font color='red'>[src]'s kyuubi mode activated."
			kyuubiused++
			kyuubiregen()
			overlay()
			if(kyuubilevel==1)
				src.str *= 10.100
				src.def *= 10.90
				src.agi *= 10.90
				src.pow *= 10.90
				spawn(1800)
					for(var/obj/jutsu/leaf/Kyuubi_Mode/M in src)M.overlays-='timer.dmi'
					kyuubidelay=0
			else
				spawn(50)
					for(var/obj/jutsu/leaf/Kyuubi_Mode/M in src)M.overlays-='timer.dmi'
					kyuubidelay=0
		kyuubinow()
			if(!kyuubimode&&!kyuubidelay&&!dead)
				if(kyuubilevel==1)
					kyuubilevel=1
					range(8)<<"<b><font color='red'>[src]'s sage mode activated."
					if(village=="Sound"||village=="Leaf"||village=="Sand")kyuubiused++
					else kyuubiused+=0.0
				kyuubiregen()
				overlay()