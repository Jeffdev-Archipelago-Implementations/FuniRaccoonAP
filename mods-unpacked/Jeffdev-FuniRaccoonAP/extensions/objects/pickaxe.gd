extends "res://Scene/Objects/pickaxe/pickaxe.gd"

func pick_axe(_player) -> void:
	if not Globals.save_file.get_meta("ap_important_dumpsters", []).has(item_tracker.item_id.PICKAXE):
		return
	super(_player)
