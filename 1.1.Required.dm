#define DEBUG
client
	//control_freak=1
	//preload_rsc=0
	script = "<STYLE>BODY {font: 12pt 'Times New Roman', sans-serif}</STYLE>"
world
	mob=/mob/charactermenu
	view=8
	name = "NNG:Naruto Next Generation"
	hub = "981014.NNG:Naruto Next Generation"
	status = "Open testing."
	hub_password= "9856423"
//	map_format = TILED_ICON_MAP
	tick_lag=1
	loop_checks=1
	view=8
	New()
		log = file("error.txt")
		..()
		//spawn(54000)scoreboardloop()
		spawn(100)waterwalk()
		spawn(9000)geninexam()
		spawn(18000)chuninexam()
		var/T=new/obj/items/Secret_Scroll_I
		var/list/K=list()
		for(var/obj/Spawn_Point/scroll1spawn/M in world)K+=M
		var/S=pick(K)
		T:loc=S:loc
		scoreboard()
		//spawn(1)if(!bldlin)del world
	Del()
		for(var/mob/M in world)
			if(M.client)del M.client
			del M
		..()
	proc
		scoreboard()
			loop
				spawn(9000)
					for(var/mob/player/M in world)if(M.client)
						if(M.GM)continue
						var/scoreset[0]
						scoreset["Level"]=M.level
						scoreset["Kills"]=M.kills
						scoreset["Stats"]=M.str+M.def+M.pow+M.con+M.agi+M.vit
						scoreset["Ryo"]=realnum(M.ryo)
						scoreset["Deaths"]=M.deaths
						scoreset["Max Bounty"]=realnum(M.maxbounty)
						scoreset=list2params(scoreset)
						spawn()world.SetScores(M.key,scoreset)
					spawn(9000)goto loop
mob/var
	level=1
	hp=100
	maxhp=100
	cha=50
	maxcha=50
	tmp/energy=100
	rank="Academy Student"
	clan="None"
	village="None"
	status="Newbie"
	tmp/tmpclan=""
	tmp/tmpvillage=""
	tmp/tmpstatus=""
	tmp/tmprank=""
	tmp/attacked=0
	tmp/cantmission=0
	tmp/meditating=0
	tmp/meditdir=null
	tmp/intense=0
	hstyle=/obj/headband
	updated3=0
	jailtime=0
	mission=null
	maxbounty=0
	mranks=0
	mranka=0
	mrankb=0
	mrankc=0
	mrankd=0
	smokeamount=0
	gasamount=0
	fireamount=0
	graffiti=0
	exp=0
	maxexp=8
	tmp/fast=0
	str=10
	vit=10
	agi=10
	pow=10
	def=10
	con=10
	strexp=0
	vitexp=0
	agiexp=0
	powexp=0
	defexp=0
	conexp=0
	ryo=500
	kills=0
	deaths=0
	bounty=0
	setbounty=0
	getbounty=0
	bountytarget=null
	bountykills=0
	runningt=0
	repcontribute=0
	wdmg=0
	dead=0
	npc=0
	GM=0
	weap1=0
	weap2=0
	weap3=0
	weapmax1=0
	weapmax2=0
	weapmax3=0
	pktoggle=0
	seconds=0
	minutes=0
	hours=0
	days=0
	weeks=0
	tmp/cloaking=0
	tmp/cdelay1=0
	tmp/cdelay2=0
	tmp/cdelay3=0
	tmp/cdelay4=0
	tmp/cdelay5=0
	tmp/cdelay6=0
	tmp/cdelay7=0
	tmp/vdelay1=0
	tmp/vdelay2=0
	tmp/vdelay3=0
	tmp/vdelay4=0
	tmp/rasengandelay=0
	tmp/sclonedelay=0
	tmp/busy=null
	tmp/flicked=0
	tmp/substitution=0
	tmp/attacking=0
	tmp/shadow=0
	tmp/paralysed=0
	tmp/imitation=null
	tmp/imitated=null
	tmp/sewing=0
	tmp/paraown=0
	tmp/freeze=0
	tmp/shadowdir
	tmp/teleport=0
	tmp/seals=0
	ingenin=0
	inchunin=0
	tmp/sealpass=0
	tmp/whod=0
	weapon
	weaponsh
	pant2
	shirt2
	armor
	initialized=0
	headgear
	headband
	cloak
	shirt
	tmp/missioned=1
	mask
	pant
	shoes
	gloves
	belt
	fullbody
	special
	hair_red=0
	hair_green=0
	hair_blue=0
	oldtrack
	onwater=0
	swim=0
	blind=0
	tmp/addled=0
	tmp/resting=0
	tmp/talknum=0
	tmp/moving=0
	tmp/clonedelay=0
	tmp/rundelay=3
	tmp/clone=0
	muted=0
	tmp/caught=0
	tmp/caughtby
	tmp/buttonjam=0
	tmp/henge=0
	tmp/dous=0
	sharingan=0
	byakugan=0
	hair="Bald"
	eye="Brown"
	icon_name="base"
	savedloc
	list/savedoverlays
	savedname
	tmp/cloneowner
	tmp/cloned=0
	tmp/shadowdelay=0
	tmp/sandshield=0
	atktype="Punch"
	equipping=null
	guild_rank=""
	guild_name=""
	in_guild=0
	skey=""
	screener=new/list()
	slot1
	slot2
	slot3
	slot4
	slot5
	slot6
	slot7
	slot8
	slot9
	kstoggle="Shuriken"
	var/shield=0
	var/pines=0
	smite=0
	hengel=0
	bodyflickl=0
	clonel=0
	pkkills=0
	subl=0
	shadowclone=0
	shurikenclone=0
	rasengan=0
	sexyh=0
	summoninglevel=0
	villskill1=0
	villskill2=0
	villskill3=0
	villskill4=0
	clanskill1=0
	clanskill2=0
	clanskill3=0
	clanskill4=0
	clanskill5=0
	clanskill6=0
	clanskill7=0
	spacetime=0
	rchannel=null
	tapping=0
	variable
	variable2
	variable3
	tmp/vilc=0
	tmp/pill=""
	tmp/gassed=0
	tmp/isiron=0
	tmp/subinvis=0
	tmp/izanagidelay=0
	tmp/spacetimedelay=0
	mangekyousecs=0
	laststand=0
	willpower=0
	revenging=0
	jutsutoggle=0
