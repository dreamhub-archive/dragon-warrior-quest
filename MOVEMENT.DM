client/Move(Loc)
	var/Dir = get_dir(mob,Loc)
	if(mob.turntog == 1)
		if(mob.dir != Dir)
			mob.dir = Dir
		else
			return ..()
	else
		return ..()