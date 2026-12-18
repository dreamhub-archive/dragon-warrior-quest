mob
	proc
		addoverworldverbs()
			if(src.preslocation != "jail")
				src.verbs += /mob/verb/Cast
				src.verbs += /mob/verb/ws
				src.verbs += /mob/verb/WorldSay
				src.verbs += /mob/verb/VerbList
				src.verbs += /mob/verb/Item

			else
				src.verbs -= /mob/verb/Cast
				src.verbs -= /mob/verb/ws
				src.verbs -= /mob/verb/WorldSay
				src.verbs -= /mob/verb/VerbList
				src.verbs -= /mob/verb/Item

mob
	verb
		Cast()
			set category = null
			var/list/spelllist = new
			for (var/O in usr.worldspell)
				spelllist += O
			spelllist += "Cancel"
			var/spellchoice = input("Which spell do you wish to cast?") in spelllist
			if (spellchoice != "Cancel")
				usr << "You cast [spellchoice]"
			if(spellchoice == "Cancel")
				return 0
			if(spellchoice == "Heal")
				heal()
			if(spellchoice == "Healmore")
				healmore()
			if(spellchoice == "Healall")
				healall()
			if(spellchoice == "Vivify")
				vivify()
			if(spellchoice == "Revive")
				revive()
			if(spellchoice == "Return")
				returnspell()
			if(spellchoice == "Outside")
				outside()
			if(spellchoice == "Repel")
				repel()
			if(spellchoice == "StepGuard")
				stepguard()
			if(spellchoice == "Passtime")
				passtime()
			if(spellchoice == "X-Ray")
				xray()
			if(spellchoice == "Open")
				openspell()
			if(spellchoice == "Invisible")
				invisiblespell()
			if(spellchoice == "HealUs")
				healus()
			if(spellchoice == "HealUsAll")
				healusall()

	proc
		heal()
			var/mpcost = 3
			var/healnum = 35 + round(usr.intequip / 20)
			var/diffhp = usr.maxhp - usr.hp
			if (usr.mp >= mpcost)
				if (diffhp == 0)
					usr << "You don't need to cast this"
				else if (diffhp < healnum)
					usr.hp = usr.maxhp
					usr << "You were healed for [diffhp] HP."
					usr.mp -= mpcost
				else
					usr.hp += healnum
					usr << "You were healed for [healnum] HP."
					usr.mp -= mpcost
			else
				usr << "You do not have enough MP."
		healmore()
			var/mpcost = 5
			var/healnum = 85 + round(usr.intequip / 10)
			var/diffhp = usr.maxhp - usr.hp
			if (usr.mp >= mpcost)
				if (diffhp == 0)
					usr << "You don't need to cast this"
				else if (diffhp < healnum)
					usr.hp = usr.maxhp
					usr << "You were healed for [diffhp] HP."
					usr.mp -= mpcost
				else
					usr.hp += healnum
					usr << "You were healed for [healnum] HP."
					usr.mp -= mpcost
			else
				usr << "You do not have enough MP."
		healall()
			var/mpcost = 7
			var/healnum = usr.maxhp
			var/diffhp = usr.maxhp - usr.hp
			if (usr.mp >= mpcost)
				if (diffhp == 0)
					usr << "You don't need to cast this"
				else
					usr.hp = healnum
					usr << "You were healed for [diffhp] HP."
					usr.mp -= mpcost
			else
				usr << "You do not have enough MP."
		vivify()
			usr << "Not implemented"
		revive()
			usr << "Not implemented"
		returnspell(mob/M as mob)
			var/mpcost = 8
			var/list/rettownchoice=new()
			var/O
			var/music
			for(O in usr.rettown)
				rettownchoice += O
			rettownchoice += "Cancel"
			var/returnchoice = input("Which town would you like to return to?") in rettownchoice
			if (usr.mp >= mpcost)
				if(returnchoice == "Cancel")
					return 0
				if(returnchoice == "Ryuzak")
					usr.density = 0
					usr.loc = locate(4,3,2)
					usr.density = 1
					usr.mp -= 8
					usr.preslocation = "town"
					.=..()
					music = 'dw3town2.mid'
					usr << sound(music,1)
				if(returnchoice == "Atlan")
					usr.density = 0
					usr.loc = locate(49,3,2)
					usr.density = 1
					usr.mp -= 8
					usr.preslocation = "town"
					.=..()
					music = 'dw4town2.mid'
					usr << sound(music,1)
				if(returnchoice == "Rubius Castle")
					usr.density = 0
					usr.loc = locate(27,3,5)
					usr.density = 1
					usr.mp -= 8
					usr.preslocation = "town"
					.=..()
					music = 'dw4siste.mid'
					usr << sound(music,1)
				if(returnchoice == "Tazman")
					usr.density = 0
					usr.loc = locate(25,153,2)
					usr.density = 1
					usr.mp -= 8
					usr.preslocation = "town"
					.=..()
					music = 'burland.mid'
					usr << sound(music,1)
				if(returnchoice == "Dharma Shrine")
					usr.density = 0
					usr.loc = locate(68,179,2)
					usr.density = 1
					usr.mp -= 8
					usr.preslocation = "town"
					.=..()
					music = 'dq3-01.mid'
					usr << sound(music,1)
				if(returnchoice == "Forestia")
					usr.density = 0
					usr.loc = locate(179,153,2)
					usr.density = 1
					usr.mp -= 8
					usr.preslocation = "town"
					.=..()
					music = 'prince.mid'
					usr << sound(music,1)
				if(returnchoice == "Mountainia")
					usr.density = 0
					usr.loc = locate(22,81,2)
					usr.density = 1
					usr.mp -= 8
					usr.preslocation = "town"
					.=..()
					music = 'dw6nukumori.mid'
					usr << sound(music,1)
				if(returnchoice == "Shelville")
					usr.density = 0
					usr.loc = locate(179,100,2)
					usr.density = 1
					usr.mp -= 8
					usr.preslocation = "town"
					.=..()
					music = 'dw3town2.mid'
					usr << sound(music,1)
			else
				usr << "You don't have enough MP"
		outside()
			usr << "Not implemented"
		repel()
			usr << "Not implemented"
		stepguard()
			usr << "Not implemented"
		passtime()
			usr << "Not implemented"
		xray()
			usr << "Not implemented"
		openspell()
			usr << "Not implemented"
		invisiblespell()
			usr << "Not implemented"
		healus()
			usr << "Not implemented"
		healusall()
			usr << "Not implemented"