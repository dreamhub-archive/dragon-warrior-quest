mob
	verb
		masterequip()
			set category = null
			var
				inputequip
			var/obj/o
			var/obj/p
			inputequip = input("What would you like to equip?") in list ("Weapon","Armor","Helmet","Shield","Accessory","Cancel")
			switch(inputequip)
				if ("Cancel")
					return ..()
				if("Weapon")
					var/list/weaponslist = new()
					for(o in usr.contents)
						if(istype(o,/obj/weapons))
							weaponslist += o
					weaponslist += "Unequip"
					weaponslist += "Cancel"
					if(weaponslist.len == 1)
						return ..()
					else
						var/obj/newweapon = input("What would you like to equip?") in weaponslist
						if(newweapon == "Cancel")
							return ..()
						else if(newweapon == "Unequip")
							var/obj/oldweapon
							for(p in usr.contents)
								if(istype(p,/obj/weapons))
									if(p.suffix == "Equipped")
										oldweapon = p
							if(oldweapon == null)
								usr << "You don't have anything to unequip."
							else
//								oldweapon = new /obj/weapons/none
								usr.strequip -= oldweapon.strbonus
								usr.aglequip -= oldweapon.aglbonus
								usr.intequip -= oldweapon.intbonus
								usr.vitequip -= oldweapon.vitbonus
								usr.defequip -= oldweapon.defbonus
								usr.luckequip -= oldweapon.luckbonus
								usr.numattack -= oldweapon.addattack
								usr.weaponname = null
								oldweapon.suffix = null
								usr << "You have unequipped the [oldweapon.name]."
						else
							if(usr.class in newweapon.classallow)
								if(usr.chargender in newweapon.genderallow)
									var/obj/oldweapon
									for(p in usr.contents)
										if(istype(p,/obj/weapons))
											if(p.suffix == "Equipped")
												oldweapon = p
									if(oldweapon == null)
										oldweapon = new /obj/weapons/none
									usr.strequip -= oldweapon.strbonus
									usr.aglequip -= oldweapon.aglbonus
									usr.intequip -= oldweapon.intbonus
									usr.vitequip -= oldweapon.vitbonus
									usr.defequip -= oldweapon.defbonus
									usr.luckequip -= oldweapon.luckbonus
									usr.numattack -= oldweapon.addattack
									usr.weaponname = null
									oldweapon.suffix = null
									usr.numattack += newweapon.addattack
									usr.strequip += newweapon.strbonus
									usr.aglequip += newweapon.aglbonus
									usr.intequip += newweapon.intbonus
									usr.vitequip += newweapon.vitbonus
									usr.defequip += newweapon.defbonus
									usr.luckequip += newweapon.luckbonus
									newweapon.suffix = "Equipped"
									usr.weaponname = newweapon.name
									usr << "You have equipped the [newweapon.name]."
								else
									usr << "You cannot equip the [newweapon.name]."
							else
								usr << "You cannot equip the [newweapon.name]."
				if("Armor")
					var/list/armorslist = new()
					for(o in usr.contents)
						if(istype(o,/obj/armors))
							armorslist += o
					armorslist += "Unequip"
					armorslist += "Cancel"
					if(armorslist.len == 1)
						return ..()
					else
						var/obj/newarmor = input("What would you like to equip?") in armorslist
						if(newarmor == "Cancel")
							return ..()
						else if(newarmor == "Unequip")
							var/obj/oldarmor
							for(p in usr.contents)
								if(istype(p,/obj/armors))
									if(p.suffix == "Equipped")
										oldarmor = p
							if(oldarmor == null)
								usr << "You don't have anything to unequip."
							else
