mob/creating_character
	base_save_allowed = 0 // If player quits before choosing, don't want to save this mob

	Login()
		spawn()
			src.CreateCharacter()
	proc
		CreateCharacter()
			var
				prompt_title = "New Character"
				help_text = "What do you want to name the character?"
				default_value = key
				char_name = input(src, help_text, prompt_title, default_value) as null|text
				list/classes
			if (!char_name)  //guess they don't want to create a new character after all, so send them to choose a character
				client.base_ChooseCharacter()
				return

			var
				ckey_name = ckey(char_name)
				list
					character = client.base_CharacterNames()
			if (character.Find(ckey_name))
				alert("You already have a character named that!  Please choose another name.")
				src.CreateCharacter()
				return
			classes = list("Soldier","Fighter","Wizard","Pilgrim","Thief","Merchant","Goof-Off")
			if (key == MASTER_KEY || key == SECOND_KEY || key == THIRD_KEY || key == FOURTH_KEY || key == FIFTH_KEY || key == SIXTH_KEY)
				classes += "Sage"
				classes += "Hero"
			if (key == MASTER_KEY || key == SECOND_KEY)
				classes += "God"
			help_text = "Which class would you like to be?"
			var/char_class = input(src, help_text, prompt_title) in classes
			var
				mob
					new_mob
			switch(char_class)
				if("Hero")	new_mob = new /mob/hero()
				if("Soldier") new_mob = new /mob/soldier()
				if("Fighter") new_mob = new /mob/fighter()
				if("Wizard") new_mob = new /mob/wizard()
				if("Pilgrim") new_mob = new /mob/pilgrim()
				if("Thief")	new_mob = new /mob/thief()
				if("Merchant") new_mob = new /mob/merchant()
				if("Goof-Off") new_mob = new /mob/goof_off()
				if("Sage") new_mob = new /mob/sage()
				if("God") new_mob = new /mob/god()
			new_mob.name = char_name
			src.client.mob = new_mob
			usr.preslocation = "town"
//			new_mob.density = 0
//			new_mob.Move(first_location)
//			new_mob.density = 1
			del(src)

