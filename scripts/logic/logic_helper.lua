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

-- Checks if location is cleared by id or path
function is_cleared(...)
    local value = { ... }
    if #value == 0 then return true end

    for _, target in ipairs(value) do
        local loc_id = tonumber(target)
        local paths = {}

        if loc_id and LOCATION_MAPPING and LOCATION_MAPPING[loc_id] then
            local mapped = LOCATION_MAPPING[loc_id]
            if type(mapped) == "table" then
                paths = mapped
            elseif type(mapped) == "string" then
                paths = { mapped }
            end
        else
            -- Fallback if a raw "@Path/To/Section" string was passed
            local full_path = tostring(target):sub(1, 1) == "@" and tostring(target) or ("@" .. tostring(target))
            paths = { full_path }
        end

        if #paths == 0 then
            return false
        end

        for _, path in ipairs(paths) do
            if path and path ~= "" then
                local section = Tracker:FindObjectForCode(path)
                if not section or section.AvailableChestCount == nil or section.AvailableChestCount > 0 then
                    return false
                end
            end
        end
    end

    return true
end

function check_goal()
   local goal = Tracker:FindObjectForCode("goal").CurrentStage
   if goal == 0 then return has_all_mirrors()
   else return is_cleared(79000211) and has_all_mirrors() end
end