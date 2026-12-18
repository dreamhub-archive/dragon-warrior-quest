mob
	proc
		checklevel(mob/M as mob)
			if (M.exp >= M.expreq)
				levelup(M)


		levelup(mob/M as mob)
			var
				avgstr
				avgagl
				avgint
				avgvit
				avgluck
				tempstr
				tempagl
				tempdef
				temphp
				tempmp
				templuck
				tempint
				tempvit
				tempcrithit = 0
				findspell
			M << 'levelup.wav'
			sleep(21)
			M << "You gain a level! You are now level [M.level + 1]!"
			if (M.class == "Hero")
				avgstr = 2.833
				avgagl = 1.458
				avgint = 1.333
				avgvit = 3.875
				avgluck = 2
				tempstr = round(avgstr * (M.level + 2)) - M.str + rand(-1,1)
				if(tempstr < 0)
					tempstr = rand(0,1)
				tempagl = round(avgagl * (M.level + 2)) - M.aglequip + rand(-1,1)
				if(tempagl < 0)
					tempagl = rand(0,1)
				tempint = round(avgint * (M.level + 2)) - M.intequip + rand(-1,1)
				if(tempint < 0)
					tempint = rand(0,1)
				tempvit = round(avgvit * (M.level + 2)) - M.vitequip + rand(-1,1)
				if(tempvit < 0)
					tempvit = rand(0,1)
				templuck = round(avgluck * (M.level + 2)) - M.luckequip + rand(-1,1)
				if(templuck < 0)
					templuck = rand(0,1)
				if(((M.level + 2) % 6) == 0)
					tempcrithit = 1
//				tempstr = rand(0,4)
//				tempagl = rand(0,3)
//				tempvit = rand(1,4)
//				templuck = rand(0,2)
//				tempint = rand(0,2)
//				tempcrithit = rand(-2,1)
				if(M.level == 1)
					M.expreq = 87
					findspell = M.battlespell.Find("Blaze")
					if(findspell == 0)
						M.battlespell += "Blaze"
						M << "You learn Blaze"
				if(M.level == 2)
					M.expreq = 174
					findspell = M.battlespell.Find("Blaze")
					if(findspell == 0)
						M.battlespell += "Blaze"
						M << "You learn Blaze"
				if(M.level == 3)
					M.expreq = 304
					findspell = M.worldspell.Find("Heal")
					if(findspell == 0)
						M.worldspell += "Heal"
						M.battlespell += "Heal"
						M << "You learn Heal"
				if(M.level == 4)
					M.expreq = 499
				if(M.level == 5)
					M.expreq = 792
					findspell = M.battlespell.Find("Expel")
					if(findspell == 0)
						M.battlespell += "Expel"
						M << "You learn Expel"
				if(M.level == 6)
					M.expreq = 1232
					findspell = M.battlespell.Find("Return")
					if(findspell == 0)
						M.worldspell += "Return"
						M.battlespell += "Return"
						M << "You learn Return"
				if(M.level == 7)
					M.expreq = 1891
				if(M.level == 8)
					M.expreq = 2880
				if(M.level == 9) // GOING TO LEVEL 10
					M.expreq = 4364 //EXP FOR LEVEL 11
					findspell = M.battlespell.Find("Firebal")
					if(findspell == 0)
						M.battlespell += "Firebal"
						M << "You learn Firebal"
				if(M.level == 10)
					M.expreq = 6218
				if(M.level == 11)
					M.expreq = 8534
					findspell = M.battlespell.Find("Ironize")
					if(findspell == 0)
						M.battlespell += "Ironize"
						M << "You learn Ironize"
				if(M.level == 12)
					M.expreq = 11428
				if(M.level == 13)
					M.expreq = 15045
					findspell = M.worldspell.Find("Outside")
					if(findspell == 0)
						M.worldspell += "Outside"
						M << "You learn Outside"
				if(M.level == 14)
					M.expreq = 19114
				if(M.level == 15)
					M.expreq = 23690
					findspell = M.battlespell.Find("Sleep")
					if(findspell == 0)
						M.battlespell += "Sleep"
						M << "You learn Sleep"
				if(M.level == 16)
					M.expreq = 28837
				if(M.level == 17)
					M.expreq = 34627
					findspell = M.battlespell.Find("Stopspell")
					if(findspell == 0)
						M.battlespell += "Stopspell"
						M << "You learn Stopspell"
				if(M.level == 18)
					M.expreq = 41141
					findspell = M.worldspell.Find("Repel")
					if(findspell == 0)
						M.worldspell += "Repel"
						M << "You learn Repel"
				if(M.level == 19) // GOING TO LEVEL 20
					M.expreq = 48468 //EXP FOR LEVEL 21
				if(M.level == 20)
					M.expreq = 56711
				if(M.level == 21)
					M.expreq = 65983
				if(M.level == 22)
					M.expreq = 76413
					findspell = M.battlespell.Find("Firebane")
					if(findspell == 0)
						M.battlespell += "Firebane"
						M << "You learn Firebane"
				if(M.level == 23)
					M.expreq = 88147
				if(M.level == 24)
					M.expreq = 101347
				if(M.level == 25)
					M.expreq = 116196
					findspell = M.battlespell.Find("Zap")
					if(findspell == 0)
						M.battlespell += "Zap"
						M << "You learn Zap"
				if(M.level == 26)
					M.expreq = 132901
				if(M.level == 27)
					M.expreq = 151694
				if(M.level == 28)
					M.expreq = 172836
					findspell = M.battlespell.Find("Healmore")
					if(findspell == 0)
						M.battlespell += "Healmore"
						M.worldspell += "Healmore"
						M << "You learn Healmore"
				if(M.level == 29) // GOING TO LEVEL 30
					M.expreq = 196621 //EXP FOR LEVEL 31
				if(M.level == 30)
					M.expreq = 223378
					findspell = M.battlespell.Find("Boom")
					if(findspell == 0)
						M.battlespell += "Boom"
						M << "You learn Boom"
				if(M.level == 31)
					M.expreq = 253480
				if(M.level == 32)
					M.expreq = 287344
					findspell = M.battlespell.Find("Healall")
					if(findspell == 0)
						M.battlespell += "Healall"
						M.worldspell += "Healall"
						M << "You learn Healall"
				if(M.level == 33)
					M.expreq = 325440
				if(M.level == 34)
					M.expreq = 368298
					findspell = M.battlespell.Find("Vivify")
					if(findspell == 0)
						M.battlespell += "Vivify"
						M.worldspell += "Vivify"
						M << "You learn Vivify"
				if(M.level == 35)
					M.expreq = 416512
				if(M.level == 36)
					M.expreq = 470752
				if(M.level == 37)
					M.expreq = 531771
					findspell = M.battlespell.Find("Healusall")
					if(findspell == 0)
						M.battlespell += "Healusall"
						M.worldspell += "Healusall"
						M << "You learn Healusall"
				if(M.level == 38)
					M.expreq = 600417
				if(M.level == 39) // GOING TO LEVEL 40
					M.expreq = 677644 //EXP FOR LEVEL 41
				if(M.level == 40)
					M.expreq = 764524
					findspell = M.battlespell.Find("Thordain")
					if(findspell == 0)
						M.battlespell += "Thordain"
						M << "You learn Thordain"
				if(M.level == 41)
					M.expreq = 862263
				if(M.level == 42)
					M.expreq = 960002
				if(M.level == 43)
					M.expreq = 1057741
				if(M.level == 44)
					M.expreq = 1155480
				if(M.level == 45)
					M.expreq = 1253219
				if(M.level == 46)
					M.expreq = 1350958
				if(M.level == 47)
					M.expreq = 1448697
				if(M.level == 48)
					M.expreq = 1546436
				if(M.level == 49) // GOING TO LEVEL 50
					M.expreq = 1634275 //EXP FOR LEVEL 51
				if(M.level >= 50)
					M.expreq += 97739
			if (M.class == "Soldier")
				avgstr = 3.583
				avgagl = 0.875
				avgint = 0.833
				avgvit = 4.917
				avgluck = 0.958
				tempstr = round(avgstr * (M.level + 2)) - M.str + rand(-1,1)
				if(tempstr < 0)
					tempstr = rand(0,1)
				tempagl = round(avgagl * (M.level + 2)) - M.aglequip
				if(tempagl < 0)
					tempagl = rand(0,1)
				tempint = round(avgint * (M.level + 2)) - M.intequip
				if(tempint < 0)
					tempint = rand(0,1)
				tempvit = round(avgvit * (M.level + 2)) - M.vitequip + rand(-1,1)
				if(tempvit < 0)
					tempvit = rand(0,1)
				templuck = round(avgluck * (M.level + 2)) - M.luckequip + rand(-1,1)
				if(templuck < 0)
					templuck = rand(0,1)
				if(((M.level + 2) % 5) == 0)
					tempcrithit = 1
