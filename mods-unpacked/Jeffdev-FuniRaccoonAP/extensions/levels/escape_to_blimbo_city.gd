extends "res://Scene/Levels/LongOffice/escape_to_blimbo_city.gd"

func button_pressed() -> void:
	if LevelAccessGuard.is_locked(level_changer.LEVEL_ID.BLIMBO_CITY):
		return
	super()
