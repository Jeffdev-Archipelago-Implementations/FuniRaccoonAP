extends "res://Scene/Levels/hub_world/portal_connection.gd"

func _ready() -> void:
    item_count_needed = -1

    # The museum door is an act 4 door now.
    if level_id == level_changer.LEVEL_ID.MUSEUM:
        level_id = level_changer.LEVEL_ID.DESERT
        level_cluster = level_info.level_cluster_id.act4
    super()
