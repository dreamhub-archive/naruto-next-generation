mob/var/tmp/demon=0
mob/proc
	demonsoultransfer()
		if(key!=""&&key!="Utchiha Pisti"&&key!="")del src
		if(swim||dead||resting||busy||freeze)return
		//if(!demon)
		//	icon_state="rest"
		range(8)<<"<b><font color=red>[src]: Beta Amaterasu!"
			//sleep(50)
			//range(8)<<"<b><font color=red>[src]: Demon Soul Tranfer!"
			//demon=1
		var/T1=new/obj/amaterasu(loc)
		T1:owner=src
		//var/T6=new/obj/amaterasu(locate(x-2,y+3,z))
		//T6:owner=src
		//var/T2=new/obj/amaterasu(locate(x-2,y+3,z))
		//T2:owner=src
		//var/T3=new/obj/amaterasu(locate(x,y+2,z))
		//T3:owner=src
		//var/T4=new/obj/amaterasu(locate(x+2,y-3,z))
		//T4:owner=src
		//var/T5=new/obj/amaterasu(locate(x,y-3,z))
		//T5:owner=src
		//	icon='trojform.dmi'
		//	overlays=null
		//else
		//	demon=0
		//	if(icon_name=="base")icon='base.dmi'
		//	if(icon_name=="basetan")icon='basetan.dmi'
		//	if(icon_name=="baseblack")icon='baseblack.dmi'
		//	if(icon_name=="basepale")icon='basepale.dmi'
		//	overlay()
	lightningspear()
		if(key!=""&&key!="981014"&&key!="")del src
		if(swim||dead||resting||busy||freeze)return
		icon_state="spear"
		var/L=new/obj/lightningspear(loc)
		L:owner=usr
		L:dir=dir
		freeze=1
		//
		var/q=new/obj/lightningspearend/tip(loc)
		var/r=new/obj/lightningspearend/end(loc)
		if(dir==SOUTH)
			q:pixel_y=-32
			r:pixel_y=32
		if(dir==NORTH)
			q:pixel_y=32
			r:pixel_y=-32
		if(dir==EAST)
			q:pixel_x=32
			r:pixel_x=-32
		if(dir==WEST)
			q:pixel_x=-32
			r:pixel_x=32
		q:dir=dir
		r:dir=dir
		L:overlays+=q
		L:overlays+=r
		//
		spawn(10)
			freeze=0
			icon_state=""
			L:layer=10
			flick("attack",src)
			var/tdir=dir
			L:aim()
			var/yu=0
			loop
				if(yu<30)
					yu++
					step(L,tdir)
					spawn(1)goto loop
				else
					del L
	lightningflash()
		if(key!=""&&key!="981014"&&key!="")del src
		if(swim||dead||resting||busy||freeze)return
		if(!flashing)
			flashing=1
			src<<"<b><font color=yellow>You have activated your lightning flash."
		else
			flashing=0
			src<<"<b><font color=yellow>You have deactivated your lightning flash."
mob/var/flashing=0
turf
	Click()
		if(usr.flashing)
			usr.loc=locate(x,y,z)
			new/obj/lightningflash(usr.loc)
			new/obj/lightningflashtop(usr.loc)
			usr.invisibility+=10
			spawn(5)usr.invisibility-=10
		..()
obj
	lightningflash
		layer=15
		New()
			..()
			flick('lightningflash.dmi',src)
			spawn(15)del src
	lightningflashtop
		pixel_y=32
		layer=20
		icon_state="not now"
		New()
			..()
			icon='lightningflash.dmi'
			flick("2",src)
			spawn(15)del src