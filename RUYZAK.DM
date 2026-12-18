turf
	icon= 'turfs.dmi'
	ryuzakenter
		icon_state = "town"
		Enter()
			var/towninlist=usr.rettown.Find("Ryuzak")
			if(towninlist == 0)
				usr.rettown += "Ryuzak"
			usr.density = 0
			usr.Move(locate(4,2,2))
			usr.density = 1
			usr.preslocation = "town"
			usr.savex = 17
			usr.savey = 37
			usr.savez = 2
			.=..()
			music = 'dw3town2.mid'
			usr << sound(music,1)
	ryuzakexit
		density = 0
		Enter()
			usr.density = 0
			usr.Move(locate(28,179,1))
			usr.density = 1
			usr.preslocation = "ryuzak"
			.=..()
			music = 'dw3out.mid'
			usr << sound(music,1)
mob
	townfolk
		ryuzakbartender
			chattext = "<font color=#c6f>There are a lot of people coming through here lately.  I wonder what is going on in the world to cause this...</font>"
		ryuzakpriest
			icon = 'priest.dmi'
			icon_state = "west"
			chattext = "<font color=blue>Welcome my child.  May god be with you.</font>"
		ryuzakdude1
			icon = 'dude.dmi'
			icon_state = "dude1south"
			chattext = "<font color=#6cf>The number of monsters outside are becoming more and more ferocious as of late.  You had better equip youself well for venturing out there.</font>"
		ryuzakkid1
			icon = 'kid.dmi'
			icon_state = "kid1south"
			chattext = "<font color=#f90>Daddy says I can't go outside because of all the monsters.</font>"
		ryuzakwelcome
			icon = 'chick.dmi'
			icon_state = "woman2"
			dir = SOUTH
			chattext = "<font color=#f90>Welcome to Ryuzak.  Many adventurers have set out from here, and some do return.  But what they are looking for is unknown to me.</font>"
