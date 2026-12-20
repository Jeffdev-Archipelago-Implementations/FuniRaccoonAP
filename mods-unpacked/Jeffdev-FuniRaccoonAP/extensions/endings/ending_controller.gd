extends "res://Scene/Levels/museum/ending_controller.gd"

func the_reveal() -> void:
    var ap_client: FuniApClient = ModLoader.get_node("Jeffdev-FuniRaccoonAP").ap_client
    super()
    ap_client.check_goal("museum")
