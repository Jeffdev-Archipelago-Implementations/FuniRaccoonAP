extends "res://Scene/Levels/hub_world/portal_connection.gd"

func _ready() -> void:
    var ap_client: FuniApClient = ModLoader.get_node("Jeffdev-FuniRaccoonAP").ap_client
    item_count_needed = ap_client.slot_threshold_for(item_count_needed)
    super()
