mob
	var
		list
			shopinventory
			default_value
			item
		obj
			O
	Shop
		bookstore
			contents = newlist(/obj/items/bookofsatori,/obj/items/legendofheros)
			density = 1
		ryuzakweapon
			contents = newlist(/obj/weapons/cypressstick,/obj/weapons/club,/obj/weapons/bronzeknife,/obj/weapons/coppersword)
			density = 1
		ryuzakarmor
			contents = newlist(/obj/armors/clothtunic,/obj/armors/travelersclothes,/obj/shields/potlid,/obj/shields/leathershield,/obj/helmets/leatherhat)
			density = 1
		ryuzakitem
			contents = newlist(/obj/items/herb,/obj/items/magicherb,/obj/items/wingofwyvern)
			density = 1
		shelvilleweapon
			contents = newlist(/obj/weapons/cypressstick,/obj/weapons/club,/obj/weapons/bronzeknife,/obj/weapons/coppersword)
			density = 1
		shelvillearmor
			contents = newlist(/obj/armors/clothtunic,/obj/armors/travelersclothes,/obj/shields/potlid,/obj/shields/leathershield,/obj/helmets/leatherhat)
			density = 1
		shelvilleitem
			contents = newlist(/obj/items/herb,/obj/items/magicherb,/obj/items/wingofwyvern)
			density = 1
		atlanweapon
			contents = newlist(/obj/weapons/coppersword,/obj/weapons/knife,/obj/weapons/wizardswand,/obj/weapons/chainwhip,/obj/weapons/sickle)
			density = 1
		atlanarmor
			contents = newlist(/obj/armors/trainingclothes,/obj/armors/leatherdress,/obj/armors/leatherarmor,/obj/armors/turtlearmor,/obj/armors/shellarmor,/obj/shields/leathershield,/obj/helmets/turban,/obj/helmets/woodenhat)
			density = 1
		atlanitem
			contents = newlist(/obj/items/herb,/obj/items/magicherb,/obj/items/wingofwyvern)
			density = 1
		rubiuscastleweapon
			contents = newlist(/obj/weapons/steelsword,/obj/weapons/dagger,/obj/weapons/miststaff,/obj/weapons/spear,/obj/weapons/ironaxe,/obj/weapons/mace,/obj/weapons/ironclaw,/obj/weapons/fan,/obj/weapons/starrubiussword)
			density = 1
		rubiuscastlearmor
			contents = newlist(/obj/armors/evadesuit,/obj/armors/skirt,/obj/armors/chainmail,/obj/armors/ironarmor,/obj/armors/magicrobe,/obj/shields/bronzeshield,/obj/shields/scaleshield,/obj/helmets/ironhelmet,/obj/helmets/ironmask)
			density = 1
		rubiuscastleaccessory
			contents = newlist(/obj/accessories/bunnytail,/obj/accessories/goldnecklace,/obj/accessories/mohawkwig)
			density = 1
		rubiuscastleitem
			contents = newlist(/obj/items/herb,/obj/items/magicherb,/obj/items/wingofwyvern)
			density = 1
		tazmanweapon
			contents = newlist(/obj/weapons/falconsword,/obj/weapons/battleaxe, /obj/weapons/holylance, /obj/weapons/sleepstaff, /obj/weapons/steelwhip, /obj/weapons/powerknuckle)
			density = 1
		tazmanarmor
			contents = newlist(/obj/armors/fightingsuit,/obj/armors/blacksuit,/obj/armors/magicrobe,/obj/armors/steelarmor,/obj/armors/magicarmor,/obj/helmets/furhood,/obj/shields/magicshield,/obj/shields/dragonshield)
			density = 1
		tazmanitem
			contents = newlist(/obj/items/herb,/obj/items/magicherb,/obj/items/wingofwyvern)
			density = 1
		forestiaweapon
			contents = newlist(/obj/weapons/dragonsword,/obj/weapons/snowsword,/obj/weapons/warhammer,/obj/weapons/sagesstaff,/obj/weapons/dragonclaw)
			density = 1
		forestiaarmor
			contents = newlist(/obj/armors/waterrobe,/obj/armors/dragonmail,/obj/armors/magicapron,/obj/shields/silvershield,/obj/helmets/hornedhat,/obj/helmets/blackhood,/obj/helmets/mythrilhelmet)
			density = 1
		forestiaitem
			icon = 'merchant.dmi'
			icon_state = "south"
			contents = newlist(/obj/accessories/herobracelet,/obj/accessories/intspecs,/obj/accessories/punkring,/obj/accessories/tiara,/obj/items/herb,/obj/items/magicherb,/obj/items/wingofwyvern)
		mountainiaweapon
			contents = newlist(/obj/weapons/kingssword,/obj/weapons/warhammer,/obj/weapons/forcestaff,/obj/weapons/wreckwhip,/obj/weapons/beastclaw,/obj/weapons/justiceabacus)
			density = 1
		mountainiaarmor
			contents = newlist(/obj/armors/lightdress,/obj/armors/ninjasuit,/obj/armors/darkcape,/obj/armors/dragonrobe,/obj/armors/bladearmor,/obj/armors/lightarmor,/obj/armors/sacredbikini,/obj/shields/expelshield,/obj/shields/silvershield,/obj/shields/ogreshield,/obj/shields/heroshield,/obj/helmets/greathelmet)
			density = 1
		mountainiaitem
			contents = newlist(/obj/items/herb,/obj/items/magicherb,/obj/items/wingofwyvern,/obj/accessories/herobracelet,/obj/accessories/intspecs,/obj/accessories/punkring,/obj/accessories/tiara,/obj/accessories/luckshoes,/obj/accessories/goddessring,/obj/accessories/lifering,/obj/accessories/scarf)
			density = 1
	proc
		talked(mob/Q,mob/M)
			if(istype(Q,/mob/Shop))
				if(!M.client) return
				switch(alert(M,"What do you want to do?",,"Buy","Sell","Leave"))
					if("Leave")
						M<<"Come again"
						return
					if("Buy")
						set src in oview(0)
						var/list/wares[] = new //sets up a new list
						for (O in Q.contents)
							var/w = num2text(O.value,8)
							wares["\A [O] --- [w] Gold"]=O
							item=wares[key]
						wares += "Cancel"
						var/shopchoice = input("What will you buy?") in wares //ask the player what he wants to buy, from the items on the list
						if (shopchoice == "Cancel")
							M << "Come again."
							return 0
						O = wares[shopchoice]
						if (M.gold >= O.value) //checks to see if
							if(O.itemtype != "Item")
								if((M.class in O.classallow)&&(M.chargender in O.genderallow))
									M.gold -= O.value
									M.contents += new O.type
									M << "Here is your [O.name]"
								else
									var/shopconfirm = input("You can't equip this.  Do you still want it?") in list ("Yes","No")
									if(shopconfirm == "Yes")
										M.gold -= O.value
										M.contents += new O.type
										M << "Here is your [O.name]."
									else
										M << "Come again."
										return 0
							else
								M.gold -= O.value
								M.contents += new O.type
								M << "Here is your [O.name]."
						else
							M << "You don't have enough money."
							return 0
					if("Sell")
						set src in oview(0)
						var/list/sellcontents[] = new
						for (O in M.contents)
							sellcontents += O
						sellcontents += "Cancel"
						var/obj/sellchoice = input("What do you want to sell?") in sellcontents
						if (sellchoice == "Cancel")
							M << "Come again."
							return 0
						if(sellchoice.saleable == 0)
							M << "I cannot buy this.  I'm sorry"
						else if (sellchoice.itemtype == "Weapon")
							if(M.weaponname == sellchoice.name)
								M << "This is equipped, you can't sell it."
							else
								var/sellvalue = round(sellchoice.value / 2)
								var/shopconfirm = input("I can give you [sellvalue] gold for this.  Are you sure?") in list ("Yes","No")
								if (shopconfirm == "Yes")
									var/makesure = M.contents.Find(sellchoice)
									if(makesure != 0)
										M.gold += sellvalue
										del(sellchoice)
										M << "You have sold [sellchoice] for [sellvalue]."
										M << "Thank you."
									else
										M << "You have already sold it."
								else
									M << "Come again."
						else if (sellchoice.itemtype == "Armor")
							if(M.armorname == sellchoice.name)
								M << "This is equipped, you can't sell it."
							else
								var/sellvalue = round(sellchoice.value / 2)
								var/shopconfirm = input("I can give you [sellvalue] gold for this.  Are you sure?") in list ("Yes","No")
								if (shopconfirm == "Yes")
									var/makesure = M.contents.Find(sellchoice)
									if(makesure != 0)
										M.gold += sellvalue
										del(sellchoice)
										M << "Thank you."
									else
										M << "You have already sold it."
								else
									M << "Come again."
						else if (sellchoice.itemtype == "Shield")
							if(M.shieldname == sellchoice.name)
								M << "This is equipped, you can't sell it."
							else
								var/sellvalue = round(sellchoice.value / 2)
								var/shopconfirm = input("I can give you [sellvalue] gold for this.  Are you sure?") in list ("Yes","No")
								if (shopconfirm == "Yes")
									var/makesure = M.contents.Find(sellchoice)
									if(makesure != 0)
										M.gold += sellvalue
										del(sellchoice)
										M << "Thank you."
									else
										M << "You have already sold it."
								else
									M << "Come again."
						else if (sellchoice.itemtype == "Helmet")
							if(M.helmetname == sellchoice.name)
								M << "This is equipped, you can't sell it."
							else
								var/sellvalue = round(sellchoice.value / 2)
								var/shopconfirm = input("I can give you [sellvalue] gold for this.  Are you sure?") in list ("Yes","No")
								if (shopconfirm == "Yes")
									var/makesure = M.contents.Find(sellchoice)
									if(makesure != 0)
										M.gold += sellvalue
										del(sellchoice)
										M << "Thank you."
									else
										M << "You have already sold it."
								else
									M << "Come again."
						else if (sellchoice.itemtype == "Accessory")
							if(M.accessoryname == sellchoice.name)
								M << "This is equipped, you can't sell it."
							else
								var/sellvalue = round(sellchoice.value / 2)
								var/shopconfirm = input("I can give you [sellvalue] gold for this.  Are you sure?") in list ("Yes","No")
								if (shopconfirm == "Yes")
									var/makesure = M.contents.Find(sellchoice)
									usr << "[makesure]"
									if(makesure != 0)
										M.gold += sellvalue
										del(sellchoice)
										M << "Thank you."
									else
										M << "You have already sold it."
								else
									M << "Come again."
						else
							var/sellvalue = round(sellchoice.value / 2)
							var/shopconfirm = input("I can give you [sellvalue] gold for this.  Are you sure?") in list ("Yes","No")
							if (shopconfirm == "Yes")
								var/makesure = M.contents.Find(sellchoice)
								if(makesure != 0)
									M.gold += sellvalue
									del(sellchoice)
									M << "Thank you."
								else
									M << "You have already sold it."
							else
								M << "Come again."
			else if(istype(Q,/mob/inn))
				if(!M.client) return
				switch(alert(M,"Do you wish to stay?  The cost is 6 gold.",,"Yes","No"))
					if("No")
						M << "Okay, come again."
						return
					if("Yes")
						if(M.gold<6)
							M<<"You don't have enough gold."
							return
						else
							M.gold -= 6
							M.hp = M.maxhp
							M.mp = M.maxmp
							M << "You look rested.  Come again."
			else if(istype(Q,/mob/bank))
				if(!M.client) return
				switch(alert(M,"What do you want to do?",,"Withdraw","Deposit","Leave"))
					if("Leave")
						M << "Come again"
						return
					if("Deposit")
						var/amt = input(M,"You have [M.gold] gold.  How much do you wish to deposit?",,M.bankgold) as num
						amt = round(amt,1)
						if(amt<=0) return
						if(amt>M.gold)
							M << "You don't have [amt] gold to deposit.  You only have [M.gold] gold."
							return
						M.gold -= amt
						M.bankgold += amt
						M << "You deposited [amt] gold.  You now have [M.bankgold] in the bank."
					if("Withdraw")
						if(!M.bankgold)
							M << "You have no money in the bank"
							return
						var/amt = input(M,"You have [M.bankgold] gold in your account.  How much would you like to withdraw?",,M.bankgold) as num
						amt = round(amt,1)
						if(amt<=0) return
						if(amt>M.bankgold)
							M << "You only have [M.bankgold] gold in your account, so you can't withdraw [amt] gold"
							return
						M.bankgold -= amt
						M.gold += amt
						M << "You withdrew [amt] gold.  You now have [M.bankgold] gold in the bank."
			else if(istype(Q,/mob/townfolk))
				usr << "[Q.chattext]"
			else if(istype(Q,/mob/dharmashrinemaster))
				var/list/classes = new
				classes = list ("Soldier","Fighter","Wizard","Pilgrim","Thief","Merchant","Goof-Off")
				if(M.class == "Goof-Off")
					classes += "Sage"
				else
					for(var/i in usr.contents)
						if(istype(i,/obj/items/bookofsatori))
							classes += "Sage"
