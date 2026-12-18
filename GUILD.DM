mob
	proc
		addguildverbs()
			if(src.guild != "None")
				for (var/Y in typesof(/mob/guildverbs/verb))
					src.verbs += Y
			if(src.guildrecruiter == "Yes")
				for (var/Z in typesof(/mob/guildrecruit/verb))
					src.verbs += Z
			if(src.guildleader == "Yes")
				for (var/A in typesof(/mob/guildleader/verb))
					src.verbs += A
		addguildverbsmob(mob/M)
			if(M.guild != "None")
				for (var/Y in typesof(/mob/guildverbs/verb))
					M.verbs += Y
			if(M.guildrecruiter == "Yes")
				for (var/Z in typesof(/mob/guildrecruit/verb))
					M.verbs += Z
			if(M.guildleader == "Yes")
				for (var/A in typesof(/mob/guildleader/verb))
					M.verbs += A
		removeguildverbsmob(mob/M)
			if(M.guild == "None")
				for (var/Y in typesof(/mob/guildverbs/verb))
					M.verbs -= Y
			if(M.guildrecruiter == "No")
				for (var/Z in typesof(/mob/guildrecruit/verb))
					M.verbs -= Z
			if(M.guildleader == "No")
				for (var/A in typesof(/mob/guildleader/verb))
					M.verbs -= A

mob/guildverbs
	verb
		GuildSay(msg as text)
			set category = "Guild"
			for(var/mob/M in world)
				if(M.guild == usr.guild)
					M << "<font color = #609>[usr] gsays: [msg]</font>"
				else if (M.key == MASTER_KEY || M.key == SECOND_KEY || M.key == THIRD_KEY || M.key == FOURTH_KEY || M.key == FIFTH_KEY || M.key == SIXTH_KEY || M.key == SEVENTH_KEY)
					M << "<font color = #609>[usr] gsays ([usr.guild]): [msg]</font>"
		gs(msg as text)
			set category = null
			for(var/mob/M in world)
				if(M.guild == usr.guild)
					M << "<font color = #609>[usr] gsays: [msg]</font>"
				else if (M.key == MASTER_KEY || M.key == SECOND_KEY || M.key == THIRD_KEY || M.key == FOURTH_KEY || M.key == FIFTH_KEY || M.key == SIXTH_KEY || M.key == SEVENTH_KEY)
					M << "<font color = #609>[usr] gsays ([usr.guild]): [msg]</font>"
		GiveGold(mob/M in world)
			set category = "Guild"
			if(M.guild == usr.guild)
				var/givegold = input("How much gold would you like to give?") as num
				if(givegold < 0)
					usr << "<font color = #609>You cannot give less than 0 gold.</font>"
				else if (givegold > usr.gold)
					usr << "<font color = #609>You cannot give more gold than you have.</font>"
				else
					usr << "<font color = #609>You have given [givegold] gold to [M.name].</font>"
					M << "<font color = #609>You have received [givegold] gold from [usr].</font>"
					usr.gold -= givegold
					M.gold += givegold
			else
				usr << "<font color = #609>This person is not of your guild.</font>"
		GuildWho()
			set category = "Guild"
			var
				mob
					M
			for(M in world)
				if(!M.key) continue
				if(M.guild == usr.guild)
					usr << "<font color = #609>\icon[M] [M.name] (Key: [M.key]) - Title: [M.guildtitle] - Status: [M.gamestatus] </font>"


mob/guildrecruit
	verb
		Recruit(mob/M in world)
			set category = "Guild"
			var/confirm = input("Are you sure that you would like to add [M.name] to your guild") in list ("No","Yes")
			if(confirm == "Yes")
				if(M.key)
					if(M.guild != "None")
						usr << "<font color = #609>You cannot add this person to your guild because they belong to another guild.</font>"
					else
						var/doyouaccept=input(M,"[usr.name] would like to add you to [usr.guild].  Do you accept?") in list("No","Yes")
						if(doyouaccept == "Yes")
							M.guild = usr.guild
							usr << "<font color = #609>You have added [M.name] to [usr.guild].</font>"
							M << "<font color = #609>You have been added to [M.guild] by [usr.name].</font>"
							var/confirm2 = input("Would you like to give this person recruiting ability?") in list ("No","Yes")
							if (confirm2 == "Yes")
								M.guildrecruiter = "Yes"
								usr << "<font color = #609>You have made [M.name] a recruiter.</font>"
								M << "<font color = #609>You have been made a recruiter.</font>"
							else
								return ..()
							addguildverbsmob(M)
						else
							usr << "<font color = #609>[M.name] has declined.</font>"
							M << "You have declined acceptance into [usr.guild]."

				else
					usr << "<font color = #609>You cannot add NPC's to any guild!</font>"
			else
				usr << "<font color = #609>You have decided not to add [M.name] to [usr.guild].</font>"
				M << "[usr] was about to add you to [usr.guild], but decided not to."

		HighLevelSay(msg as text)
			set category = "Guild"
			for(var/mob/M in world)
				if(M.guild == usr.guild && M.guildrecruiter == usr.guildrecruiter)
					M << "<font color = #609>[usr] hgsays: [msg]</font>"
				else if (M.key == MASTER_KEY || M.key == SECOND_KEY || M.key == THIRD_KEY || M.key == FOURTH_KEY || M.key == FIFTH_KEY || M.key == SIXTH_KEY || M.key == SEVENTH_KEY)
					M << "<font color = #609>[usr] gsays ([usr.guild]): [msg]</font>"

mob/guildleader
	verb
		Title(mob/M in world)
			set category = "Guild"
			if (M.guild == usr.guild)
				var/input1 = input("What title would you like to give [M.name]?") as text
				M.guildtitle = input1
				M << "<font color = #609>You have been given the title [input1] by [usr.name].</font>"
				usr << "<font color = #609>You have given the title [input1] to [M.name].</font>"
			else
				M << "<font color = #609>This person is not part of your guild.</font>"
		Remove(mob/M in world)
			set category = "Guild"
			if(M.guild == usr.guild)
				var/input1 = input("Would you like to completely remove [M.name] from your guild?") in list("No","Yes")
				if(input1 == "No" && M.guildrecruiter == "Yes")
					var/input3 = input("Would you like to remove recruiting ability from [M.name]?") in list("No","Yes")
					if(input3 == "Yes")
						M.guildrecruiter = "No"
						usr << "<font color = #609>You have removed recruiting ability from [M.name].</font>"
						M << "<font color = #609>Recruiting ability has been revoked by [usr.name].</font>"
					else
						usr << "<font color = #609>No changes have been made.</font>"
				else
					M.guild = "None"
					M.guildrecruiter = "No"
					M.guildleader = "No"
					M.guildtitle = "None"
					usr << "<font color = #609>You have removed [M.name] from [usr.guild].</font>"
					M << "<font color = #609>You have been kicked out from [usr.guild] by [usr.name].</font>"
				removeguildverbsmob(M)
			else
				usr << "<font color = #609>This person isn't part of your guild.</font>"