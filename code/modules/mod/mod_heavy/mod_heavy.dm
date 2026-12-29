/obj/item/mod/control/AltClick(mob/living/carbon/human/user)
	. = ..()
	if(!istype(user))
		return FALSE
	else if(user == wearer)
		//to_chat(user, "You begin exiting the [src].")
		if(do_after(user, 1 SECONDS, user, IGNORE_INCAPACITATED) && !density && (get_dist(user, src) <= 1))
			disembark(user)
			return TRUE
	if(get_dist(user,src) > 1 || wearer || !check_equipment(user))
		return FALSE
	to_chat(user, "You begin entering the [src].")
	if(do_after(user, 1 SECONDS, user) && check_equipment(user)) // remmeber to add back density check
		embark(user)
		return TRUE
	return FALSE



// //Let's get into the power armor (or not)
// /obj/item/clothing/suit/space/hardsuit/power_armor/AltClick(mob/living/carbon/human/user)
// 	if(!istype(user))
// 		return FALSE
// 	else
// 		if(user.wear_suit == src)
// 			to_chat(user, "You begin exiting the [src].")
// 			if(do_after(user, 1 SECONDS, user, IGNORE_INCAPACITATED) && !density && (get_dist(user, src) <= 1))
// 				GetOutside(user)
// 				return TRUE
// 			return FALSE

// 	if(!CheckEquippedClothing(user) || get_dist(user, src) > 1 || linked_to)
// 		return FALSE

// 	to_chat(user, "You begin entering the [src].")
// 	if(do_after(user, 1 SECONDS, user) && CheckEquippedClothing(user) && density)
// 		GetInside(user)
// 		return TRUE
// 	return FALSE

/obj/item/mod/control/proc/check_equipment(mob/living/carbon/human/user)
	for(var/obj/item/part as anything in get_parts())
		var/datum/mod_part/part_datum = get_part_datum(part)
		if(part_datum.can_overslot)
			continue
		else if(!part.mob_can_equip(user, null, part.slot_flags,TRUE))
			return FALSE
	return TRUE

/obj/item/mod/control/proc/embark(mob/living/carbon/human/user)
	if(!istype(user))
		return FALSE
	if(user.equip_to_slot_if_possible(src, ITEM_SLOT_BACK,qdel_on_fail = FALSE, disable_warning = TRUE))
		density = FALSE
		anchored = FALSE
		user.visible_message(span_warning("[user] enters the [src]!"), span_notice("You enter \the [src]."))
		user.forceMove(get_turf(src))
		quick_activation()
	else
		return FALSE

/obj/item/mod/control/proc/disembark(mob/living/carbon/human/user)
	user.visible_message(span_warning("[user] exits the [src]."))
	//playsound(src.loc, 'sound/mecha/mechmove03.ogg', 50, TRUE)
	density = TRUE
 	anchored = TRUE
	toggle_activate(user,TRUE,TRUE)
	user.dropItemToGround(src,force = TRUE)