//				var/legendofherosfind = M.contents.Find(/obj/items/legendofheros)
//				usr << "Legend = [legendofherosfind]"
				for(var/i in usr.contents)
					if(istype(i,/obj/items/legendofheros))
						classes += "Hero"
//				if(legendofherosfind != 0)
//					classes += "Hero"
				classes += "Cancel"
				if(M.level < 50)
					usr << "You are too weak.  Come back when you are stronger."
					return ..()
				else
					var/classchoice = input("Which class would you like to change to?") in classes
					if(classchoice == "Cancel")
						usr << "That is probably for the best"
						return ..()
					else
						if(classchoice == M.class)
							usr << "Fool, you are already a [M.class]."
						else
							var/classconfirm = input("Are you sure that you would like to become a [classchoice] and begin training from level 1?") in list("No","Yes")
							if(classconfirm == "No")
								usr << "That is probably for the best."
							else
								var/iconchoice
								var/obj/p
								var/obj
									oldweapon
									oldarmor
									oldshield
									oldhelmet
									oldaccessory
									oldclass
								if(M.weaponname != null)
									for(p in usr.contents)
										if(istype(p,/obj/weapons))
											if(p.suffix == "Equipped")
												oldweapon = p
									usr.strequip -= oldweapon.strbonus
									usr.aglequip -= oldweapon.aglbonus
									usr.intequip -= oldweapon.intbonus
									usr.vitequip -= oldweapon.vitbonus
									usr.defequip -= oldweapon.defbonus
									usr.luckequip -= oldweapon.luckbonus
									usr.weaponname = null
									oldweapon.suffix = null
								if(M.armorname != null)
									for(p in usr.contents)
										if(istype(p,/obj/armors))
											if(p.suffix == "Equipped")
												oldarmor = p
									usr.strequip -= oldarmor.strbonus
									usr.aglequip -= oldarmor.aglbonus
									usr.intequip -= oldarmor.intbonus
									usr.vitequip -= oldarmor.vitbonus
									usr.defequip -= oldarmor.defbonus
									usr.luckequip -= oldarmor.luckbonus
									usr.armorname = null
									oldarmor.suffix = null
								if(M.accessoryname != null)
									for(p in usr.contents)
										if(istype(p,/obj/accessories))
											if(p.suffix == "Equipped")
												oldaccessory = p
									usr.strequip -= oldaccessory.strbonus
									usr.aglequip -= oldaccessory.aglbonus
									usr.intequip -= oldaccessory.intbonus
									usr.vitequip -= oldaccessory.vitbonus
									usr.defequip -= oldaccessory.defbonus
									usr.luckequip -= oldaccessory.luckbonus
									usr.accessoryname = null
									oldaccessory.suffix = null
								if(M.helmetname != null)
									for(p in usr.contents)
										if(istype(p,/obj/helmets))
											if(p.suffix == "Equipped")
												oldhelmet = p
									usr.strequip -= oldhelmet.strbonus
									usr.aglequip -= oldhelmet.aglbonus
									usr.intequip -= oldhelmet.intbonus
									usr.vitequip -= oldhelmet.vitbonus
									usr.defequip -= oldhelmet.defbonus
									usr.luckequip -= oldhelmet.luckbonus
									usr.helmetname = null
									oldhelmet.suffix = null
								if(M.shieldname != null)
									for(p in usr.contents)
										if(istype(p,/obj/shields))
											if(p.suffix == "Equipped")
												oldshield = p
									usr.strequip -= oldshield.strbonus
									usr.aglequip -= oldshield.aglbonus
									usr.intequip -= oldshield.intbonus
									usr.vitequip -= oldshield.vitbonus
									usr.defequip -= oldshield.defbonus
									usr.luckequip -= oldshield.luckbonus
									usr.shieldname = null
									oldshield.suffix = null
								M.str = round(M.str/2)
								M.strequip = M.str
								M.agl = round(M.agl/2)
								M.aglequip = M.agl
								M.def = round(M.def/2)
								M.defequip = M.def
								M.vit = round(M.vit/2)
								M.vitequip = M.vit
								M.maxhp = round(M.maxhp/2)
								M.hp = M.maxhp
								M.int = round(M.int/2)
								M.intequip = M.int
								M.maxmp = round(M.maxmp/2)
								M.mp = M.maxmp
								M.luck = round(M.luck/2)
								M.luckequip = M.luck
								M.classchange += 1
								M.level = 1
								M.exp = 0
								oldclass = M.class
								M.class = classchoice
								switch(M.class)
									if("Hero")
										M.expreq = 29
										M.crithitperc = 5
									if("Soldier")
										M.expreq = 12
										M.crithitperc = 5
									if("Fighter")
										M.expreq = 18
										M.crithitperc = 8
									if("Wizard")
										M.expreq = 15
										M.crithitperc = 3
									if("Pilgrim")
										M.expreq = 14
										M.crithitperc = 4
									if("Thief")
										M.expreq = 13
										M.crithitperc = 4
									if("Merchant")
										M.expreq = 10
										M.crithitperc = 5
									if("Goof-Off")
										M.expreq = 11
										M.crithitperc = 2
									if("Sage")
										M.expreq = 20
										M.crithitperc = 4
									if("God")
										M.expreq = 29
								if(M.class == "Sage" && oldclass != "Goof-Off")
									for(var/i in usr.contents)
										if(istype(i,/obj/items/bookofsatori))
											del(i)
								if(M.class == "Hero")
									for(var/i in usr.contents)
										if(istype(i,/obj/items/legendofheros))
											del(i)
								if(classchoice == "Hero")
									icon = 'hero.dmi'
									icon_state = "dw3nes"
									if(M.chargender == "Male")
										iconchoice  = input("What icon do you want?") in list ("DW1 NES Unequipped","DW1 NES Equipped","DW1 GBC Unequipped","DW1 GBC Equipped","DW1 SNES","DW2 NES Lorasia","DW2 GBC Lorasia","DW3 NES Male","DW3 GBC Male","DW4 NES Male")
									else
										iconchoice  = input("What icon do you want?") in list ("DW3 NES Female","DW3 GBC Female","DW4 NES Female")
									if(iconchoice == "DW1 NES Unequipped")
										icon_state = "dw1nesue"
									if(iconchoice == "DW1 NES Equipped")
										icon_state = "dw1nese"
									if(iconchoice == "DW1 GBC Unequipped")
										icon_state = "dw1gbcue"
									if(iconchoice == "DW1 GBC Equipped")
										icon_state = "dw1gbce"
									if(iconchoice == "DW1 SNES")
										icon_state = "dw1snes"
									if(iconchoice == "DW2 NES Lorasia")
										icon_state = "dw2nes"
									if(iconchoice == "DW2 GBC Lorasia")
										icon_state = "dw2gbc"
									if(iconchoice == "DW3 NES Male")
										icon_state = "dw3nes"
									if(iconchoice == "DW3 NES Female")
										icon_state = "dw3nes"
									if(iconchoice == "DW3 GBC Male")
										icon_state = "dw3gbcm"
									if(iconchoice == "DW3 GBC Female")
										icon_state = "dw3gbcf"
									if(iconchoice == "DW4 NES Male")
										icon_state = "dw4nesm"
									if(iconchoice == "DW4 NES Female")
										icon_state = "dw4nesf"
								if(classchoice == "Soldier")
									icon = 'soldier.dmi'
									icon_state = "dw3nesm"
									if(chargender == "Male")
										iconchoice = input("What icon do you want?") in list ("DW3 NES Male","DW3 GBC Male","DW4 NES Ragnar")
									else
										iconchoice = input("What icon do you want?") in list ("DW3 NES Female","DW3 GBC Female")
									if(iconchoice == "DW3 NES Male")
										icon_state = "dw3nesm"
									if(iconchoice == "DW3 NES Female")
										icon_state = "dw3nesf"
									if(iconchoice == "DW3 GBC Male")
										icon_state = "dw3gbcm"
									if(iconchoice == "DW3 GBC Female")
										icon_state = "dw3gbcf"
									if(iconchoice == "DW4 NES Ragnar")
										icon_state = "dw4nes"
								if(classchoice == "Fighter")
									icon = 'fighter.dmi'
									icon_state = "dw3nesm"
									if(chargender == "Male")
										iconchoice = input("What icon do you want?") in list ("DW3 NES Male","DW3 GBC Male")
									else
										iconchoice = input("What icon do you want?") in list ("DW3 NES Female","DW3 GBC Female","DW4 Alena")
									if(iconchoice == "DW3 NES Male")
										icon_state = "dw3nesm"
									if(iconchoice == "DW3 NES Female")
										icon_state = "dw3nesf"
									if(iconchoice == "DW3 GBC Male")
										icon_state = "dw3gbcm"
									if(iconchoice == "DW3 GBC Female")
										icon_state = "dw3gbcf"
									if(iconchoice == "DW4 Alena")
										icon_state = "dw4alena"
								if(classchoice == "Wizard")
									icon = 'wizard.dmi'
									icon_state = "dw3nesm"
									if(chargender == "Male")
										iconchoice = input("What icon do you want? wizard") in list ("DW3 NES Male","DW3 GBC Male","DW4 Brey")
									else
										iconchoice = input("What icon do you want? wizard") in list ("DW2 NES Moonbrook","DW2 GBC Moonbrook","DW3 NES Female","DW3 GBC Female","DW4 Mara")
									if(iconchoice == "DW2 NES Moonbrook")
										icon_state = "dw2nes"
									if(iconchoice == "DW2 GBC Moonbrook")
										icon_state = "dw2gbc"
									if(iconchoice == "DW3 NES Male")
										icon_state = "dw3nesm"
									if(iconchoice == "DW3 NES Female")
										icon_state = "dw3nesf"
									if(iconchoice == "DW3 GBC Male")
										icon_state = "dw3gbcm"
									if(iconchoice == "DW3 GBC Female")
										icon_state = "dw3gbcf"
									if(iconchoice == "DW4 Brey")
										icon_state = "dw4brey"
									if(iconchoice == "DW4 Mara")
										icon_state = "dw4mara"
								if(classchoice == "Pilgrim")
									icon = 'pilgrim.dmi'
									icon_state = "dw3nesm"
									if(chargender == "Male")
										iconchoice = input("What icon do you want? wizard") in list ("DW2 NES Cannock","DW2 GBC Cannock","DW3 NES Male","DW3 GBC Male","DW4 Cristo")
									else
										iconchoice = input("What icon do you want? wizard") in list ("DW3 NES Female","DW3 GBC Female","DW4 Nara")
									if(iconchoice == "DW2 NES Cannock")
										icon_state = "dw2nes"
									if(iconchoice == "DW2 GBC Cannock")
										icon_state = "dw2gbc"
									if(iconchoice == "DW3 NES Male")
										icon_state = "dw3nesm"
									if(iconchoice == "DW3 NES Female")
										icon_state = "dw3nesf"
									if(iconchoice == "DW3 GBC Male")
										icon_state = "dw3gbcm"
									if(iconchoice == "DW3 GBC Female")
										icon_state = "dw3gbcf"
									if(iconchoice == "DW4 Cristo")
										icon_state = "dw4cristo"
									if(iconchoice == "DW4 Nara")
										icon_state = "dw4nara"
								if(classchoice == "Thief")
									icon = 'thief.dmi'
									icon_state = "dw3gbcm"
									if(chargender == "Male")
										iconchoice = input("What icon do you want?") in list ("DW3 GBC Male","DW3 SNES Male")
									else
										iconchoice = input("What icon do you want?") in list ("DW3 GBC Female","DW3 GBC Female Bikini","DW3 SNES Female")
									if(iconchoice == "DW3 GBC Male")
										icon_state = "dw3gbcm"
									if(iconchoice == "DW3 GBC Female")
										icon_state = "dw3gbcf"
									if(iconchoice == "DW3 GBC Female Bikini")
										icon_state = "dw3gbcfb"
									if(iconchoice == "DW3 SNES Male")
										icon_state = "dw3snesm"
									if(iconchoice == "DW3 SNES Female")
										icon_state = "dw3snesf"
								if(classchoice == "Merchant")
									icon = 'merchant.dmi'
									icon_state = "dw3nesm"
									if(chargender == "Male")
										iconchoice = input("What icon do you want?") in list ("DW3 NES Male","DW3 GBC Male","DW4 Taloon")
									else
										iconchoice = input("What icon do you want?") in list ("DW3 NES Female","DW3 GBC Female")
									if(iconchoice == "DW3 NES Male")
										icon_state = "dw3nesm"
									if(iconchoice == "DW3 NES Female")
										icon_state = "dw3nesf"
									if(iconchoice == "DW3 GBC Male")
										icon_state = "dw3gbcm"
									if(iconchoice == "DW3 GBC Female")
										icon_state = "dw3gbcf"
									if(iconchoice == "DW4 Taloon")
										icon_state = "dw4taloon"
								if(classchoice == "Goof-Off")
									icon = 'goof_off.dmi'
									icon_state = "dw3nesm"
									if(chargender == "Male")
										iconchoice = input("What icon do you want?") in list ("DW3 NES Male","DW3 GBC Male")
									else
										iconchoice = input("What icon do you want?") in list ("DW3 NES Female","DW3 GBC Female")
									if(iconchoice == "DW3 NES Male")
										icon_state = "dw3nesm"
									if(iconchoice == "DW3 NES Female")
										icon_state = "dw3nesf"
									if(iconchoice == "DW3 GBC Male")
										icon_state = "dw3gbcm"
									if(iconchoice == "DW3 GBC Female")
										icon_state = "dw3gbcf"
								if(classchoice == "Sage")
									icon = 'sage.dmi'
									icon_state = "dw3nesm"
									if(chargender == "Male")
										iconchoice = input("What icon do you want?") in list ("DW3 NES Male","DW3 GBC Male")
									else
										iconchoice = input("What icon do you want?") in list ("DW3 NES Female","DW3 GBC Female")
									if(iconchoice == "DW3 NES Male")
										icon_state = "dw3nesm"
									if(iconchoice == "DW3 NES Female")
										icon_state = "dw3nesf"
									if(iconchoice == "DW3 GBC Male")
										icon_state = "dw3gbcm"
									if(iconchoice == "DW3 GBC Female")
										icon_state = "dw3gbcf"
								if(classchoice == "God")
									icon = 'god2.dmi'
									icon_state = "dw3nesm"
									if(chargender == "Male")
										icon_state = "dw3nesm"
									else
										icon_state = "dw3nesf"

								usr << "You have become a [M.class].  All your equipment has been removed.  Good luck."
	inn //Blank, may add additional fees