
/// Datum to handle interactions between a MODsuit and its parts.
/datum/mod_part
	/// The actual item we handle.
	var/obj/item/part_item = null
	/// The actual power armor part we handle
	var/obj/item/power_armor_part = null
	/// Are we sealed?
	var/sealed = FALSE
	/// Message to user when unsealed.
	var/unsealed_message
	/// Message to user when sealed.
	var/sealed_message
	/// The layer the item will render on when unsealed.
	var/unsealed_layer
	/// The layer the item will render on when sealed.
	var/sealed_layer
	/// Can our part overslot over others?
	var/can_overslot = FALSE
	/// What are we overslotting over?
	var/obj/item/overslotting = null

/datum/mod_part/Destroy()
	part_item = null
	return ..()

//potentially do something fucked up here. make the datum hold power armor parts (seperate from the mod parts)
//it applies the overlays to the attached part, and builds the worn icon

//make the pa components sensitive to some kinda signal, have them handle integ?