//				tempstr = rand(1,6)
//				tempagl = rand(0,1)
//				tempvit = rand(1,4)
//				templuck = rand(0,1)
//				tempint = rand(0,1)
//				tempcrithit = rand(-1,1)
				if(M.level == 1)
					M.expreq = 36
				if(M.level == 2)
					M.expreq = 84
				if(M.level == 3)
					M.expreq = 156
				if(M.level == 4)
					M.expreq = 264
				if(M.level == 5)
					M.expreq = 426
				if(M.level == 6)
					M.expreq = 669
				if(M.level == 7)
					M.expreq = 1033
				if(M.level == 8)
					M.expreq = 1579
				if(M.level == 9) // GOING TO LEVEL 10
					M.expreq = 2398 //EXP FOR LEVEL 11
				if(M.level == 10)
					M.expreq = 3627
				if(M.level == 11)
					M.expreq = 5163
				if(M.level == 12)
					M.expreq = 7083
				if(M.level == 13)
					M.expreq = 9483
				if(M.level == 14)
					M.expreq = 12483
				if(M.level == 15)
					M.expreq = 16233
				if(M.level == 16)
					M.expreq = 20920
				if(M.level == 17)
					M.expreq = 26779
				if(M.level == 18)
					M.expreq = 34102
				if(M.level == 19) // GOING TO LEVEL 20
					M.expreq = 42340 //EXP FOR LEVEL 21
				if(M.level == 20)
					M.expreq = 51608
				if(M.level == 21)
					M.expreq = 62037
				if(M.level == 22)
					M.expreq = 73763
				if(M.level == 23)
					M.expreq = 86957
				if(M.level == 24)
					M.expreq = 101801
				if(M.level == 25)
					M.expreq = 118500
				if(M.level == 26)
					M.expreq = 137286
				if(M.level == 27)
					M.expreq = 158421
				if(M.level == 28)
					M.expreq = 182197
				if(M.level == 29) // GOING TO LEVEL 30
					M.expreq = 208945 //EXP FOR LEVEL 31
				if(M.level == 30)
					M.expreq = 239036
				if(M.level == 31)
					M.expreq = 272888
				if(M.level == 32)
					M.expreq = 310972
				if(M.level == 33)
					M.expreq = 353816
				if(M.level == 34)
					M.expreq = 402015
				if(M.level == 35)
					M.expreq = 456239
				if(M.level == 36)
					M.expreq = 517241
				if(M.level == 37)
					M.expreq = 585868
				if(M.level == 38)
					M.expreq = 663073
				if(M.level == 39) // GOING TO LEVEL 40
					M.expreq = 749928 //EXP FOR LEVEL 41
				if(M.level == 40)
					M.expreq = 847639
				if(M.level == 41)
					M.expreq = 945360
				if(M.level == 42)
					M.expreq = 1043061
				if(M.level == 43)
					M.expreq = 1140772
				if(M.level == 44)
					M.expreq = 1238483
				if(M.level == 45)
					M.expreq = 1336194
				if(M.level == 46)
					M.expreq = 1433905
				if(M.level == 47)
					M.expreq = 1531616
				if(M.level == 48)
					M.expreq = 1629327
				if(M.level == 49) // GOING TO LEVEL 50
					M.expreq = 1731986 //EXP FOR LEVEL 51
				if(M.level >= 50)
					M.expreq += 97711
			if (M.class == "Fighter")
				avgstr = 5.043
				avgagl = 5.13
				avgint = 0.739
				avgvit = 3.652
				avgluck = 3.217
				tempstr = round(avgstr * (M.level + 2)) - M.str + rand(-2,2)
				if(tempstr < 0)
					tempstr = rand(0,1)
				tempagl = round(avgagl * (M.level + 2)) - M.aglequip + rand(-2,2)
				if(tempagl < 0)
					tempagl = rand(0,1)
				tempint = round(avgint * (M.level + 2)) - M.intequip
				if(tempint < 0)
					tempint = rand(0,1)
				tempvit = round(avgvit * (M.level + 2)) - M.vitequip + rand(-1,1)
				if(tempvit < 0)
					tempvit = rand(0,1)
				templuck = round(avgluck * (M.level + 2)) - M.luckequip + rand(-1,1)
				if(templuck < 0)
					templuck = rand(0,1)
				if(((M.level + 2) % 4) == 0)
					tempcrithit = 1
//				tempstr = rand(1,4)
//				tempagl = rand(1,6)
//				tempvit = rand(1,4)
//				templuck = rand(0,1)
//				tempint = rand(0,1)
//				tempcrithit = rand(0,1)
				if(M.level == 1)
					M.expreq = 54
				if(M.level == 2)
					M.expreq = 126
				if(M.level == 3)
					M.expreq = 234
				if(M.level == 4)
					M.expreq = 396
				if(M.level == 5)
					M.expreq = 639
				if(M.level == 6)
					M.expreq = 1003
				if(M.level == 7)
					M.expreq = 1549
				if(M.level == 8)
					M.expreq = 2369
				if(M.level == 9) // GOING TO LEVEL 10
					M.expreq = 3598 //EXP FOR LEVEL 11
				if(M.level == 10)
					M.expreq = 5441
				if(M.level == 11)
					M.expreq = 7745
				if(M.level == 12)
					M.expreq = 10625
				if(M.level == 13)
					M.expreq = 14225
				if(M.level == 14)
					M.expreq = 18725
				if(M.level == 15)
					M.expreq = 24350
				if(M.level == 16)
					M.expreq = 30678
				if(M.level == 17)
					M.expreq = 37797
				if(M.level == 18)
					M.expreq = 45805
				if(M.level == 19) // GOING TO LEVEL 20
					M.expreq = 54814 //EXP FOR LEVEL 21
				if(M.level == 20)
					M.expreq = 64949
				if(M.level == 21)
					M.expreq = 76350
				if(M.level == 22)
					M.expreq = 89176
				if(M.level == 23)
					M.expreq = 103605
				if(M.level == 24)
					M.expreq = 119837
				if(M.level == 25)
					M.expreq = 138098
				if(M.level == 26)
					M.expreq = 158641
				if(M.level == 27)
					M.expreq = 181751
				if(M.level == 28)
					M.expreq = 207749
				if(M.level == 29) // GOING TO LEVEL 30
					M.expreq = 236996 //EXP FOR LEVEL 31
				if(M.level == 30)
					M.expreq = 269898
				if(M.level == 31)
					M.expreq = 306912
				if(M.level == 32)
					M.expreq = 348552
				if(M.level == 33)
					M.expreq = 395397
				if(M.level == 34)
					M.expreq = 448097
				if(M.level == 35)
					M.expreq = 507384
				if(M.level == 36)
					M.expreq = 574081
				if(M.level == 37)
					M.expreq = 649115
				if(M.level == 38)
					M.expreq = 733528
				if(M.level == 39) // GOING TO LEVEL 40
					M.expreq = 828492 //EXP FOR LEVEL 41
				if(M.level == 40)
					M.expreq = 935326
				if(M.level == 41)
					M.expreq = 1055514
				if(M.level == 42)
					M.expreq = 1190725
				if(M.level == 43)
					M.expreq = 1325936
				if(M.level == 44)
					M.expreq = 1461147
				if(M.level == 45)
					M.expreq = 1596358
				if(M.level == 46)
					M.expreq = 1731569
				if(M.level == 47)
					M.expreq = 1866780
				if(M.level == 48)
					M.expreq = 2001911
				if(M.level == 49) // GOING TO LEVEL 50
					M.expreq = 2137042 //EXP FOR LEVEL 51
				if(M.level >= 50)
					M.expreq += 135131
			if (M.class == "Wizard")
				avgstr = 0.8
				avgagl = 1.6
				avgint = 2.24
				avgvit = 2.24
				avgluck = 3.52
				tempstr = round(avgstr * (M.level + 2)) - M.str
				if(tempstr < 0)
					tempstr = rand(0,1)
				tempagl = round(avgagl * (M.level + 2)) - M.aglequip
				if(tempagl < 0)
					tempagl = rand(0,1)
				tempint = round(avgint * (M.level + 2)) - M.intequip + rand(-1,1)
				if(tempint < 0)
					tempint = rand(0,1)
				tempvit = round(avgvit * (M.level + 2)) - M.vitequip + rand(-1,1)
				if(tempvit < 0)
					tempvit = rand(0,1)
				templuck = round(avgluck * (M.level + 2)) - M.luckequip + rand(-1,1)
				if(templuck < 0)
					templuck = rand(0,1)
				if(((M.level + 2) % 10) == 0)
					tempcrithit = 1
