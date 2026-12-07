SLOT_DATA_SETTINGS = {
    ["goal"]                        = "goal",
    ["starting_zone"]               = "starting_zone",
    ["randomize_chests"]            = "randomize_chests",
    ["randomize_hidden_chests"]     = "randomize_hidden_chests",
    ["randomize_items"]             = "randomize_items",
    ["randomize_gil_rewards"]       = "randomize_gil_rewards",
    ["randomize_card_pickups"]      = "randomize_card_pickups",
    ["shop_sanity"]                 = "shop_sanity",
    ["card_sanity"]                 = "card_sanity",
    ["boss_sanity"]                 = "boss_sanity",
    ["superboss_checks"]            = "superboss_checks",
    ["excalibur_ii_side_quest"]     = "excalibur_ii_side_quest",
    ["mognet_side_quest"]           = "mognet_side_quest",
    ["jump_rope_side_quest"]        = "jump_rope_side_quest",
    ["stiltzkin_side_quest"]        = "stiltzkin_side_quest",
    ["hippaul_racing_side_quest"]   = "hippaul_racing_side_quest",
    ["excalibur_side_quest"]        = "excalibur_side_quest",
    ["chocobo_side_quest"]          = "chocobo_side_quest",
    ["protect_ring_side_quest"]     = "protect_ring_side_quest",
    ["frog_catching_side_quest"]    = "frog_catching_side_quest",
    ["stellazzio_side_quest"]       = "stellazzio_side_quest",
    ["card_tournament_side_quest"]  = "card_tournament_side_quest",
    ["rank_s_side_quest"]           = "rank_s_side_quest",
    ["coffee_side_quest"]           = "coffee_side_quest"
    }

    function set_settings(slot_data)
        -- Sync YAML settings from slot_data 
        if type(slot_data) == "table" then
            for slot_key, item_code in pairs(SLOT_DATA_SETTINGS) do
                local val = slot_data[slot_key]
                local obj = Tracker:FindObjectForCode(item_code)
                if obj and val ~= nil then
                    if obj.Type == "progressive" then
                        -- For multi-stage options like starting_zone or goal (0-based stage index)
                        if type(val) == "number" then
                            obj.CurrentStage = val
                        end
                    elseif obj.Type == "consumable" then
                        if type(val) == "number" then
                            obj.AcquiredCount = val
                        end
                    else
                        -- Standard boolean/number/string toggle
                        if type(val) == "boolean" then
                            obj.Active = val
                        elseif type(val) == "number" then
                            obj.Active = (val ~= 0)
                        elseif type(val) == "string" then
                            local lower = val:lower()
                            obj.Active = (lower ~= "false" and lower ~= "off" and lower ~= "none" and lower ~= "0")
                        end
                    end
                end
            end
        end
    end