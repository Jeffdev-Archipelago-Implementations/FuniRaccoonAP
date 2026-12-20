extends "res://Scene/Menus/hub_button.gd"

# Makes this enabled during rackheath, this is just an overwrite
func _ready() -> void:
	disabled = Globals.get_current_world().level_id == LevelChanger.LEVEL_ID.HYPERCUBE_TREE_ENDING
