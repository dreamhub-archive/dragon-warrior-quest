mob/New()
	tempbatspell = list()
	..()
mob/proc
	randomencounter1(probchance as num,mob/M as mob)
		var
			turf
				battlearea
					T
			mon
			randomnum
			music
//		if(usr.preslocation != "town" || usr.preslocation != "jail")
//		M._GM_lockmove = 1
		if(prob(probchance) && M.preslocation != "town")
			if(M.oldlocx != M.x || M.oldlocy != M.y)
				for(T in world)
					if(!T.occupied)
						usr << sound(null)
						src.verbs -= /mob/verb/Cast
						src.verbs -= /mob/verb/Item
						src.verbs -= /mob/verb/VerbList
						src.verbs -= /mob/verb/Talk
						src.verbs -= /mob/verb/PVP
						src.verbs -= /mob/verb/masterequip
						src.verbs -= /mob/verb/Search
	//					.=..()
						music = 'dw4batlr.mid'
						usr << sound(music,1)
						battlecounter = 0
						M.battlearea = T
						T.occupied = 1
						M.oldlocx = M.x
						M.oldlocy = M.y
						M.oldlocz = M.z
						M.battlearea = T
						M.invisibility = 1
						M.oldbattlefield = 1
						M.oldlocation = M.preslocation
						M.preslocation = "town"
	//					M._GM_lockmove = 0
						spawn(1)M.Move(M.battlearea)
						M.onbattlefield = 0
						M.endbattle = 0
						M.inbat = 1
						M.battlestr = M.strequip
						M.battledef = M.defequip
						M.battleagl = M.aglequip
						M.logoutinbattle = 1
						if(usr.oldlocation == "ryuzak")
							randomnum = rand(0,2)
							if (randomnum == 0)
								mon = new /mob/monster/slime(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if (randomnum ==1 )
								mon = new /mob/monster/raven(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else
								mon = new /mob/monster/drakee(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
						if(usr.oldlocation == "ryuzak-atlancave")
							randomnum = rand(0,2)
							if (randomnum == 0)
								mon = new /mob/monster/drakee(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if (randomnum == 1)
								mon = new /mob/monster/armyant(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else
								mon = new /mob/monster/hornedrabbit(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
						if(usr.oldlocation == "natlan")
							randomnum = rand(0,3)
							if (randomnum == 0)
								mon = new /mob/monster/giantanteater(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if (randomnum == 1)
								mon = new /mob/monster/babble(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if (randomnum == 2)
								mon = new /mob/monster/scorpionwasp(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else
								mon = new /mob/monster/magician(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
						if(usr.oldlocation == "satlan")
							randomnum = rand(0,4)
							if (randomnum == 0)
								mon = new /mob/monster/almiraj(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if (randomnum == 1)
								mon = new /mob/monster/catapila(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if (randomnum == 2)
								mon = new /mob/monster/redslime(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if (randomnum == 3)
								mon = new /mob/monster/putrepup(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else
								mon = new /mob/monster/gascloud(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
						if(usr.oldlocation == "atlan_tazman_cave")
							randomnum = rand(0,4)
							if (randomnum == 0)
								mon = new /mob/monster/almiraj(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if (randomnum == 1)
								mon = new /mob/monster/catapila(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if (randomnum == 2)
								mon = new /mob/monster/redslime(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if (randomnum == 3)
								mon = new /mob/monster/putrepup(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else
								mon = new /mob/monster/gascloud(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
						if(usr.oldlocation == "tazman")
							randomnum = rand(0,5)
							if (randomnum == 0)
								mon = new /mob/monster/wildape(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if (randomnum == 1)
								mon = new /mob/monster/flamepede(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if (randomnum == 2)
								mon = new /mob/monster/vampirecat(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if (randomnum == 3)
								mon = new /mob/monster/madhound(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if (randomnum == 4)
								mon = new /mob/monster/rougenite(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else
								mon = new /mob/monster/kingfroggore(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
						if(usr.oldlocation == "forestia")
							randomnum = rand(0,4)
							if(randomnum == 0)
								mon = new /mob/monster/metalslime(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if(randomnum == 1)
								mon = new /mob/monster/killerape(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if(randomnum == 2)
								mon = new /mob/monster/deadhound(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if(randomnum == 3)
								mon = new /mob/monster/hellarmor(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else
								mon = new /mob/monster/goldman(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
						if(usr.oldlocation == "hellland")
							randomnum = rand(0,3)
							if(randomnum == 0)
								mon = new /mob/monster/dragon(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if(randomnum == 1)
								mon = new /mob/monster/metalslime(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if(randomnum == 2)
								mon = new /mob/monster/darktroll(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else
								mon = new /mob/monster/demonsword(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
						if(usr.oldlocation == "mountainia")
							randomnum = rand(0,3)
							if(randomnum == 0)
								mon = new /mob/monster/demislime(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if(randomnum == 1)
								mon = new /mob/monster/demimetalslime(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else if(randomnum == 2)
								mon = new /mob/monster/demidarktroll(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
							else
								mon = new /mob/monster/demidemonsword(locate(M.battlearea.x,M.battlearea.y,M.battlearea.z))
	//					M._GM_lockmove = 1
						maincombat(usr, mon)
						return 1
			return 0

	maincombat(mob/attacker as mob, mob/target as mob)
		if(target != null)
			var/MagicOp
			if(battlecounter==0)
				attacker.battlestr = attacker.strequip
				attacker.battledef = attacker.defequip
			var/CombatOp = input(usr, "What do you wish to do?") in list ("Attack","Spell","Run")
			if(CombatOp == "Spell")
				for(var/B in attacker.battlespell)
					tempbatspell += B
				tempbatspell += "Cancel"
				if(tempbatspell.len == 1)
					attacker << "You don't have any spells that can be used in battle."
					maincombat(attacker,target)
				else
					MagicOp = input("Which spell would you like to use?") in tempbatspell
					if(MagicOp == "Cancel")
						maincombat(attacker,target)
					if(MagicOp == "Sacrifice" || MagicOp == "Sleep" || MagicOp == "StopSpell" || MagicOp == "PanicAll" || MagicOp == "Expel" ||  MagicOp == "SpeedUp" || MagicOp == "SlowAll" || MagicOp == "Transform" || MagicOp == "Upper" || MagicOp == "Increase" || MagicOp == "Ironize" || MagicOp == "Surround" || MagicOp == "Barrier" || MagicOp == "HealUs" || MagicOp == "Healusall" || MagicOp == "Antidote" || MagicOp == "NumbOff" || MagicOp == "Awaken" || MagicOp == "CurseOff" || MagicOp == "Vivify" || MagicOp == "Revive" || MagicOp == "Return" || MagicOp == "Chance" || MagicOp == "Return")
						attacker << "This spell is not implemented yet."
						maincombat(attacker,target)
				for(var/C in tempbatspell)
					tempbatspell -= C
			if(CombatOp == "Run")
				var/fleepercent=rand(attacker.luckequip,300)
				if (fleepercent>150)
					attacker << "You successfully run from [target.name]."
					endbattle(attacker)
					del(target)
				else
					attacker << "You have failed to run and lose a turn!"
					attacker.battlecounter += 1
					npcattack(CombatOp,MagicOp,attacker,target)
			else
				if(attacker.aglequip > target.agl)
					pcattack(CombatOp,MagicOp,attacker,target)
				else
					npcattack(CombatOp,MagicOp,attacker,target)
		else
			return..()

	pcattack(cop as text, spellchoice as text, mob/attacker as mob, mob/target as mob)
		if(cop == "Attack")
			for(var/i = 1, i <= attacker.numattack, i++)
				usr << 'attack.wav'
				sleep(10)
				var/hitstr = round((attacker.battlestr - target.def)/2) + rand(-5,5)
				attacker << "You attack [target.name]."
				if(prob(attacker.crithitperc)	)
					hitstr = attacker.battlestr + rand(-1,1)
					attacker << "Critical Hit!"
					attacker << 'criticalhit.wav'
					sleep(10)
				else if(hitstr<=0)
					hitstr = rand(0,1)
				if(hitstr>0)
					target.hp -= hitstr
					attacker << 'hit.wav'
					attacker << "You do [hitstr] damage to [target.name]."
					sleep(10)
				else
					attacker << 'dodge.wav'
					attacker << "You miss!"
					sleep(10)
		else if(cop == "Spell")
			var
				//O
//				spellchoice
				damage
//				list
//					attackspells = new()
//			for(O in attacker.battlespell)
//				attackspells += O
//			attackspells += "Cancel"
//			usr << "in spells"
//			spellchoice = input("Which spell would you like to cast?") in attackspells
			if(spellchoice == "Blaze")
				if(attacker.mp >= 2)
					attacker.mp -= 2
					usr << "You cast Blaze"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						usr << 'hit.wav'
						sleep(7)
						damage = 10 + rand(-3,3)
						target.hp -= damage
						usr << "You do [damage] damage to [target.name]"
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Blazemore")
				if(attacker.mp >= 6)
					attacker.mp -= 6
					usr << "You cast Blazemore"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						usr << 'hit.wav'
						sleep(7)
						damage = 80 + rand(-10,10)
						target.hp -= damage
						usr << "You do [damage] damage to [target.name]"
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Blazemost")
				if(attacker.mp >= 12)
					attacker.mp -= 12
					usr << "You cast Blazemost"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						usr << 'hit.wav'
						sleep(7)
						damage = (180 +rand(-25,25))
						target.hp -= damage
						usr << "You do [damage] damage to [target.name]."
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Firebal")
				if(attacker.mp >= 4)
					attacker.mp -= 4
					usr << "You cast Firebal"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						usr << 'hit.wav'
						sleep(7)
						damage = (25 +rand(-5,5))
						target.hp -= damage
						usr << "You do [damage] damage to [target.name]."
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Firebane")
				if(attacker.mp >= 6)
					attacker.mp -= 6
					usr << "You cast Firebane"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						usr << 'hit.wav'
						sleep(7)
						damage = (35 +rand(-10,10))
						target.hp -= damage
						usr << "You do [damage] damage to [target.name]."
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Firebolt")
				if(attacker.mp >= 12)
					attacker.mp -= 12
					usr << "You cast Firebolt"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						usr << 'hit.wav'
						sleep(7)
						damage = (100 +rand(-20,20))
						target.hp -= damage
						usr << "You do [damage] damage to [target.name]."
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Bang")
				if(attacker.mp >= 5)
					attacker.mp -= 5
					usr << "You cast Bang"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						usr << 'hit.wav'
						sleep(7)
						damage = (20 +rand(-5,5))
						target.hp -= damage
						usr << "You do [damage] damage to [target.name]."
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Boom")
				if(attacker.mp >= 9)
					attacker.mp -= 9
					usr << "You cast Boom"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						usr << 'hit.wav'
						sleep(7)
						damage = (60 +rand(-10,10))
						target.hp -= damage
						usr << "You do [damage] damage to [target.name]."
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Explodet")
				if(attacker.mp >= 18)
					attacker.mp -= 18
					usr << "You cast Explodet"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						usr << 'hit.wav'
						sleep(7)
						damage = (140 +rand(-20,20))
						target.hp -= damage
						usr << "You do [damage] damage to [target.name]."
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Infernos")
				if(attacker.mp >= 4)
					attacker.mp -= 4
					usr << "You cast Infernos"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						usr << 'hit.wav'
						sleep(7)
						damage = (15 +rand(-5,5))
						target.hp -= damage
						usr << "You do [damage] damage to [target.name]."
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Infermore")
				if(attacker.mp >= 6)
					attacker.mp -= 6
					usr << "You cast Infermore"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						usr << 'hit.wav'
						sleep(7)
						damage = (40 +rand(-10,10))
						target.hp -= damage
						usr << "You do [damage] damage to [target.name]."
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Infermost")
				if(attacker.mp >= 9)
					attacker.mp -= 9
					usr << "You cast Infermost"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						usr << 'hit.wav'
						sleep(7)
						damage = (90 +rand(-15,15))
						target.hp -= damage
						usr << "You do [damage] damage to [target.name]."
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Icebolt")
				if(attacker.mp >= 3)
					attacker.mp -= 3
					usr << "You cast Icebolt"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						usr << 'hit.wav'
						sleep(7)
						damage = 30 + rand(-10,10)
						target.hp -= damage
						usr << "You do [damage] damage to [target.name]."
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Snowstorm")
				if(attacker.mp >= 6)
					attacker.mp -= 6
					usr << "You cast Snowstorm"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						usr << 'hit.wav'
						sleep(7)
						damage = (50 +rand(-15,15))
						target.hp -= damage
						usr << "You do [damage] damage to [target.name]."
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Blizmost")
				if(attacker.mp >= 9)
					attacker.mp -= 9
					usr << "You cast Blizmost"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						usr << 'hit.wav'
						sleep(7)
						damage = (70 +rand(-20,20))
						target.hp -= damage
						usr << "You do [damage] damage to [target.name]."
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Blizzard")
				if(attacker.mp >= 12)
					attacker.mp -= 12
					usr << "You cast Blizzard"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						usr << 'hit.wav'
						sleep(7)
						damage = (100 +rand(-30,30))
						target.hp -= damage
						usr << "You do [damage] damage to [target.name]."
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Zap")
				if(attacker.mp >= 8)
					attacker.mp -= 8
					usr << "You cast Zap"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						usr << 'hit.wav'
						sleep(7)
						damage = (80 +rand(-30,15))
						target.hp -= damage
						usr << "You do [damage] damage to [target.name]."
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Thordain")
				if(attacker.mp >= 30)
					attacker.mp -= 30
					usr << "You cast Thordain"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						usr << 'hit.wav'
						sleep(7)
						damage = (200 +rand(-60,20))
						target.hp -= damage
						usr << "You do [damage] damage to [target.name]."
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Beat")
				if(attacker.mp >= 7)
					attacker.mp -= 7
					usr << "You cast Beat"
					usr << 'spell.wav'
					sleep(10)
					var/probhit = rand(0,100)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						if(probhit >= 85)
							target.hp = 0
							usr << "You have killed [target.name]."
							usr << 'hit.wav'
							sleep(7)
						else
							usr << "The spell has missed"
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Defeat")
				var/probhit=rand(0,100)
				if(attacker.mp >= 7)
					attacker.mp -= 7
					usr << "You cast Defeat"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						if(probhit >= 80)
							target.hp = 0
							usr << "You have killed [target.name]."
							usr << 'hit.wav'
							sleep(7)
						else
							usr << "The spell has missed"
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "BeDragon")
				if(attacker.mp >= 24)
					attacker.mp -= 24
					usr << "You cast BeDragon"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						usr << 'hit.wav'
						sleep(7)
						damage = (rand(80,190))
						target.hp -= damage
						usr << "You do [damage] damage to [target.name]."
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Sacrifice")
				usr << "This spell is not implemented yet."
				sleep(10)

			if(spellchoice == "Disperse")
				var/probhit = rand(0,100)
				if(attacker.mp >= 7)
					usr << "You cast Disperse"
					usr << 'spell.wav'
					sleep(10)
					if(target.magicdef == 1)
						usr << 'dodge.wav'
						usr << "The spell bounces off of [target.name]"
					else
						if(probhit >= 80)
							target.hp = 0
							usr << "You have blown [target.name] off the field."
							usr << 'hit.wav'
							sleep(7)
						else
							usr << "The spell has missed"
					attacker.mp -= 7
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Sap")
				if(attacker.mp >= 3)
					attacker.mp -= 3
					usr << "You cast Sap"
					usr << 'spell.wav'
					sleep(10)
					damage = round(target.def/3)
					target.def = damage
					usr << "[target.name]'s defense has dropped by [damage] points."
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Defense")
				if(attacker.mp >= 4)
					attacker.mp -= 4
					usr << "You cast Defense"
					usr << 'spell.wav'
					sleep(10)
					damage = round(target.def/2)
					target.def = damage
					usr << "[target.name]'s defense has dropped by [damage] points."
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "Sleep")
				usr << "Not implemented"

			if(spellchoice == "StopSpell")
				usr << "Not implemented"

			if(spellchoice == "RobMagic")
				usr << "You cast RobMagic"
				var/stealmagic = round(target.mp/2)
				var/maxmagic = attacker.maxmp - attacker.mp
				usr << 'spell.wav'
				sleep(10)
				if(stealmagic == 0)
					usr << "You couldn't steal any MP."
				else
					if (stealmagic < maxmagic)
						usr << "You have stolen [stealmagic] MP."
						attacker.mp += stealmagic
						target.mp -= stealmagic
					else
						usr << "You have stolen [maxmagic] MP."
						attacker.mp += maxmagic
						target.mp -= maxmagic
			if(spellchoice == "PanicAll")
				usr << "Not implemented"

			if(spellchoice == "Expel")
				usr << "Not Implemented"

			if(spellchoice == "TwinHits")
				usr << "You cast Twinhits"
				usr << 'spell.wav'
				if(attacker.mp >= 6)
					attacker.mp -= 6
					attacker.battlestr = 2 * attacker.battlestr
				else
					usr << "You don't have enough MP!"

			if(spellchoice == "SpeedUp")
				usr << "Not Implemented"

			if(spellchoice == "SlowAll")
				usr << "Not implemented"

			if(spellchoice == "Transform")
				usr << "Not Implemented"

			if(spellchoice == "Upper")
				usr << "Not Implemented"

			if(spellchoice == "Increase")
				usr << "Not Implemented"

			if(spellchoice == "Ironize")
				usr << "Not implemented"

			if(spellchoice == "Surround")
				usr << "Not Implemented"

			if(spellchoice == "Bounce")
				usr << "Not Implemented"

			if(spellchoice == "Barrier")
				usr << "Not Implemented"

			if(spellchoice == "Heal")
				if(attacker.mp >= 3)
					attacker.mp -= 3
					usr << "You cast Heal"
					usr << 'spell.wav'
					sleep(10)
					var/healnum = 35 + round(usr.intequip / 20)
					var/diffhp = usr.maxhp - usr.hp
					if (diffhp < healnum)
						usr.hp = usr.maxhp
						usr << "You were healed for [diffhp] HP."
					else
						usr.hp += healnum
						usr << "You were healed for [healnum] HP."
				else
					usr << "You don't have enough MP"
			if(spellchoice == "Healmore")
				if(attacker.mp >= 5)
					attacker.mp -= 5
					usr << "You cast Healmore"
					usr << 'spell.wav'
					sleep(10)
					var/healnum = 85 + round(usr.intequip / 10)
					var/diffhp = usr.maxhp - usr.hp
					if (diffhp < healnum)
						usr.hp = usr.maxhp
						usr << "You were healed for [diffhp] HP."
					else
						usr.hp += healnum
						usr << "You were healed for [healnum] HP."
					sleep(5)
				else
					usr << "You don't have enough MP"

			if(spellchoice == "Healall")
				if(attacker.mp >= 7)
					attacker.mp -= 7
					usr << "You cast Healall"
					usr << 'spell.wav'
					sleep(10)
					var/diffhp = attacker.maxhp - attacker.hp
					attacker.hp = attacker.maxhp
					usr << "You were healed for [diffhp] HP."
					sleep(5)
				else
					usr << "You don't have enough MP"

			if(spellchoice == "Healus")
				usr << "Not Implemented"

			if(spellchoice == "Healusall")
				usr << "Not implemented"

			if(spellchoice == "Antidote")
				usr << "Not Implemented"

			if(spellchoice == "NumbOff")
				usr << "Not Implemented"

			if(spellchoice == "Awaken")
				usr << "Not Implemented"

			if(spellchoice == "CurseOff")
				usr << "Not implemented"

			if(spellchoice == "Vivify")
				usr << "Not Implemented"

			if(spellchoice == "Revive")
				usr << "Not Implemented"

			if(spellchoice == "Return")
				usr << "Not Implemented"

			if(spellchoice == "Chance")
				usr << "Not Implemented"
		cop = null
		attacker.battlecounter+=1
		npcdeathcheck(cop,spellchoice,attacker,target)

	npcattack(cop as text, mop as text, mob/attacker as mob, mob/target as mob)
		if(attacker.endbattle == 0)
			attacker.battlecounter += 1
			var/i
			var/tempatt
			if(prob(target.fleerate))
				usr << "[target.name] has fled"
				target.exp = 0
				target.gold = 0
				del(target)
				endbattle(attacker)
			else
				if(target != null)
					tempatt = target.numatt
				else
					tempatt = 0
				for(i=1; i<= tempatt; i++)
					var/maxdamage = round(((target.str - attacker.battledef)/2) + rand(-5,5))
					attacker << 'enemy-attack.wav'
					sleep(10)
					if(prob(target.crithitperc))
						maxdamage = round((target.str + rand(-10,0))/2)
						attacker << "Critical Hit!"
						attacker << 'criticalhit.wav'
						sleep(10)
					if(maxdamage<=0)
						maxdamage = rand(0,1)
					if(maxdamage==0)
						attacker << "The attack bounces harmlessly off you."
						usr << 'dodge.wav'
						sleep(10)
					else if(maxdamage>0)
						attacker << "You are hit for [maxdamage] damage!"
						attacker.hp -= maxdamage
						usr << 'hit.wav'
						sleep(10)
				playerdeathcheck(cop,mop,attacker,target)

	endbattle(mob/M as mob)
		var/turf/battlearea/T = M.battlearea
		var/music
		while(M.exp >= M.expreq)
			checklevel(M)
		M.verbs += /mob/verb/Cast
		M.verbs += /mob/verb/Item
		M.verbs += /mob/verb/VerbList
		M.verbs += /mob/verb/Talk
		M.verbs += /mob/verb/masterequip
		M.verbs += /mob/verb/Search
		M.verbs += /mob/verb/PVP
		T.occupied = 0
		M.battlearea = null
		M.onbattlefield = 1
		M.oldbattlefield = 0
		M.preslocation = M.oldlocation
		M.battlestr = null
		M.battledef = null
		M.battlecounter = 0
		M.invisibility = 0
		M.oldlocation = null
		M.logoutinbattle = 0
		M.endbattle = 1
		if(M.preslocation == "natlan")
			.=..()
			music = 'dqmove_a.mid'
			usr << sound(music,1)
		else if(M.preslocation == "satlan")
			.=..()
			music = 'dqmove_a.mid'
			usr << sound(music,1)
		else if(M.preslocation == "ryuzak")
			.=..()
			music = 'dw3out.mid'
			usr << sound(music,1)
		else if(M.preslocation == "ryuzak-atlancave")
			.=..()
			music = 'dw6overworld.mid'
			usr << sound(music,1)
		else if(M.preslocation == "atlan_tazman_cave")
			.=..()
			music = 'dw1cave.mid'
			usr << sound(music,1)
		else if(M.preslocation == "tazman")
			.=..()
			music = 'dw4yusha.mid'
			usr << sound(music,1)
		else if(M.preslocation == "forestia")
			.=..()
			music = 'dw4yusha.mid'
			usr << sound(music,1)
		else if(M.preslocation == "hellland")
			.=..()
			music = 'dw4yusha.mid'
			usr << sound(music,1)
		M.density = 0
		M.Move(locate(M.oldlocx,M.oldlocy,M.oldlocz))
		M.density = 1