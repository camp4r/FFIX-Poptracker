local SHOP_SETTING_CODE = "shop_sanity"
local CLEAR_BTN_CODE = "clear_shops"

local function is_shop_path(path)
    return path:find("/Slot ") ~= nil
end

local function clear_accessible_shops()
    if not LOCATION_MAPPING then return end

    Tracker.BulkUpdate = true
    for _, paths in pairs(LOCATION_MAPPING) do
        local path_list = type(paths) == "table" and paths or { paths }
        for _, path in ipairs(path_list) do
            if type(path) == "string" and path ~= "" and is_shop_path(path) then
                local section = Tracker:FindObjectForCode(path)
                if section and section.AvailableChestCount ~= nil and section.AvailableChestCount > 0 then
                    if section.AccessibilityLevel == AccessibilityLevel.Normal then
                        section.AvailableChestCount = 0
                    end
                end
            end
        end
    end
    Tracker.BulkUpdate = false
end

local function sync_shop_button_state()
    local btn = Tracker:FindObjectForCode(CLEAR_BTN_CODE)
    if not btn then return end

    local is_enabled = Tracker:ProviderCountForCode(SHOP_SETTING_CODE) > 0
    btn.CurrentStage = is_enabled and 1 or 0
end

ScriptHost:AddWatchForCode("shop_btn_visibility", SHOP_SETTING_CODE, sync_shop_button_state)

ScriptHost:AddWatchForCode("clear_shops_click", CLEAR_BTN_CODE, function()
    local btn = Tracker:FindObjectForCode(CLEAR_BTN_CODE)
    if not btn then return end

    local is_enabled = Tracker:ProviderCountForCode(SHOP_SETTING_CODE) > 0
    if not is_enabled then
        if btn.CurrentStage ~= 0 then
            btn.CurrentStage = 0
        end
        return
    end

    -- Left-click advances Stage 1 -> Stage 2
    if btn.CurrentStage == 2 then
        clear_accessible_shops()
        btn.CurrentStage = 1
    -- Right-click decrements Stage 1 -> Stage 0: snap back to Stage 1 without clearing
    elseif btn.CurrentStage == 0 then
        btn.CurrentStage = 1
    end
end)

sync_shop_button_state()