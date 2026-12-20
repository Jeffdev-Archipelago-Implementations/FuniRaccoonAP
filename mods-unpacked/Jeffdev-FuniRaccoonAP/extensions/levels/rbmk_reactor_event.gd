extends "res://Scene/Levels/RBMKReactor/event.gd"

func QUIT_TO_END_SCREEN() -> void:
    if quit_started:
        return
    quit_started = true
    DialogueManager.Dialogue_Close_Overide_id()
    Globals.get_player().pause_player(true, false, false)
    audio_stream_player_screams.stop()
    $"../village/AudioStreamPlayer3D".stop()
    $"../village/AudioStreamPlayer3D2".stop()
    $"../village/AudioStreamPlayer3D3".stop()
    $"../village/AudioStreamPlayer3D4".stop()
    $"../Factory/AudioStreamPlayer3D".stop()
    $"../CanvasLayer/ColorRect".visible = true
    await get_tree().create_timer(5).timeout

    var pool: Array = Globals.save_file.found_levels.duplicate()
    if pool.is_empty():
        pool = [level_changer.LEVEL_ID.MAIN_MENU]
    var level_id = pool.pick_random()
    
    LevelChanger.CHANGE_LEVEL(LevelChanger.get_level_resource(level_id).level_container, Globals.get_player(), "START_SPAWN")