//				tempstr = rand(0,2)
//				tempagl = rand(0,3)
//				tempvit = rand(0,3)
//				templuck = rand(0,2)
//				tempint = rand(1,6)
//				tempcrithit = rand(-2,1)
				if(M.level == 1)
					M.expreq = 45
					findspell = M.battlespell.Find("Blaze")
					if(findspell == 0)
						M.battlespell += "Blaze"
						M << "You learn Blaze"
				if(M.level == 2)
					M.expreq = 105
				if(M.level == 3)
					M.expreq = 195
					findspell = M.battlespell.Find("Upper")
					if(findspell == 0)
						M.battlespell += "Upper"
						M << "You learn Upper"
				if(M.level == 4)
					M.expreq = 330
					findspell = M.battlespell.Find("Icebolt")
					if(findspell == 0)
						M.battlespell += "Icebolt"
						M << "You learn Icebolt"
				if(M.level == 5)
					M.expreq = 532
				if(M.level == 6)
					M.expreq = 835
					findspell = M.battlespell.Find("Firebal")
					if(findspell == 0)
						M.battlespell += "Firebal"
						M << "You learn Firebal"
				if(M.level == 7)
					M.expreq = 1290
				if(M.level == 8)
					M.expreq = 1973
					findspell = M.worldspell.Find("Outside")
					if(findspell == 0)
						M.worldspell += "Outside"
						M << "You learn Outside"
					findspell = M.battlespell.Find("Increase")
					if(findspell == 0)
						M.battlespell += "Increase"
						M << "You learn Increase"
				if(M.level == 9) // GOING TO LEVEL 10
					M.expreq = 2997 //EXP FOR LEVEL 11
				if(M.level == 10)
					M.expreq = 4533
					findspell = M.battlespell.Find("Bang")
					if(findspell == 0)
						M.battlespell += "Bang"
						M << "You learn Bang"
				if(M.level == 11)
					M.expreq = 6453
					findspell = M.battlespell.Find("Return")
					if(findspell == 0)
						M.battlespell += "Return"
						M.worldspell += "Return"
						M << "You learn Return"
					findspell = M.battlespell.Find("SlowAll")
					if(findspell == 0)
						M.battlespell += "SlowAll"
						M << "You learn SlowAll"
				if(M.level == 12)
					M.expreq = 8853
				if(M.level == 13)
					M.expreq = 11853
					findspell = M.battlespell.Find("Firebane")
					if(findspell == 0)
						M.battlespell += "Firebane"
						M << "You learn Firebane"
				if(M.level == 14)
					M.expreq = 15603
					findspell = M.battlespell.Find("RobMagic")
					if(findspell == 0)
						M.battlespell += "RobMagic"
						M << "You learn RobMagic"
				if(M.level == 15)
					M.expreq = 20290
				if(M.level == 16)
					M.expreq = 25563
					findspell = M.battlespell.Find("Blazemore")
					if(findspell == 0)
						M.battlespell  += "Blazemore"
						M << "You learn Blazemore"
				if(M.level == 17)
					M.expreq = 31495
					findspell = M.worldspell.Find("X-Ray")
					if(findspell == 0)
						M.worldspell += "X-Ray"
						M << "You learn X-Ray"
				if(M.level == 18)
					M.expreq = 38169
					findspell = M.worldspell.Find("Stepguard")
					if(findspell == 0)
						M.worldspell += "Stepguard"
						M << "You learn Stepguard"
				if(M.level == 19) // GOING TO LEVEL 20
					M.expreq = 45676 //EXP FOR LEVEL 21
					findspell = M.battlespell.Find("Snowstorm")
					if(findspell == 0)
						M.battlespell += "Snowstorm"
						M << "You learn Snowstorm"
				if(M.level == 20)
					M.expreq = 54121
					findspell = M.battlespell.Find("TwinHits")
					if(findspell == 0)
						M.battlespell += "TwinHits"
						M << "You learn TwinHits"
				if(M.level == 21)
					M.expreq = 63622
				if(M.level == 22)
					M.expreq = 74310
					findspell = M.battlespell.Find("Boom")
					if(findspell == 0)
						M.battlespell += "Boom"
						M << "You learn Boom"
				if(M.level == 23)
					M.expreq = 86334
					findspell = M.battlespell.Find("Bounce")
					if(findspell == 0)
						M.battlespell += "Bounce"
						M << "You learn Bounce"
				if(M.level == 24)
					M.expreq = 99861
					findspell = M.worldspell.Find("Passtime")
					if(findspell == 0)
						M.worldspell += "Passtime"
						M << "You learn Passtime"
				if(M.level == 25)
					M.expreq = 115078
					findspell = M.battlespell.Find("Blizmost")
					if(findspell == 0)
						M.battlespell += "Blizmost"
						M << "You learn Blizmost"
				if(M.level == 26)
					M.expreq = 132197
					findspell = M.battlespell.Find("PanicAll")
					if(findspell == 0)
						M.battlespell += "PanicAll"
						M << "You learn PanicAll"
				if(M.level == 27)
					M.expreq = 151456
				if(M.level == 28)
					M.expreq = 173121
					findspell = M.battlespell.Find("Firebolt")
					if(findspell == 0)
						M.battlespell += "Firebolt"
						M << "You learn Firebolt"
				if(M.level == 29) // GOING TO LEVEL 30
					M.expreq = 197494 //EXP FOR LEVEL 31
					findspell = M.worldspell.Find("CurseOff")
					if(findspell == 0)
						M.worldspell += "CurseOff"
						M << "You learn CurseOff"
				if(M.level == 30)
					M.expreq = 224913
				if(M.level == 31)
					M.expreq = 255758
					findspell = M.battlespell.Find("Blizzard")
					if(findspell == 0)
						M.battlespell += "Blizzard"
						M << "You learn Blizzard"
				if(M.level == 32)
					M.expreq = 290458
					findspell = M.worldspell.Find("Invisible")
					if(findspell == 0)
						M.worldspell += "Invisible"
						M << "You learn Invisible"
				if(M.level == 33)
					M.expreq = 329495
					findspell = M.battlespell.Find("BeDragon")
					if(findspell == 0)
						M.battlespell += "BeDragon"
						M << "You learn BeDragon"
				if(M.level == 34)
					M.expreq = 373412
					findspell = M.worldspell.Find("Blaze")
					if(findspell == 0)
						M.worldspell += "Open"
						M << "You learn Open"
				if(M.level == 35)
					M.expreq = 422818
					findspell = M.battlespell.Find("Blazemost")
					if(findspell == 0)
						M.battlespell += "Blazemost"
						M << "You learn Blazemost"
				if(M.level == 36)
					M.expreq = 478399
					findspell = M.battlespell.Find("Transform")
					if(findspell == 0)
						M.battlespell += "Transform"
						M << "You learn Transform"
				if(M.level == 37)
					M.expreq = 540927
					findspell = M.battlespell.Find("Explodet")
					if(findspell == 0)
						M << "You learn Explodet"
						M.battlespell += "Explodet"
				if(M.level == 38)
					M.expreq = 611271
				if(M.level == 39) // GOING TO LEVEL 40
					M.expreq = 690408 //EXP FOR LEVEL 41
					findspell = M.battlespell.Find("Chance")
					if(findspell == 0)
						M.battlespell += "Chance"
						M << "You learn Chance"
				if(M.level == 40)
					M.expreq = 779436
				if(M.level == 41)
					M.expreq = 879592
				if(M.level == 42)
					M.expreq = 992268
				if(M.level == 43)
					M.expreq = 1119028
				if(M.level == 44)
					M.expreq = 1245788
				if(M.level == 45)
					M.expreq = 1372548
				if(M.level == 46)
					M.expreq = 1499308
				if(M.level == 47)
					M.expreq = 1626068
				if(M.level == 48)
					M.expreq = 1752828
				if(M.level == 49) // GOING TO LEVEL 50
					M.expreq = 1879588 //EXP FOR LEVEL 51
				if(M.level >= 50)
					M.expreq += 126760
			if (M.class == "Pilgrim")
				avgstr = 1.875
				avgagl = 1.958
				avgint = 2.208
				avgvit = 2.375
				avgluck = 2.875
				tempstr = round(avgstr * (M.level + 2)) - M.str + rand(-1,1)
				if(tempstr < 0)
					tempstr = rand(0,1)
				tempagl = round(avgagl * (M.level + 2)) - M.aglequip + rand(-1,1)
				if(tempagl < 0)
					tempagl = rand(0,1)
				tempint = round(avgint * (M.level + 2)) - M.intequip + rand(-1,1)
				if(tempint < 0)
					tempint = rand(0,1)
				tempvit = round(avgvit * (M.level + 2)) - M.vitequip + rand(-1,1)
				if(tempvit < 0)
					tempvit = rand(0,1)
				templuck = round(avgluck * (M.level + 2)) - M.luckequip + rand(-1,1)
				if(templuck < 0)
					templuck = rand(0,1)
				if(((M.level + 2) % 8) == 0)
					tempcrithit = 1
