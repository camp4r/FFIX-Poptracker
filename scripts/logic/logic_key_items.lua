require("scripts.logic.logic_helper")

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

function has_all_mirrors()
    return has("earth_mirror") and has("fire_mirror") and has("water_mirror") and has("wind_mirror")
end

function mognet_progression(tier)

    local mognet_ids = {
        "19764004", "22057004", "21504015", "19662006", "21801019", "21456007"
    }

    tier = tonumber(tier)

    for i, id in ipairs(mognet_ids) do
        if not is_cleared(id) then return false end
        if i == tier then return true end
    end
end

function stiltzkin_progression()

    local stiltzkin_ids = {
        "20865010", "120865010", "220865010",
        "121456012", "221456012", "321456012",
        "19764009", "119764009", "219764009",
        "20106016", "120106016", "220106016",
        "20553012", "120553012", "220553012",
        "20418013", "120418013", "220418013",
        "21259013", "121259013", "221259013",
        "21655013", "121655013", "221655013"
    }

    for _, id in ipairs(stiltzkin_ids) do
        if not is_cleared(id) then return false end
    end
    return true
end