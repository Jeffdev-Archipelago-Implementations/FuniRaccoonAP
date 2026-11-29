extends "res://Scene/Objects/cat/find_cat_quest.gd"

func checkCat(_player) -> void:
	var ap_client: FuniApClient = ModLoader.get_node("Jeffdev-FuniRaccoonAP").ap_client
	super(_player)
	ap_client.cat_found(cat.obj_id)
