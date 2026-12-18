var
	global
		gameversion = "1.33"
		counter = 0
mob
	var
		// STAT VARS
		pvpwin = 0
		pvploss = 0
		pvpgold = 0
		battlewon = 0
		battledied = 0
		classchange = 0
		level
		exp=0
		expreq
		gold=0
		bankgold
		class
		chargender
		hp
		maxhp
		mp
		maxmp
		str
		strequip
		def
		defequip
		int
		intequip
		agl
		aglequip
		vit
		vitequip
		luck
		luckequip
		numattack = 1
		crithitperc
		weapon
		weaponname
		armor
		armorname
		shield
		shieldname
		helmet
		helmetname
		accessory
		accessoryname
		old = 0
		weapontypes
		savex
		savey
		savez
		//battlevars
		oldbattlefield = 1
		oldlocx
		oldlocy
		oldlocz
		onbattlefield = 0
		expreward
		preslocation
		list/worldspell[] = new()
		list/battlespell[] = new()
		oldlocation
		battlestart = 0
		list/rettown[] = new()
//		AdminList=list("rubius")
		turntog
		guild = "None"
		guildleader = "No"
		guildrecruiter = "No"
		gamestatus = "Available"
		guildtitle = "None"
		chattext

		// BATTLE VARS
		endbattle
		magicdef = 0
		fleerate = 0
		numatt
		inbat = 0
		inpvp
		pvpop
		battlecounter=0
		list/tempbatspell
		battlestr
		battledef
		battleagl
		numlogoutinbattle = 0
		logoutinbattle = 0
		lostgold = 0

obj
	var
		addattack = 0
		strbonus
		defbonus
		aglbonus
		luckbonus
		intbonus
		vitbonus
		value
		itemtype
		oldweapon
		newweapon
		oldarmor
		newarmor
		oldshield
		newshield
		oldhelmet
		newhelmet
		oldaccessory
		newaccessory
		dropable //1 = drop, 0 = not drop
		saleable //1 = saleable, 0 = not saleable
		list
			classallow
			genderallow