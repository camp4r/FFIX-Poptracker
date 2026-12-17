require("scripts.logic.logic_helper")

function has_party(amount)
    amount = tonumber(amount)

    local party_members = {
        has_vivi(), has_garnet(), has_steiner(), has_freya(),
        has_quina(), has_eiko(), has_amarant(), has_cinna(),
        has_marcus(), has_blank(), has_beatrix()
    }

    local current_members = 1

    for _, member in pairs(party_members) do
        if member then current_members = current_members + 1 end
        if current_members >= amount then return true end
    end

    return amount <= current_members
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