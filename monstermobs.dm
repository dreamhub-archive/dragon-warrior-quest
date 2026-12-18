mob/monster
	dummy
	slime
		numatt = 1
		crithitperc =0
		icon = 'slime.dmi'
		name = "Slime"
		expreward = 4
		gold = 2
		str = 4
		def = 5
		agl = 9
		hp = 8
		mp = 0
		density = 0


	raven
		numatt = 1
		crithitperc =0
		icon = 'blackraven.dmi'
		icon_state = "0,0"
		name = "Black Raven"
		expreward = 6
		gold = 3
		str = 10
		def	= 6
		agl = 6
		hp = 9
		mp = 0
		density = 0
		var
			up11
			upup11
			right11
			upright11
			upupright11
		New()
			..()
			up11 = new /mob/monster/raven_up1(get_step(src,NORTH))
			right11 = new /mob/monster/raven_right1(get_step(src,EAST))
			upright11 = new /mob/monster/raven_upright1(get_step(src,EAST|NORTH))
			src.loc = locate(x,y+1,z)
			upup11 = new /mob/monster/raven_upup1(get_step(src,NORTHEAST|NORTHWEST))
			upupright11 = new /mob/monster/raven_upupright1(get_step(src,NORTH|EAST|NORTH))
			src.loc = locate(x,y-1,z)
		Del()
			del(up11)
			del(upup11)
			del(right11)
			del(upright11)
			del(upupright11)
			..()
	raven_up1
		icon = 'blackraven.dmi'
		icon_state = "0,1"
	raven_upup1
		icon = 'blackraven.dmi'
		icon_state = "0,2"
	raven_right1
		icon = 'blackraven.dmi'
		icon_state = "1,0"
	raven_upright1
		icon = 'blackraven.dmi'
		icon_state = "1,1"
	raven_upupright1
		icon = 'blackraven.dmi'
		icon_state = "1,2"



	hornedrabbit
		numatt = 1
		crithitperc =0
		icon = 'hornedrabbit.dmi'
		icon_state = "1,0"
		name = "Horned Rabbit"
		expreward = 8
		gold = 3
		str = 12
		def = 8
		agl = 5
		hp = 10
		mp = 0
		density = 0
		var
			left11
			upleft11
			up11
			upright11
			right11
		New()
			..()
			left11 = new /mob/monster/hornedrabbit_left1(get_step(src,WEST))
			upleft11 = new /mob/monster/hornedrabbit_upleft1(get_step(src,NORTH|WEST))
			up11 = new /mob/monster/hornedrabbit_up1(get_step(src,NORTH))
			upright11 = new /mob/monster/hornedrabbit_upright1(get_step(src,EAST|NORTH))
			right11 = new /mob/monster/hornedrabbit_right1(get_step(src,EAST))
		Del()
			del(upleft11)
			del(left11)
			del(up11)
			del(right11)
			del(upright11)
			..()
	hornedrabbit_left1
		icon = 'hornedrabbit.dmi'
		icon_state = "0,0"
	hornedrabbit_upleft1
		icon = 'hornedrabbit.dmi'
		icon_state = "0,1"
	hornedrabbit_up1
		icon = 'hornedrabbit.dmi'
		icon_state = "1,1"
	hornedrabbit_upright1
		icon = 'hornedrabbit.dmi'
		icon_state = "2,1"
	hornedrabbit_right1
		icon = 'hornedrabbit.dmi'
		icon_state = "2,0"



	giantanteater
		numatt = 1
		crithitperc =0
		icon = 'giantanteater.dmi'
		icon_state = "1,0"
		name = "Giant Anteater"
		expreward = 12
		gold = 4
		str = 13
		def = 8
		agl = 6
		hp = 13
		mp = 0
		density = 0
		var
			left11
			upleft11
			up11
			upright11
			right11
		New()
			..()
			left11 = new /mob/monster/giantanteater_left1(get_step(src,WEST))
			upleft11 = new /mob/monster/giantanteater_upleft1(get_step(src,NORTH|WEST))
			up11 = new /mob/monster/giantanteater_up1(get_step(src,NORTH))
			upright11 = new /mob/monster/giantanteater_upright1(get_step(src,EAST|NORTH))
			right11 = new /mob/monster/giantanteater_right1(get_step(src,EAST))
		Del()
			del(upleft11)
			del(left11)
			del(up11)
			del(right11)
			del(upright11)
			..()
	giantanteater_left1
		icon = 'giantanteater.dmi'
		icon_state = "0,0"
	giantanteater_upleft1
		icon = 'giantanteater.dmi'
		icon_state = "0,1"
	giantanteater_up1
		icon = 'giantanteater.dmi'
		icon_state = "1,1"
	giantanteater_upright1
		icon = 'giantanteater.dmi'
		icon_state = "2,1"
	giantanteater_right1
		icon = 'giantanteater.dmi'
		icon_state = "2,0"



	babble
		numatt = 1
		crithitperc =0
		icon = 'babble.dmi'
		icon_state = "0,0"
		name = "Babble"
		expreward = 16
		gold = 8
		str = 16
		def = 9
		agl = 12
		hp = 10
		mp = 0
		density = 0
		var
			up11
			right11
			upright11
		New()
			..()
			up11 = new /mob/monster/babble_up1(get_step(src,NORTH))
			right11 = new /mob/monster/babble_right1(get_step(src,EAST))
			upright11 = new /mob/monster/babble_upright1(get_step(src,EAST|NORTH))
		Del()
			del(up11)
			del(right11)
			del(upright11)
			..()
	babble_up1
		icon = 'babble.dmi'
		icon_state = "0,1"
	babble_right1
		icon = 'babble.dmi'
		icon_state = "1,0"
	babble_upright1
		icon = 'babble.dmi'
		icon_state = "1,1"


	magician
		numatt = 1
		crithitperc =0
		icon = 'magician.dmi'
		icon_state = "1,0"
		name = "Magician"
		expreward = 20
		gold = 10
		str = 15
		def = 15
		agl = 12
		hp = 23
		mp = 4
		density = 0
		var
			upupleft11
			upup11
			upupright11
			upleft11
			upright11
			right11
			left11
			up11
		New()
			..()
			src.loc = locate(x,y+1,z)
			upupleft11 = new /mob/monster/magician_upupleft1(get_step(src,NORTH|WEST))
			upup11 = new /mob/monster/magician_upup1(get_step(src,NORTH))
			upupright11 = new /mob/monster/magician_upupright1(get_step(src,NORTH|EAST))
			upleft11 = new /mob/monster/magician_upleft1(get_step(src,WEST))
			upright11 = new /mob/monster/magician_upright1(get_step(src,EAST))
			left11 = new /mob/monster/magician_left1(get_step(src,SOUTH|WEST))
			right11 = new /mob/monster/magician_right1(get_step(src,SOUTH|EAST))
			src.loc = locate(x,y-1,z)
			up11 = new /mob/monster/magician_up1(get_step(src,NORTH))
		Del()
			del(upupleft11)
			del(upup11)
			del(upupright11)
			del(upleft11)
			del(upright11)
			del(right11)
			del(left11)
			del(up11)
			..()
	magician_upupleft1
		icon = 'magician.dmi'
		icon_state = "0,2"
	magician_upup1
		icon = 'magician.dmi'
		icon_state = "1,2"
	magician_upupright1
		icon = 'magician.dmi'
		icon_state = "2,2"
	magician_upleft1
		icon = 'magician.dmi'
		icon_state = "0,1"
	magician_up1
		icon = 'magician.dmi'
		icon_state = "1,1"
	magician_upright1
		icon = 'magician.dmi'
		icon_state = "2,1"
	magician_left1
		icon = 'magician.dmi'
		icon_state = "0,0"
	magician_right1
		icon = 'magician.dmi'
		icon_state = "2,0"


	vampirecat
		numatt = 1
		crithitperc =0
		icon = 'vampirecat.dmi'
		icon_state = "1,0"
		name = "Vampire Cat"
		expreward = 65
		gold = 20
		str = 48
		def = 49
		agl = 28
		hp = 40
		mp = 4
		density = 0
		var
			upupleft11
			upup11
			upupright11
			upleft11
			upright11
			right11
			left11
			up11
		New()
			..()
			src.loc = locate(x,y+1,z)
			upupleft11 = new /mob/monster/vampirecat_upupleft1(get_step(src,NORTH|WEST))
			upup11 = new /mob/monster/vampirecat_upup1(get_step(src,NORTH))
			upupright11 = new /mob/monster/vampirecat_upupright1(get_step(src,NORTH|EAST))
			upleft11 = new /mob/monster/vampirecat_upleft1(get_step(src,WEST))
			upright11 = new /mob/monster/vampirecat_upright1(get_step(src,EAST))
			left11 = new /mob/monster/vampirecat_left1(get_step(src,SOUTH|WEST))
			right11 = new /mob/monster/vampirecat_right1(get_step(src,SOUTH|EAST))
			src.loc = locate(x,y-1,z)
			up11 = new /mob/monster/vampirecat_up1(get_step(src,NORTH))
		Del()
			del(upupleft11)
			del(upup11)
			del(upupright11)
			del(upleft11)
			del(upright11)
			del(right11)
			del(left11)
			del(up11)
			..()
	vampirecat_upupleft1
		icon = 'vampirecat.dmi'
		icon_state = "0,2"
	vampirecat_upup1
		icon = 'vampirecat.dmi'
		icon_state = "1,2"
	vampirecat_upupright1
		icon = 'vampirecat.dmi'
		icon_state = "2,2"
	vampirecat_upleft1
		icon = 'vampirecat.dmi'
		icon_state = "0,1"
	vampirecat_up1
		icon = 'vampirecat.dmi'
		icon_state = "1,1"
	vampirecat_upright1
		icon = 'vampirecat.dmi'
		icon_state = "2,1"
	vampirecat_left1
		icon = 'vampirecat.dmi'
		icon_state = "0,0"
	vampirecat_right1
		icon = 'vampirecat.dmi'
		icon_state = "2,0"


	scorpionwasp
		numatt = 1
		crithitperc =0
		icon = 'scorpionwasp.dmi'
		icon_state = "0,0"
		name = "Scorpion Wasp"
		expreward = 14
		gold = 6
		str = 18
		def = 11
		agl = 10
		hp = 12
		mp = 4
		density = 0
		var
			up11
			upup11
			right11
			upright11
			upupright11
		New()
			..()
			up11 = new /mob/monster/scorpionwasp_up1(get_step(src,NORTH))
			right11 = new /mob/monster/scorpionwasp_right1(get_step(src,EAST))
			upright11 = new /mob/monster/scorpionwasp_upright1(get_step(src,EAST|NORTH))
			src.loc = locate(x,y+1,z)
			upup11 = new /mob/monster/scorpionwasp_upup1(get_step(src,NORTHEAST|NORTHWEST))
			upupright11 = new /mob/monster/scorpionwasp_upupright1(get_step(src,NORTH|EAST|NORTH))
			src.loc = locate(x,y-1,z)
		Del()
			del(up11)
			del(upup11)
			del(right11)
			del(upright11)
			del(upupright11)
			..()
	scorpionwasp_up1
		icon = 'scorpionwasp.dmi'
		icon_state = "0,1"
	scorpionwasp_upup1
		icon = 'scorpionwasp.dmi'
		icon_state = "0,2"
	scorpionwasp_right1
		icon = 'scorpionwasp.dmi'
		icon_state = "1,0"
	scorpionwasp_upright1
		icon = 'scorpionwasp.dmi'
		icon_state = "1,1"
	scorpionwasp_upupright1
		icon = 'scorpionwasp.dmi'
		icon_state = "1,2"



	catapila
		numatt = 1
		crithitperc =0
		icon = 'catapila.dmi'
		icon_state = "1,0"
		name = "Catapila"
		expreward = 35
		gold = 12
		str = 33
		def = 25
		agl = 11
		hp = 50
		mp = 7
		density = 0
		var
			upupleft11
			upup11
			upupright11
			upleft11
			upright11
			right11
			left11
			up11
		New()
			..()
			src.loc = locate(x,y+1,z)
			upupleft11 = new /mob/monster/catapila_upupleft1(get_step(src,NORTH|WEST))
			upup11 = new /mob/monster/catapila_upup1(get_step(src,NORTH))
			upupright11 = new /mob/monster/catapila_upupright1(get_step(src,NORTH|EAST))
			upleft11 = new /mob/monster/catapila_upleft1(get_step(src,WEST))
			upright11 = new /mob/monster/catapila_upright1(get_step(src,EAST))
			left11 = new /mob/monster/catapila_left1(get_step(src,SOUTH|WEST))
			right11 = new /mob/monster/catapila_right1(get_step(src,SOUTH|EAST))
			src.loc = locate(x,y-1,z)
			up11 = new /mob/monster/catapila_up1(get_step(src,NORTH))
		Del()
			del(upupleft11)
			del(upup11)
			del(upupright11)
			del(upleft11)
			del(upright11)
			del(right11)
			del(left11)
			del(up11)
			..()
	catapila_upupleft1
		icon = 'catapila.dmi'
		icon_state = "0,2"
	catapila_upup1
		icon = 'catapila.dmi'
		icon_state = "1,2"
	catapila_upupright1
		icon = 'catapila.dmi'
		icon_state = "2,2"
	catapila_upleft1
		icon = 'catapila.dmi'
		icon_state = "0,1"
	catapila_up1
		icon = 'catapila.dmi'
		icon_state = "1,1"
	catapila_upright1
		icon = 'catapila.dmi'
		icon_state = "2,1"
	catapila_left1
		icon = 'catapila.dmi'
		icon_state = "0,0"
	catapila_right1
		icon = 'catapila.dmi'
		icon_state = "2,0"


	redslime
		numatt = 1
		crithitperc =0
		icon = 'redslime.dmi'
		name = "Red Slime"
		expreward = 8
		gold = 2
		str = 18
		def = 6
		agl = 7
		hp = 6
		mp = 0
		density = 0


	madhound
		numatt = 1
		crithitperc =0
		icon = 'madhound.dmi'
		icon_state = "1,0"
		name = "Madhound"
		expreward = 53
		gold = 14
		str = 42
		def = 22
		agl = 16
		hp = 40
		mp = 4
		density = 0
		var
			left11
			upleft11
			up11
			upright11
			right11
		New()
			..()
			left11 = new /mob/monster/madhound_left1(get_step(src,WEST))
			upleft11 = new /mob/monster/madhound_upleft1(get_step(src,NORTH|WEST))
			up11 = new /mob/monster/madhound_up1(get_step(src,NORTH))
			upright11 = new /mob/monster/madhound_upright1(get_step(src,EAST|NORTH))
			right11 = new /mob/monster/madhound_right1(get_step(src,EAST))
		Del()
			del(upleft11)
			del(left11)
			del(up11)
			del(right11)
			del(upright11)
			..()
	madhound_left1
		icon = 'madhound.dmi'
		icon_state = "0,0"
	madhound_upleft1
		icon = 'madhound.dmi'
		icon_state = "0,1"
	madhound_up1
		icon = 'madhound.dmi'
		icon_state = "1,1"
	madhound_upright1
		icon = 'madhound.dmi'
		icon_state = "2,1"
	madhound_right1
		icon = 'madhound.dmi'
		icon_state = "2,0"


	gascloud
		numatt = 1
		crithitperc =0
		icon = 'gascloud.dmi'
		icon_state = "1,0"
		name = "Gas Cloud"
		expreward = 35
		gold = 14
		str = 22
		def = 14
		agl = 28
		hp = 25
		mp = 18
		density = 0
		var
			left11
			upleft11
			up11
			upright11
			right11
		New()
			..()
			left11 = new /mob/monster/gascloud_left1(get_step(src,WEST))
			upleft11 = new /mob/monster/gascloud_upleft1(get_step(src,NORTH|WEST))
			up11 = new /mob/monster/gascloud_up1(get_step(src,NORTH))
			upright11 = new /mob/monster/gascloud_upright1(get_step(src,EAST|NORTH))
			right11 = new /mob/monster/gascloud_right1(get_step(src,EAST))
		Del()
			del(upleft11)
			del(left11)
			del(up11)
			del(right11)
			del(upright11)
			..()
	gascloud_left1
		icon = 'gascloud.dmi'
		icon_state = "0,0"
	gascloud_upleft1
		icon = 'gascloud.dmi'
		icon_state = "0,1"
	gascloud_up1
		icon = 'gascloud.dmi'
		icon_state = "1,1"
	gascloud_upright1
		icon = 'gascloud.dmi'
		icon_state = "2,1"
	gascloud_right1
		icon = 'gascloud.dmi'
		icon_state = "2,0"


	rougenite
		numatt = 1
		crithitperc =15
		icon = 'rougenite.dmi'
		icon_state = "1,0"
		name = "RougeNite"
		expreward = 68
		gold = 30
		str = 47
		def = 50
		agl = 10
		hp = 55
		mp = 0
		density = 0
		var
			upupleft11
			upup11
			upupright11
			upleft11
			upright11
			right11
			left11
			up11
		New()
			..()
			src.loc = locate(x,y+1,z)
			upupleft11 = new /mob/monster/rougeknight_upupleft1(get_step(src,NORTH|WEST))
			upup11 = new /mob/monster/rougeknight_upup1(get_step(src,NORTH))
			upupright11 = new /mob/monster/rougeknight_upupright1(get_step(src,NORTH|EAST))
			upleft11 = new /mob/monster/rougeknight_upleft1(get_step(src,WEST))
			upright11 = new /mob/monster/rougeknight_upright1(get_step(src,EAST))
			left11 = new /mob/monster/rougeknight_left1(get_step(src,SOUTH|WEST))
			right11 = new /mob/monster/rougeknight_right1(get_step(src,SOUTH|EAST))
			src.loc = locate(x,y-1,z)
			up11 = new /mob/monster/rougeknight_up1(get_step(src,NORTH))
		Del()
			del(upupleft11)
			del(upup11)
			del(upupright11)
			del(upleft11)
			del(upright11)
			del(right11)
			del(left11)
			del(up11)
			..()
	rougeknight_upupleft1
		icon = 'rougenite.dmi'
		icon_state = "0,2"
	rougeknight_upup1
		icon = 'rougenite.dmi'
		icon_state = "1,2"
	rougeknight_upupright1
		icon = 'rougenite.dmi'
		icon_state = "2,2"
	rougeknight_upleft1
		icon = 'rougenite.dmi'
		icon_state = "0,1"
	rougeknight_up1
		icon = 'rougenite.dmi'
		icon_state = "1,1"
	rougeknight_upright1
		icon = 'rougenite.dmi'
		icon_state = "2,1"
	rougeknight_left1
		icon = 'rougenite.dmi'
		icon_state = "0,0"
	rougeknight_right1
		icon = 'rougenite.dmi'
		icon_state = "2,0"


	drakee
		numatt = 1
		crithitperc =0
		icon = 'drakee.dmi'
		icon_state = "0,0"
		name = "Drakee"
		expreward = 3
		gold = 6
		str = 9
		def = 6
		agl = 5
		hp = 6
		mp = 0
		density = 0
		var
			up11
			right11
			upright11
		New()
			..()
			up11 = new /mob/monster/drakee_up1(get_step(src,NORTH))
			right11 = new /mob/monster/drakee_right1(get_step(src,EAST))
			upright11 = new /mob/monster/drakee_upright1(get_step(src,EAST|NORTH))
		Del()
			del(up11)
			del(right11)
			del(upright11)
			..()
	drakee_up1
		icon = 'drakee.dmi'
		icon_state = "0,1"
	drakee_right1
		icon = 'drakee.dmi'
		icon_state = "1,0"
	drakee_upright1
		icon = 'drakee.dmi'
		icon_state = "1,1"


	armyant
		numatt = 1
		crithitperc =0
		icon = 'armyant.dmi'
		icon_state = "0,0"
		name = "Army Ant"
		expreward = 4
		gold = 2
		str = 19
		def = 13
		agl = 8
		hp = 12
		mp = 0
		density = 0
		var
			up11
			right11
			upright11
		New()
			..()
			up11 = new /mob/monster/armyant_up1(get_step(src,NORTH))
			right11 = new /mob/monster/armyant_right1(get_step(src,EAST))
			upright11 = new /mob/monster/armyant_upright1(get_step(src,EAST|NORTH))
		Del()
			del(up11)
			del(right11)
			del(upright11)
			..()
	armyant_up1
		icon = 'armyant.dmi'
		icon_state = "0,1"
	armyant_right1
		icon = 'armyant.dmi'
		icon_state = "1,0"
	armyant_upright1
		icon = 'armyant.dmi'
		icon_state = "1,1"


	putrepup
		numatt = 1
		crithitperc =0
		icon = 'putrepup.dmi'
		icon_state = "1,0"
		name = "PutrePup"
		expreward = 29
		gold = 15
		str = 28
		def = 4
		agl = 11
		hp = 50
		mp = 30
		density = 0
		var
			left11
			upleft11
			up11
			upright11
			right11
		New()
			..()
			left11 = new /mob/monster/putrepup_left1(get_step(src,WEST))
			upleft11 = new /mob/monster/putrepup_upleft1(get_step(src,NORTH|WEST))
			up11 = new /mob/monster/putrepup_up1(get_step(src,NORTH))
			upright11 = new /mob/monster/putrepup_upright1(get_step(src,EAST|NORTH))
			right11 = new /mob/monster/putrepup_right1(get_step(src,EAST))
		Del()
			del(upleft11)
			del(left11)
			del(up11)
			del(right11)
			del(upright11)
			..()
	putrepup_left1
		icon = 'putrepup.dmi'
		icon_state = "0,0"
	putrepup_upleft1
		icon = 'putrepup.dmi'
		icon_state = "0,1"
	putrepup_up1
		icon = 'putrepup.dmi'
		icon_state = "1,1"
	putrepup_upright1
		icon = 'putrepup.dmi'
		icon_state = "2,1"
	putrepup_right1
		icon = 'putrepup.dmi'
		icon_state = "2,0"


	almiraj
		numatt = 1
		crithitperc =0
		icon = 'almiraj.dmi'
		icon_state = "1,0"
		name = "Almiraj"
		expreward = 14
		gold = 8
		str = 21
		def = 12
		agl = 9
		hp = 20
		mp = 6
		density = 0
		var
			left11
			upleft11
			up11
			upright11
			right11
		New()
			..()
			left11 = new /mob/monster/almiraj_left1(get_step(src,WEST))
			upleft11 = new /mob/monster/almiraj_upleft1(get_step(src,NORTH|WEST))
			up11 = new /mob/monster/almiraj_up1(get_step(src,NORTH))
			upright11 = new /mob/monster/almiraj_upright1(get_step(src,EAST|NORTH))
			right11 = new /mob/monster/almiraj_right1(get_step(src,EAST))
		Del()
			del(upleft11)
			del(left11)
			del(up11)
			del(right11)
			del(upright11)
			..()
	almiraj_left1
		icon = 'almiraj.dmi'
		icon_state = "0,0"
	almiraj_upleft1
		icon = 'almiraj.dmi'
		icon_state = "0,1"
	almiraj_up1
		icon = 'almiraj.dmi'
		icon_state = "1,1"
	almiraj_upright1
		icon = 'almiraj.dmi'
		icon_state = "2,1"
	almiraj_right1
		icon = 'almiraj.dmi'
		icon_state = "2,0"


	wildape
		numatt = 1
		crithitperc =20
		icon = 'wildape.dmi'
		icon_state = "1,0"
		name = "WildApe"
		expreward = 60
		gold = 30
		str = 55
		def = 40
		agl = 21
		hp = 60
		mp = 0
		density = 0
		var
			loc03
			loc13
			loc23
			loc33
			loc02
			loc12
			loc22
			loc32
			loc01
			loc11
			loc21
			loc31
			loc00 //loc01 is skipped since that is where the mob is located
			loc10
			loc20
			loc30

		New()
			..()
			src.loc = locate(x,y+2,z)
			loc01 = new /mob/monster/wildapeloc01(get_step(src,SOUTH|WEST))
			loc02 = new /mob/monster/wildapeloc02(get_step(src,WEST))
			loc03 = new /mob/monster/wildapeloc03(get_step(src,NORTH|WEST))
			loc13 = new /mob/monster/wildapeloc13(get_step(src,NORTH))
			loc23 = new /mob/monster/wildapeloc23(get_step(src,NORTH|EAST))
			loc22 = new /mob/monster/wildapeloc22(get_step(src,EAST))
			src.loc = locate(x+1,y,z)
			loc11 = new /mob/monster/wildapeloc11(get_step(src,SOUTH|WEST))
			loc12 = new /mob/monster/wildapeloc12(get_step(src,WEST))
			loc33 = new /mob/monster/wildapeloc33(get_step(src,NORTH|EAST))
			loc32 = new /mob/monster/wildapeloc32(get_step(src,EAST))
			loc31 = new /mob/monster/wildapeloc31(get_step(src,SOUTH|EAST))
			loc21 = new /mob/monster/wildapeloc21(get_step(src,SOUTH))
			src.loc = locate(x,y-2,z)
			loc30 = new /mob/monster/wildapeloc30(get_step(src,EAST))
			src.loc = locate(x-1,y,z)
			loc00 = new /mob/monster/wildapeloc00(get_step(src,WEST))
			loc20 = new /mob/monster/wildapeloc20(get_step(src,EAST))
		Del()
			del(loc00)
			del(loc01)
			del(loc02)
			del(loc03)
			del(loc11)
			del(loc12)
			del(loc13)
			del(loc20)
			del(loc21)
			del(loc22)
			del(loc23)
			del(loc30)
			del(loc31)
			del(loc32)
			del(loc33)
			..()
	wildapeloc00
		icon = 'wildape.dmi'
		icon_state = "0,0"
	wildapeloc01
		icon = 'wildape.dmi'
		icon_state = "0,1"
	wildapeloc02
		icon = 'wildape.dmi'
		icon_state = "0,2"
	wildapeloc03
		icon = 'wildape.dmi'
		icon_state = "0,3"
	wildapeloc11
		icon = 'wildape.dmi'
		icon_state = "1,1"
	wildapeloc12
		icon = 'wildape.dmi'
		icon_state = "1,2"
	wildapeloc13
		icon = 'wildape.dmi'
		icon_state = "1,3"
	wildapeloc20
		icon = 'wildape.dmi'
		icon_state = "2,0"
	wildapeloc21
		icon = 'wildape.dmi'
		icon_state = "2,1"
	wildapeloc22
		icon = 'wildape.dmi'
		icon_state = "2,2"
	wildapeloc23
		icon = 'wildape.dmi'
		icon_state = "2,3"
	wildapeloc30
		icon = 'wildape.dmi'
		icon_state = "3,0"
	wildapeloc31
		icon = 'wildape.dmi'
		icon_state = "3,1"
	wildapeloc32
		icon = 'wildape.dmi'
		icon_state = "3,2"
	wildapeloc33
		icon = 'wildape.dmi'
		icon_state = "3,3"


	kingfroggore
		numatt = 1
		crithitperc =0
		icon = 'kingfroggore.dmi'
		icon_state = "1,0"
		name = "King Froggore"
		expreward = 70
		gold = 23
		str = 49
		def = 37
		agl = 18
		hp = 38
		mp = 30
		density = 0
		var
			upupleft11
			upup11
			upupright11
			upleft11
			upright11
			right11
			left11
			up11
		New()
			..()
			src.loc = locate(x,y+1,z)
			upupleft11 = new /mob/monster/kingfroggore_upupleft1(get_step(src,NORTH|WEST))
			upup11 = new /mob/monster/kingfroggore_upup1(get_step(src,NORTH))
			upupright11 = new /mob/monster/kingfroggore_upupright1(get_step(src,NORTH|EAST))
			upleft11 = new /mob/monster/kingfroggore_upleft1(get_step(src,WEST))
			upright11 = new /mob/monster/kingfroggore_upright1(get_step(src,EAST))
			left11 = new /mob/monster/kingfroggore_left1(get_step(src,SOUTH|WEST))
			right11 = new /mob/monster/kingfroggore_right1(get_step(src,SOUTH|EAST))
			src.loc = locate(x,y-1,z)
			up11 = new /mob/monster/kingfroggore_up1(get_step(src,NORTH))
		Del()
			del(upupleft11)
			del(upup11)
			del(upupright11)
			del(upleft11)
			del(upright11)
			del(right11)
			del(left11)
			del(up11)
			..()
	kingfroggore_upupleft1
		icon = 'kingfroggore.dmi'
		icon_state = "0,2"
	kingfroggore_upup1
		icon = 'kingfroggore.dmi'
		icon_state = "1,2"
	kingfroggore_upupright1
		icon = 'kingfroggore.dmi'
		icon_state = "2,2"
	kingfroggore_upleft1
		icon = 'kingfroggore.dmi'
		icon_state = "0,1"
	kingfroggore_up1
		icon = 'kingfroggore.dmi'
		icon_state = "1,1"
	kingfroggore_upright1
		icon = 'kingfroggore.dmi'
		icon_state = "2,1"
	kingfroggore_left1
		icon = 'kingfroggore.dmi'
		icon_state = "0,0"
	kingfroggore_right1
		icon = 'kingfroggore.dmi'
		icon_state = "2,0"


	flamepede
		numatt = 1
		crithitperc =0
		icon = 'flamepede.dmi'
		icon_state = "1,0"
		name = "Flamepede"
		expreward = 73
		gold = 35
		str = 45
		def = 40
		agl = 20
		hp = 45
		mp = 0
		density = 0
		var
			upupleft11
			upup11
			upupright11
			upleft11
			upright11
			right11
			left11
			up11
		New()
			..()
			src.loc = locate(x,y+1,z)
			upupleft11 = new /mob/monster/flamepede_upupleft1(get_step(src,NORTH|WEST))
			upup11 = new /mob/monster/flamepede_upup1(get_step(src,NORTH))
			upupright11 = new /mob/monster/flamepede_upupright1(get_step(src,NORTH|EAST))
			upleft11 = new /mob/monster/flamepede_upleft1(get_step(src,WEST))
			upright11 = new /mob/monster/flamepede_upright1(get_step(src,EAST))
			left11 = new /mob/monster/flamepede_left1(get_step(src,SOUTH|WEST))
			right11 = new /mob/monster/flamepede_right1(get_step(src,SOUTH|EAST))
			src.loc = locate(x,y-1,z)
			up11 = new /mob/monster/flamepede_up1(get_step(src,NORTH))
		Del()
			del(upupleft11)
			del(upup11)
			del(upupright11)
			del(upleft11)
			del(upright11)
			del(right11)
			del(left11)
			del(up11)
			..()
	flamepede_upupleft1
		icon = 'flamepede.dmi'
		icon_state = "0,2"
	flamepede_upup1
		icon = 'flamepede.dmi'
		icon_state = "1,2"
	flamepede_upupright1
		icon = 'flamepede.dmi'
		icon_state = "2,2"
	flamepede_upleft1
		icon = 'flamepede.dmi'
		icon_state = "0,1"
	flamepede_up1
		icon = 'flamepede.dmi'
		icon_state = "1,1"
	flamepede_upright1
		icon = 'flamepede.dmi'
		icon_state = "2,1"
	flamepede_left1
		icon = 'flamepede.dmi'
		icon_state = "0,0"
	flamepede_right1
		icon = 'flamepede.dmi'
		icon_state = "2,0"

	metalslime
		magicdef = 1
		fleerate = 40
		numatt = 1
		crithitperc =0
		icon = 'metalslime.dmi'
		name = "Metal Slime"
		expreward = 4140
		gold = 5
		str = 40
		def = 1023
		agl = 47
		hp = 4
		mp = 12
		density = 0


	killerape
		numatt = 1
		crithitperc = 15
		icon = 'killerape.dmi'
		icon_state = "1,0"
		name = "KillerApe"
		expreward = 170
		gold = 45
		str = 80
		def = 52
		agl = 26
		hp = 40
		mp = 6
		density = 0
		var
			loc03
			loc13
			loc23
			loc33
			loc02
			loc12
			loc22
			loc32
			loc01
			loc11
			loc21
			loc31
			loc00 //loc01 is skipped since that is where the mob is located
			loc10
			loc20
			loc30

		New()
			..()
			src.loc = locate(x,y+2,z)
			loc01 = new /mob/monster/killerapeloc01(get_step(src,SOUTH|WEST))
			loc02 = new /mob/monster/killerapeloc02(get_step(src,WEST))
			loc03 = new /mob/monster/killerapeloc03(get_step(src,NORTH|WEST))
			loc13 = new /mob/monster/killerapeloc13(get_step(src,NORTH))
			loc23 = new /mob/monster/killerapeloc23(get_step(src,NORTH|EAST))
			loc22 = new /mob/monster/killerapeloc22(get_step(src,EAST))
			src.loc = locate(x+1,y,z)
			loc11 = new /mob/monster/killerapeloc11(get_step(src,SOUTH|WEST))
			loc12 = new /mob/monster/killerapeloc12(get_step(src,WEST))
			loc33 = new /mob/monster/killerapeloc33(get_step(src,NORTH|EAST))
			loc32 = new /mob/monster/killerapeloc32(get_step(src,EAST))
			loc31 = new /mob/monster/killerapeloc31(get_step(src,SOUTH|EAST))
			loc21 = new /mob/monster/killerapeloc21(get_step(src,SOUTH))
			src.loc = locate(x,y-2,z)
			loc30 = new /mob/monster/killerapeloc30(get_step(src,EAST))
			src.loc = locate(x-1,y,z)
			loc00 = new /mob/monster/killerapeloc00(get_step(src,WEST))
			loc20 = new /mob/monster/killerapeloc20(get_step(src,EAST))
		Del()
			del(loc00)
			del(loc01)
			del(loc02)
			del(loc03)
			del(loc11)
			del(loc12)
			del(loc13)
			del(loc20)
			del(loc21)
			del(loc22)
			del(loc23)
			del(loc30)
			del(loc31)
			del(loc32)
			del(loc33)
			..()
	killerapeloc00
		icon = 'killerape.dmi'
		icon_state = "0,0"
	killerapeloc01
		icon = 'killerape.dmi'
		icon_state = "0,1"
	killerapeloc02
		icon = 'killerape.dmi'
		icon_state = "0,2"
	killerapeloc03
		icon = 'killerape.dmi'
		icon_state = "0,3"
	killerapeloc11
		icon = 'killerape.dmi'
		icon_state = "1,1"
	killerapeloc12
		icon = 'killerape.dmi'
		icon_state = "1,2"
	killerapeloc13
		icon = 'killerape.dmi'
		icon_state = "1,3"
	killerapeloc20
		icon = 'killerape.dmi'
		icon_state = "2,0"
	killerapeloc21
		icon = 'killerape.dmi'
		icon_state = "2,1"
	killerapeloc22
		icon = 'killerape.dmi'
		icon_state = "2,2"
	killerapeloc23
		icon = 'killerape.dmi'
		icon_state = "2,3"
	killerapeloc30
		icon = 'killerape.dmi'
		icon_state = "3,0"
	killerapeloc31
		icon = 'killerape.dmi'
		icon_state = "3,1"
	killerapeloc32
		icon = 'killerape.dmi'
		icon_state = "3,2"
	killerapeloc33
		icon = 'killerape.dmi'
		icon_state = "3,3"


	deadhound
		numatt = 1
		crithitperc =0
		icon = 'deadhound.dmi'
		icon_state = "1,0"
		name = "DeadHound"
		expreward = 95
		gold = 20
		str = 67
		def = 45
		agl = 20
		hp = 42
		mp = 5
		density = 0
		var
			left11
			upleft11
			up11
			upright11
			right11
		New()
			..()
			left11 = new /mob/monster/deadhound_left1(get_step(src,WEST))
			upleft11 = new /mob/monster/deadhound_upleft1(get_step(src,NORTH|WEST))
			up11 = new /mob/monster/deadhound_up1(get_step(src,NORTH))
			upright11 = new /mob/monster/deadhound_upright1(get_step(src,EAST|NORTH))
			right11 = new /mob/monster/deadhound_right1(get_step(src,EAST))
		Del()
			del(upleft11)
			del(left11)
			del(up11)
			del(right11)
			del(upright11)
			..()
	deadhound_left1
		icon = 'deadhound.dmi'
		icon_state = "0,0"
	deadhound_upleft1
		icon = 'deadhound.dmi'
		icon_state = "0,1"
	deadhound_up1
		icon = 'deadhound.dmi'
		icon_state = "1,1"
	deadhound_upright1
		icon = 'deadhound.dmi'
		icon_state = "2,1"
	deadhound_right1
		icon = 'deadhound.dmi'
		icon_state = "2,0"


	hellarmor
		numatt = 1
		crithitperc =25
		icon = 'hellarmor.dmi'
		icon_state = "1,0"
		name = "HellArmor"
		expreward = 315
		gold = 57
		str = 90
		def = 100
		agl = 23
		hp = 60
		mp = 0
		density = 0
		var
			upupleft11
			upup11
			upupright11
			upleft11
			upright11
			right11
			left11
			up11
		New()
			..()
			src.loc = locate(x,y+1,z)
			upupleft11 = new /mob/monster/hellarmor_upupleft1(get_step(src,NORTH|WEST))
			upup11 = new /mob/monster/hellarmor_upup1(get_step(src,NORTH))
			upupright11 = new /mob/monster/hellarmor_upupright1(get_step(src,NORTH|EAST))
			upleft11 = new /mob/monster/hellarmor_upleft1(get_step(src,WEST))
			upright11 = new /mob/monster/hellarmor_upright1(get_step(src,EAST))
			left11 = new /mob/monster/hellarmor_left1(get_step(src,SOUTH|WEST))
			right11 = new /mob/monster/hellarmor_right1(get_step(src,SOUTH|EAST))
			src.loc = locate(x,y-1,z)
			up11 = new /mob/monster/hellarmor_up1(get_step(src,NORTH))
		Del()
			del(upupleft11)
			del(upup11)
			del(upupright11)
			del(upleft11)
			del(upright11)
			del(right11)
			del(left11)
			del(up11)
			..()
	hellarmor_upupleft1
		icon = 'hellarmor.dmi'
		icon_state = "0,2"
	hellarmor_upup1
		icon = 'hellarmor.dmi'
		icon_state = "1,2"
	hellarmor_upupright1
		icon = 'hellarmor.dmi'
		icon_state = "2,2"
	hellarmor_upleft1
		icon = 'hellarmor.dmi'
		icon_state = "0,1"
	hellarmor_up1
		icon = 'hellarmor.dmi'
		icon_state = "1,1"
	hellarmor_upright1
		icon = 'hellarmor.dmi'
		icon_state = "2,1"
	hellarmor_left1
		icon = 'hellarmor.dmi'
		icon_state = "0,0"
	hellarmor_right1
		icon = 'hellarmor.dmi'
		icon_state = "2,0"


	dragon
		numatt = 1
		crithitperc =0
		icon = 'dragon.dmi'
		icon_state = "1,0"
		name = "Dragon"
		expreward = 2600
		gold = 107
		str = 140
		def = 75
		agl = 62
		hp = 120
		mp = 0
		density = 0
		var
			upupleft11
			upup11
			upupright11
			upleft11
			upright11
			right11
			left11
			up11
		New()
			..()
			src.loc = locate(x,y+1,z)
			upupleft11 = new /mob/monster/dragon_upupleft1(get_step(src,NORTH|WEST))
			upup11 = new /mob/monster/dragon_upup1(get_step(src,NORTH))
			upupright11 = new /mob/monster/dragon_upupright1(get_step(src,NORTH|EAST))
			upleft11 = new /mob/monster/dragon_upleft1(get_step(src,WEST))
			upright11 = new /mob/monster/dragon_upright1(get_step(src,EAST))
			left11 = new /mob/monster/dragon_left1(get_step(src,SOUTH|WEST))
			right11 = new /mob/monster/dragon_right1(get_step(src,SOUTH|EAST))
			src.loc = locate(x,y-1,z)
			up11 = new /mob/monster/dragon_up1(get_step(src,NORTH))
		Del()
			del(upupleft11)
			del(upup11)
			del(upupright11)
			del(upleft11)
			del(upright11)
			del(right11)
			del(left11)
			del(up11)
			..()
	dragon_upupleft1
		icon = 'dragon.dmi'
		icon_state = "0,2"
	dragon_upup1
		icon = 'dragon.dmi'
		icon_state = "1,2"
	dragon_upupright1
		icon = 'dragon.dmi'
		icon_state = "2,2"
	dragon_upleft1
		icon = 'dragon.dmi'
		icon_state = "0,1"
	dragon_up1
		icon = 'dragon.dmi'
		icon_state = "1,1"
	dragon_upright1
		icon = 'dragon.dmi'
		icon_state = "2,1"
	dragon_left1
		icon = 'dragon.dmi'
		icon_state = "0,0"
	dragon_right1
		icon = 'dragon.dmi'
		icon_state = "2,0"


	darktroll
		density = 0
		numatt = 1
		crithitperc =40
		icon = 'darktroll.dmi'
		icon_state = "2,0"
		name = "DarkTroll"
		expreward = 3700
		gold = 63
		str = 330
		def = 80
		agl = 50
		hp = 700
		mp = 8
		var
			loc03
			loc13
			loc23
			loc33
			loc02
			loc12
			loc22
			loc32
			loc01
			loc11
			loc21
			loc31
			loc00 //loc01 is skipped since that is where the mob is located
			loc10
			loc30
			loc40
			loc41
			loc42
			loc43

		New()
			..()
			src.loc = locate(x-1,y+1,z)
			loc00 = new /mob/monster/darktrollloc00(get_step(src,SOUTH|WEST))
			loc01 = new /mob/monster/darktrollloc01(get_step(src,WEST))
			loc02 = new /mob/monster/darktrollloc02(get_step(src,NORTH|WEST))
			loc12 = new /mob/monster/darktrollloc12(get_step(src,NORTH))
			loc22 = new /mob/monster/darktrollloc22(get_step(src,NORTH|EAST))
			loc21 = new /mob/monster/darktrollloc21(get_step(src,EAST))
			loc10 = new /mob/monster/darktrollloc10(get_step(src,SOUTH))
			src.loc = locate(x,y+1,z)
			loc11 = new /mob/monster/darktrollloc11(get_step(src,SOUTH))
			loc03 = new /mob/monster/darktrollloc03(get_step(src,NORTH|WEST))
			loc13 = new /mob/monster/darktrollloc13(get_step(src,NORTH))
			loc23 = new /mob/monster/darktrollloc23(get_step(src,NORTH|EAST))
			src.loc = locate(x+2,y,z)
			loc33 = new /mob/monster/darktrollloc33(get_step(src,NORTH))
			loc43 = new /mob/monster/darktrollloc43(get_step(src,NORTH|EAST))
			loc42 = new /mob/monster/darktrollloc42(get_step(src,EAST))
			loc41 = new /mob/monster/darktrollloc41(get_step(src,SOUTH|EAST))
			loc31 = new /mob/monster/darktrollloc31(get_step(src,SOUTH))
			src.loc = locate(x,y-1,z)
			loc32 = new /mob/monster/darktrollloc32(get_step(src,NORTH))
			loc30 = new /mob/monster/darktrollloc30(get_step(src,SOUTH))
			loc40 = new /mob/monster/darktrollloc40(get_step(src,SOUTH|EAST))
			src.loc = locate(x-1,y-1,z)
		Del()
			del(loc00)
			del(loc01)
			del(loc02)
			del(loc03)
			del(loc11)
			del(loc10)
			del(loc12)
			del(loc13)
			del(loc21)
			del(loc22)
			del(loc23)
			del(loc30)
			del(loc31)
			del(loc32)
			del(loc33)
			del(loc40)
			del(loc41)
			del(loc42)
			del(loc43)
			..()
	darktrollloc00
		icon = 'darktroll.dmi'
		icon_state = "0,0"
	darktrollloc01
		icon = 'darktroll.dmi'
		icon_state = "0,1"
	darktrollloc02
		icon = 'darktroll.dmi'
		icon_state = "0,2"
	darktrollloc03
		icon = 'darktroll.dmi'
		icon_state = "0,3"
	darktrollloc10
		icon = 'darktroll.dmi'
		icon_state = "1,0"
	darktrollloc11
		icon = 'darktroll.dmi'
		icon_state = "1,1"
	darktrollloc12
		icon = 'darktroll.dmi'
		icon_state = "1,2"
	darktrollloc13
		icon = 'darktroll.dmi'
		icon_state = "1,3"
	darktrollloc21
		icon = 'darktroll.dmi'
		icon_state = "2,1"
	darktrollloc22
		icon = 'darktroll.dmi'
		icon_state = "2,2"
	darktrollloc23
		icon = 'darktroll.dmi'
		icon_state = "2,3"
	darktrollloc30
		icon = 'darktroll.dmi'
		icon_state = "3,0"
	darktrollloc31
		icon = 'darktroll.dmi'
		icon_state = "3,1"
	darktrollloc32
		icon = 'darktroll.dmi'
		icon_state = "3,2"
	darktrollloc33
		icon = 'darktroll.dmi'
		icon_state = "3,3"
	darktrollloc40
		icon = 'darktroll.dmi'
		icon_state = "4,0"
	darktrollloc41
		icon = 'darktroll.dmi'
		icon_state = "4,1"
	darktrollloc42
		icon = 'darktroll.dmi'
		icon_state = "4,2"
	darktrollloc43
		icon = 'darktroll.dmi'
		icon_state = "4,3"


	goldman
		numatt = 1
		crithitperc = 10
		icon = 'goldman.dmi'
		icon_state = "1,0"
		name = "GoldMan"
		expreward = 390
		gold = 1023
		str = 165
		def = 50
		agl = 60
		hp = 210
		mp = 0
		density = 0
		var
			loc00 //loc01 is skipped since that is where the mob is located
			loc01
			loc02
			loc11
			loc12
			loc20
			loc21
			loc22
			loc30
			loc31
			loc32

		New()
			..()
			src.loc = locate(x,y+1,z)
			loc00 = new /mob/monster/goldmanloc00(get_step(src,SOUTH|WEST))
			loc01 = new /mob/monster/goldmanloc01(get_step(src,WEST))
			loc02 = new /mob/monster/goldmanloc02(get_step(src,NORTH|WEST))
			loc12 = new /mob/monster/goldmanloc12(get_step(src,NORTH))
			loc22 = new /mob/monster/goldmanloc22(get_step(src,NORTH|EAST))
			loc21 = new /mob/monster/goldmanloc21(get_step(src,EAST))
			loc20 = new /mob/monster/goldmanloc20(get_step(src,SOUTH|EAST))
			src.loc = locate(x+1,y,z)
			loc11 = new /mob/monster/goldmanloc11(get_step(src,WEST))
			loc32 = new /mob/monster/goldmanloc32(get_step(src,NORTH|EAST))
			loc31 = new /mob/monster/goldmanloc31(get_step(src,EAST))
			loc30 = new /mob/monster/goldmanloc30(get_step(src,SOUTH|EAST))
			src.loc = locate(x-1,y-1,z)
		Del()
			del(loc00)
			del(loc01)
			del(loc02)
			del(loc11)
			del(loc12)
			del(loc20)
			del(loc21)
			del(loc22)
			del(loc30)
			del(loc31)
			del(loc32)
			..()
	goldmanloc00
		icon = 'goldman.dmi'
		icon_state = "0,0"
	goldmanloc01
		icon = 'goldman.dmi'
		icon_state = "0,1"
	goldmanloc02
		icon = 'goldman.dmi'
		icon_state = "0,2"
	goldmanloc11
		icon = 'goldman.dmi'
		icon_state = "1,1"
	goldmanloc12
		icon = 'goldman.dmi'
		icon_state = "1,2"
	goldmanloc20
		icon = 'goldman.dmi'
		icon_state = "2,0"
	goldmanloc21
		icon = 'goldman.dmi'
		icon_state = "2,1"
	goldmanloc22
		icon = 'goldman.dmi'
		icon_state = "2,2"
	goldmanloc30
		icon = 'goldman.dmi'
		icon_state = "3,0"
	goldmanloc31
		icon = 'goldman.dmi'
		icon_state = "3,1"
	goldmanloc32
		icon = 'goldman.dmi'
		icon_state = "3,2"


	demonsword
		numatt = 3
		crithitperc =0
		icon = 'demonsword.dmi'
		icon_state = "1,0"
		name = "DemonSword"
		expreward = 2800
		gold = 52
		str = 220
		def = 150
		agl = 90
		hp = 300
		mp = 0
		density = 0
		var
			loc03
			loc13
			loc23
			loc33
			loc02
			loc12
			loc22
			loc32
			loc01
			loc11
			loc21
			loc31
			loc00 //loc01 is skipped since that is where the mob is located
			loc10
			loc20
			loc30

		New()
			..()
			src.loc = locate(x,y+2,z)
			loc01 = new /mob/monster/demonswordloc01(get_step(src,SOUTH|WEST))
			loc02 = new /mob/monster/demonswordloc02(get_step(src,WEST))
			loc03 = new /mob/monster/demonswordloc03(get_step(src,NORTH|WEST))
			loc13 = new /mob/monster/demonswordloc13(get_step(src,NORTH))
			loc23 = new /mob/monster/demonswordloc23(get_step(src,NORTH|EAST))
			loc22 = new /mob/monster/demonswordloc22(get_step(src,EAST))
			src.loc = locate(x+1,y,z)
			loc11 = new /mob/monster/demonswordloc11(get_step(src,SOUTH|WEST))
			loc12 = new /mob/monster/demonswordloc12(get_step(src,WEST))
			loc33 = new /mob/monster/demonswordloc33(get_step(src,NORTH|EAST))
			loc32 = new /mob/monster/demonswordloc32(get_step(src,EAST))
			loc31 = new /mob/monster/demonswordloc31(get_step(src,SOUTH|EAST))
			loc21 = new /mob/monster/demonswordloc21(get_step(src,SOUTH))
			src.loc = locate(x,y-2,z)
			loc30 = new /mob/monster/demonswordloc30(get_step(src,EAST))
			src.loc = locate(x-1,y,z)
			loc00 = new /mob/monster/demonswordloc00(get_step(src,WEST))
			loc20 = new /mob/monster/demonswordloc20(get_step(src,EAST))
		Del()
			del(loc00)
			del(loc01)
			del(loc02)
			del(loc03)
			del(loc11)
			del(loc12)
			del(loc13)
			del(loc20)
			del(loc21)
			del(loc22)
			del(loc23)
			del(loc30)
			del(loc31)
			del(loc32)
			del(loc33)
			..()
	demonswordloc00
		icon = 'demonsword.dmi'
		icon_state = "0,0"
	demonswordloc01
		icon = 'demonsword.dmi'
		icon_state = "0,1"
	demonswordloc02
		icon = 'demonsword.dmi'
		icon_state = "0,2"
	demonswordloc03
		icon = 'demonsword.dmi'
		icon_state = "0,3"
	demonswordloc11
		icon = 'demonsword.dmi'
		icon_state = "1,1"
	demonswordloc12
		icon = 'demonsword.dmi'
		icon_state = "1,2"
	demonswordloc13
		icon = 'demonsword.dmi'
		icon_state = "1,3"
	demonswordloc20
		icon = 'demonsword.dmi'
		icon_state = "2,0"
	demonswordloc21
		icon = 'demonsword.dmi'
		icon_state = "2,1"
	demonswordloc22
		icon = 'demonsword.dmi'
		icon_state = "2,2"
	demonswordloc23
		icon = 'demonsword.dmi'
		icon_state = "2,3"
	demonswordloc30
		icon = 'demonsword.dmi'
		icon_state = "3,0"
	demonswordloc31
		icon = 'demonsword.dmi'
		icon_state = "3,1"
	demonswordloc32
		icon = 'demonsword.dmi'
		icon_state = "3,2"
	demonswordloc33
		icon = 'demonsword.dmi'
		icon_state = "3,3"


	demidemonsword
		numatt = 5
		crithitperc =0
		icon = 'demonsword.dmi'
		icon_state = "1,0"
		name = "Demi-DemonSword"
		expreward = 5600
		gold = 104
		str = 440
		def = 300
		agl = 180
		hp = 600
		mp = 0
		density = 0
		var
			loc03
			loc13
			loc23
			loc33
			loc02
			loc12
			loc22
			loc32
			loc01
			loc11
			loc21
			loc31
			loc00 //loc01 is skipped since that is where the mob is located
			loc10
			loc20
			loc30

		New()
			..()
			src.loc = locate(x,y+2,z)
			loc01 = new /mob/monster/demidemonswordloc01(get_step(src,SOUTH|WEST))
			loc02 = new /mob/monster/demidemonswordloc02(get_step(src,WEST))
			loc03 = new /mob/monster/demidemonswordloc03(get_step(src,NORTH|WEST))
			loc13 = new /mob/monster/demidemonswordloc13(get_step(src,NORTH))
			loc23 = new /mob/monster/demidemonswordloc23(get_step(src,NORTH|EAST))
			loc22 = new /mob/monster/demidemonswordloc22(get_step(src,EAST))
			src.loc = locate(x+1,y,z)
			loc11 = new /mob/monster/demidemonswordloc11(get_step(src,SOUTH|WEST))
			loc12 = new /mob/monster/demidemonswordloc12(get_step(src,WEST))
			loc33 = new /mob/monster/demidemonswordloc33(get_step(src,NORTH|EAST))
			loc32 = new /mob/monster/demidemonswordloc32(get_step(src,EAST))
			loc31 = new /mob/monster/demidemonswordloc31(get_step(src,SOUTH|EAST))
			loc21 = new /mob/monster/demidemonswordloc21(get_step(src,SOUTH))
			src.loc = locate(x,y-2,z)
			loc30 = new /mob/monster/demidemonswordloc30(get_step(src,EAST))
			src.loc = locate(x-1,y,z)
			loc00 = new /mob/monster/demidemonswordloc00(get_step(src,WEST))
			loc20 = new /mob/monster/demidemonswordloc20(get_step(src,EAST))
		Del()
			del(loc00)
			del(loc01)
			del(loc02)
			del(loc03)
			del(loc11)
			del(loc12)
			del(loc13)
			del(loc20)
			del(loc21)
			del(loc22)
			del(loc23)
			del(loc30)
			del(loc31)
			del(loc32)
			del(loc33)
			..()
	demidemonswordloc00
		icon = 'demonsword.dmi'
		icon_state = "0,0"
	demidemonswordloc01
		icon = 'demonsword.dmi'
		icon_state = "0,1"
	demidemonswordloc02
		icon = 'demonsword.dmi'
		icon_state = "0,2"
	demidemonswordloc03
		icon = 'demonsword.dmi'
		icon_state = "0,3"
	demidemonswordloc11
		icon = 'demonsword.dmi'
		icon_state = "1,1"
	demidemonswordloc12
		icon = 'demonsword.dmi'
		icon_state = "1,2"
	demidemonswordloc13
		icon = 'demonsword.dmi'
		icon_state = "1,3"
	demidemonswordloc20
		icon = 'demonsword.dmi'
		icon_state = "2,0"
	demidemonswordloc21
		icon = 'demonsword.dmi'
		icon_state = "2,1"
	demidemonswordloc22
		icon = 'demonsword.dmi'
		icon_state = "2,2"
	demidemonswordloc23
		icon = 'demonsword.dmi'
		icon_state = "2,3"
	demidemonswordloc30
		icon = 'demonsword.dmi'
		icon_state = "3,0"
	demidemonswordloc31
		icon = 'demonsword.dmi'
		icon_state = "3,1"
	demidemonswordloc32
		icon = 'demonsword.dmi'
		icon_state = "3,2"
	demidemonswordloc33
		icon = 'demonsword.dmi'
		icon_state = "3,3"


	demidarktroll
		density = 0
		numatt = 1
		crithitperc =40
		icon = 'darktroll.dmi'
		icon_state = "2,0"
		name = "Demi-DarkTroll"
		expreward = 7400
		gold = 126
		str = 660
		def = 160
		agl = 100
		hp = 1400
		mp = 16
		var
			loc03
			loc13
			loc23
			loc33
			loc02
			loc12
			loc22
			loc32
			loc01
			loc11
			loc21
			loc31
			loc00 //loc01 is skipped since that is where the mob is located
			loc10
			loc30
			loc40
			loc41
			loc42
			loc43

		New()
			..()
			src.loc = locate(x-1,y+1,z)
			loc00 = new /mob/monster/demidarktrollloc00(get_step(src,SOUTH|WEST))
			loc01 = new /mob/monster/demidarktrollloc01(get_step(src,WEST))
			loc02 = new /mob/monster/demidarktrollloc02(get_step(src,NORTH|WEST))
			loc12 = new /mob/monster/demidarktrollloc12(get_step(src,NORTH))
			loc22 = new /mob/monster/demidarktrollloc22(get_step(src,NORTH|EAST))
			loc21 = new /mob/monster/demidarktrollloc21(get_step(src,EAST))
			loc10 = new /mob/monster/demidarktrollloc10(get_step(src,SOUTH))
			src.loc = locate(x,y+1,z)
			loc11 = new /mob/monster/demidarktrollloc11(get_step(src,SOUTH))
			loc03 = new /mob/monster/demidarktrollloc03(get_step(src,NORTH|WEST))
			loc13 = new /mob/monster/demidarktrollloc13(get_step(src,NORTH))
			loc23 = new /mob/monster/demidarktrollloc23(get_step(src,NORTH|EAST))
			src.loc = locate(x+2,y,z)
			loc33 = new /mob/monster/demidarktrollloc33(get_step(src,NORTH))
			loc43 = new /mob/monster/demidarktrollloc43(get_step(src,NORTH|EAST))
			loc42 = new /mob/monster/demidarktrollloc42(get_step(src,EAST))
			loc41 = new /mob/monster/demidarktrollloc41(get_step(src,SOUTH|EAST))
			loc31 = new /mob/monster/demidarktrollloc31(get_step(src,SOUTH))
			src.loc = locate(x,y-1,z)
			loc32 = new /mob/monster/demidarktrollloc32(get_step(src,NORTH))
			loc30 = new /mob/monster/demidarktrollloc30(get_step(src,SOUTH))
			loc40 = new /mob/monster/demidarktrollloc40(get_step(src,SOUTH|EAST))
			src.loc = locate(x-1,y-1,z)
		Del()
			del(loc00)
			del(loc01)
			del(loc02)
			del(loc03)
			del(loc11)
			del(loc10)
			del(loc12)
			del(loc13)
			del(loc21)
			del(loc22)
			del(loc23)
			del(loc30)
			del(loc31)
			del(loc32)
			del(loc33)
			del(loc40)
			del(loc41)
			del(loc42)
			del(loc43)
			..()
	demidarktrollloc00
		icon = 'darktroll.dmi'
		icon_state = "0,0"
	demidarktrollloc01
		icon = 'darktroll.dmi'
		icon_state = "0,1"
	demidarktrollloc02
		icon = 'darktroll.dmi'
		icon_state = "0,2"
	demidarktrollloc03
		icon = 'darktroll.dmi'
		icon_state = "0,3"
	demidarktrollloc10
		icon = 'darktroll.dmi'
		icon_state = "1,0"
	demidarktrollloc11
		icon = 'darktroll.dmi'
		icon_state = "1,1"
	demidarktrollloc12
		icon = 'darktroll.dmi'
		icon_state = "1,2"
	demidarktrollloc13
		icon = 'darktroll.dmi'
		icon_state = "1,3"
	demidarktrollloc21
		icon = 'darktroll.dmi'
		icon_state = "2,1"
	demidarktrollloc22
		icon = 'darktroll.dmi'
		icon_state = "2,2"
	demidarktrollloc23
		icon = 'darktroll.dmi'
		icon_state = "2,3"
	demidarktrollloc30
		icon = 'darktroll.dmi'
		icon_state = "3,0"
	demidarktrollloc31
		icon = 'darktroll.dmi'
		icon_state = "3,1"
	demidarktrollloc32
		icon = 'darktroll.dmi'
		icon_state = "3,2"
	demidarktrollloc33
		icon = 'darktroll.dmi'
		icon_state = "3,3"
	demidarktrollloc40
		icon = 'darktroll.dmi'
		icon_state = "4,0"
	demidarktrollloc41
		icon = 'darktroll.dmi'
		icon_state = "4,1"
	demidarktrollloc42
		icon = 'darktroll.dmi'
		icon_state = "4,2"
	demidarktrollloc43
		icon = 'darktroll.dmi'
		icon_state = "4,3"


	demimetalslime
		magicdef = 1
		fleerate = 50
		numatt = 1
		crithitperc =0
		icon = 'metalslime.dmi'
		name = "Demi-Metal Slime"
		expreward = 8280
		gold = 10
		str = 80
		def = 1023
		agl = 94
		hp = 8
		mp = 24
		density = 0


	demislime
		numatt = 3
		crithitperc =0
		icon = 'slime.dmi'
		name = "Demi-Slime"
		expreward = 400
		gold = 200
		str = 400
		def = 500
		agl = 900
		hp = 800
		mp = 0
		density = 0
