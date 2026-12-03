require("scripts.logic.logic_helper")

-- Chocobo counter thresholds (1=Field, 2=Reef, 3=Mountain, 4=Ocean, 5=Sky)
function has_reef_chocobo()
    return has("progressive_chocobo", 2)
end

function has_mountain_chocobo()
    return has("progressive_chocobo", 3)
end

function has_ocean_chocobo()
    return has("progressive_chocobo", 4)
end

function has_sky_chocobo()
    return has("progressive_chocobo", 5)
end

function has_all_mirrors()
    return has("earth_mirror") and has("fire_mirror") and has("wind_mirror") and has("water_mirror")
end

function has_airship()
    return has("progressive_airship")
end

function has_invincible()
    return has("progressive_airship", 2)
end

function has_blue_narciss()
    return has("blue_narciss")
end

function has_stellazzio(amount)
    return has("stellazzio", amount)
end