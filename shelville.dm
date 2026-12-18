turf
	icon= 'turfs.dmi'
	shelvilleenter
		icon_state = "town"
		Enter()
			var/towninlist=usr.rettown.Find("Shelville")
			if(towninlist == 0)
				usr.rettown += "Shelville"
			usr.density = 0
			usr.Move(locate(179,100,2))
			usr.density = 1
			usr.preslocation = "town"
			usr.savex = 196
			usr.savey = 81
			usr.savez = 2
			.=..()
			music = 'dw3town2.mid'
			usr << sound(music,1)
	shelvilleexit
		density = 0
		Enter()
			usr.density = 0
			usr.Move(locate(14,160,1))
			usr.density = 1
			usr.preslocation = "ryuzak"
			.=..()
			music = 'dw3out.mid'
			usr << sound(music,1)
mob
	townfolk
		shelvillebartender
			chattext = "<font color=#c6f>There are a lot of people coming through here lately.  Some look familiar, but others don't.</font>"
		shelvillepriest
			icon = 'priest.dmi'
			icon_state = "south"
			chattext = "<font color=blue>Welcome my child.  May god be with you.</font>"
		shelvillewelcome1
			icon = 'chick.dmi'
			icon_state = "woman2"
			dir = WEST
			chattext = "<font color=#f90>Welcome to Shelville.  Many adventurers have set out from here, and some do return.  But what they are looking for is unknown to me.  There is a town to the north that adventurers leave from too.</font>"
		shelvillewelcome2
			icon = 'chick.dmi'
			icon_state = "woman2"
			dir = EAST
			chattext = "<font color=#f90>Welcome to Shelville.  Many adventurers have set out from here, and some do return.  But what they are looking for is unknown to me.  There is a town to the north that adventurers leave from too.</font>"
