turf
	icon = 'turfs.dmi'
	rubiuscastlell
		Enter()
			var/towninlist=usr.rettown.Find("Rubius Castle")
			if(towninlist == 0)
				usr.rettown += "Rubius Castle"
			usr.density = 0
			usr.Move(locate(27,2,5))
			usr.density = 1
			usr.preslocation = "town"
			usr.savex = 27
			usr.savey = 62
			usr.savez = 5
			.=..()
			music = 'dw4siste.mid'
			usr << sound(music,1)
		icon_state = "castlell"
	rubiuscastleul
		Enter()
			var/towninlist=usr.rettown.Find("Rubius Castle")
			if(towninlist == 0)
				usr.rettown += "Rubius Castle"
			usr.density = 0
			usr.Move(locate(27,2,5))
			usr.density = 1
			usr.preslocation = "town"
			usr.savex = 27
			usr.savey = 62
			usr.savez = 5
			.=..()
			music = 'dw4siste.mid'
			usr << sound(music,1)
		icon_state = "castleul"
	rubiuscastleur
		Enter()
			var/towninlist=usr.rettown.Find("Rubius Castle")
			if(towninlist == 0)
				usr.rettown += "Rubius Castle"
			usr.density = 0
			usr.Move(locate(27,2,5))
			usr.density = 1
			usr.preslocation = "town"
			usr.savex = 27
			usr.savey = 62
			usr.savez = 5
			.=..()
			music = 'dw4siste.mid'
			usr << sound(music,1)
		icon_state = "castleur"
	rubiuscastlelr
		Enter()
			var/towninlist=usr.rettown.Find("Rubius Castle")
			if(towninlist == 0)
				usr.rettown += "Rubius Castle"
			usr.density = 0
			usr.Move(locate(27,2,5))
			usr.density = 1
			usr.preslocation = "town"
			usr.savex = 27
			usr.savey = 62
			usr.savez = 5
			.=..()
			music = 'dw4siste.mid'
			usr << sound(music,1)
		icon_state = "castlelr"
	rubiuscastleexit
		Enter()
			usr.density = 0
			usr.Move(locate(21,193,1))
			usr.density = 1
			usr.preslocation = "ryuzak"
			.=..()
			music = 'dw3out.mid'
			usr << sound(music,1)
mob
	townfolk
		rubiussoldier1
			icon = 'soldier1.dmi'
			icon_state = "soldier3south"
			chattext = "<font color=#00b>Welcome to Rubius Castle.  The king may or may not be here.</font>"
		rubiussoldier2
			icon = 'soldier1.dmi'
			icon_state = "soldier3south"
			chattext = "<font color=#00b>Welcome to Rubius Castle.  Please make yourself at home.</font>"
		rubiusguard1
			icon = 'soldier1.dmi'
			icon_state = "guard1"
			dir = WEST
			chattext = "<font color=#707>This is the jail for offenders, or people who irritate the king.  He is the only one that is able to open this door.</font>"
