extends "res://Scene/LevelSelectOrb/level_select_orb.gd"

var _ap_client: FuniApClient

func _ready() -> void:
    _ap_client = ModLoader.get_node("Jeffdev-FuniRaccoonAP").ap_client
    super()
    _ap_client.update_map_location_for_cluster(level_cluster_id)

func update_text(icon: level_select_icon) -> void:
    super(icon)
    var ap_stored: Array = Globals.save_file.get_meta("ap_stored_items", [])
    var sent: int = 0
    for item_id in icon.items:
        if ap_stored.has(item_id):
            sent += 1
    items_got_text.text = "[shake]Dumpster Items Sent: %d/%d" % [sent, icon.items.size()]

func _input(event: InputEvent) -> void:
    if transition_to_level_started:
        return
    if not (Input.is_action_just_pressed("JUMP") or Input.is_action_just_released("THROW")):
        super(event)
        return
    if not current_selected_world.discovered:
        animation_player_camera.play("no_entery")
        return

    transition_to_level_started = true
    animation_player_camera.play("camera_tween")
    await animation_player_camera.animation_finished
    LevelChanger.LOAD_FROM_LEVEL_SELECT_WITH_ID(_ap_destination(current_selected_world.level_id))
    MenuController.menus_transiting = false
    queue_free()

func _ap_destination(level_id: level_changer.LEVEL_ID) -> level_changer.LEVEL_ID:
    var required: int = LevelAccessGuard.get_required_for_level(level_id)
    var have: int = Globals.save_file.items_stored.size()
    var connected: bool = _ap_client.connect_state == _ap_client.ConnectState.CONNECTED_TO_MULTIWORLD
    if connected and have >= required and LevelAccessGuard.item_requirement_met(level_id):
        _ap_client.update_map_location(level_id)
        return level_id
    ApChatPopup.show_message(LevelAccessGuard.locked_message(level_id, connected, have), get_tree().get_root())
    return level_changer.LEVEL_ID.MAIN_MENU
