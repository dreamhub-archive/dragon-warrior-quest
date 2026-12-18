obj
	rubiusdoor
		icon = 'door.dmi'
		density = 1
		icon_state = "closed"
		verb
			door()
				set src in oview(1)
				if (usr.ckey == "rubius")
					if (density == 1)
						icon_state = "open"
						density = 0
					else
						icon_state = "closed"
						density = 1
				else
					usr << "This is a door that only the High Lord Rubius can open.  Sorry."