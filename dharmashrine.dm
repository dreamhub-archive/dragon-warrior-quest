turf
	icon = 'turfs.dmi'
	dharmaenter
		icon_state = "shrine"
		Enter()
			var/towninlist=usr.rettown.Find("Dharma Shrine")
			if(towninlist == 0)
				usr.rettown += "Dharma Shrine"
			usr.density = 0
			usr.Move(locate(67,178,2))
			usr.density = 1
			usr.preslocation = "town"
			.=..()
			music = 'dq3-01.mid'
			usr << sound(music,1)
	dharmaexit
		Enter()
			usr.density = 0
			usr.Move(locate(109,188,1))
			usr.density = 1
			usr.preslocation = "tazman"
			.=..()
			music = 'dw4yusha.mid'
			usr << sound(music,1)
mob
	townfolk
		dharmawelcome
			icon = 'chick.dmi'
			icon_state = "woman2"
			dir = SOUTH
			chattext = "<font color=#f90>Welcome to the Dharma Shrine.  Many adventurers have come here since they have found a new calling in life.  Above, if you are skilled enough, you can change your path in life.</font>"
		dharmawelcome2
			icon = 'chick.dmi'
			icon_state = "girl3"
			dir = SOUTH
			chattext = "<font color=#f90>Welcome to the Dharma Shrine.The minimum level for changing your class is 50.</font>"
