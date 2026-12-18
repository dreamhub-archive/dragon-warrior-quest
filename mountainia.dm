turf
	icon = 'turfs.dmi'
	mountainiaenter
		icon_state = "town"
		Enter()
			var/towninlist=usr.rettown.Find("Mountainia")
			if(towninlist == 0)
				usr.rettown += "Mountainia"
			usr.density = 0
			usr.Move(locate(22,81,2))
			usr.density = 1
			usr.preslocation = "town"
			usr.savex = 31
			usr.savey = 92
			usr.savez = 2
			.=..()
			music = 'dw6nukumori.mid'
			usr << sound(music,1)
	mountainiaexit
		Enter()
			usr.density = 0
			usr.Move(locate(54,14,1))
			usr.density = 1
			usr.preslocation = "mountainia"
			.=..()
			music = 'dw4yusha.mid'
			usr << sound(music,1)
