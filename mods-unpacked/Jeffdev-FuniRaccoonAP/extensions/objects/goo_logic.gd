extends "res://Models/goo/goo_logic.gd"

func picked_up(player: PlayerScript) -> void:
	if not Globals.save_file.get_meta("ap_important_dumpsters", []).has(item_tracker.item_id.GOO):
		return
	super(player)
