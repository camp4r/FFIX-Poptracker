function has(code, amount)
    local count = Tracker:ProviderCountForCode(code)
    amount = tonumber(amount)
    if not amount then
        return count > 0
    else
        return count >= amount
    end
end

function get_count(code)
    local value = Tracker:ProviderCountForCode(code)
    if not value then
        return nil
    else
        return value
    end
end

function is_not_enabled(code)
    local obj = Tracker:FindObjectForCode(code)
    if not obj then
        return true
    else
        return obj.CurrentStage == 0
    end
end
