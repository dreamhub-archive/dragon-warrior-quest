turf
	var/music
	icon = 'turfs.dmi'
	grass
		icon_state = "grass"
	trees
		icon_state = "trees"
	hill
		icon_state = "hill"
	water
		icon_state = "water"
		density = 1
	void
		icon_state = "void"
	greencavewall
		icon_state = "greencavewall"
		density = 1
	greencavewalledge
		icon_state = "greencavewalledge"
		density = 1
	cavedirtrock
		icon_state = "cavedirtrocks"
	battlearena
		icon_state = "battlearena"
		density = 1
	coastn
		icon_state = "ncoast"
		density = 1
	coasts
		icon_state = "scoast"
		density = 1
	coaste
		icon_state = "ecoast"
		density = 1
	coastw
		icon_state = "wcoast"
		density = 1
	invisiblewall
		density = 1
	battlearea
		icon_state = "battlearea"
		var/occupied
	natlanareaenter
		Entered(mob/M as mob)
			M.preslocation = "natlan"
	satlanenter
		Entered(mob/M as mob)
			M.preslocation = "satlan"
	ntazmanenter
		Entered(mob/M as mob)
			M.preslocation = "tazman"
	forestiaareaenter
		Entered(mob/M as mob)
			M.preslocation = "forestia"
	helllandareaenter
		Entered(mob/M as mob)
			M.preslocation = "hellland"
	sand
		icon_state = "sand"
	redcobble
		icon_state = "redcobble"
	bluecobble
		icon_state = "bluecobble"
	greencobble
		icon_state = "greencobble"
	purplecobble
		icon_state = "purplecobble"
	skycobble
		icon_state = "skycobble"
	stoneslab
		icon_state = "stoneslab"
		density = 1
	skystonewall
		icon_state = "skystonewall"
		density = 1
	singletree
		icon_state = "singletree"
		density = 1
	pillarbottom
		icon_state = "pillarbottom"
		density = 1
	pillartop
		icon_state = "pillartop"
		density = 1
	bedleft
		icon_state = "bedleft"
		density = 1
	bedright
		icon_state = "bedright"
		density = 1
	stonewall
		icon_state = "stonewall"
		density = 1
	innsign
		icon_state = "innsign"
		density = 1
	weaponsign
		icon_state = "weaponsign"
		density = 1
	armorsign
		icon_state = "armorsign"
		density = 1
	itemsign
		icon_state = "itemsign"
		density = 1
	weaponandarmorsign
		icon_state = "weaponandarmorsign"
		density = 1
	chair
		icon_state = "chair"
	woodfloor
		icon_state = "woodfloor"
	woodpath
		icon_state = "woodpath"
	counter_one_density
		icon_state = "counter"
		density = 1
	brush
		icon_state = "brush"
	bluestar
		icon_state = "bluestar"
		density = 1
	flowers
		icon_state = "flowers"
	mountain
		icon_state = "mountain"
		density = 1
	plant
		icon_state = "plant"
		density = 1
	owbridge
		icon_state = "owbridge"
	marsh
		icon_state = "marsh"
	cavedirt
		icon_state = "cavedirt"
	cavewall
		icon_state = "cavewall"
		density = 1
	cavewalledge
		icon_state = "cavewalledge"
		density = 1
	caveentrance
		icon_state = "caveenter"
	carpet
		icon_state = "carpet"
	curtains
		icon_state = "curtains"
		density = 1
	sky
		icon_state = "sky"
	table
		icon_state = "table"
		density = 1
	stool
		icon_state = "stool"
	chest
		icon_state = "chest"
	stonewall2
		icon_state = "stonewall2"
		density = 1
	thronetop
		icon_state="thronetop"
		density=1
	thronearms
		icon_state="thronearms"
		density=1
	whitedots
		icon_state="whitedots"
	bookcase
		icon_state="bookcase"
		density=1
	well
		icon_state="well"
		density=1
	torch
		icon_state="torch"
		density=1
	floorbirdul
		icon_state="floorbirdul"
	floorbirdur
		icon_state="floorbirdur"
	floorbirdll
		icon_state="floorbirdll"
	floorbirdlr
		icon_state="floorbirdlr"
	throne2arm
		icon_state="throne2arm"
		density=1
	throne2ul
		icon_state="throne2ul"
		density=1
	throne2mid
		icon_state="throne2mid"
		density=1
	throne2ur
		icon_state="throne2ur"
		density=1
	stairs
		icon_state = "stairs"
		density = 0
	pvpbattlearea
		icon_state = "pvpbattlearea"
		var/occupied
	well2
		icon_state="well"
		density=0
