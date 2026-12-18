turf
	icon='turfs.dmi'
	ryuzakcaveenter
		Enter()
			usr.density = 0
			usr.Move(locate(19,191,4))
			usr.density = 1
			usr.preslocation = "ryuzak-atlancave"
			.=..()
			music = 'dw6overworld.mid'
			usr << sound(music,1)
		icon_state = "caveenter"
	atlan_ryuzakcaveexitryuzak
		Enter()
			usr.density = 0
			usr.Move(locate(29,188,1))
			usr.density = 1
			usr.preslocation = "ryuzak"
			.=..()
			music = 'dw3out.mid'
			usr << sound(music,1)
		icon_state = "cavestairup"
	atlan_ryuzakcaveexitatlan
		Enter()
			usr.density = 0
			usr.Move(locate(42,183,1))
			usr.density = 1
			usr.preslocation = "natlan"
			.=..()
			music = 'dqmove_a.mid'
			usr << sound(music,1)
		icon_state = "cavestairup"
	atlan_ryuzakcaveenter
		icon_state = "caveenter"
		Enter()
			usr.density = 0
			usr.Move(locate(68,156,4))
			usr.density = 1
			usr.preslocation = "ryuzak-atlancave"
			.=..()
			music = 'dw6overworld.mid'
			usr << sound(music,1)
	shelvillecaveenter
		Enter()
			usr.density = 0
			usr.Move(locate(9,136,4))
			usr.density = 1
			usr.preslocation = "ryuzak-atlancave"
			.=..()
			music = 'dw6overworld.mid'
			usr << sound(music,1)
		icon_state = "caveenter"
	atlan_shelvillecaveexitryuzak
		Enter()
			usr.density = 0
			usr.Move(locate(40,175,1))
			usr.density = 1
			usr.preslocation = "ryuzak"
			.=..()
			music = 'dw3out.mid'
			usr << sound(music,1)
		icon_state = "cavestairup"