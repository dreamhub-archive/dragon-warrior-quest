/*mob
	Move()
		if(menu=="none")
			..()
			walking=1
	New()
		quick_stat()
		..()*/

client
	Center()//menu selection button
		if(usr.onbattlefield)switch(usr.menu)
			if("none")usr.open_menu("main")
			if("main")
				usr.open_menu(usr.arrow)
				del(usr.pointer)
			if("stat")usr.open_menu("stat2")
			else
				usr.menu_stop=1
				usr.close_menu()
				usr.menu="none"
				sleep(1)
				usr.menu_stop=0
	Northwest()
		usr.menu_stop=1
		usr.close_menu()
		usr.menu="none"
		sleep(1)
		usr.menu_stop=0
	North()
		if(usr.menu=="main")
			usr<<sound('beep.wav')
			switch(usr.arrow)
				if("status")
					usr.pointer.screen_loc="2:16,12:-10"
					usr.arrow="talk"
				if("search")
					usr.pointer.screen_loc="2:16,11:-10"
					usr.arrow="status"
				if("item")
					usr.pointer.screen_loc="6:16,12:-10"
					usr.arrow="spell"
				if("equip")
					usr.pointer.screen_loc="6:16,11:-10"
					usr.arrow="item"
		else if(usr.menu=="none")..()
	South()
		if(usr.menu=="main")
			usr<<sound('beep.wav')
			switch(usr.arrow)
				if("talk")
					usr.pointer.screen_loc="2:16,11:-10"
					usr.arrow="status"
				if("status")
					usr.pointer.screen_loc="2:16,10:-10"
					usr.arrow="search"
				if("spell")
					usr.pointer.screen_loc="6:16,11:-10"
					usr.arrow="item"
				if("item")
					usr.pointer.screen_loc="6:16,10:-10"
					usr.arrow="equip"
		else if(usr.menu=="none")..()
	East()
		if(usr.menu=="main")
			usr<<sound('beep.wav')
			if(usr.arrow=="talk")
				usr.pointer.screen_loc="6:16,12:-10"
				usr.arrow="spell"
			if(usr.arrow=="status")
				usr.pointer.screen_loc="6:16,11:-10"
				usr.arrow="item"
			if(usr.arrow=="search")
				usr.pointer.screen_loc="6:16,10:-10"
				usr.arrow="equip"
		else if(usr.menu=="none")..()
	West()
		if(usr.menu=="main")
			usr<<sound('beep.wav')
			if(usr.arrow=="spell")
				usr.pointer.screen_loc="2:16,12:-10"
				usr.arrow="talk"
			if(usr.arrow=="item")
				usr.pointer.screen_loc="2:16,11:-10"
				usr.arrow="status"
			if(usr.arrow=="equip")
				usr.pointer.screen_loc="2:16,10:-10"
				usr.arrow="search"
		else if(usr.menu=="none")..()
mob/var
	tmp/menu="none";menu_stop=0//keeps track of what menu is currently open
	tmp/arrow//keeps track of what the arrow is pointing at
	tmp/text_list=list()//stores the text string in a format easier to place on the map
	text_speed=1
	char_icon
	walking=0
	obj/menu/arrow/pointer
