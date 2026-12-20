extends "res://Models/gold/cube.gd"

func has_been_eaten(player: Node3D) -> void:
	super(player)
	var ap_client: FuniApClient = ModLoader.get_node("Jeffdev-FuniRaccoonAP").ap_client
	if ApIds.EURO_LOCATIONS.has(money_id):
		ap_client.euro_collected(money_id)
