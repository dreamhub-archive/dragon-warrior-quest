turf
	icon = 'turfs.dmi'
	forestiaenter
		icon_state = "trees"
		Enter()
			var/towninlist=usr.rettown.Find("Forestia")
			if(towninlist == 0)
				usr.rettown += "Forestia"
			usr.density = 0
			usr.Move(locate(179,153,2))
			usr.density = 1
			usr.savex = 190
			usr.savey = 166
			usr.savez = 2
			usr.preslocation = "town"
			.=..()
			music = 'prince.mid'
			usr << sound(music,1)
	forestiatownexit
		Enter()
			usr.density = 0
			usr.Move(locate(71,131,1))
			usr.density = 1
			usr.preslocation = "forestia"
			.=..()
			music = 'dw4yusha.mid'
			usr << sound(music,1)
mob/townfolk
	forestiawelcome
		icon = 'chick.dmi'
		icon_state = "girl3"
		dir = SOUTH
		chattext = "<font color=#f90>Welcome to the Forestia.  This is just a little village set up hidden in the forest.</font>"
