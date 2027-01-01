/obj/item/power_armor_part
	name = "power armor part"
	icon = 'icons/obj/clothing/power_armor/pa_items.dmi'
	armor = list(MELEE = 0, BULLET = 0, LASER = 0, ENERGY = 0, BOMB = 0, BIO = 0,  FIRE = 0, ACID = 0, WOUND = 0)
	uses_integrity = TRUE
	max_integrity = 100

	var/icon_state_pa
	var/zone = null

	var/unsealed_layer
	var/sealed_layer
	var/unsealed_message = BOOT_UNSEAL_MESSAGE
	var/sealed_message = BOOT_SEAL_MESSAGE
	var/can_overslot = FALSE
	var/unsealed_clothing = THICKMATERIAL
	var/sealed_clothing = STOPSPRESSUREDAMAGE
	var/unsealed_invisibility
	var/sealed_invisibility
	var/unsealed_cover
	var/sealed_cover

/obj/item/power_armor_part/head
	name = "power armor head"
	zone = BODY_ZONE_HEAD

	unsealed_layer = null
	unsealed_clothing = SNUG_FIT|THICKMATERIAL
	sealed_clothing = STOPSPRESSUREDAMAGE|BLOCK_GAS_SMOKE_EFFECT
	unsealed_invisibility = HIDEFACIALHAIR|HIDEEARS|HIDEHAIR
	sealed_invisibility = HIDEMASK|HIDEEARS|HIDEEYES|HIDEFACE
	unsealed_cover = HEADCOVERSMOUTH
	sealed_cover = HEADCOVERSEYES|PEPPERPROOF

/obj/item/power_armor_part/chest
	name = "power armor chestplate"

	sealed_invisibility = HIDEJUMPSUIT

/obj/item/power_armor_part/arms
	name = "power armor arms"

	can_overslot = TRUE

/obj/item/power_armor_part/legs
	name = "power armor legs"

	can_overslot = TRUE
