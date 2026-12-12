//The kinds of magazines that you read

/obj/item/magazine
	name = "Generic Magazine"
	desc = "A weekly magazine covering all kinds of topics."
	icon = 'icons/obj/storage/book.dmi'
	icon_state = "kojiki"

	var/opened = FALSE
	var/page_description = "a completely blank page..."

/obj/item/magazine/attack_self(mob/user, modifiers)
	. = ..()
	if(opened)
		opened = FALSE
		to_chat(user, span_notice("You close [src]."))
		return

	opened = TRUE
	to_chat(user, span_notice("You open [src]."))
	page_description = tgui_input_text(user, "The page contains...", "What is on the page you opened?", "a completely blank page...", MAX_MESSAGE_LEN, TRUE, FALSE, 0)

/obj/item/magazine/examine(mob/user)
	. = ..()
	if(opened)
		. += span_bold("It's opened on a page that contains [page_description]")

