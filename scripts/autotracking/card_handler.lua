require("autotracking.card_mapping")

function reset_cards()
    if not CARD_LOCATION_MAPPING then return end
    for _, card_code in pairs(CARD_LOCATION_MAPPING) do
        local obj = Tracker:FindObjectForCode(card_code)
        if obj then
            obj.CurrentStage = 0 -- Stage 0: Uncollected (greyed out)
        end
    end
end

function card_collected(location_id)
    if not CARD_LOCATION_MAPPING or not CARD_LOCATION_MAPPING[location_id] then return end
    local obj = Tracker:FindObjectForCode(CARD_LOCATION_MAPPING[location_id])
    if obj then
        obj.CurrentStage = 3 -- Stage 3: Collected (full color)
    end
end