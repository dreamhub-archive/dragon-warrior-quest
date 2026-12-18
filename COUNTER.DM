
	var/list/sections
	// if another segment is north, connectedto=NORTH.
	// if there are segments west and east, connectedto=WEST|EAST.
	var/connectedto=0

	// set up this monster
	// let's say this is a 3x2-tile monster
	New()
		..()
		// this is the bottom
		connectedto=NORTH|WEST|EAST
		// upper left corner
		new /mob/monster/section(1,0,src,WEST|NORTH)
		// top
		new /mob/monster/section(0,1,src,NORTH|SOUTH|EAST)
		// upper right
		new /mob/monster/section(1,1,src,NORTH|SOUTH|WEST)
		// lower left corner
		new /mob/monster/section(0,2,src,SOUTH|EAST)
		// lower right corner
		new /mob/monster/section(1,2,src,SOUTH|WEST)
		Del()
		for(var/mob/monster/section/M in sections)
		del(M)

	section
		var/mob/monster/parent
		var/relx
		var/rely
		New(_relx,_rely,mob/monster/M,connect)
			relx=_relx
			rely=_rely
			loc=locate(M.x+relx,M.y+rely,M.z)
			parent=M
			M.sections+=src
			connectedto=connect
			icon_state="[relx],[rely]"
		Del()
			parent.sections-=src
			parent=null