turf
	icon = 'turfs.dmi'
	atlanenter
		icon_state = "town"
		Enter()
			var/towninlist=usr.rettown.Find("Atlan")
			if(towninlist == 0)
				usr.rettown += "Atlan"
			usr.density = 0
			usr.Move(locate(50,2,2))
			usr.density = 1
			usr.savex = 56
			usr.savey = 30
			usr.savez = 2
			usr.preslocation = "town"
			.=..()
			music = 'dw4town2.mid'
			usr << sound(music,1)
	atlantownexit
		Enter()
			usr.density = 0
			usr.Move(locate(65,176,1))
			usr.density = 1
			usr.preslocation = "natlan"
			.=..()
			music = 'dqmove_a.mid'
			usr << sound(music,1)
	atlaninnupstairs
		icon_state = "stairsup"
		Enter()
			usr.density = 0
			usr.Move(locate(85,12,2))
			usr.density = 1
	atlaninndownstairs
		icon_state = "stairsdown"
		Enter()
			usr.density = 0
			usr.Move(locate(57,12,2))
			usr.density = 1
mob
	townfolk
		atlanwelcome
			icon = 'chick.dmi'
			icon_state = "woman2"
			dir = SOUTH
			chattext = "<font color=#f90>Welcome to Atlan.  This is just a tiny desert village, and few people can stand the heat of living here.  I, myself, may leave...</font>"
