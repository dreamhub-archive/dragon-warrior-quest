mob
	verb
		VerbList()
			var/verbchoice = input("Command") in list ("Talk","Item","Cast","Equip","Search","PvP","Cancel")
			switch(verbchoice)
				if("Talk")
					Talk()
				if("Item")
					Item()
				if("Cast")
					Cast()
				if("Equip")
					masterequip()
				if("Search")
					Search()
				if("PvP")
					PVP()
				if("Cancel")
					return ..()
		PVP()
			set category = null
			for(var/mob/M in get_step(usr,usr.dir))
				if(usr.preslocation != "town")
					if(M.key && M.client)
						if(inpvp == 0)
							if(usr.client.address != M.client.address)
								var/pvpq = input(M,"Wanna fight?") in list("No","Yes")
								if(inpvp == 0)
									switch(pvpq)
										if("Yes")
											usr << "In Yes"
											usr.inpvp = 1
											M.inpvp = 1
											pvp(usr,M)
											..()
										if("No")
											usr << "[M.name] declines."
											..()
								else
									usr << "This person is already in a fight."
							else
								usr << "You can't fight yourself"
						else
							usr << "This person is already in a fight."
					else
						usr << "You can't pick a fight with an NPC."
				else
					usr << "You can't fight in towns."
		Search()
			set category = null
			for(var/obj/O in oview(0))
				usr << "You get [O.name]."
				O.Move(usr)
		Talk()
			set category = null
			for(var/mob/M in get_step(usr,usr.dir))
				if(M == null) return
				else talked(M,usr)
		ws(msg as text)
			set category = null
			world << "\icon[usr] <font color=#a00>[usr]: [html_encode:(msg)]</font>"
		WorldSay (msg as text)
			world << "\icon[usr] <font color=#a00>[usr]: [html_encode:(msg)]</font>"
		say (msg as text)
			view() << "\icon[usr] <font color=#09c>[usr]: [html_encode:(msg)]</font>"
		ss()
			set category = null
			var/tempstat = input("What would you like to change your status to?") in list ("Available","AFK","Eating Dinner","Busy Playing","Chatting","Other")
			if(tempstat == "Other")
				tempstat = input("What other status would you like to set?") as text
				usr.gamestatus = html_encode(tempstat)
			else
				usr.gamestatus = tempstat
			world << "[usr.name] is [usr.gamestatus]."
		tt()
			set category = null
			if (usr.turntog == 0)
				usr.turntog = 1
				usr << "Turn Toggle is on"
			else
				usr.turntog = 0
				usr << "Turn Toggle is off"
		Who()
			var/mob/M
			for(M in world)
				if(!M.key) continue
				usr << "<font color = #390>\icon[M] [M.name] - Level: [M.level] (Key: [M.key]) - Guild: [M.guild] - Status: [M.gamestatus]</font>"
		Who_PVP_Record()
			var/mob/M
			for(M in world)
				if(!M.key) continue
				usr << "<font color = #390>\icon[M] [M.name] - Level: [M.level] --- Wins: [M.pvpwin] - Losses: [M.pvploss] - Gold Won: [M.pvpgold]</font>"
		Who_Info()
			var/mob/M
			for(M in world)
				if(!M.key) continue
				usr << "<font color = #390>\icon[M] [M.name] - Level: [M.level] - Class: [M.class] - Class Changes: [M.classchange]</font>"
		SetStatus()
			var/tempstat = input("What would you like to change your status to?") in list ("Available","AFK","Eating Dinner","Busy Playing","Chatting","Other")
			if(tempstat == "Other")
				tempstat = input("What other status would you like to set?") as text
				usr.gamestatus = html_encode(tempstat)
			else
				usr.gamestatus = tempstat
			world << "[usr.name] is [usr.gamestatus]."
		TurnToggle()
			if (usr.turntog == 0)
				usr.turntog = 1
				usr << "Turn Toggle is on"
			else
				usr.turntog = 0
				usr << "Turn Toggle is off"
		Item()
			set category = null
			var/list/owitems = new()
			var/tempval
			var/useitem
			for(var/x in usr.contents)
				owitems += x
			owitems += "Cancel"
			if (owitems.len == 1)
				usr << "You don't have any items."
			else
				var/useordrop = input("Would you like to use or drop an item") in list("Use","Drop","Cancel")
				switch(useordrop)
					if("Cancel")
						return ..()
					if("Use")
						useitem = input("Which item would you like to use?") in owitems
						if(useitem == "Cancel")
							return ..()
						else if(istype(useitem,/obj/items/herb))
							tempval = usr.maxhp - usr.hp
							if(tempval >= 20)
								usr.hp += 20
								tempval = 20
							else
								usr.hp += tempval
							usr << "You were healed for [tempval] HP."
							del(useitem)
						else if(istype(useitem,/obj/items/magicherb))
							tempval = usr.maxmp - usr.mp
							if(tempval >= 20)
								usr.mp += 20
								tempval = 20
							else
								usr.mp += tempval
							usr << "You have restored [tempval] MP."
							del(useitem)
						else if(istype(useitem,/obj/items/strseed))
							tempval = rand(1,3)
							usr.str += tempval
							usr.strequip += tempval
							usr << "Your strength increased by [tempval] points."
							del(useitem)
						else if(istype(useitem,/obj/items/intseed))
							tempval = rand(1,3)
							usr.int += tempval
							usr.intequip += tempval
							usr << "Your intellegence increased by [tempval] points."
							del(useitem)
						else if(istype(useitem,/obj/items/aglseed))
							tempval = rand(1,3)
							usr.agl += tempval
							usr.aglequip += tempval
							usr << "Your agility increased by [tempval] points."
							del(useitem)
						else if(istype(useitem,/obj/items/luckseed))
							tempval = rand(1,3)
							usr.luck += tempval
							usr.luckequip += tempval
							usr << "Your luck increased by [tempval] points."
							del(useitem)
						else if(istype(useitem,/obj/items/lifeacorn))
							tempval = rand(1,5)
							usr.maxhp += tempval
							usr << "Your HP increased by [tempval] points."
							del(useitem)
						else if(istype(useitem,/obj/items/mysticnut))
							tempval = rand(1,5)
							usr.maxmp += tempval
							usr << "Your MP increased by [tempval] points."
							del(useitem)
						else if(istype(useitem,/obj/items/vitseed))
							tempval = rand(1,5)
							usr.vit += tempval
							usr.vitequip += tempval
							usr << "Your vitility increased by [tempval] points."
							del(useitem)
						else if(istype(useitem,/obj/items/wingofwyvern))
							var/list/rettownchoice=new()
							var/O
							var/music
							for(O in usr.rettown)
								rettownchoice += O
							rettownchoice += "Cancel"
							var/returnchoice = input("Which town would you like to return to?") in rettownchoice
							if(returnchoice == "Cancel")
								return ..()
							if(returnchoice == "Ryuzak")
								usr.density = 0
								usr.loc = locate(4,3,2)
								usr.density = 1
								usr.preslocation = "town"
								.=..()
								music = 'dw3town2.mid'
								usr << sound(music,1)
							if(returnchoice == "Atlan")
								usr.density = 0
								usr.loc = locate(49,3,2)
								usr.density = 1
								usr.preslocation = "town"
								.=..()
								music = 'dw4town2.mid'
								usr << sound(music,1)
							if(returnchoice == "Rubius Castle")
								usr.density = 0
								usr.loc = locate(27,3,5)
								usr.density = 1
								usr.preslocation = "town"
								.=..()
								music = 'dw4siste.mid'
								usr << sound(music,1)
							if(returnchoice == "Tazman")
								usr.density = 0
								usr.loc = locate(25,153,2)
								usr.density = 1
								usr.preslocation = "town"
								.=..()
								music = 'burland.mid'
								usr << sound(music,1)
							if(returnchoice == "Dharma Shrine")
								usr.density = 0
								usr.loc = locate(68,179,2)
								usr.density = 1
								usr.preslocation = "town"
								.=..()
								music = 'dq3-01.mid'
								usr << sound(music,1)
							if(returnchoice == "Forestia")
								usr.density = 0
								usr.loc = locate(179,153,2)
								usr.density = 1
								usr.preslocation = "town"
								.=..()
								music = 'prince.mid'
								usr << sound(music,1)
							if(returnchoice == "Mountainia")
								usr.density = 0
								usr.loc = locate(22,81,2)
								usr.density = 1
								usr.preslocation = "town"
								.=..()
								music = 'dw6nukumori.mid'
								usr << sound(music,1)
							if(returnchoice == "Shelville")
								usr.density = 0
								usr.loc = locate(179,100,2)
								usr.density = 1
								usr.preslocation = "town"
								.=..()
								music = 'dw3town2.mid'
								usr << sound(music,1)
							if(returnchoice != "Cancel")
								del(useitem)
						else
							usr << "[useitem] has no effect in the world."
					if("Drop")
						var/obj/dropitem = input("What would you like to drop?") in owitems
						if(istype(dropitem,/obj/weapons) || istype(dropitem,/obj/armors) || istype(dropitem,/obj/shields) || istype(dropitem,/obj/helmets) || istype(dropitem,/obj/accessories))
							if(dropitem.suffix == "Equipped")
								usr << "You must unequip this item first."
								return ..()
							else if(dropitem.dropable == 0)
								usr << "You cannot drop this item"
								return ..()
							else
								var/areyousure = input("Are you sure you want to drop [dropitem.name]?") in list ("No","Yes")
								switch(areyousure)
									if("No")
										return ..()
									if("Yes")
										dropitem.Move(usr.loc)
										usr << "You have dropped the [dropitem.name]."
						else if(istype(dropitem,/obj/items))
							if(dropitem.dropable == 0)
								usr << "You cannot drop this item."
							else
								var/areyousure = input("Are you sure you want to drop [dropitem.name]?") in list ("No","Yes")
								switch(areyousure)
									if("No")
										return ..()
									if("Yes")
										dropitem.Move(usr.loc)
										usr << "You have dropped the [dropitem.name]."
