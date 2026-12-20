extends "res://Scene/Levels/BehrmanRacetrack/time_track.gd"

func stop_timer() -> void:
	var ap_client: FuniApClient = ModLoader.get_node("Jeffdev-FuniRaccoonAP").ap_client
	super()
	if time <= 60.0:
		ap_client.speedway_completed()
