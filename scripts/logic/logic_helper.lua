function has(code, amount)
    local count = Tracker:ProviderCountForCode(code)
    amount = tonumber(amount)
    if not amount then
        return count > 0
    else
        return count >= amount
    end
end

function get(code)
    local value = Tracker:ProviderCountForCode(code)
    if not value then
        return nil
    else
        return value
    end
end