mob
	proc
		quick_stat()
			while(walking<30)
				walking++
			open_menu("quickstat")
			quick_stat()
		open_menu(var/menu_name)//executes the appropriate procs to set up menu backgrounds and text
			var
				tstr=num2text(str,12);tagi=num2text(aglequip,12);tvit=num2text(vitequip,12);tint=num2text(intequip,12);tluck=num2text(luckequip,12);tlv=num2text(level,12)
				tmaxhp=num2text(maxhp,12);tmaxmp=num2text(maxmp,12);tatt=num2text(strequip,12);tdef=num2text(defequip,12);texp=num2text(exp,12)
				tgold=num2text(gold,12)
				//tclass=class;tsex=chargender;thp=num2text(hp,12);tmp1=num2text(mp,12)//;tweapon=weapon;tarmor=armor;tshield=shield;thelm=helmet
			if(menu_name=="quickstat"||menu_name=="main"||menu_name=="status"||menu_name=="tactics")text_speed=0//quickstat,main, and stat come up instantly
			switch(menu_name)
				if("quickstat")
					menu_back(2,2,6,6)
					map_text(2.5,7,6,2.5,"name              lv    11 hp    10 mp     8 gold 127 exp  100")
					menu="quick"
				if("main")
					close_menu()//closes all other windows before opening any
					usr<<sound('beep.wav')
					menu_back(2,9,10,12)
					map_text(3.5,10,12,8.5,"Talk    Spell             Status  Item              Search  Equip")
					menu="main"
					pointer=new(client)
					pointer.screen_loc="2:16,12:-10"
					arrow="talk"
				if("status")
					menu="none"
					usr<<sound('beep.wav')
					if(length(num2text(tlv))>4)tlv=copytext(num2text(tlv),1,5)
					if(length(num2text(tmaxhp))>4)tmaxhp=copytext(num2text(tmaxhp),1,5)
					if(length(num2text(tmaxmp))>4)tmaxmp=copytext(num2text(tmaxmp),1,5)
					if(length(num2text(tstr))>4)tstr=copytext(num2text(tstr),1,5)
					if(length(num2text(tvit))>4)tvit=copytext(num2text(tvit),1,5)
					if(length(num2text(tagi))>4)tagi=copytext(num2text(tagi),1,5)
					if(length(num2text(tint))>4)tint=copytext(num2text(tint),1,5)
					if(length(num2text(tluck))>4)tluck=copytext(num2text(tluck),1,5)
					if(length(num2text(tatt))>4)tatt=copytext(num2text(tatt),1,5)
					if(length(num2text(tdef))>4)tdef=copytext(num2text(tdef),1,5)
					if(length(num2text(tgold))>4)tgold=copytext(num2text(tgold),1,5)
					if(length(num2text(texp))>4)texp=copytext(num2text(texp),1,5)
					if(length(num2text(tgold))>12)texp=copytext(num2text(texp),1,13)
					for(var/a=1,a<10,a++)
						if(length(tlv)<5)tlv=" [tlv]"
						if(length(tmaxhp)<5)tmaxhp=" [tmaxhp]"
						if(length(tmaxmp)<5)tmaxmp=" [tmaxmp]"
						if(length(tstr)<5)tstr=" [tstr]"
						if(length(tvit)<5)tvit=" [tvit]"
						if(length(tagi)<5)tagi=" [tagi]"
						if(length(tint)<5)tint=" [tint]"
						if(length(tluck)<5)tluck=" [tluck]"
						if(length(tatt)<5)tatt=" [tatt]"
						if(length(tdef)<5)tdef=" [tdef]"
						if(length(tgold)<5)tgold=" [tgold]"
						if(length(texp)<7)texp=" [texp]"
						if(length(tgold)<12)texp=" [texp]"
					menu_back(4,3,11,10)
					map_text(4.5,11.5,10,3.5,"Strength:[tstr] Agility:[tagi]Vitality:[tvit]  Intell:[tint]    Luck:[tluck]Max H.P.:[tmaxhp]Max M.P.:[tmaxmp] Att Pow:[tatt] Def Pow:[tdef]              Experience    Points:[texp]")
					menu_back(5,11,11,12)
					map_text(5.5,11.5,12,11.5,"Gold:[tgold]")
					menu="stat"
				/*if("stat2")
					if(length(tclass)>10)tclass=copytext("[tclass]",1,11)
					if(length(tsex)>10)tsex=copytext("[tsex]",1,11)
					if(length(num2text(tlv))>10)tlv=copytext("[tlv]",1,11)
					if(length(num2text(thp))>10)thp=copytext("[thp]",1,11)
					if(length(num2text(tmp1))>10)tmp1=copytext("[tmp1]",1,11)
					for(var/a=1,a<10,a++)
						if(length(tclass)<10)tclass=" [tclass]"
						if(length(tsex)<10)tsex=" [tsex]"
						if(length(tlv)<10)tlv=" [tlv]"
						if(length(thp)<10)thp=" [thp]"
						if(length(tmp1)<10)tmp1=" [tmp1]"
					menu_back(2,4,9,10)
					map_text(2.5,9,10,4.5,"[tclass][tsex][tlv][thp][tmp1]")
					menu_back(*/
					menu="stat2"
				if("spell")
					close_menu()
					usr<<sound('beep.wav')
					menu="none"
					Cast()
				//	menu_back(2,2,12,6)
				//	map_text(2.5,11,6,2.5,"You do not know any spells.")
				//	menu="spell"
				if("item")
					close_menu()
					usr<<sound('beep.wav')
					menu="none"
					Item()
				//	menu="item"
				if("door")
					close_menu()
					usr<<sound('beep.wav')
					menu="none"
					menu_back(2,2,12,6)
					map_text(2.5,11,6,2.5,"There is no door there.")
				//	menu="door"
				if("talk")
					menu="none"
					usr<<sound('beep.wav')
					close_menu()
					Talk()
				if("equip")
					close_menu()
					usr<<sound('beep.wav')
					menu="none"
					masterequip()
				//	menu_back(2,2,12,6)
				//	map_text(2.5,11,6,2.5,"You have no equipment.")
				//	menu="equip"
				if("search")
					close_menu()
					usr<<sound('beep.wav')
					menu="none"
					Search()
				//	menu="search"
			text_speed=1//resets text_speed in case it was changed at the beginning of the proc
		close_menu()
			for(var/obj/text/O in client.screen)
				del(O)
			for(var/obj/menu/O in client.screen)
				del(O)
		menu_back(var/x1,var/y1,var/x2,var/y2)//places the menu background (the border and black background)
			for(var/xx=x1,xx<=x2,xx++)
				for(var/yy=y1,yy<=y2,yy++)
					var/obj/menu/M=new(client)
					if(xx==x1)M.icon_state="l"
					if(xx==x2)M.icon_state="r"
					if(yy==y1)M.icon_state="b"
					if(yy==y2)M.icon_state="t"
					if(xx==x1&&yy==y1)M.icon_state="ll"
					if(xx==x2&&yy==y2)M.icon_state="ur"
					if(xx==x1&&yy==y2)M.icon_state="ul"
					if(xx==x2&&yy==y1)M.icon_state="lr"
					M.screen_loc="[xx],[yy]"
		map_text(var/x1,var/x2,var/y1,var/y2,var/T)
			var
				xx=x1
				yy=y1
			text2list(T)
			for(var/F in text_list)
				if(menu_stop)return
				var/obj/text/text=new(client)
				if(xx==round(xx)&&yy==round(yy))
					text.screen_loc="[xx],[yy]"
				else if(xx!=round(xx)&&yy==round(yy))
					text.screen_loc="[xx-0.5]:16,[yy]"
				else if(xx==round(xx)&&yy!=round(yy))
					text.screen_loc="[xx],[yy-0.5]:+16"
				else if(xx!=round(xx)&&yy!=round(yy))
					text.screen_loc="[xx-0.5]:16,[yy-0.5]:+16"
				text.icon_state="[F]"
				sleep(text_speed)
				xx+=0.5
				if(xx==x2)
					xx=x1;yy-=0.5
				if(yy==y2-0.5)
					break
		text2list(var/text)//converts text strings into lists to be used when placing text on the map
			text_list=list()
			for(var/a=1,a<=length(text),a++)
				text_list+=copytext(text,a,a+1)
obj
	menu
		icon='menu.dmi'
		New(client/C)
			C.screen+=src
		layer=MOB_LAYER+1
		arrow
			icon='arrow.dmi'
			New(client/C)
				C.screen+=src
			layer=MOB_LAYER+2
	text
		layer=MOB_LAYER+1
		icon='font.dmi'
		New(client/C)
			C.screen+=src