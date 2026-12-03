require("scripts.logic.logic_helper")

local CACHED_MEMBERS = 0

function has_party(amount)
    if tonumber(amount) <= CACHED_MEMBERS then return true end
    local current_members = 1
    if has_vivi() then
        current_members = current_members + 1
    end
    if has_garnet() then
        current_members = current_members + 1
    end
    if has_steiner() then
        current_members = current_members + 1
    end
    if has_freya() then
        current_members = current_members + 1
    end
    if has_quina() then
        current_members = current_members + 1
    end
    if has_eiko() then
        current_members = current_members + 1
    end
    if has_amarant() then
        current_members = current_members + 1
    end
    if has_cinna() then
        current_members = current_members + 1
    end
    if has_marcus() then
        current_members = current_members + 1
    end
    if has_blank() then
        current_members = current_members + 1
    end
    if has_beatrix() then
        current_members = current_members + 1
    end
    CACHED_MEMBERS = current_members
    return tonumber(amount) <= current_members
end

function has_desert_palace_member()
    return has_vivi() or has_steiner() or has_freya() or has_eiko()
end

function has_vivi()
    return has("unlock_vivi")
end

function has_garnet()
    return has("unlock_garnet")
end

function has_steiner()
    return has("unlock_steiner")
end

function has_freya()
    return has("unlock_freya")
end

function has_quina()
    return has("unlock_quina")
end

function has_eiko()
    return has("unlock_eiko")
end

function has_amarant()
    return has("unlock_amarant")
end

function has_cinna()
    return has("unlock_cinna")
end

function has_marcus()
    return has("unlock_marcus")
end

function has_blank()
    return has("unlock_blank")
end

function has_beatrix()
    return has("unlock_beatrix")
end