mob
	Login()
		if (usr.old == 0)
			usr.old = 1
			if (class == "Hero")
				usr.expreq = 29
				usr.vit = rand(6,8)
				usr.hp = (usr.vit * 2) + rand(-1,1)
				usr.str = rand(7,9)
				usr.agl = rand(4,6)
				usr.def = round(usr.agl/2)
				usr.int = rand(6,8)
				usr.luck = rand(4,6)
				usr.mp = usr.int
				crithitperc = 5
				icon = 'hero.dmi'
				var/iconchoice  = input("What icon do you want?") in list ("DW1 NES Unequipped","DW1 NES Equipped","DW1 GBC Unequipped","DW1 GBC Equipped","DW1 SNES","DW2 NES Lorasia","DW2 GBC Lorasia","DW3 NES Male","DW3 NES Female","DW3 GBC Male","DW3 GBC Female","DW4 NES Male","DW4 NES Female")
				if(iconchoice == "DW1 NES Unequipped")
					icon_state = "dw1nesue"
					chargender = "Male"
				if(iconchoice == "DW1 NES Equipped")
					icon_state = "dw1nese"
					chargender = "Male"
				if(iconchoice == "DW1 GBC Unequipped")
					icon_state = "dw1gbcue"
					chargender = "Male"
				if(iconchoice == "DW1 GBC Equipped")
					icon_state = "dw1gbce"
					chargender = "Male"
				if(iconchoice == "DW1 SNES")
					icon_state = "dw1snes"
					chargender = "Male"
				if(iconchoice == "DW2 NES Lorasia")
					icon_state = "dw2nes"
					chargender = "Male"
				if(iconchoice == "DW2 GBC Lorasia")
					icon_state = "dw2gbc"
					chargender = "Male"
				if(iconchoice == "DW3 NES Male")
					icon_state = "dw3nes"
					chargender = "Male"
				if(iconchoice == "DW3 NES Female")
					icon_state = "dw3nes"
					chargender = "Female"
				if(iconchoice == "DW3 GBC Male")
					icon_state = "dw3gbcm"
					chargender = "Male"
				if(iconchoice == "DW3 GBC Female")
					icon_state = "dw3gbcf"
					chargender = "Female"
				if(iconchoice == "DW4 NES Male")
					icon_state = "dw4nesm"
					chargender = "Male"
				if(iconchoice == "DW4 NES Female")
					icon_state = "dw4nesf"
					chargender = "Female"
			if (class == "Soldier")
				usr.expreq = 12
				usr.vit = rand(6,8)
				usr.hp = (usr.vit * 2) + rand(-1,1)
				usr.str = rand(8,10)
				usr.agl = rand(1,3)
				usr.def = round(usr.agl/2)
				usr.int = rand(1,3)
				usr.luck = rand(1,3)
				usr.mp = 0
				crithitperc = 5
				icon = 'soldier.dmi'
				var/iconchoice = input("What icon do you want?") in list ("DW3 NES Male","DW3 NES Female","DW3 GBC Male","DW3 GBC Female","DW4 NES Ragnar")
				if(iconchoice == "DW3 NES Male")
					icon_state = "dw3nesm"
					chargender = "Male"
				if(iconchoice == "DW3 NES Female")
					icon_state = "dw3nesf"
					chargender = "Female"
				if(iconchoice == "DW3 GBC Male")
					icon_state = "dw3gbcm"
					chargender = "Male"
				if(iconchoice == "DW3 GBC Female")
					icon_state = "dw3gbcf"
					chargender = "Female"
				if(iconchoice == "DW4 NES Ragnar")
					icon_state = "dw4nes"
					chargender = "Male"
			if (class == "Fighter")
				usr.expreq = 18
				usr.vit = rand(5,7)
				usr.hp = (usr.vit * 2) + rand(-1,1)
				usr.str = rand(14,1)
				usr.agl = rand(7,9)
				usr.def = round(usr.agl/2)
				usr.int = rand(3,5)
				usr.luck = rand(1,3)
				usr.mp = 0
				crithitperc = 8
				icon = 'fighter.dmi'
				var/iconchoice = input("What icon do you want?") in list ("DW3 NES Male","DW3 NES Female","DW3 GBC Male","DW3 GBC Female","DW4 Alena")
				if(iconchoice == "DW3 NES Male")
					icon_state = "dw3nesm"
					chargender = "Male"
				if(iconchoice == "DW3 NES Female")
					icon_state = "dw3nesf"
					chargender = "Female"
				if(iconchoice == "DW3 GBC Male")
					icon_state = "dw3gbcm"
					chargender = "Male"
				if(iconchoice == "DW3 GBC Female")
					icon_state = "dw3gbcf"
					chargender = "Female"
				if(iconchoice == "DW4 Alena")
					icon_state = "dw4alena"
					chargender = "Female"
			if (class == "Wizard")
				usr.expreq = 15
				usr.vit = rand(2,4)
				usr.hp = rand(7,9)
				usr.str = rand(1,2)
				usr.agl = rand(3,5)
				usr.def = round(usr.agl/2)
				usr.int = rand(9,11)
				usr.luck = rand(2,4)
				usr.mp = usr.int
				usr.battlespell += "Blaze"
				usr.worldspell += "Return"
				crithitperc = 3
				icon = 'wizard.dmi'
				var/iconchoice = input("What icon do you want? wizard") in list ("DW2 NES Moonbrook","DW2 GBC Moonbrook","DW3 NES Male","DW3 NES Female","DW3 GBC Male","DW3 GBC Female","DW4 Brey","DW4 Mara")
				if(iconchoice == "DW2 NES Moonbrook")
					icon_state = "dw2nes"
					chargender = "Female"
				if(iconchoice == "DW2 GBC Moonbrook")
					icon_state = "dw2gbc"
					chargender = "Female"
				if(iconchoice == "DW3 NES Male")
					icon_state = "dw3nesm"
					chargender = "Male"
				if(iconchoice == "DW3 NES Female")
					icon_state = "dw3nesf"
					chargender = "Female"
				if(iconchoice == "DW3 GBC Male")
					icon_state = "dw3gbcm"
					chargender = "Male"
				if(iconchoice == "DW3 GBC Female")
					icon_state = "dw3gbcf"
					chargender = "Female"
				if(iconchoice == "DW4 Brey")
					icon_state = "dw4brey"
					chargender = "Male"
				if(iconchoice == "DW4 Mara")
					icon_state = "dw4mara"
					chargender = "Female"
			if (class == "Pilgrim")
				usr.expreq = 14
				usr.vit = rand(3,5)
				usr.hp = (usr.vit * 2) + rand(0,2)
				usr.str = rand(3,5)
				usr.agl = rand(3,5)
				usr.def = round(usr.agl/2)
				usr.int = rand(8,10)
				usr.luck = rand(2,4)
				usr.mp = usr.int
				icon = 'pilgrim.dmi'
				usr.battlespell += "Heal"
				usr.worldspell += "Heal"
				crithitperc = 4
				var/iconchoice = input("What icon do you want? wizard") in list ("DW2 NES Cannock","DW2 GBC Cannock","DW3 NES Male","DW3 NES Female","DW3 GBC Male","DW3 GBC Female","DW4 Cristo","DW4 Nara")
				if(iconchoice == "DW2 NES Cannock")
					icon_state = "dw2nes"
					chargender = "Male"
				if(iconchoice == "DW2 GBC Cannock")
					icon_state = "dw2gbc"
					chargender = "Male"
				if(iconchoice == "DW3 NES Male")
					icon_state = "dw3nesm"
					chargender = "Male"
				if(iconchoice == "DW3 NES Female")
					icon_state = "dw3nesf"
					chargender = "Female"
				if(iconchoice == "DW3 GBC Male")
					icon_state = "dw3gbcm"
					chargender = "Male"
				if(iconchoice == "DW3 GBC Female")
					icon_state = "dw3gbcf"
					chargender = "Female"
				if(iconchoice == "DW4 Cristo")
					icon_state = "dw4cristo"
					chargender = "Male"
				if(iconchoice == "DW4 Nara")
					icon_state = "dw4nara"
					chargender = "Female"
			if (class == "Thief")
				usr.expreq = 13
				usr.vit = rand(6,8)
				usr.hp = (usr.vit * 2) + rand(-1,1)
				usr.str = rand(7,8)
				usr.agl = rand(7,8)
				usr.def = round(usr.agl/2)
				usr.int = rand(4,6)
				usr.luck = rand(6,8)
				usr.mp = usr.int * 2
				crithitperc = 4
				icon = 'thief.dmi'
				var/iconchoice = input("What icon do you want?") in list ("DW3 GBC Male","DW3 GBC Female","DW3 GBC Female Bikini","DW3 SNES Male","DW3 SNES Female")
				if(iconchoice == "DW3 GBC Male")
					icon_state = "dw3gbcm"
					chargender = "Male"
				if(iconchoice == "DW3 GBC Female")
					icon_state = "dw3gbcf"
					chargender = "Female"
				if(iconchoice == "DW3 GBC Female Bikini")
					icon_state = "dw3gbcfb"
					chargender = "Female"
				if(iconchoice == "DW3 SNES Male")
					icon_state = "dw3snesm"
					chargender = "Male"
				if(iconchoice == "DW3 SNES Female")
					icon_state = "dw3snesf"
					chargender = "Female"
			if (class == "Merchant")
				usr.expreq = 10
				usr.vit = rand(4,6)
				usr.hp = (usr.vit * 2) + rand(-1,1)
				usr.str = rand(4,6)
				usr.agl = rand(1,1)
				usr.def = round(usr.agl/2)
				usr.int = rand(4,6)
				usr.luck = rand(2,4)
				usr.mp = 0
				crithitperc = 5
				icon = 'merchant.dmi'
				var/iconchoice = input("What icon do you want?") in list ("DW3 NES Male","DW3 NES Female","DW3 GBC Male","DW3 GBC Female","DW4 Taloon")
				if(iconchoice == "DW3 NES Male")
					icon_state = "dw3nesm"
					chargender = "Male"
				if(iconchoice == "DW3 NES Female")
					icon_state = "dw3nesf"
					chargender = "Female"
				if(iconchoice == "DW3 GBC Male")
					icon_state = "dw3gbcm"
					chargender = "Male"
				if(iconchoice == "DW3 GBC Female")
					icon_state = "dw3gbcf"
					chargender = "Female"
				if(iconchoice == "DW4 Taloon")
					icon_state = "dw4taloon"
					chargender = "Male"
			if (class == "Goof-Off")
				usr.expreq = 11
				usr.vit = rand(5,6)
				usr.hp = (usr.vit * 2)
				usr.str = rand(3,5)
				usr.agl = rand(2,4)
				usr.def = round(usr.agl/2) + round(usr.vit/2)
				usr.int = rand(1,3)
				usr.luck = rand(9,11)
				usr.mp = 0
				crithitperc = 2
				icon = 'goof_off.dmi'
				var/iconchoice = input("What icon do you want?") in list ("DW3 NES Male","DW3 NES Female","DW3 GBC Male","DW3 GBC Female")
				if(iconchoice == "DW3 NES Male")
					icon_state = "dw3nesm"
					chargender = "Male"
				if(iconchoice == "DW3 NES Female")
					icon_state = "dw3nesf"
					chargender = "Female"
				if(iconchoice == "DW3 GBC Male")
					icon_state = "dw3gbcm"
					chargender = "Male"
				if(iconchoice == "DW3 GBC Female")
					icon_state = "dw3gbcf"
					chargender = "Female"
			if (class == "Sage")
				usr.expreq = 20
				usr.vit = rand(6,8)
				usr.hp = (usr.vit * 2) + rand(-1,1)
				usr.str = rand(7,9)
				usr.agl = rand(4,6)
				usr.def = round(usr.agl/2)
				usr.int = rand(6,8)
				usr.luck = rand(4,6)
				usr.mp = usr.int * 2
				crithitperc = 4
				icon = 'sage.dmi'
				var/iconchoice = input("What icon do you want?") in list ("DW3 NES Male","DW3 NES Female","DW3 GBC Male","DW3 GBC Female")
				if(iconchoice == "DW3 NES Male")
					icon_state = "dw3nesm"
					chargender = "Male"
				if(iconchoice == "DW3 NES Female")
					icon_state = "dw3nesf"
					chargender = "Female"
				if(iconchoice == "DW3 GBC Male")
					icon_state = "dw3gbcm"
					chargender = "Male"
				if(iconchoice == "DW3 GBC Female")
					icon_state = "dw3gbcf"
					chargender = "Female"
				usr.worldspell += "Heal"
				usr.battlespell += "Heal"
				usr.battlespell += "Blaze"
			if (class == "God")
				icon = 'god2.dmi'
				var/iconchoice = input("What icon do you want?") in list ("King Rubius","Queen Trick")
				if(iconchoice == "King Rubius")
					icon_state = "dw3nesm"
					chargender = "Male"
				if(iconchoice == "Queen Trick")
					icon_state = "dw3nesf"
					chargender = "Female"
				usr.expreq = 20
				usr.vit = 10
				usr.hp = (usr.vit * 2)
				usr.str = 10
				usr.agl = 10
				usr.def = round(usr.agl/2) + round(usr.vit/2)
				usr.int = 10
				usr.luck = 10
				usr.mp = usr.int * 2
				crithitperc = 3
				usr.gold += 100000
				usr.worldspell += "Heal"
				usr.battlespell += "Heal"
				usr.battlespell += "Blaze"
				usr.worldspell += "Return"
			usr.vitequip = usr.vit
			usr.maxhp = usr.hp
			usr.strequip = usr.str
			usr.aglequip = usr.agl
			usr.defequip = usr.def
			usr.intequip = usr.int
			usr.luckequip = usr.luck
			usr.maxmp = usr.mp
			usr.weapon=0
			usr.armor=0
			usr.shield=0
			usr.helmet=0
			usr.accessory = 0
			usr.onbattlefield="0"
			usr.gold+=200
			usr.bankgold = 0
			usr.level = 1
			usr.exp = 0
			usr.preslocation = "town"
			var/turf/first_location
			var/townchoice = input("Where would you like to start?") in list("Ryuzak","Shelville")
			usr.density = 0
			if (townchoice == "Ryuzak")
				first_location = locate(17,37,2)
				usr.savex = 17
				usr.savey = 37
				usr.savez = 2
			else
				first_location = locate(196,81,2)
				usr.savex = 196
				usr.savey = 81
				usr.savez = 2
			usr.Move(first_location)
			usr.turntog = 0
			.=..()
			var/music = 'dw3town2.mid'
			usr << sound(music,1)
			usr.density = 1
