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
    return has("progressive_stellazzio", amount)
end

function has_all_mirrors()
    return has("earth_mirror") and has("fire_mirror") and has("water_mirror") and has("wind_mirror")
end

function moguta_rewards()
    local reward_ids = {
        "119706008", "219706008", "319706008",
        "419706008", "519706008", "619706008",
    }
    local cleared = 0

    for _, id in ipairs(reward_ids) do
        if is_cleared(id) then
            cleared = cleared + 1
        end
    end
    return cleared < get_count("kupo_nut")
end

function mognet_progression(tier)

    local mognet_ids = {
        "19764004", "22057004", "21504015",
        "19662006", "21801019", "21456007"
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

function chocograph_progression()

    local chocograph_ids = {
        "99000001", "99000002", "99000003", "99000004",
        "99000005", "99000006", "99000007", "99000008",
        "99000009", "99000010", "99000011", "99000012",
        "99000013", "99000014", "99000015", "99000016",
        "99000017", "99000018", "99000019", "99000020",
        "99000021", "99000022", "99000023", "99000024"
    }

    for _, id in ipairs(chocograph_ids) do
        if not is_cleared(id) then return false end
    end
    return true
end

function dead_pepper_progression()
    
    local dead_pepper_ids = {
        "99000101", "99000102", "99000103", "99000104",
        "99000105", "99000106", "99000107", "99000108"
    }

    for _, id in ipairs(dead_pepper_ids) do
        if not is_cleared(id) then return false end
    end
    return true
end