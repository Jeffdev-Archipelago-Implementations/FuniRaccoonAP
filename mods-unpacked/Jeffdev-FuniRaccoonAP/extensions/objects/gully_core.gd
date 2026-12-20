extends "res://Models/gullyCore/gully_core.gd"

func _ready() -> void:
    var ap_client: FuniApClient = ModLoader.get_node("Jeffdev-FuniRaccoonAP").ap_client
    if Globals.save_file.items_stored.size() >= ap_client.slot_data.get("options", {}).get("dumpster_items", 50):
        animation_player.play("open")
