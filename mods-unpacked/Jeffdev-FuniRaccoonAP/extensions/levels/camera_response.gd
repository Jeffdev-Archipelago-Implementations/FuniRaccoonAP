extends "res://Scene/Levels/gym_interior/camera_response.gd"

func complete_tutorial() -> void :
    Globals.save_file.states_occurred.erase(flag_names.camera_tutorial_complete)
    super()