//								oldarmor = new /obj/armors/none
								usr.strequip -= oldarmor.strbonus
								usr.aglequip -= oldarmor.aglbonus
								usr.intequip -= oldarmor.intbonus
								usr.vitequip -= oldarmor.vitbonus
								usr.defequip -= oldarmor.defbonus
								usr.luckequip -= oldarmor.luckbonus
								usr.armorname = null
								oldarmor.suffix = null
								usr << "You have unequipped the [oldarmor.name]."
						else
							if(usr.class in newarmor.classallow)
								if(usr.chargender in newarmor.genderallow)
									var/obj/oldarmor
									for(p in usr.contents)
										if(istype(p,/obj/armors))
											if(p.suffix == "Equipped")
												oldarmor = p
									if(oldarmor == null)
										oldarmor = new /obj/armors/none
									usr.strequip -= oldarmor.strbonus
									usr.aglequip -= oldarmor.aglbonus
									usr.intequip -= oldarmor.intbonus
									usr.vitequip -= oldarmor.vitbonus
									usr.defequip -= oldarmor.defbonus
									usr.luckequip -= oldarmor.luckbonus
									usr.armorname = null
									oldarmor.suffix = null
									usr.strequip += newarmor.strbonus
									usr.aglequip += newarmor.aglbonus
									usr.intequip += newarmor.intbonus
									usr.vitequip += newarmor.vitbonus
									usr.defequip += newarmor.defbonus
									usr.luckequip += newarmor.luckbonus
									newarmor.suffix = "Equipped"
									usr.armorname = newarmor.name
									usr << "You have equipped the [newarmor.name]."
								else
									usr << "You cannot equip the [newarmor.name]."
							else
								usr << "You cannot equip the [newarmor.name]."
				if("Accessory")
					var/list/accessorieslist = new()
					for(o in usr.contents)
						if(istype(o,/obj/accessories))
							accessorieslist += o
					accessorieslist += "Unequip"
					accessorieslist += "Cancel"
					if(accessorieslist.len == 1)
						return ..()
					else
						var/obj/newaccessory = input("What would you like to equip?") in accessorieslist
						if(newaccessory == "Cancel")
							return ..()
						else if(newaccessory == "Unequip")
							var/obj/oldaccessory
							for(p in usr.contents)
								if(istype(p,/obj/accessories))
									if(p.suffix == "Equipped")
										oldaccessory = p
							if(oldaccessory == null)
								usr << "You don't have anything to unequip."
							else
//								oldaccessory = new /obj/accessories/none
								usr.strequip -= oldaccessory.strbonus
								usr.aglequip -= oldaccessory.aglbonus
								usr.intequip -= oldaccessory.intbonus
								usr.vitequip -= oldaccessory.vitbonus
								usr.defequip -= oldaccessory.defbonus
								usr.luckequip -= oldaccessory.luckbonus
								usr.accessoryname = null
								oldaccessory.suffix = null
								usr << "You have unequipped the [oldaccessory.name]."
						else
							if(usr.class in newaccessory.classallow)
								if(usr.chargender in newaccessory.genderallow)
									var/obj/oldaccessory
									for(p in usr.contents)
										if(istype(p,/obj/accessories))
											if(p.suffix == "Equipped")
												oldaccessory = p
									if(oldaccessory == null)
										oldaccessory = new /obj/accessories/none
									usr.strequip -= oldaccessory.strbonus
									usr.aglequip -= oldaccessory.aglbonus
									usr.intequip -= oldaccessory.intbonus
									usr.vitequip -= oldaccessory.vitbonus
									usr.defequip -= oldaccessory.defbonus
									usr.luckequip -= oldaccessory.luckbonus
									usr.accessoryname = null
									oldaccessory.suffix = null
									usr.strequip += newaccessory.strbonus
									usr.aglequip += newaccessory.aglbonus
									usr.intequip += newaccessory.intbonus
									usr.vitequip += newaccessory.vitbonus
									usr.defequip += newaccessory.defbonus
									usr.luckequip += newaccessory.luckbonus
									newaccessory.suffix = "Equipped"
									usr.accessoryname = newaccessory.name
									usr << "You have equipped the [newaccessory.name]."
								else
									usr << "You cannot equip the [newaccessory.name]."
							else
								usr << "You cannot equip the [newaccessory.name]."
				if("Helmet")
					var/list/helmetslist = new()
					for(o in usr.contents)
						if(istype(o,/obj/helmets))
							helmetslist += o
					helmetslist += "Unequip"
					helmetslist += "Cancel"
					if(helmetslist.len == 1)
						return ..()
					else
						var/obj/newhelmet = input("What would you like to equip?") in helmetslist
						if(newhelmet == "Cancel")
							return ..()
						else if(newhelmet == "Unequip")
							var/obj/oldhelmet
							for(p in usr.contents)
								if(istype(p,/obj/helmets))
									if(p.suffix == "Equipped")
										oldhelmet = p
							if(oldhelmet == null)
								usr << "You don't have anything to unequip."
							else
