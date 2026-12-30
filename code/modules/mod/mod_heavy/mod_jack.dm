/obj/structure/power_armor_jack
	name = "power armor hoist"
	icon = 'icons/obj/clothing/power_armor/workbench.dmi'
	icon_state = "station"
	pixel_y = -16
	pixel_x = -16
	anchored = TRUE
	var/obj/item/mod/control/suit_connected = null

/obj/structure/power_armor_jack/examine(mob/user)
	. = ..()
	. += "Alt+left click to connect hoist to power armor."

/obj/structure/power_armor_jack/AltClick(mob/user)
	if(!suit_connected)
		suit_connected = locate(/obj/item/mod/control) in loc
		if(istype(suit_connected) && suit_connected.power_armor == TRUE)
			var/icon/chains = new(icon, "chains")
			add_overlay(chains)
			suit_connected.jacked_to = src
			to_chat(user, span_notice("You connect the power armor to hoist!"))
			return TRUE
		else
			suit_connected = null
	else
		cut_overlays()
		suit_connected.jacked_to = null
		suit_connected = null
		to_chat(user, span_notice("You disconnect the power armor to hoist!"))
		return TRUE
	return FALSE
