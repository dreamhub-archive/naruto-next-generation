mob/proc
	lightningshuriken()
		if(!jutsutoggle)
			jutsutoggle=1
			usr<<output("You now throw lightning shurikens.","infobox")
		else
			jutsutoggle=0
			usr<<output("You now throw regular shurikens.","infobox")

