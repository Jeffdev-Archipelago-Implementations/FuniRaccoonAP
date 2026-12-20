extends "res://Scene/Levels/petrol_station/kevinInteract.gd"

func open_car_Shop() -> void :
    if not Globals.save_file.unlocked_vehicles.is_empty():
        super()