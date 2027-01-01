require("scripts.autotracking.item_mapping")
require("scripts.autotracking.location_mapping")
require("scripts.autotracking.card_handler")
require("scripts.autotracking.auto_tabbing")
require("scripts.autotracking.settings")
require("scripts.autotracking.shop_handler")

CUR_INDEX = -1
--SLOT_DATA = nil

SLOT_DATA = {}


local function dump_table(o, indent)
    indent = indent or ""
    if type(o) == "table" then
        local s = "{\n"
        for k, v in pairs(o) do
            s = s .. indent .. "  [" .. tostring(k) .. "] = " .. dump_table(v, indent .. "  ") .. ",\n"
        end
        return s .. indent .. "}"
    else
        return tostring(o)
    end
end

local function unwrap_items(entry)
    if type(entry) ~= "table" then return {} end
    if type(entry[1]) == "table" then
        return entry
    end
    if type(entry[1]) == "string" then
        return { entry }
    end
    return {}
end

local function unwrap_locations(entry)
    if type(entry) == "string" then
        return { entry }
    elseif type(entry) == "table" then
        local paths = {}
        for _, v in ipairs(entry) do
            if type(v) == "string" then
                table.insert(paths, v)
            elseif type(v) == "table" and type(v[1]) == "string" then
                table.insert(paths, v[1])
            end
        end
        return paths
    end
    return {}
end

local function update_hints(hints)
    if type(hints) ~= "table" then return end

    for _, hint in ipairs(hints) do
        if hint.finding_player == Archipelago.PlayerNumber and hint.location then
            -- 1. Handle Card Sanity progressive item stages
            if CARD_LOCATION_MAPPING and CARD_LOCATION_MAPPING[hint.location] then
                local obj = Tracker:FindObjectForCode(CARD_LOCATION_MAPPING[hint.location])
                if obj then
                    if hint.found then
                        obj.CurrentStage = 3 -- Collected
                    elseif obj.CurrentStage < 3 then
                        if hint.item_flags and (hint.item_flags & 1) ~= 0 then
                            obj.CurrentStage = 2 -- Progression hint (Gold)
                        else
                            obj.CurrentStage = 1 -- Useful / Filler hint (Blue)
                        end
                    end
                end
            end
            -- 2. Handle standard map location highlights
            local paths = unwrap_locations(LOCATION_MAPPING[hint.location])
            for _, path in ipairs(paths) do
                if path and path ~= "" then
                    local obj = Tracker:FindObjectForCode(path)
                    if obj and obj.Highlight ~= nil then
                        if hint.found then
                            obj.Highlight = Highlight.None
                        elseif hint.item_flags and (hint.item_flags & 4) ~= 0 then
                            obj.Highlight = Highlight.Avoid
                        elseif hint.item_flags and (hint.item_flags & 1) ~= 0 then
                            obj.Highlight = Highlight.Priority
                        else
                            obj.Highlight = Highlight.Unspecified
                        end
                    end
                end
            end
        end
    end
end

function onClear(slot_data)
    CUR_INDEX = -1

    for _, raw in pairs(ITEM_MAPPING) do
        for _, v in ipairs(unwrap_items(raw)) do
            local code, item_type = v[1], v[2]
            if code and code ~= "" then
                local obj = Tracker:FindObjectForCode(code)
                if obj then
                    if item_type == "toggle" then
                        obj.Active = false
                    elseif item_type == "consumable" then
                        obj.AcquiredCount = 0
                    elseif item_type == "progressive" then
                        obj.CurrentStage = 0
                    end
                end
            end
        end
    end

    for _, raw in pairs(LOCATION_MAPPING) do
        for _, path in ipairs(unwrap_locations(raw)) do
            if path and path ~= "" then
                local obj = Tracker:FindObjectForCode(path)
                if obj and obj.ChestCount ~= nil then
                    obj.AvailableChestCount = obj.ChestCount
                end
            end
        end
    end

    TEAM_NUMBER = Archipelago.TeamNumber
    PLAYER_NUMBER = Archipelago.PlayerNumber

    if PLAYER_NUMBER > -1 then
        HINT_KEY = "_read_hints_" .. TEAM_NUMBER .. "_" .. PLAYER_NUMBER
        Archipelago:SetNotify({ HINT_KEY })
        Archipelago:Get({ HINT_KEY })
    end

    print("=== AP CONNECTED ===")
    print("PlayerNumber: " .. tostring(PLAYER_NUMBER))
    print("TeamNumber: " .. tostring(TEAM_NUMBER))
    print("CheckedLocations count: " .. tostring(#Archipelago.CheckedLocations))
    print("MissingLocations count: " .. tostring(#Archipelago.MissingLocations))
    print("=== SLOT DATA ===")
    print(dump_table(slot_data))

    CURRENT_MAP_KEY = "ff9_map_" .. TEAM_NUMBER .. "_" .. PLAYER_NUMBER
    Archipelago:SetNotify({ CURRENT_MAP_KEY })
    Archipelago:Get({ CURRENT_MAP_KEY })

    set_settings(slot_data)
    reset_cards()
end


function onItem(index, item_id, item_name, player_number)
    if index <= CUR_INDEX then return end
    CUR_INDEX = index

    for _, v in ipairs(unwrap_items(ITEM_MAPPING[item_id])) do
        local code, item_type = v[1], v[2]
        if code and code ~= "" then
            local obj = Tracker:FindObjectForCode(code)
            if obj then
                if item_type == "toggle" then
                    obj.Active = true
                elseif item_type == "progressive" then
                    obj.CurrentStage = obj.CurrentStage + 1
                elseif item_type == "consumable" then
                    obj.AcquiredCount = obj.AcquiredCount + (obj.Increment or 1)
                end
            end
        end
    end
end

function onLocation(location_id, location_name)
    for _, path in ipairs(unwrap_locations(LOCATION_MAPPING[location_id])) do
        if path and path ~= "" then
            local obj = Tracker:FindObjectForCode(path)
            if obj and obj.AvailableChestCount ~= nil and obj.AvailableChestCount > 0 then
                obj.AvailableChestCount = obj.AvailableChestCount - 1
            end
        end
    end

    card_collected(location_id)
end


function onNotify(key, value, old_value)
    print(string.format("[DataStorageUpdate] Key: %s | New: %s | Old: %s", tostring(key), dump_table(value), dump_table(old_value)))
    if key == HINT_KEY then
        update_hints(value)
    elseif key == CURRENT_MAP_KEY then
        auto_tab(value)
    end
end

function onNotifyLaunch(key, value)
    print(string.format("[Retrieved] Key: %s | Value: %s", tostring(key), dump_table(value)))
    if value == nil then return end
    if key == HINT_KEY then
        update_hints(value)
    elseif key == CURRENT_MAP_KEY then
        auto_tab(value)
    end
end

Archipelago:AddClearHandler("clear handler", onClear)
Archipelago:AddItemHandler("item handler", onItem)
Archipelago:AddLocationHandler("location handler", onLocation)
Archipelago:AddSetReplyHandler("notify handler", onNotify)
Archipelago:AddRetrievedHandler("notify launch handler", onNotifyLaunch)