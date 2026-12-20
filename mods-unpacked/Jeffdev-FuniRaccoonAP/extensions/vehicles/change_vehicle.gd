extends "res://Scene/Levels/petrol_station/change_vehicle.gd"

func _ready() -> void:
    var mod_main: Node = ModLoader.get_node("Jeffdev-FuniRaccoonAP")
    if not vehicles.has(mod_main.TROLLEY_VEHICLE_ID):
        vehicles[mod_main.TROLLEY_VEHICLE_ID] = load(mod_main.TROLLEY_VEHICLE_SCENE_UID)
    super()

func _ap_has_any_vehicle() -> bool:
    var unlocked: Array = Globals.save_file.unlocked_vehicles
    if unlocked.is_empty():
        return false
    if not unlocked.has(Globals.save_file.current_vehicle):
        Globals.save_file.current_vehicle = unlocked[0]
    return true

func first_time_spawn() -> void:
    if not _ap_has_any_vehicle():
        return
    super()

func vehicle_spawn() -> void:
    if not _ap_has_any_vehicle():
        return
    super()