mob/var
	skillpoint=0
	skillclanjutsu1=0
	skillclanjutsu2=0
	skillclanjutsu3=0
	skillclanjutsu4=0
	skillclanjutsu5=0
	skillclanjutsu6=0
	skillvilljutsu1=0
	skillvilljutsu2=0
	skillvilljutsu3=0
	skillvilljutsu4=0
	skillstrplus=0
	skillpowplus=0
	skillconcentrate=0
	skillhardworker=0
	skillhealthplus=0
	skillchakraplus=0
	skillrapidregen=0
	skilllaststand=0
	skillwillpower=0
	skillwilloffire=0
	skillhidemast=0
	skillhandmast=0
	skillspeedmast=0
	skillcustjutsu=0
	skillweapmast=0
	skillsubmast=0
	skillrevenge=0
	skillmoveplus=0
obj/var
	tmp/freeze=0
	deflectable=0
	equipped=0
	tmp/moving=0
	pdamage=0
	rundelay=2
	deletable=0
	newy=0
	armor
	newshur=0
	shadowstep=0
	isweap=0
	turns=0
atom/movable/var/tmp/owner=null
var
	tmp/worldpeace=0
	tmp/geninexam=0
	tmp/chuninexam=0
	tmp/privacy=0
	tmp/redbutton=null
	leafrep=100
	cloudrep=100
	snowrep=100
	mistrep=100
	rainrep=100
	sandrep=100
	soundrep=100
	leafpriority="None"
	mistpriority="None"
	rainpriority="None"
	snowpriority="None"
	cloudpriority="None"
	soundpriority="None"
	sandpriority="None"
mob/Bump(M)
	if(istype(M,/obj/smokebomb))loc=M:loc
	if(istype(M,/obj/gasbomb))
		loc=M:loc
		gassed++
		spawn(200)gassed--
	if(istype(M,/obj/Tumbleweed))
		loc=M:loc
		del M
	..()
obj/Bump(M)
	if(istype(M,/obj/smokebomb))loc=M:loc
	if(istype(M,/obj/gasbomb))loc=M:loc
	if(istype(M,/obj/Tumbleweed))
		loc=M:loc
		del M
	..()
proc
	repsave()
		var/savefile/F = new("Worldsaves/Reputation.sav")
		F["leafrep"] << leafrep
		F["cloudrep"] << cloudrep
		F["sandrep"] << sandrep
		F["soundrep"] << soundrep
		F["mistrep"] << mistrep
		F["rainrep"] << rainrep
		F["snowrep"] << snowrep
		F["leafpriority"] << leafpriority
		F["cloudpriority"] << cloudpriority
		F["soundpriority"] << soundpriority
		F["sandpriority"] << sandpriority
		F["rainpriority"] << rainpriority
		F["mistpriority"] << mistpriority
		F["snowpriority"] << snowpriority
	repload()
		if(fexists("Worldsaves/Reputation.sav"))
			var/savefile/load = new("Worldsaves/Reputation.sav")
			load["leafrep"] >> leafrep
			load["cloudrep"] >> cloudrep
			load["sandrep"] >> sandrep
			load["soundrep"] >> soundrep
			load["mistrep"] << mistrep
			load["rainrep"] << rainrep
			load["snowrep"] << snowrep
			load["leafpriority"] >> leafpriority
			load["cloudpriority"] >> cloudpriority
			load["soundpriority"] >> soundpriority
			load["sandpriority"] >> sandpriority
			load["rainpriority"] << rainpriority
			load["mistpriority"] << mistpriority
			load["snowpriority"] << snowpriority
