mob/var
	tmp
		AFK=0
proc
	AutoCheck()
		set background=1
		sleep(pick(6000,12000,18000,24000,30000))//sleep a random amount of time so players can't predict when the next check is
		for(var/mob/M in world)
			M.AFK=1
		world<<"<b><font size=3><font color=red>AFK Check Initiated, \
		please say something into OOC!"
		sleep(600)
		world<<"<b><font size=3><font color=red>10 seconds until you're kicked if you haven't talked!"
		sleep(100)
		for(var/mob/M in world)
			if(M.AFK)
				world<<"<b>[M] was booted with [round(M.client.inactivity/10)] seconds since last command!"//if the time is 0-3 seconds they are afk training
				del(M)