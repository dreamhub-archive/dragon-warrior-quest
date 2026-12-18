turf
	icon = 'turfs.dmi'
	atlan_tazman_cave_enterance
		icon_state = "cavestairup"
		Enter()
			usr.density = 0
			var/cavex = 88
			var/cavey = 170
			var/cavez = 1
			usr.Move(locate(cavex,cavey,cavez))
			usr.density = 1
			usr.preslocation = "atlan"
			.=..()
			music = 'dqmove_a.mid'
			usr << sound(music,1)
	atlan_tazman_cave_exit
		icon_state = "cavestairup"
		Enter()
			usr.density = 0
			var/cavex = 88
			var/cavey = 175
			var/cavez = 1
			usr.Move(locate(cavex,cavey,cavez))
			usr.density = 1
			usr.preslocation = "tazman"
			.=..()
			music = 'dw4yusha.mid'
			usr << sound(music,1)
	atlan_tazman_cave_floor_1_2_begin
		icon_state = "cavestairdown"
		Enter()
			usr.density = 0
			var/cavex = 4
			var/cavey = 13
			var/cavez = 4
			usr.Move(locate(cavex,cavey,cavez))
			usr.density = 1
			usr.preslocation = "atlan_tazman_cave"
	atlan_tazman_cave_floor_2_1_begin
		icon_state = "cavestairup"
		Enter()
			usr.density = 0
			var/cavex = 26
			var/cavey = 4
			var/cavez = 4
			usr.Move(locate(cavex,cavey,cavez))
			usr.density = 1
			usr.preslocation = "atlan_tazman_cave"
	atlan_tazman_cave_floor_1_2_end
		icon_state = "cavestairdown"
		Enter()
			usr.density = 0
			var/cavex = 4
			var/cavey = 96
			var/cavez = 4
			usr.Move(locate(cavex,cavey,cavez))
			usr.density = 1
			usr.preslocation = "atlan_tazman_cave"
	atlan_tazman_cave_floor_2_1_end
		icon_state = "cavestairup"
		Enter()
			usr.density = 0
			var/cavex = 23
			var/cavey = 90
			var/cavez = 4
			usr.Move(locate(cavex,cavey,cavez))
			usr.density = 1
			usr.preslocation = "atlan_tazman_cave"
	atlan_tazmanenteranceopening
		Enter()
			usr.density = 0
			var/cavex = 4
			var/cavey = 4
			var/cavez = 4
			usr.Move(locate(cavex,cavey,cavez))
			usr.density = 1
			usr.preslocation = "atlan_tazman_cave"
			.=..()
			music = 'dw1cave.mid'
			usr << sound(music,1)
		icon_state = "caveenter"
	atlan_tazmanexitopening
		Enter()
			usr.density = 0
			var/cavex = 22
			var/cavey = 100
			var/cavez = 4
			usr.Move(locate(cavex,cavey,cavez))
			usr.density = 1
			usr.preslocation = "atlan_tazman_cave"
			.=..()
			music = 'dw1cave.mid'
			usr << sound(music,1)
		icon_state = "caveenter"
