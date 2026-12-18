turf
	icon = 'turfs.dmi'
	tazmanenter
		icon_state = "town"
		Enter()
			var/towninlist=usr.rettown.Find("Tazman")
			if(towninlist == 0)
				usr.rettown += "Tazman"
			usr.density = 0
			usr.Move(locate(25,152,2))
			usr.density = 1
			usr.savex = 27
			usr.savey = 197
			usr.savez = 2
			usr.preslocation = "town"
			.=..()
			music = 'burland.mid'
			usr << sound(music,1)
	tazmantownexit
		Enter()
			usr.density = 0
			usr.Move(locate(94,178,1))
			usr.density = 1
			usr.preslocation = "tazman"
			.=..()
			music = 'dw4yusha.mid'
			usr << sound(music,1)
mob
	townfolk
		tazmanpriest
			icon = 'priest.dmi'
			icon_state = "south"
			chattext = "<font color=#2222ff>Welcome my child.  There is a rumor that there is a priest that will be building a shrine on the northern island where people can change their classes.  I hope that it is true.</font>"
		tazmanwelcome
			icon = 'chick.dmi'
			icon_state = "woman2"
			dir = SOUTH
			chattext = "<font color=#f90>Welcome to Tazman.  Very few adventurers have been here before.  I hope more come, though...</font>"
		tazmanbartender2
			chattext = "<font color=#c6f>I don't think this Class Change Shrine will ever happen.  There are just too many monsters.</font>"
		tazmanbartender1
			chattext = "<font color=#c6f>All the adventurers that have gone to the northern island never came back.  It is said that there are too many monsters up there.</font>"
		tazmandude1
			icon = 'dude.dmi'
			icon_state = "dude1south"
			chattext = "<font color=#6cf>This town is the only town with the legendary Falcon Sword.</font>"
