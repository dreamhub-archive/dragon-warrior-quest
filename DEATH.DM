mob/var/turf/battlearea
mob/proc
//P for player, M for mob. :) Check to see if death and reward stuff.
	npcdeathcheck(cop as text, mop as text, mob/P as mob, mob/M as mob)
		if (M.hp <= 0)
			usr << sound(null)
			usr << 'winbattle.wav'
			P << "You have killed the [M]!"
			P.exp += M.expreward
			usr << "You gain [M.expreward] exp and [M.gold] Gold."
			sleep(12)
			P.gold += M.gold
			P.battlewon += 1
			if(P.class == "Merchant")
				if(prob(50))
					var/tempmercgold = round(M.gold/4)
					if(tempmercgold > 0)
						usr << "You have found [tempmercgold] gold."
						P.gold += tempmercgold
						sleep(3)
			usr << ""
			del(M)
			cop = null
			mop = null
			endbattle(P)
		//NPC is still alive, so attack.
		else
			if(P.endbattle == 0)
				if(P.battlecounter%2 == 0)
					maincombat(P,M)
				else
					npcattack(cop,mop,P,M)


//reverse of the above, 1/2 exp loss penalty.
	playerdeathcheck(cop as text, mop as text, mob/P, mob/M)
		var
			tempgold
//			music
		if (P.hp <=0)
/*			P.verbs += /mob/verb/Cast
			P.verbs += /mob/verb/Item
			P.verbs += /mob/verb/VerbList
			P.verbs += /mob/verb/Talk
			P.verbs += /mob/verb/masterequip
			P.verbs += /mob/verb/Search
			P.verbs += /mob/verb/PVP*/
			usr << "You have been killed!"
			usr << "You lose half your gold"
			usr << sound(null)
			tempgold = P.gold % 2
			P.gold = P.gold - tempgold
			P.gold -= (P.gold / 2)
			P.oldlocx = P.savex
			P.oldlocy = P.savey
			P.oldlocz = P.savez
			P.mp = P.maxmp
			P.hp = P.maxhp
			cop = null
			mop = null
			P.battledied += 1
			P.preslocation = "town"
/*			var/turf/battlearea/T = P.battlearea
			T.occupied = 0
			P.battlearea = null
			P.onbattlefield = null
			P.oldbattlefield = null
			P.battlestart = 0
			P.density = 0
			P:loc = locate(P.savex,P.savey,P.savez)
			P.density = 1
			if(P.savex == 17 && P.savey == 37 && P.savez == 2)
				.=..()
				music = 'dw3town2.mid'
				usr << sound(music,1)
			else if(P.savex == 27 && P.savey == 62 && P.savez == 5)
				.=..()
				music = 'dw4siste.mid'
				usr << sound(music,1)
			else if(P.savex == 56 && P.savey == 30 && P.savez == 2)
				.=..()
				music = 'dw4town2.mid'
				usr << sound(music,1)
			else if(P.savex == 199 && P.savey == 166 && P.savez == 5)
				.=..()
				music = 'prince.mid'
				usr << sound(music,1)
			else if(P.savex == 196 && P.savey == 181 && P.savez == 5)
				.=..()
				music = 'dw3town2.mid'
				usr << sound(music,1)
			else if(P.savex == 31 && P.savey == 92 && P.savez == 2)
				.=..()
				music = 'dw6nukumori.mid'
				usr << sound(music,1)
			else if(P.savex == 27 && P.savey == 197 && P.savez == 2)
				.=..()
				music = 'burland.mid'
				usr << sound(music,1)
			P.invisibility = 0*/
			del (M)
			endbattle(P)
		//Player is still alive, so go back to main combat menu
		else
			if(P.battlecounter % 2 == 0)
				maincombat(P, M)
			else
				pcattack(cop,mop,P,M)