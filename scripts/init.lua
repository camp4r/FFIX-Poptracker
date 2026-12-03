-- Items
require("scripts.items_import")

-- Logic
require("scripts.logic.logic_main")

-- Maps
Tracker:AddMaps("maps/maps.json")

-- Locations
require("scripts.locations_import")

-- Layout
require("scripts.layouts_import")

-- AutoTracking for Poptracker
require("scripts.autotracking.archipelago")