//				tempstr = rand(0,3)
//				tempagl = rand(0,2)
//				tempvit = rand(0,4)
//				templuck = rand(0,2)
//				tempint = rand(1,4)
//				tempcrithit = rand(-2,1)
				if(M.level == 1)
					M.expreq = 42
					findspell = M.battlespell.Find("Heal")
					if(findspell == 0)
						M.battlespell += "Heal"
						M.worldspell += "Heal"
						M << "You learn Heal"
					findspell = M.battlespell.Find("Expel")
					if(findspell == 0)
						M.battlespell += "Expel"
						M << "You learn Expel"
				if(M.level == 2)
					M.expreq = 98
				if(M.level == 3)
					M.expreq = 182
				if(M.level == 4)
					M.expreq = 308
					findspell = M.battlespell.Find("SpeedUp")
					if(findspell == 0)
						M.battlespell += "SpeedUp"
						M << "You learn SpeedUp"
				if(M.level == 5)
					M.expreq = 497
				if(M.level == 6)
					M.expreq = 780
					findspell = M.battlespell.Find("Surround")
					if(findspell == 0)
						M.battlespell += "Surround"
						M << "You learn Surround"
				if(M.level == 7)
					M.expreq = 1205
					findspell = M.battlespell.Find("Sap")
					if(findspell == 0)
						M.battlespell += "Sap"
						M << "You learn Sap"
				if(M.level == 8)
					M.expreq = 1842
					findspell = M.battlespell.Find("Sleep")
					if(findspell == 0)
						M.battlespell += "Sleep"
						M << "You learn Sleep"
				if(M.level == 9) // GOING TO LEVEL 10
					M.expreq = 2798 //EXP FOR LEVEL 11
				if(M.level == 10)
					M.expreq = 4232
					findspell = M.battlespell.Find("Antidote")
					if(findspell == 0)
						M.battlespell += "Antidote"
						M.worldspell += "Antidote"
						M << "You learn Antidote"
				if(M.level == 11)
					M.expreq = 6024
					findspell = M.battlespell.Find("Infernos")
					if(findspell == 0)
						M.battlespell += "Infernos"
						M << "You learn Infernos"
				if(M.level == 12)
					M.expreq = 8264
					findspell = M.battlespell.Find("StopSpell")
					if(findspell == 0)
						M.battlespell += "StopSpell"
						M << "You learn StopSpell"
				if(M.level == 13)
					M.expreq = 11064
					findspell = M.battlespell.Find("Healmore")
					if(findspell == 0)
						M.battlespell += "Healmore"
						M.worldspell += "Healmore"
						M << "You learn Healmore"
				if(M.level == 14)
					M.expreq = 14564
					findspell = M.battlespell.Find("NumbOff")
					if(findspell == 0)
						M.battlespell += "NumbOff"
						M.worldspell += "NumbOff"
						M << "You learn NumbOff"
				if(M.level == 15)
					M.expreq = 18939
					findspell = M.battlespell.Find("Awake")
					if(findspell == 0)
						M.battlespell += "Awake"
						M << "You learn Awake"
				if(M.level == 16)
					M.expreq = 24407
				if(M.level == 17)
					M.expreq = 30559
					findspell = M.battlespell.Find("Defense")
					if(findspell == 0)
						M.battlespell += "Defense"
						M << "You learn Defense"
				if(M.level == 18)
					M.expreq = 37479
				if(M.level == 19) // GOING TO LEVEL 20
					M.expreq = 45263 //EXP FOR LEVEL 21
					findspell = M.battlespell.Find("Disperse")
					if(findspell == 0)
						M.battlespell += "Disperse"
						M << "You learn Disperse"
				if(M.level == 20)
					M.expreq = 54020
				if(M.level == 21)
					M.expreq = 63872
					findspell = M.battlespell.Find("Beat")
					if(findspell == 0)
						M.battlespell += "Beat"
						M << "You learn Beat"
				if(M.level == 22)
					M.expreq = 74955
				if(M.level == 23)
					M.expreq = 87423
					findspell = M.battlespell.Find("Vivify")
					if(findspell == 0)
						M.worldspell += "Vivify"
						M.battlespell += "Vivify"
						M << "You learn Vivify"
				if(M.level == 24)
					M.expreq = 101450
				if(M.level == 25)
					M.expreq = 117229
					findspell = M.battlespell.Find("Infermore")
					if(findspell == 0)
						M.battlespell += "Infermore"
						M << "You learn Infermore"
				if(M.level == 26)
					M.expreq = 134981
				if(M.level == 27)
					M.expreq = 154952
					findspell = M.battlespell.Find("Defeat")
					if(findspell == 0)
						M.battlespell += "Defeat"
						M << "You learn Defeat"
				if(M.level == 28)
					M.expreq = 177419
				if(M.level == 29) // GOING TO LEVEL 30
					M.expreq = 202694 //EXP FOR LEVEL 31
					findspell = M.battlespell.Find("Healall")
					if(findspell == 0)
						M.battlespell += "Healall"
						M.worldspell += "Healall"
						M << "You learn Healall"
				if(M.level == 30)
					M.expreq = 231128
				if(M.level == 31)
					M.expreq = 263116
					findspell = M.battlespell.Find("Barrier")
					if(findspell == 0)
						M.battlespell += "Barrier"
						M << "You learn Barrier"
				if(M.level == 32)
					M.expreq = 299102
				if(M.level == 33)
					M.expreq = 339585
					findspell = M.battlespell.Find("Healus")
					if(findspell == 0)
						M.battlespell += "Healus"
						M.worldspell += "Healus"
						M << "You learn Healus"
				if(M.level == 34)
					M.expreq = 385128
				if(M.level == 35)
					M.expreq = 436364
					findspell = M.battlespell.Find("Infermost")
					if(findspell == 0)
						M.battlespell += "Infermost"
						M << "You learn Infermost"
				if(M.level == 36)
					M.expreq = 494004
				if(M.level == 37)
					M.expreq = 558849
					findspell = M.battlespell.Find("Revive")
					if(findspell == 0)
						M.worldspell += "Revive"
						M.battlespell += "Revive"
						M << "You learn Revive"
				if(M.level == 38)
					M.expreq = 631799
				if(M.level == 39) // GOING TO LEVEL 40
					M.expreq = 713867 //EXP FOR LEVEL 41
				if(M.level == 40)
					M.expreq = 806194
					findspell = M.battlespell.Find("Sacrifice")
					if(findspell == 0)
						M.battlespell += "Sacrifice"
						M << "You learn Sacrifice"
				if(M.level == 41)
					M.expreq = 910061
				if(M.level == 42)
					M.expreq = 1026912
				if(M.level == 43)
					M.expreq = 1143763
				if(M.level == 44)
					M.expreq = 1260614
				if(M.level == 45)
					M.expreq = 1377465
				if(M.level == 46)
					M.expreq = 1494316
				if(M.level == 47)
					M.expreq = 1611167
				if(M.level == 48)
					M.expreq = 1728018
				if(M.level == 49) // GOING TO LEVEL 50
					M.expreq = 1844869 //EXP FOR LEVEL 51
				if(M.level >= 50)
					M.expreq += 116851
			if (M.class == "Thief")
				avgstr = 2.25
				avgagl = 4.5
				avgint = 1.833
				avgvit = 2.455
				avgluck = 2.5
				tempstr = round(avgstr * (M.level + 2)) - M.str + rand(-1,1)
				if(tempstr < 0)
					tempstr = rand(0,1)
				tempagl = round(avgagl * (M.level + 2)) - M.aglequip + rand(-2,2)
				if(tempagl < 0)
					tempagl = rand(0,1)
				tempint = round(avgint * (M.level + 2)) - M.intequip + rand(-1,1)
				if(tempint < 0)
					tempint = rand(0,1)
				tempvit = round(avgvit * (M.level + 2)) - M.vitequip + rand(-1,1)
				if(tempvit < 0)
					tempvit = rand(0,1)
				templuck = round(avgluck * (M.level + 2)) - M.luckequip + rand(-1,1)
				if(templuck < 0)
					templuck = rand(0,1)
				if(((M.level + 2) % 7) == 0)
					tempcrithit = 1
