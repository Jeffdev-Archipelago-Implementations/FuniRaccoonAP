class_name LevelAccessGuard
extends RefCounted

# [] means no requirement, any 1 of these must be obtained to gain access
const CLUSTER_REQUIREMENTS: Dictionary = {
    # No requirement
    level_changer.LEVEL_ID.DEFAULT:                [],                             # Rackheath
    level_changer.LEVEL_ID.NON_EXIST:              [],                             # unused
    level_changer.LEVEL_ID.TREE_LEVEL:             [],                             # ??? (Tree)
    level_changer.LEVEL_ID.KIT_TEST:               [],                             # KIT TEST (unused)
    level_changer.LEVEL_ID.BEES:                   [],                             # BEES
    level_changer.LEVEL_ID.WASPS:                  [],                             # Wasps
    level_changer.LEVEL_ID.DESERT_BEES:            [],                             # BEES (but desert)

    # Norwich Cluster
    level_changer.LEVEL_ID.NORWICH:                [ApIds.CLUSTER_ITEMS.NORWICH],  # Norwich
    level_changer.LEVEL_ID.CHICKEN_LEVEL:          [ApIds.CLUSTER_ITEMS.NORWICH],  # Chicken Farm
    level_changer.LEVEL_ID.WATER_ZONE:             [ApIds.CLUSTER_ITEMS.NORWICH],  # da Water Zone
    level_changer.LEVEL_ID.CLIFF:                  [ApIds.CLUSTER_ITEMS.NORWICH],  # Cliffs of Moher
    level_changer.LEVEL_ID.HAT_STORE:              [ApIds.CLUSTER_ITEMS.NORWICH],  # HAT STORE
    level_changer.LEVEL_ID.BEENIE_CHURCH:          [ApIds.CLUSTER_ITEMS.NORWICH,   # Fellowship of the Church of the Beenie
                                                    ApIds.CLUSTER_ITEMS.DESERT], 
    level_changer.LEVEL_ID.BEHRMAN_RACETRACK:      [ApIds.CLUSTER_ITEMS.NORWICH],  # Behrman Speedway

    # Behrman Gymnasium Cluster
    level_changer.LEVEL_ID.GYM_INSIDE:             [ApIds.CLUSTER_ITEMS.GYM],      # Behrman Gymnasium
    level_changer.LEVEL_ID.CLEANERS:               [ApIds.CLUSTER_ITEMS.GYM],      # Cleaners
    level_changer.LEVEL_ID.TYRE_SHOP:              [ApIds.CLUSTER_ITEMS.GYM],      # Tyre World

    # Museum Cluster
    level_changer.LEVEL_ID.MUSEUM:                 [ApIds.CLUSTER_ITEMS.MUSEUM],   # The Museum
    level_changer.LEVEL_ID.MONITOR_ROOM:           [ApIds.CLUSTER_ITEMS.MUSEUM,    # Chamber
                                                    ApIds.CLUSTER_ITEMS.HQ],       

    # Raccoon Central Station Cluster
    level_changer.LEVEL_ID.INSIDE_TRAIN:           [ApIds.CLUSTER_ITEMS.RCS],      # Blimbo Line 03
    level_changer.LEVEL_ID.CENTRAL_STATION:        [ApIds.CLUSTER_ITEMS.RCS],      # Raccoon Central Station
    level_changer.LEVEL_ID.INSIDE_TRAIN_WATERZONE: [ApIds.CLUSTER_ITEMS.RCS],      # Blimbo Line 04
    level_changer.LEVEL_ID.INSIDE_TRAIN_TRASCO:    [ApIds.CLUSTER_ITEMS.RCS],      # Blimbo Line 02
    level_changer.LEVEL_ID.TIME_TRAVEL:            [ApIds.CLUSTER_ITEMS.RCS],      # Time Travel Train
    level_changer.LEVEL_ID.INSIDE_TRAIN_CITY:      [ApIds.CLUSTER_ITEMS.RCS],      # Blimbo Line 01
    level_changer.LEVEL_ID.BRAZIL:                 [ApIds.CLUSTER_ITEMS.RCS],      # The Pão de Açucar
    level_changer.LEVEL_ID.INSIDE_BRAZIL_TRAIN:    [ApIds.CLUSTER_ITEMS.RCS],      # BRAZIL

    # Beenie HQ Cluster
    level_changer.LEVEL_ID.FISH_INSIDES:           [ApIds.CLUSTER_ITEMS.HQ,        # Fish Vore
                                                    ApIds.CLUSTER_ITEMS.DESERT],      
    level_changer.LEVEL_ID.EVIL_FACTORY:           [ApIds.CLUSTER_ITEMS.HQ],       # Beenie HQ
    level_changer.LEVEL_ID.TRAIN_STATION:          [ApIds.CLUSTER_ITEMS.HQ],       # Underground Metro
    level_changer.LEVEL_ID.FIELDS:                 [ApIds.CLUSTER_ITEMS.HQ],       # Fields
    level_changer.LEVEL_ID.HOWTH:                  [ApIds.CLUSTER_ITEMS.HQ],       # Howth

    # Beenie Factory Cluster
    level_changer.LEVEL_ID.LONG_OFFICE:            [ApIds.CLUSTER_ITEMS.FACTORY],  # Goo Office
    level_changer.LEVEL_ID.BEENIE_FACTORY:         [ApIds.CLUSTER_ITEMS.FACTORY],  # Beenie Factory
    level_changer.LEVEL_ID.BEENIE_FACTORY_P2:      [ApIds.CLUSTER_ITEMS.FACTORY],  # The Proccess
    level_changer.LEVEL_ID.BEENIE_JESUS:           [ApIds.CLUSTER_ITEMS.FACTORY],  # Beenies Ascension
    level_changer.LEVEL_ID.INSIDE_THE_MACHINE:     [ApIds.CLUSTER_ITEMS.FACTORY],  # THE MACHINE
    level_changer.LEVEL_ID.PATRICKS_SECRET_PLACE:  [ApIds.CLUSTER_ITEMS.FACTORY],  # Patrick's Secret Place

    # Blimbo Village Cluster
    level_changer.LEVEL_ID.CRICKET_PITCH:          [ApIds.CLUSTER_ITEMS.VILLAGE],  # Cricket
    level_changer.LEVEL_ID.BLIMBO_VILLAGE:         [ApIds.CLUSTER_ITEMS.VILLAGE],  # Blimbo Village
    level_changer.LEVEL_ID.DRIVING_BEGIN:          [ApIds.CLUSTER_ITEMS.VILLAGE],  # Driving Test
    level_changer.LEVEL_ID.GARDEN_TABLE:           [ApIds.CLUSTER_ITEMS.VILLAGE],  # Garden World
    level_changer.LEVEL_ID.CAVE:                   [ApIds.CLUSTER_ITEMS.VILLAGE],  # Billdal Mines
    level_changer.LEVEL_ID.BLIMBO_FOREST:          [ApIds.CLUSTER_ITEMS.VILLAGE],  # the forest
    level_changer.LEVEL_ID.PETROL_STATION:         [ApIds.CLUSTER_ITEMS.VILLAGE],  # Petrol Station
    level_changer.LEVEL_ID.MIKKBARGE:              [ApIds.CLUSTER_ITEMS.VILLAGE],  # Mikk Barge

    # Trasco Carpark Cluster
    level_changer.LEVEL_ID.PARKING_LOT:            [ApIds.CLUSTER_ITEMS.TRASCO],   # Trasco Carpark
    level_changer.LEVEL_ID.TRASCO_ENTRANCE:        [ApIds.CLUSTER_ITEMS.TRASCO],   # Trasco
    level_changer.LEVEL_ID.FRIDGE_WORLD:           [ApIds.CLUSTER_ITEMS.TRASCO],   # FRIDGE WORLD

    # Blimbo City Cluster
    level_changer.LEVEL_ID.BLIMBO_CITY:            [ApIds.CLUSTER_ITEMS.CITY],     # Blimbo City
    level_changer.LEVEL_ID.WAITING_ROOM:           [ApIds.CLUSTER_ITEMS.CITY],     # PURGATORY
    level_changer.LEVEL_ID.RBMK:                   [ApIds.CLUSTER_ITEMS.CITY],     # BLMB Reactor Core
    level_changer.LEVEL_ID.PUB:                    [ApIds.CLUSTER_ITEMS.CITY],     # Pub
    level_changer.LEVEL_ID.WAITING_ROOM_DEMO:      [ApIds.CLUSTER_ITEMS.CITY],     # Waiting Room
    level_changer.LEVEL_ID.OLD_BUILDING:           [ApIds.CLUSTER_ITEMS.CITY],     # The Forklift Problem

    # Canyon Cluster
    level_changer.LEVEL_ID.GULLY:                  [ApIds.CLUSTER_ITEMS.CANYON],   # Gully
    level_changer.LEVEL_ID.CANYON:                 [ApIds.CLUSTER_ITEMS.CANYON],   # Canyon
    level_changer.LEVEL_ID.PHARMACY:               [ApIds.CLUSTER_ITEMS.CANYON],   # Pharmacy
    level_changer.LEVEL_ID.CREDITS_LEVEL:          [ApIds.CLUSTER_ITEMS.CANYON],   # Credits
    level_changer.LEVEL_ID.ORB_ENDING:             [ApIds.CLUSTER_ITEMS.CANYON],   # Chamber
    level_changer.LEVEL_ID.SERVER_ROOM:            [ApIds.CLUSTER_ITEMS.CANYON],   # HYPERCENTER
    level_changer.LEVEL_ID.BEENIE_BRANCH:          [ApIds.CLUSTER_ITEMS.CANYON],   # Beenie Branch
    level_changer.LEVEL_ID.OUTSIDE_SERVER_CENTER:  [ApIds.CLUSTER_ITEMS.CANYON],   # Hypercube Datacenter
    level_changer.LEVEL_ID.FINALE_TRANSITION:      [ApIds.CLUSTER_ITEMS.CANYON],   # Finale stuff
    level_changer.LEVEL_ID.HYPERCUBE_TREE_ENDING:  [ApIds.CLUSTER_ITEMS.CANYON],   # Lugh Ending stuff
    level_changer.LEVEL_ID.WHEAT_FIELD:            [ApIds.CLUSTER_ITEMS.CANYON],   # Wheat Field

    # Municipal Wastes Cluster
    level_changer.LEVEL_ID.DESERT_CONNECTION:      [ApIds.CLUSTER_ITEMS.WASTES],   # Municipal Wastes
    level_changer.LEVEL_ID.PLIMBOS_MIND:           [ApIds.CLUSTER_ITEMS.WASTES],   # Plimbo's Mind

    # Desert Cluster
    level_changer.LEVEL_ID.DESERT:                 [ApIds.CLUSTER_ITEMS.DESERT],   # The Desert
    level_changer.LEVEL_ID.SALMON_OF_KNOWLEDGE:    [ApIds.CLUSTER_ITEMS.DESERT],   # The Well of Knowledge
    level_changer.LEVEL_ID.DRY_ZONE:               [ApIds.CLUSTER_ITEMS.DESERT],   # Dry Zone
    level_changer.LEVEL_ID.CLIFFS_OF_NOWHER:       [ApIds.CLUSTER_ITEMS.DESERT],   # Cliffs of Nowher
}

static func get_required_for_level(level_id: level_changer.LEVEL_ID) -> Array:
    return CLUSTER_REQUIREMENTS.get(level_id, [])

# Any one of the level's clusters unlocks it. [] means it's always open.
static func is_locked(level_id: level_changer.LEVEL_ID) -> bool:
    var clusters := get_required_for_level(level_id)
    if clusters.is_empty():
        return false
    for cluster_id in clusters:
        if FuniApClient.has_cluster_item(cluster_id):
            return false
    return true

static func locked_message(level_id: level_changer.LEVEL_ID, connected: bool) -> String:
    var header := "[color=#EE0000]This area is currently locked![/color]"
    if not connected:
        return header + " Connect to Archipelago first."
    if not is_locked(level_id):
        return header
    return header + " You need: " + required_cluster_names(level_id) + "."

static func required_cluster_names(level_id: level_changer.LEVEL_ID) -> String:
    var names: PackedStringArray = []
    for cluster_id in get_required_for_level(level_id):
        names.append(ApIds.CLUSTER_NAMES.get(cluster_id, "Cluster %d" % cluster_id))
    return " or ".join(names)
