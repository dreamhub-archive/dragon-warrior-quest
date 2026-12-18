turf
	icon = 'turfs.dmi'
	battlegrass
		icon_state = "grass"
		Entered(mob/who)
			var/probchance=8
			who.randomencounter1(probchance,who)
	battletree
		icon_state = "trees"
		Entered(mob/who)
			var/probchance=15
			who.randomencounter1(probchance,who)
	battlehill
		icon_state = "hill"
		Entered(mob/who)
			var/probchance=18
			who.randomencounter1(probchance,who)
	battlesand
		icon_state = "sand"
		Entered(mob/who)
			var/probchance=8
			who.randomencounter1(probchance,who)
	battlebrush
		icon_state = "brush"
		Entered(mob/who)
			var/probchance=12
			who.randomencounter1(probchance,who)
	battlecavedirt
		icon_state = "cavedirt"
		Entered(mob/who)
			var/probchance=10
			who.randomencounter1(probchance,who)
	battleextremegrass
		icon_state = "grass"
		Entered(mob/who)
			var/probchance=100
			who.randomencounter1(probchance,who)
