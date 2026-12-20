extends "res://Scene/Menus/quit_menu.gd"

func quit_game() -> void:
	var ap_client: FuniApClient = ModLoader.get_node("Jeffdev-FuniRaccoonAP").ap_client
	ap_client.disconnect_from_multiworld()
	super()
