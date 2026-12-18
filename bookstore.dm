turf
	icon = 'turfs.dmi'
	bookstoreenter
		icon_state = "town"
		Enter()
			usr.density = 0
			usr.Move(locate(125,2,2))
			usr.density = 1
			usr.preslocation = "town"
			.=..()
			music = 'dw6nukumori.mid'
			usr << sound(music,1)
	bookstoreexit
		Enter()
			usr.density = 0
			usr.Move(locate(129,110,1))
			usr.density = 1
			usr.preslocation = "hellland"
			.=..()
			music = 'dw4yusha.mid'
			usr << sound(music,1)
	mountainiaareawarp
		Enter()
			usr.density = 0
			usr.Move(locate(100,12,1))
			usr.density = 1
			usr.preslocation = "mountainia"
			.=..()
			music = 'dw4yusha.mid'
			usr << sound(music,1)
