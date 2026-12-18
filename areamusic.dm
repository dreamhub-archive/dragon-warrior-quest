area
	var
		music
	overworld1
		Enter()
			.=..()
			music = 'dw3out.mid'
			usr << sound(music,1)
	overworld2
		Enter()
			.=..()
			music = 'dqmove_a.mid'
			usr << sound(music,1)
	ryuzak
		Enter()
			var/towninlist=usr.rettown.Find("Ryuzak")
			if(towninlist == 0)
				usr.rettown += "Ryuzak"
			.=..()
			music = 'dw3town2.mid'
			usr << sound(music,1)
	ryuzakatlancave
		Enter()
			.=..()
			music = 'dw6overworld.mid'
			usr << sound(music,1)
	atlan
		Enter()
			var/towninlist=usr.rettown.Find("Atlan")
			if(towninlist == 0)
				usr.rettown += "Atlan"
			.=..()
			music = 'dw4town2.mid'
			usr << sound(music,1)
	rubiuscastle
		Enter()
			var/towninlist=usr.rettown.Find("Rubius Castle")
			if(towninlist == 0)
				usr.rettown += "Rubius Castle"
			.=..()
			music = 'dw4siste.mid'
			usr << sound(music,1)
	battlearea
		Enter()
			.=..()
			music = 'dw4batlr.mid'
			usr << sound(music,1)
	jail
		Entered()
			usr.savex = 47
			usr.savey = 59
			usr.savez = 5
			.=..()
			music = 'dw2tower.mid'
			usr << sound(music,1)

