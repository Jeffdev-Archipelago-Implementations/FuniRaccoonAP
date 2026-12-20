extends "res://Scene/Objects/keiTruck/stunt_tracker.gd"

func _ready():
	super()
	var ap_client: FuniApClient = ModLoader.get_node("Jeffdev-FuniRaccoonAP").ap_client
	hit_ground.connect(func():
		ap_client.truck_score_achieved(score)
	)