//				tempstr = rand(0,3)
//				tempagl = rand(0,4)
//				tempvit = rand(0,2)
//				templuck = rand(0,4)
//				tempint = rand(0,2)
//				tempcrithit = rand(-1,1)
				if(M.level == 1)
					M.expreq = 39
				if(M.level == 2)
					M.expreq = 78
				if(M.level == 3)
					M.expreq = 136
				if(M.level == 4)
					M.expreq = 223
				if(M.level == 5)
					M.expreq = 353
				if(M.level == 6)
					M.expreq = 548
				if(M.level == 7)
					M.expreq = 840
				if(M.level == 8)
					M.expreq = 1278
				if(M.level == 9) // GOING TO LEVEL 10
					M.expreq = 1935 //EXP FOR LEVEL 11
				if(M.level == 10)
					M.expreq = 2920
				if(M.level == 11)
					M.expreq = 4397
				if(M.level == 12)
					M.expreq = 6243
				if(M.level == 13)
					M.expreq = 8550
				if(M.level == 14)
					M.expreq = 11433
				if(M.level == 15)
					M.expreq = 15036
				if(M.level == 16)
					M.expreq = 19539
				if(M.level == 17)
					M.expreq = 25167
				if(M.level == 18)
					M.expreq = 32202
				if(M.level == 19) // GOING TO LEVEL 20
					M.expreq = 40116 //EXP FOR LEVEL 21
				if(M.level == 20)
					M.expreq = 49019
				if(M.level == 21)
					M.expreq = 59034
				if(M.level == 22)
					M.expreq = 70300
				if(M.level == 23)
					M.expreq = 82974
				if(M.level == 24)
					M.expreq = 97232
				if(M.level == 25)
					M.expreq = 113272
				if(M.level == 26)
					M.expreq = 131317
				if(M.level == 27)
					M.expreq = 151617
				if(M.level == 28)
					M.expreq = 174454
				if(M.level == 29) // GOING TO LEVEL 30
					M.expreq = 200145 //EXP FOR LEVEL 31
				if(M.level == 30)
					M.expreq = 229047
				if(M.level == 31)
					M.expreq = 261561
				if(M.level == 32)
					M.expreq = 298139
				if(M.level == 33)
					M.expreq = 339289
				if(M.level == 34)
					M.expreq = 385582
				if(M.level == 35)
					M.expreq = 437661
				if(M.level == 36)
					M.expreq = 496249
				if(M.level == 37)
					M.expreq = 562160
				if(M.level == 38)
					M.expreq = 636309
				if(M.level == 39) // GOING TO LEVEL 40
					M.expreq = 719726 //EXP FOR LEVEL 41
				if(M.level == 40)
					M.expreq = 813570
				if(M.level == 41)
					M.expreq = 907414
				if(M.level == 42)
					M.expreq = 1001258
				if(M.level == 43)
					M.expreq = 1095102
				if(M.level == 44)
					M.expreq = 1188946
				if(M.level == 45)
					M.expreq = 1282790
				if(M.level == 46)
					M.expreq = 1376634
				if(M.level == 47)
					M.expreq = 1470478
				if(M.level == 48)
					M.expreq = 1564322
				if(M.level == 49) // GOING TO LEVEL 50
					M.expreq = 1658166 //EXP FOR LEVEL 51
				if(M.level >= 50)
					M.expreq += 93844
			if (M.class == "Merchant")
				avgstr = 2.423
				avgagl = 1.654
				avgint = 1.308
				avgvit = 2.846
				avgluck = 0.961
				tempstr = round(avgstr * (M.level + 2)) - M.str + rand(-1,1)
				if(tempstr < 0)
					tempstr = rand(0,1)
				tempagl = round(avgagl * (M.level + 2)) - M.aglequip + rand(-1,1)
				if(tempagl < 0)
					tempagl = rand(0,1)
				tempint = round(avgint * (M.level + 2)) - M.intequip + rand(-1,1)
				if(tempint < 0)
					tempint = rand(0,1)
				tempvit = round(avgvit * (M.level + 2)) - M.vitequip + rand(-1,1)
				if(tempvit < 0)
					tempvit = rand(0,1)
				templuck = round(avgluck * (M.level + 2)) - M.luckequip + rand(-1,1)
				if(templuck < 0)
					templuck = rand(0,1)
				if(((M.level + 2) % 8) == 0)
					tempcrithit = 1
//				tempstr = rand(0,3)
//				tempagl = rand(0,3)
//				tempvit = rand(0,6)
//				templuck = rand(0,3)
//				tempint = rand(0,2)
//				tempcrithit = rand(-2,1)
				if(M.level == 1)
					M.expreq = 30
				if(M.level == 2)
					M.expreq = 70
				if(M.level == 3)
					M.expreq = 130
				if(M.level == 4)
					M.expreq = 220
				if(M.level == 5)
					M.expreq = 355
				if(M.level == 6)
					M.expreq = 557
				if(M.level == 7)
					M.expreq = 860
				if(M.level == 8)
					M.expreq = 1315
				if(M.level == 9) // GOING TO LEVEL 10
					M.expreq = 1998 //EXP FOR LEVEL 11
				if(M.level == 10)
					M.expreq = 3022
				if(M.level == 11)
					M.expreq = 4302
				if(M.level == 12)
					M.expreq = 5902
				if(M.level == 13)
					M.expreq = 7902
				if(M.level == 14)
					M.expreq = 10402
				if(M.level == 15)
					M.expreq = 13527
				if(M.level == 16)
					M.expreq = 17433
				if(M.level == 17)
					M.expreq = 22315
				if(M.level == 18)
					M.expreq = 27807
				if(M.level == 19) // GOING TO LEVEL 20
					M.expreq = 33985 //EXP FOR LEVEL 21
				if(M.level == 20)
					M.expreq = 40935
				if(M.level == 21)
					M.expreq = 48754
				if(M.level == 22)
					M.expreq = 57550
				if(M.level == 23)
					M.expreq = 67445
				if(M.level == 24)
					M.expreq = 78577
				if(M.level == 25)
					M.expreq = 91100
				if(M.level == 26)
					M.expreq = 105188
				if(M.level == 27)
					M.expreq = 121037
				if(M.level == 28)
					M.expreq = 138867
				if(M.level == 29) // GOING TO LEVEL 30
					M.expreq = 158925 //EXP FOR LEVEL 31
				if(M.level == 30)
					M.expreq = 181490
				if(M.level == 31)
					M.expreq = 206876
				if(M.level == 32)
					M.expreq = 235435
				if(M.level == 33)
					M.expreq = 267563
				if(M.level == 34)
					M.expreq = 303707
				if(M.level == 35)
					M.expreq = 344368
				if(M.level == 36)
					M.expreq = 390112
				if(M.level == 37)
					M.expreq = 441573
				if(M.level == 38)
					M.expreq = 499467
				if(M.level == 39) // GOING TO LEVEL 40
					M.expreq = 564597 //EXP FOR LEVEL 41
				if(M.level == 40)
					M.expreq = 637868
				if(M.level == 41)
					M.expreq = 720298
				if(M.level == 42)
					M.expreq = 813032
				if(M.level == 43)
					M.expreq = 905766
				if(M.level == 44)
					M.expreq = 998500
				if(M.level == 45)
					M.expreq = 1091234
				if(M.level == 46)
					M.expreq = 1183968
				if(M.level == 47)
					M.expreq = 1276702
				if(M.level == 48)
					M.expreq = 1369436
				if(M.level == 49) // GOING TO LEVEL 50
					M.expreq = 1462170 //EXP FOR LEVEL 51
				if(M.level >= 50)
					M.expreq += 92734
			if (M.class == "Goof-Off")
				avgstr = 0.72
				avgagl = 1.2
				avgint = 1.28
				avgvit = 1.28
				avgluck = 7.84
				tempstr = round(avgstr * (M.level + 2)) - M.str
				if(tempstr < 0)
					tempstr = rand(0,1)
				tempagl = round(avgagl * (M.level + 2)) - M.aglequip
				if(tempagl < 0)
					tempagl = rand(0,1)
				tempint = round(avgint * (M.level + 2)) - M.intequip
				if(tempint < 0)
					tempint = rand(0,1)
				tempvit = round(avgvit * (M.level + 2)) - M.vitequip
				if(tempvit < 0)
					tempvit = rand(0,1)
				templuck = round(avgluck * (M.level + 2)) - M.luckequip + rand(-3,3)
				if(templuck < 0)
					templuck = rand(0,1)
				if(((M.level + 2) % 10) == 0)
					tempcrithit = 1
//				tempstr = rand(0,5)
//				tempagl = rand(0,3)
//				tempvit = rand(0,3)
//				templuck = rand(0,7)
//				tempint = rand(0,2)
//				tempcrithit = rand(-2,2)
				if(M.level == 1)
					M.expreq = 33
				if(M.level == 2)
					M.expreq = 77
				if(M.level == 3)
					M.expreq = 143
				if(M.level == 4)
					M.expreq = 242
				if(M.level == 5)
					M.expreq = 390
				if(M.level == 6)
					M.expreq = 612
				if(M.level == 7)
					M.expreq = 946
				if(M.level == 8)
					M.expreq = 1447
				if(M.level == 9) // GOING TO LEVEL 10
					M.expreq = 2198 //EXP FOR LEVEL 11
				if(M.level == 10)
					M.expreq = 3324
				if(M.level == 11)
					M.expreq = 4732
				if(M.level == 12)
					M.expreq = 6492
				if(M.level == 13)
					M.expreq = 8692
				if(M.level == 14)
					M.expreq = 11442
				if(M.level == 15)
					M.expreq = 14879
				if(M.level == 16)
					M.expreq = 19175
				if(M.level == 17)
					M.expreq = 24545
				if(M.level == 18)
					M.expreq = 31258
				if(M.level == 19) // GOING TO LEVEL 20
					M.expreq = 38810 //EXP FOR LEVEL 21
				if(M.level == 20)
					M.expreq = 47306
				if(M.level == 21)
					M.expreq = 56863
				if(M.level == 22)
					M.expreq = 67614
				if(M.level == 23)
					M.expreq = 79709
				if(M.level == 24)
					M.expreq = 93316
				if(M.level == 25)
					M.expreq = 108623
				if(M.level == 26)
					M.expreq = 125844
				if(M.level == 27)
					M.expreq = 145217
				if(M.level == 28)
					M.expreq = 167012
				if(M.level == 29) // GOING TO LEVEL 30
					M.expreq = 191531 //EXP FOR LEVEL 31
				if(M.level == 30)
					M.expreq = 219114
				if(M.level == 31)
					M.expreq = 250145
				if(M.level == 32)
					M.expreq = 285055
				if(M.level == 33)
					M.expreq = 324329
				if(M.level == 34)
					M.expreq = 368511
				if(M.level == 35)
					M.expreq = 418216
				if(M.level == 36)
					M.expreq = 474134
				if(M.level == 37)
					M.expreq = 537042
				if(M.level == 38)
					M.expreq = 607813
				if(M.level == 39) // GOING TO LEVEL 40
					M.expreq = 687430 //EXP FOR LEVEL 41
				if(M.level == 40)
					M.expreq = 776998
				if(M.level == 41)
					M.expreq = 877762
				if(M.level == 42)
					M.expreq = 991121
				if(M.level == 43)
					M.expreq = 1104480
				if(M.level == 44)
					M.expreq = 1217839
				if(M.level == 45)
					M.expreq = 1331198
				if(M.level == 46)
					M.expreq = 1444557
				if(M.level == 47)
					M.expreq = 1557916
				if(M.level == 48)
					M.expreq = 1671275
				if(M.level == 49) // GOING TO LEVEL 50
					M.expreq = 1784634 //EXP FOR LEVEL 51
				if(M.level >= 50)
					M.expreq += 113359
			if (M.class == "Sage")
				avgstr = 1.739
				avgagl = 1.739
				avgint = 1.957
				avgvit = 3.087
				avgluck = 1.739
				tempstr = round(avgstr * (M.level + 2)) - M.str + rand(-1,1)
				if(tempstr < 0)
					tempstr = rand(0,1)
				tempagl = round(avgagl * (M.level + 2)) - M.aglequip + rand(-1,1)
				if(tempagl < 0)
					tempagl = rand(0,1)
				tempint = round(avgint * (M.level + 2)) - M.intequip + rand(-1,1)
				if(tempint < 0)
					tempint = rand(0,1)
				tempvit = round(avgvit * (M.level + 2)) - M.vitequip + rand(-1,1)
				if(tempvit < 0)
					tempvit = rand(0,1)
				templuck = round(avgluck * (M.level + 2)) - M.luckequip + rand(-1,1)
				if(templuck < 0)
					templuck = rand(0,1)
				if(((M.level + 2) % 7) == 0)
					tempcrithit = 1
