mob
	proc
		loadmusic()
			var/music
			if(src.savex == 27 && src.savey == 62 && src.savez == 5)
				.=..()
				music = 'dw4siste.mid'
				usr << sound(music,1)
			else if (src.savex == 56 && src.savey == 30 && src.savez == 2)
				.=..()
				music = 'dw4town2.mid'
				usr << sound(music,1)
			else if (src.savex == 17 && src.savey == 37 && src.savez == 2)
				.=..()
				music = 'dw3town2.mid'
				usr << sound(music,1)
			else if (src.savex == 47 && src.savey == 59 && src.savez == 5)
				.=..()
				music = 'dw2tower.mid'
				usr << sound(music,1)
			else if (src.savex == 27 && src.savey == 197 && src.savez == 2)
				.=..()
				music = 'burland.mid'
				usr << sound(music,1)
			else if (src.savex == 190 && src.savey == 166 && src.savez == 2)
				.=..()
				music = 'prince.mid'
				usr << sound(music,1)
			else if (src.savex == 31 && src.savey == 92 && src.savez == 2)
				.=..()
				music = 'prince.mid'
				usr << sound(music,1)
		loadsay()
			if(src.preslocation!="jail")
				src.verbs += /mob/verb/WorldSay
			else
				src.verbs -= /mob/verb/WorldSay
		movetostart()
			usr << "in move start [src.savex]"
			src.Move(locate(src.savex,src.savey,src.savez))
			usr << "[src.x] [src.y] [src.z]"

			src.invisibility = 0
		checkspell()
			var/spellinlist=usr.battlespell.Find("Fireball")
			if(spellinlist != 0)
				usr.battlespell -= "Fireball"
				usr.battlespell += "Firebal"

