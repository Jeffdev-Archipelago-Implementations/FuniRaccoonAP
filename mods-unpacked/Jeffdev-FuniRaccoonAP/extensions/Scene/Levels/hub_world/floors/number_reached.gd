extends "res://Scene/Levels/hub_world/floors/number_reached.gd"

func _ready() -> void:
    var ap_client: FuniApClient = ModLoader.get_node("Jeffdev-FuniRaccoonAP").ap_client
    stored_size = ap_client.slot_threshold_for(stored_size)
    super()
