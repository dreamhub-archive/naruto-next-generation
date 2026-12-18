var/tmp/def = 75
var/tmp/lagset = 0 //Custom Variable, if it is 0, default will be in affect, if 1 you will need to set the clag variable.
var/tmp/clag = 0 //Custom CPU Usage, this is when you select during you game play at what maxpowerlevel you want to put the Lag Guard into affect.
var/tmp/tick_mem = world.tick_lag //Your default tick lag

world
	proc
		Lag_Guard()
			spawn while(1)
				if(lagset == 0)
					if(world.cpu >= def)
						world.tick_lag += 1
						world.tick_lag = round(world.tick_lag)
					if(world.cpu < def)
						if(world.tick_lag == tick_mem)
							..()
						else
							world.tick_lag -= 1
							world.tick_lag = round(world.tick_lag)
				else
					if(world.cpu >= clag)
						world.tick_lag += 1
						world.tick_lag = round(world.tick_lag)
					if(world.cpu < clag)
						if(world.tick_lag == tick_mem)
							..()
						else
							world.tick_lag -= 1
							world.tick_lag = round(world.tick_lag)
				sleep(80) //Checks every 3 seconds

client/New()
	spawn(18)
		src << "<B><FONT SIZE = -1><FONT COLOR = red>'NNG:Narto Next Generation Lag Protector.Here is HUB please fan http://www.byond.com/games/981014.NNGNarutoNextGeneration?tab=index"

	..()




