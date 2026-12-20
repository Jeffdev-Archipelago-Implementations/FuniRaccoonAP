extends "res://Scene/Levels/beenie_death/beenie_i_nteraction.gd"

func _ready() -> void :
    if Globals.save_file.states_occurred.has("church_established"):
        var priest_inst: InteractData = PREIST.instantiate()

        beenie_dies_on_the_cross.call_deferred("add_child", priest_inst)
        priest_inst.position = priest_marker.global_position

    super()