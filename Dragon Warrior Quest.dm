#include <deadron/characterhandling>


client
	New()
		..() // perform all the default code for client/New()
		src << "<font color = navy>Welcome to [world.name]</font>" // give the player a welcome message
		src << "<font color = navy>This is an early alpha version of this game.</font>"
		src << "<font color = navy>To access the menu, press the 5 key on the number pad.</font>"
		src << "<font color = navy>The Menu is also accessible in the Commands panel.</font>"
		src << "<font color = navy><font size = 4>The game message board is http://forum.asiaco.com/dragwq/</font>"
		usr << link("http://forum.asiaco.com/dragwq/")
		src << "<font color = navy>To contact me, you can e-mail me at rubius_zx2@yahoo.com</font>"
		src << ""
//		src << "<font color = red><font size = 4>WARNING: LOGGING OUT IN THE MIDDLE OF A BATTLE WILL CAUSE YOU TO LOOSE ALL YOUR GOLD</font>"





	Del()
		global.counter -= 1
//		world << "[src] logs out."//tell the world the client logged out
		src << "Thanks for playing [world.name]"// give the player a thank you message
		..()//perform all the default code for client/del()

	base_num_characters_allowed = 6

//	show_verb_panel = 0

	Northeast()
	Northwest()
	Southeast()
	Southwest()

world
	mob = /mob/creating_character
	view = 6
mob
	Login()
		..()
		AddGMVerbs()
		addguildverbs()
		addoverworldverbs()
		loadmusic()
		loadsay()
		checkspell()
		src.oldbattlefield = 0
		src.onbattlefield = 1
		src.inpvp = 0
/*		if(src.logoutinbattle == 1)
			src.lostgold += src.gold
			src.lostgold += src.bankgold
			src.gold = 0
			src.bankgold = 0
			src.logoutinbattle = 0
			src.onbattlefield = 1
			src.oldbattlefield = 0
			src.numlogoutinbattle += 1*/
		world << "[src] logs in." // tell the world the client logged in
		src._GM_lockmove = 0
//		src.verbs -= PVP()


	Read(savefile/F)
		// Call the default Read() behavior for mobs.
		..()

		// Now, if we have a map, put them back on the map in their last location.
		if (world.maxx)
			var/last_x
			var/last_y
			var/last_z
			if(usr.preslocation == "jail")
				return ..()
			else
				usr.preslocation = "town"
			F["last_x"] >> last_x
			F["last_y"] >> last_y
			F["last_z"] >> last_z
			F["last_x"] >> usr.savex
			F["last_y"] >> usr.savey
			F["last_z"] >> usr.savez
//			usr._GM_lockmove = 0
//			usr.Move(locate(last_x, last_y, last_z))
			usr.density = 0
			usr.Move(locate(usr.savex,usr.savey,usr.savez))
			usr.density = 1
			usr.invisibility = 0
	Write(savefile/F)
		// This is sample code that keeps track of the player's last position on the map.
		// Their last position is stored when the mob is saved, then reinstated when the mob
		// is read in.

		// First, call the default Write() behavior for mobs.
		..()

		// Now, if we have a map, remember their last location.
		if (world.maxx)
			F["last_x"] << usr.savex
			F["last_y"] << usr.savey
			F["last_z"] << usr.savez
	Logout()
		if(src.class == null)
			return ..()
		else
			world << "[src.name] logs out."//tell the world the client logged out
		..()