//				tempstr = rand(0,3)
//				tempagl = rand(0,3)
//				tempvit = rand(1,4)
//				templuck = rand(0,2)
//				tempint = rand(1,5)
//				tempcrithit = rand(-2,1)
				if(M.level == 1)
					M.expreq = 60
					findspell = M.battlespell.Find("Blaze")
					if(findspell == 0)
						M.battlespell += "Blaze"
						M << "You learn Blaze"
					findspell = M.worldspell.Find("Heal")
					if(findspell == 0)
						M.worldspell += "Heal"
						M.battlespell += "Heal"
						M << "You learn Heal"
					findspell = M.battlespell.Find("Expel")
					if(findspell == 0)
						M.battlespell += "Expel"
						M << "You learn Expel"
				if(M.level == 2)
					M.expreq = 140
				if(M.level == 3)
					M.expreq = 260
					findspell = M.battlespell.Find("Upper")
					if(findspell == 0)
						M.battlespell += "Upper"
						M << "You learn Upper"
				if(M.level == 4)
					M.expreq = 440
					findspell = M.battlespell.Find("Icebolt")
					if(findspell == 0)
						M.battlespell += "Icebolt"
						M << "You learn Icebolt"
					findspell = M.battlespell.Find("SpeedUp")
					if(findspell == 0)
						M.battlespell += "SpeedUp"
						M << "You learn SpeedUp"
				if(M.level == 5)
					M.expreq = 710
				if(M.level == 6)
					M.expreq = 1115
					findspell = M.battlespell.Find("Firebal")
					if(findspell == 0)
						M.battlespell += "Firebal"
						M << "You learn Firebal"
					findspell = M.battlespell.Find("Surround")
					if(findspell == 0)
						M.battlespell += "Surround"
						M << "You learn Surround"
				if(M.level == 7)
					M.expreq = 1722
					findspell = M.battlespell.Find("Sap")
					if(findspell == 0)
						M.battlespell += "Sap"
						M << "You learn Sap"
				if(M.level == 8)
					M.expreq = 2633
					findspell = M.battlespell.Find("Increase")
					if(findspell == 0)
						M.battlespell += "Increase"
						M << "You learn Increase"
					findspell = M.worldspell.Find("Outside")
					if(findspell == 0)
						M.worldspell += "Outside"
					findspell = M.battlespell.Find("Sleep")
					if(findspell == 0)
						M.battlespell += "Sleep"
						M << "You learn Sleep"
				if(M.level == 9) // GOING TO LEVEL 10
					M.expreq = 3999 //EXP FOR LEVEL 11
				if(M.level == 10)
					M.expreq = 6047
					findspell = M.battlespell.Find("Bang")
					if(findspell == 0)
						M.battlespell += "Bang"
						M << "You learn Bang"
					findspell = M.battlespell.Find("Antidote")
					if(findspell == 0)
						M.battlespell += "Antidote"
						M.worldspell += "Antidote"
						M << "You learn Antidote"
				if(M.level == 11)
					M.expreq = 8607
					findspell = M.battlespell.Find("Return")
					if(findspell == 0)
						M.battlespell += "Return"
						M.worldspell += "Return"
						M << "You learn Return"
					findspell = M.battlespell.Find("SlowAll")
					if(findspell == 0)
						M.battlespell += "SlowAll"
						M << "You learn SlowAll"
					findspell = M.battlespell.Find("Infernos")
					if(findspell == 0)
						M.battlespell += "Infernos"
						M << "You learn Infernos"
				if(M.level == 12)
					M.expreq = 11807
					findspell = M.battlespell.Find("Stopspell")
					if(findspell == 0)
						M.battlespell += "Stopspell"
						M << "You learn Stopspell"
				if(M.level == 13)
					M.expreq = 15807
					findspell = M.battlespell.Find("Firebane")
					if(findspell == 0)
						M.battlespell += "Firebane"
						M << "You learn Firebane"
					findspell = M.battlespell.Find("Healmore")
					if(findspell == 0)
						M.battlespell += "Healmore"
						M.worldspell += "Healmore"
						M << "You learn Healmore"
				if(M.level == 14)
					M.expreq = 20807
					findspell = M.battlespell.Find("RobMagic")
					if(findspell == 0)
						M.battlespell += "RobMagic"
						M << "You learn RobMagic"
					findspell = M.battlespell.Find("NumbOff")
					if(findspell == 0)
						M.battlespell += "NumbOff"
						M.worldspell += "NumbOff"
						M << "You learn NumbOff"
				if(M.level == 15)
					M.expreq = 27057
					findspell = M.battlespell.Find("Awaken")
					if(findspell == 0)
						M.battlespell += "Awaken"
						M << "You learn Awaken"
				if(M.level == 16)
					M.expreq = 34869
					findspell = M.battlespell.Find("Blazemore")
					if(findspell == 0)
						M.battlespell += "Blazemore"
						M << "You learn Blazemore"
				if(M.level == 17)
					M.expreq = 43657
					findspell = M.worldspell.Find("X-Ray")
					if(findspell == 0)
						M.worldspell += "X-Ray"
						M << "You have learned X-Ray"
					findspell = M.battlespell.Find("Defense")
					if(findspell == 0)
						M.battlespell += "Defense"
						M << "You learn Defense"
				if(M.level == 18)
					M.expreq = 53543
					findspell = M.battlespell.Find("Stepguard")
					if(findspell == 0)
						M.worldspell += "Stepguard"
						M << "You learn Stepguard"
				if(M.level == 19) // GOING TO LEVEL 20
					M.expreq = 64664 //EXP FOR LEVEL 21
					findspell = M.battlespell.Find("Snowstorm")
					if(findspell == 0)
						M.battlespell += "Snowstorm"
						M << "You learn Snowstorm"
					findspell = M.battlespell.Find("Disperse")
					if(findspell == 0)
						M.battlespell += "Disperse"
						M << "You learn Disperse"
				if(M.level == 20)
					M.expreq = 77175
					findspell = M.battlespell.Find("TwinHits")
					if(findspell == 0)
						M.battlespell += "TwinHits"
						M << "You learn TwinHits"
				if(M.level == 21)
					M.expreq = 91250
					findspell = M.battlespell.Find("Beat")
					if(findspell == 0)
						M.battlespell += "Beat"
						M << "You learn Beat"
				if(M.level == 22)
					M.expreq = 107083
					findspell = M.battlespell.Find("Boom")
					if(findspell == 0)
						M.battlespell += "Boom"
						M << "You learn Boom"
				if(M.level == 23)
					M.expreq = 124895
					findspell = M.battlespell.Find("Bounce")
					if(findspell == 0)
						M.battlespell += "Bounce"
						M << "You learn Bounce"
					findspell = M.battlespell.Find("Vivify")
					if(findspell == 0)
						M.battlespell += "Vivify"
						M.worldspell += "Vivify"
						M << "You learn Vivify"
				if(M.level == 24)
					M.expreq = 144933
					findspell = M.worldspell.Find("Passtime")
					if(findspell == 0)
						M.worldspell += "Passtime"
						M << "You learn Passtime"
				if(M.level == 25)
					M.expreq = 167475
					findspell = M.battlespell.Find("Blizmost")
					if(findspell == 0)
						M.battlespell += "Blizmost"
						M << "You learn Blizmost"
					findspell = M.battlespell.Find("Infermost")
					if(findspell == 0)
						M.battlespell += "Infermost"
						M << "You learn Infermost"
				if(M.level == 26)
					M.expreq = 192835
					findspell = M.battlespell.Find("PanicAll")
					if(findspell == 0)
						M.battlespell += "PanicAll"
						M << "You learn PanicAll"
				if(M.level == 27)
					M.expreq = 221365
					findspell = M.battlespell.Find("Defeat")
					if(findspell == 0)
						M.battlespell += "Defeat"
						M << "You learn Defeat"
				if(M.level == 28)
					M.expreq = 253461
					findspell = M.battlespell.Find("Firebolt")
					if(findspell == 0)
						M.battlespell += "Firebolt"
						M << "You learn Firebolt"
				if(M.level == 29) // GOING TO LEVEL 30
					M.expreq = 289568 //EXP FOR LEVEL 31
					findspell = M.worldspell.Find("CurseOff")
					if(findspell == 0)
						M.worldspell += "CurseOff"
						M << "You learn CurseOff"
					findspell = M.battlespell.Find("Healall")
					if(findspell == 0)
						M.battlespell += "Healall"
						M.worldspell += "Healall"
						M << "You learn Healall"
				if(M.level == 30)
					M.expreq = 330188
				if(M.level == 31)
					M.expreq = 375885
					findspell = M.battlespell.Find("Blizzard")
					if(findspell == 0)
						M.battlespell += "Blizzard"
						M << "You learn Blizzard"
					findspell = M.battlespell.Find("Barrier")
					if(findspell == 0)
						M.battlespell += "Barrier"
						M << "You learn Barrier"
				if(M.level == 32)
					M.expreq = 427293
					findspell = M.battlespell.Find("Invisible")
					if(findspell == 0)
						M.worldspell += "Invisible"
						M << "You learn Invisible"
				if(M.level == 33)
					M.expreq = 485126
					findspell = M.battlespell.Find("BeDragon")
					if(findspell == 0)
						M.battlespell += "BeDragon"
						M << "You learn BeDragon"
					findspell = M.battlespell.Find("Barrier")
					if(findspell == 0)
						M.battlespell += "Barrier"
						M << "You learn Barrier"
				if(M.level == 34)
					M.expreq = 550188
					findspell = M.battlespell.Find("Open")
					if(findspell == 0)
						M.worldspell += "Open"
						M << "You learn Open"
				if(M.level == 35)
					M.expreq = 623383
					findspell = M.battlespell.Find("Blazemost")
					if(findspell == 0)
						M.battlespell += "Blazemost"
						M << "You learn Blazemost"
					findspell = M.battlespell.Find("Infermost")
					if(findspell == 0)
						M.battlespell += "Infermost"
						M << "You learn Infermost"
				if(M.level == 36)
					M.expreq = 705726
					findspell = M.battlespell.Find("Transform")
					if(findspell == 0)
						M.battlespell += "Transform"
						M << "You learn Transform"
				if(M.level == 37)
					M.expreq = 798362
					findspell = M.battlespell.Find("Explodet")
					if(findspell == 0)
						M.battlespell += "Explodet"
					findspell = M.battlespell.Find("Revive")
					if(findspell == 0)
						M.battlespell += "Revive"
						M.worldspell += "Revive"
						M << "You learn Revive"
				if(M.level == 38)
					M.expreq = 902577
				if(M.level == 39) // GOING TO LEVEL 40
					M.expreq = 1019818 //EXP FOR LEVEL 41
					findspell = M.battlespell.Find("Chance")
					if(findspell == 0)
						M.battlespell += "Chance"
						M << "You learn Chance"
				if(M.level == 40)
					M.expreq = 1151714
					findspell = M.battlespell.Find("Sacrifice")
					if(findspell == 0)
						M.battlespell += "Sacrifice"
						M << "You learn Sacrifice"
				if(M.level == 41)
					M.expreq = 1300096
				if(M.level == 42)
					M.expreq = 1448478
				if(M.level == 43)
					M.expreq = 1596860
				if(M.level == 44)
					M.expreq = 1745242
				if(M.level == 45)
					M.expreq = 1893624
				if(M.level == 46)
					M.expreq = 2042006
				if(M.level == 47)
					M.expreq = 2190388
				if(M.level == 48)
					M.expreq = 2338770
				if(M.level == 49) // GOING TO LEVEL 50
					M.expreq = 2487152 //EXP FOR LEVEL 51
				if(M.level >= 50)
					M.expreq += 148382
			if (M.class == "God")
				tempstr = rand(3,6)
				tempagl = rand(3,6)
				tempvit = rand(3,6)
				templuck = rand(3,6)
				tempint = rand(3,6)
				temphp = tempvit * 2
				tempmp = tempint * 2
				tempdef = round (tempagl/2)
				tempcrithit = rand(0,3)
				if(M.level == 1)
					M.expreq = 60
					findspell = M.battlespell.Find("Blaze")
					if(findspell == 0)
						M.battlespell += "Blaze"
						M << "You learn Blaze"
					findspell = M.worldspell.Find("Heal")
					if(findspell == 0)
						M.worldspell += "Heal"
						M.battlespell += "Heal"
						M << "You learn Heal"
					findspell = M.battlespell.Find("Expel")
					if(findspell == 0)
						M.battlespell += "Expel"
						M << "You learn Expel"
				if(M.level == 2)
					M.expreq = 140
				if(M.level == 3)
					M.expreq = 260
					findspell = M.battlespell.Find("Upper")
					if(findspell == 0)
						M.battlespell += "Upper"
						M << "You learn Upper"
				if(M.level == 4)
					M.expreq = 440
					findspell = M.battlespell.Find("Icebolt")
					if(findspell == 0)
						M.battlespell += "Icebolt"
						M << "You learn Icebolt"
					findspell = M.battlespell.Find("SpeedUp")
					if(findspell == 0)
						M.battlespell += "SpeedUp"
						M << "You learn SpeedUp"
				if(M.level == 5)
					M.expreq = 710
				if(M.level == 6)
					M.expreq = 1115
					findspell = M.battlespell.Find("Firebal")
					if(findspell == 0)
						M.battlespell += "Firebal"
						M << "You learn Firebal"
					findspell = M.battlespell.Find("Surround")
					if(findspell == 0)
						M.battlespell += "Surround"
						M << "You learn Surround"
				if(M.level == 7)
					M.expreq = 1722
					findspell = M.battlespell.Find("Sap")
					if(findspell == 0)
						M.battlespell += "Sap"
						M << "You learn Sap"
				if(M.level == 8)
					M.expreq = 2633
					findspell = M.battlespell.Find("Increase")
					if(findspell == 0)
						M.battlespell += "Increase"
						M << "You learn Increase"
					findspell = M.worldspell.Find("Outside")
					if(findspell == 0)
						M.worldspell += "Outside"
						M << "You learn Outside"
					findspell = M.battlespell.Find("Sleep")
					if(findspell == 0)
						M.battlespell += "Sleep"
						M << "You learn Sleep"
				if(M.level == 9) // GOING TO LEVEL 10
					M.expreq = 3999 //EXP FOR LEVEL 11
				if(M.level == 10)
					M.expreq = 6047
					findspell = M.battlespell.Find("Bang")
					if(findspell == 0)
						M.battlespell += "Bang"
						M <<"You learn Bang"
					findspell = M.battlespell.Find("Antidote")
					if(findspell == 0)
						M.battlespell += "Antidote"
						M.worldspell += "Antidote"
						M << "You learn Antidote"
				if(M.level == 11)
					M.expreq = 8607
					findspell = M.battlespell.Find("SlowAll")
					if(findspell == 0)
						M.battlespell += "SlowAll"
						M << "You learn SlowAll"
					findspell = M.battlespell.Find("Infernos")
					if(findspell == 0)
						M.battlespell += "Infernos"
						M << "You learn Infernos"
					findspell = M.battlespell.Find("Ironize")
					if(findspell == 0)
						M.battlespell += "Ironize"
						M << "You learn Ironize"
				if(M.level == 12)
					M.expreq = 11807
					findspell = M.battlespell.Find("Stopspell")
					if(findspell == 0)
						M.battlespell += "Stopspell"
						M << "You learn Stopspell"
				if(M.level == 13)
					M.expreq = 15807
					findspell = M.battlespell.Find("Firebane")
					if(findspell == 0)
						M.battlespell += "Firebane"
						M << "You learn Firebane"
					findspell = M.battlespell.Find("Healmore")
					if(findspell == 0)
						M.battlespell += "Healmore"
						M.worldspell += "Healmore"
						M << "You learn Healmore"
				if(M.level == 14)
					M.expreq = 20807
					findspell = M.battlespell.Find("RobMagic")
					if(findspell == 0)
						M.battlespell += "RobMagic"
						M << "You learn RobMagic"
					findspell = M.battlespell.Find("NumbOff")
					if(findspell == 0)
						M.battlespell += "NumbOff"
						M.worldspell += "NumbOff"
						M << "You learn NumbOff"
				if(M.level == 15)
					M.expreq = 27057
					findspell = M.battlespell.Find("Awaken")
					if(findspell == 0)
						M.battlespell += "Awaken"
						M << "You learn Awaken"
				if(M.level == 16)
					M.expreq = 34869
					findspell = M.battlespell.Find("Blazemore")
					if(findspell == 0)
						M.battlespell += "Blazemore"
						M << "You learn Blazemore"
				if(M.level == 17)
					M.expreq = 43657
					findspell = M.worldspell.Find("X-Ray")
					if(findspell == 0)
						M.worldspell += "X-Ray"
						M << "You learn X-Ray"
					findspell = M.battlespell.Find("Defense")
					if(findspell == 0)
						M.battlespell += "Defense"
						M << "You learn Defense"
				if(M.level == 18)
					M.expreq = 53543
					findspell = M.worldspell.Find("Repel")
					if(findspell == 0)
						M.worldspell += "Repel"
						M << "You learn Repel"
					findspell = M.worldspell.Find("Stepguard")
					if(findspell == 0)
						M.worldspell += "Stepguard"
						M << "You learn Stepguard"
				if(M.level == 19) // GOING TO LEVEL 20
					M.expreq = 64664 //EXP FOR LEVEL 21
					findspell = M.battlespell.Find("Snowstorm")
					if(findspell == 0)
						M.battlespell += "Snowstorm"
						M << "You learn Snowstorm"
					findspell = M.battlespell.Find("Disperse")
					if(findspell == 0)
						M.battlespell += "Disperse"
						M << "You learn Disperse"
				if(M.level == 20)
					M.expreq = 77175
					findspell = M.battlespell.Find("TwinHits")
					if(findspell == 0)
						M.battlespell += "TwinHits"
						M << "You learn TwinHits"
				if(M.level == 21)
					M.expreq = 91250
					findspell = M.battlespell.Find("Beat")
					if(findspell == 0)
						M.battlespell += "Beat"
						M << "You learn Beat"
				if(M.level == 22)
					M.expreq = 107083
					findspell = M.battlespell.Find("Boom")
					if(findspell == 0)
						M.battlespell += "Boom"
						M << "You learn Boom"
				if(M.level == 23)
					M.expreq = 124895
					findspell = M.battlespell.Find("Bounce")
					if(findspell == 0)
						M.battlespell += "Bounce"
						M << "You learn Bounce"
					findspell = M.battlespell.Find("Vivify")
					if(findspell == 0)
						M.battlespell += "Vivify"
						M.worldspell += "Vivify"
						M << "You learn Vivify"
				if(M.level == 24)
					M.expreq = 144933
					findspell = M.worldspell.Find("Passtime")
					if(findspell == 0)
						M.worldspell += "Passtime"
						M << "You learn Passtime"
				if(M.level == 25)
					M.expreq = 167475
					findspell = M.battlespell.Find("Blizmost")
					if(findspell == 0)
						M.battlespell += "Blizmost"
						M << "You learn Blizmost"
					findspell = M.battlespell.Find("Infermost")
					if(findspell == 0)
						M.battlespell += "Infermost"
						M << "You learn Infermost"
					findspell = M.battlespell.Find("Zap")
					if(findspell == 0)
						M.battlespell += "Zap"
						M << "You learn Zap"
				if(M.level == 26)
					M.expreq = 192835
					findspell = M.battlespell.Find("PanicAll")
					if(findspell == 0)
						M.battlespell += "PanicAll"
						M << "You learn PanicAll"
				if(M.level == 27)
					M.expreq = 221365
					findspell = M.battlespell.Find("Defeat")
					if(findspell == 0)
						M.battlespell += "Defeat"
						M << "You learn Defeat"
				if(M.level == 28)
					M.expreq = 253461
					findspell = M.battlespell.Find("Firebolt")
					if(findspell == 0)
						M.battlespell += "Firebolt"
						M << "You learn Firebolt"
				if(M.level == 29) // GOING TO LEVEL 30
					M.expreq = 289568 //EXP FOR LEVEL 31
					findspell = M.worldspell.Find("CurseOff")
					if(findspell == 0)
						M.worldspell += "CurseOff"
						M << "You learn CurseOff"
					findspell = M.battlespell.Find("Healall")
					if(findspell == 0)
						M.battlespell += "Healall"
						M.worldspell += "Healall"
						M << "You learn Healall"
				if(M.level == 30)
					M.expreq = 330188
				if(M.level == 31)
					M.expreq = 375885
					findspell = M.battlespell.Find("Blizzard")
					if(findspell == 0)
						M.battlespell += "Blizzard"
						M << "You learn Blizzard"
					findspell = M.battlespell.Find("Barrier")
					if(findspell == 0)
						M.battlespell += "Barrier"
						M << "You learn Barrier"
				if(M.level == 32)
					M.expreq = 427293
					findspell = M.worldspell.Find("Invisible")
					if(findspell == 0)
						M.worldspell += "Invisible"
						M << "You learn Invisible"
				if(M.level == 33)
					M.expreq = 485126
					findspell = M.battlespell.Find("BeDragon")
					if(findspell == 0)
						M.battlespell += "BeDragon"
						M << "You learn BeDragon"
					findspell = M.battlespell.Find("Barrier")
					if(findspell == 0)
						M.battlespell += "Barrier"
						M << "You learn Barrier"
				if(M.level == 34)
					M.expreq = 550188
					findspell = M.worldspell.Find("Open")
					if(findspell == 0)
						M.worldspell += "Open"
						M << "You learn Open"
				if(M.level == 35)
					M.expreq = 623383
					findspell = M.battlespell.Find("Blazemost")
					if(findspell == 0)
						M.battlespell += "Blazemost"
						M << "You learn Blazemost"
					findspell = M.battlespell.Find("Infermost")
					if(findspell == 0)
						M.battlespell += "Infermost"
						M << "You learn Infermost"
				if(M.level == 36)
					M.expreq = 705726
					findspell = M.battlespell.Find("Transform")
					if(findspell == 0)
						M.battlespell += "Transform"
						M << "You learn Transform"
				if(M.level == 37)
					M.expreq = 798362
					findspell = M.battlespell.Find("Explodet")
					if(findspell == 0)
						M.battlespell += "Explodet"
						M << "You learn Explodet"
					findspell = M.battlespell.Find("Revive")
					if(findspell == 0)
						M.battlespell += "Revive"
						M.worldspell += "Revive"
						M << "You learn Revive"
					findspell = M.battlespell.Find("Healusall")
					if(findspell == 0)
						M.battlespell += "Healusall"
						M.worldspell += "Healusall"
						M << "You learn Healusall"
				if(M.level == 38)
					M.expreq = 902577
				if(M.level == 39) // GOING TO LEVEL 40
					M.expreq = 1019818 //EXP FOR LEVEL 41
					findspell = M.battlespell.Find("Chance")
					if(findspell == 0)
						M.battlespell += "Chance"
						M << "You learn Chance"
				if(M.level == 40)
					M.expreq = 1151714
					findspell = M.battlespell.Find("Sacrifice")
					if(findspell == 0)
						M.battlespell += "Sacrifice"
						M << "You learn Sacrifice"
					findspell = M.battlespell.Find("Thordain")
					if(findspell == 0)
						M.battlespell += "Thordain"
						M << "You learn Thordain"
				if(M.level == 41)
					M.expreq = 1300096
				if(M.level == 42)
					M.expreq = 1448478
				if(M.level == 43)
					M.expreq = 1596860
				if(M.level == 44)
					M.expreq = 1745242
				if(M.level == 45)
					M.expreq = 1893624
				if(M.level == 46)
					M.expreq = 2042006
				if(M.level == 47)
					M.expreq = 2190388
				if(M.level == 48)
					M.expreq = 2338770
				if(M.level == 49) // GOING TO LEVEL 50
					M.expreq = 2487152 //EXP FOR LEVEL 51
				if(M.level >= 50)
					M.expreq += 148382
			if(tempcrithit < 0)
				tempcrithit = 0
			M.level += 1
			M.str += tempstr
			M.strequip += tempstr
			M.agl += tempagl
			M.aglequip += tempagl
			M.luck += templuck
			M.luckequip += templuck
			M.int += tempint
			M.intequip += tempint
			M.vit += tempvit
			M.vitequip += tempvit
			M.crithitperc += tempcrithit
			temphp = M.vitequip * 2 + rand(-2,2)
			temphp = temphp - M.maxhp
			if(temphp<0)
				temphp = 0
			tempmp = M.intequip * 2 + rand(-2,2)
			tempmp = tempmp - M.maxmp
			if(tempmp<0)
				tempmp = 0
			if(M.class == "Soldier")
				tempmp = 0
			if(M.class == "Fighter")
				tempmp = 0
			if(M.class == "Merchant")
				tempmp = 0
			tempdef = round (M.aglequip/2)
			if(tempcrithit < 0)
				tempcrithit = 0
			tempdef = tempdef - M.def
			if(tempdef<0)
				tempdef = 0
			M.maxhp += temphp
			M.maxmp += tempmp
			M.def += tempdef
			M.defequip += tempdef
			if(temphp > 0)
				M << "Max HP went up [temphp] points"
			if(tempmp > 0)
				M << "Max MP went up [tempmp] points"
			if(tempstr > 0)
				M << "Strength went up [tempstr] points"
			if(tempagl > 0)
				M << "Agility went up [tempagl] points"
			if(tempvit > 0)
				M << "Vitality went up [tempvit] points"
			if(tempint > 0)
				M << "Intellegence went up [tempint] points"
			if(templuck > 0)
				M << "Luck went up [templuck] points"
			M << ""