//								oldhelmet = new /obj/helmets/none
								usr.strequip -= oldhelmet.strbonus
								usr.aglequip -= oldhelmet.aglbonus
								usr.intequip -= oldhelmet.intbonus
								usr.vitequip -= oldhelmet.vitbonus
								usr.defequip -= oldhelmet.defbonus
								usr.luckequip -= oldhelmet.luckbonus
								usr.helmetname = null
								oldhelmet.suffix = null
								usr << "You have unequipped the [oldhelmet.name]."
						else
							if(usr.class in newhelmet.classallow)
								if(usr.chargender in newhelmet.genderallow)
									var/obj/oldhelmet
									for(p in usr.contents)
										if(istype(p,/obj/helmets))
											if(p.suffix == "Equipped")
												oldhelmet = p
									if(oldhelmet == null)
										oldhelmet = new /obj/helmets/none
									usr.strequip -= oldhelmet.strbonus
									usr.aglequip -= oldhelmet.aglbonus
									usr.intequip -= oldhelmet.intbonus
									usr.vitequip -= oldhelmet.vitbonus
									usr.defequip -= oldhelmet.defbonus
									usr.luckequip -= oldhelmet.luckbonus
									usr.helmetname = null
									oldhelmet.suffix = null
									usr.strequip += newhelmet.strbonus
									usr.aglequip += newhelmet.aglbonus
									usr.intequip += newhelmet.intbonus
									usr.vitequip += newhelmet.vitbonus
									usr.defequip += newhelmet.defbonus
									usr.luckequip += newhelmet.luckbonus
									newhelmet.suffix = "Equipped"
									usr.helmetname = newhelmet.name
									usr << "You have equipped the [newhelmet.name]."
								else
									usr << "You cannot equip the [newhelmet.name]."
							else
								usr << "You cannot equip the [newhelmet.name]."
				if("Shield")
					var/list/shieldslist = new()
					for(o in usr.contents)
						if(istype(o,/obj/shields))
							shieldslist += o
					shieldslist += "Unequip"
					shieldslist += "Cancel"
					if(shieldslist.len == 1)
						return ..()
					else
						var/obj/newshield = input("What would you like to equip?") in shieldslist
						if(newshield == "Cancel")
							return ..()
						else if(newshield == "Unequip")
							var/obj/oldshield
							for(p in usr.contents)
								if(istype(p,/obj/shields))
									if(p.suffix == "Equipped")
										oldshield = p
							if(oldshield == null)
								usr << "You don't have anything to unequip."
							else
//								oldshield = new /obj/shields/none
								usr.strequip -= oldshield.strbonus
								usr.aglequip -= oldshield.aglbonus
								usr.intequip -= oldshield.intbonus
								usr.vitequip -= oldshield.vitbonus
								usr.defequip -= oldshield.defbonus
								usr.luckequip -= oldshield.luckbonus
								usr.shieldname = null
								oldshield.suffix = null
								usr << "You have unequipped the [oldshield.name]."
						else
							if(usr.class in newshield.classallow)
								if(usr.chargender in newshield.genderallow)
									var/obj/oldshield
									for(p in usr.contents)
										if(istype(p,/obj/shields))
											if(p.suffix == "Equipped")
												oldshield = p
									if(oldshield == null)
										oldshield = new /obj/shields/none
									usr.strequip -= oldshield.strbonus
									usr.aglequip -= oldshield.aglbonus
									usr.intequip -= oldshield.intbonus
									usr.vitequip -= oldshield.vitbonus
									usr.defequip -= oldshield.defbonus
									usr.luckequip -= oldshield.luckbonus
									usr.shieldname = null
									oldshield.suffix = null
									usr.strequip += newshield.strbonus
									usr.aglequip += newshield.aglbonus
									usr.intequip += newshield.intbonus
									usr.vitequip += newshield.vitbonus
									usr.defequip += newshield.defbonus
									usr.luckequip += newshield.luckbonus
									newshield.suffix = "Equipped"
									usr.shieldname = newshield.name
									usr << "You have equipped the [newshield.name]."
								else
									usr << "You cannot equip the [newshield.name]."
							else
								usr << "You cannot equip the [newshield.name]."
