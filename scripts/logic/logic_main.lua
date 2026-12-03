require("scripts.logic.logic_helper")
require("scripts.logic.logic_key_items")
require("scripts.logic.logic_party_members")

local CHOCO_IS_AWAKENED = false

-- Checks progressive chocobo count and if awaken_chocobo is set
function has_chocobo(tier)
    if tier == nil then tier = 1 end
    if not has("progressive_chocobo", tier) then
        return false
    end
    return CHOCO_IS_AWAKENED
end

function has_reef_or_ocean()
    return has_chocobo(2) or has("blue_narciss")
end

function has_mountain_or_air()
    return has_chocobo(3) or has_airship()
end

function has_ocean_or_air()
    return has_chocobo(4) or has("blue_narciss") or has_airship()
end

function has_sky_or_air()
    return has_chocobo(5) or has_airship()
end


local COASTAL_SUBCONTINENTS = {
    "Tuhanda Shores", "Eesistern Coast",
    "Gegalrich Shores", "Dyshnose Shores", "Banyano Shores",
    "Shengalasta Shores", "Falstead Coast", "Commure Shores",
    "Quelmiera Shores", "Ryuki Shores",
    "Palmnell Island", "Lanar Island", "Everlang Island"
}

local AIRSHIP_LANDING_ZONES = {
    "Eunorus Plains", "King Ed Plains", "Bohden Heights", "Nolrich Heights",
    "Gunitas Basin", "Alexandria Plateau", "Bentini Heights", "Daines-Horse Basin",
    "Poppo Heights", "Vube Desert",
    "Donna Plains", "Pualei Plains", "Lucid Plains", "Kiera Desert",
    "Triquai Plains", "Cazedil Plains",
    "Blairsurpass Plains", "Seaways Canyon", "Hadris Basin", "Gusty Valley",
    "Gulug Mountains", "Fire Shrine Area", "Shimmering Island",
    "Palmnell Island", "Lanar Island", "Sacrobless Island"
}

-- Every region inside a cluster is freely reachable from any other region in the same cluster
local FREE_WALK_CLUSTERS = {
    -- Mist Continent Clusters
    { "Eunorus Plains", "Tuhanda Shores", "Lachenta Wetlands", "King Ed Plains" },
    { "Vube Desert", "Eesistern Coast", "Daines-Horse Basin" },
    { "Gunitas Basin", "Melda Plains" },

    -- Outer Continent Clusters
    { "Donna Plains", "Gegalrich Shores", "Magdalene Forest", "Dyshnose Shores" },
    { "Lucid Plains", "Banyano Shores" },
    { "Kiera Desert", "Shengalasta Shores", "Falstead Coast", "Triquai Plains" },
    { "Commure Shores", "Cazedil Plains" },

    -- Forgotten Continent Clusters
    { "Seaways Canyon", "Blairsurpass Plains" },

    -- Lost Continent Clusters
    { "Gulug Mountains", "Quelmiera Shores", "Ryuki Shores" }

}

-- Only edges that require an item, vehicle, or Chocobo tier
local BARRIER_EDGES = {
    -- Mist Continent Mountain / Air / Item Barriers
    { "Eunorus Plains", "Poppo Heights", has_mountain_or_air },
    { "Eunorus Plains", "Lindblum Plateau", has_mountain_or_air },
    { "Eunorus Plains", "Bentini Heights", has_mountain_or_air },
    { "Eunorus Plains", "Nolrich Heights", has_mountain_or_air },
    { "Eunorus Plains", "Daines-Horse Basin", function() return has_mountain_or_air() or has("gizamaluke_bell") end },
    { "Eunorus Plains", "Bohden Heights", has_mountain_or_air },
    { "Eunorus Plains", "Gunitas Basin", has_mountain_or_air },
    { "Eunorus Plains", "Zamo Basin", has_mountain_or_air },
    { "Eunorus Plains", "Alexandria Plateau", has_mountain_or_air },

    -- Fossil Roo Tunnel (Mist <-> Outer)
    { "Eunorus Plains", "Fossil Roo", function() return has("continental_gate_key") end },
    { "Fossil Roo", "Donna Plains", function() return has("continental_gate_key") end },

    -- Outer Continent Barriers
    { "Donna Plains", "Pualei Plains", function() return has("conde_petie_pass") or has_mountain_or_air() end },
    { "Donna Plains", "Lucid Plains", function() return has("conde_petie_pass") or has_airship() end },
    { "Donna Plains", "Kiera Desert", has_mountain_or_air },
    { "Shengalasta Shores", "Commure Shores", has_reef_or_ocean },

    -- Forgotten Continent Barriers
    { "Seaways Canyon", "Hadris Basin", has_mountain_or_air },
    { "Seaways Canyon", "Gusty Valley", has_mountain_or_air },

    -- Lost Continent Barriers
    { "Ryuki Shores", "Fire Shrine Area", has_mountain_or_air }
}


local function build_graph()
    local graph = {}
    local function add_edge(a, b, fn)
        graph[a] = graph[a] or {}
        table.insert(graph[a], { target = b, rule = fn })
    end

    -- Star-connect all free-walk clusters around cluster[1]
    for _, cluster in ipairs(FREE_WALK_CLUSTERS) do
        local hub = cluster[1]
        for i = 2, #cluster do
            add_edge(hub, cluster[i], nil)
            add_edge(cluster[i], hub, nil)
        end
    end

    -- Add gated barrier edges using edge[1], edge[2], edge[3]
    for _, edge in ipairs(BARRIER_EDGES) do
        add_edge(edge[1], edge[2], edge[3])
        add_edge(edge[2], edge[1], edge[3])
    end

    -- Coastal sea travel
    for _, coast in ipairs(COASTAL_SUBCONTINENTS) do
        add_edge(coast, "Open Ocean", has_ocean_or_air)
        add_edge("Open Ocean", coast, has_ocean_or_air)
    end

    -- Airship / Sky travel
    for _, zone in ipairs(AIRSHIP_LANDING_ZONES) do
        add_edge(zone, "Sky and Airship Travel", has_sky_or_air)
        add_edge("Sky and Airship Travel", zone, nil)
    end

    return graph
end


local GRAPH = build_graph()

local REACHABLE_CACHE = nil

-- Invalidates the reachability cache whenever any item, chocobo tier, or setting changes
local function invalidate_reach_cache()
    REACHABLE_CACHE = nil
end

-- Watch all items/settings ("*") so any toggle or pickup clears the cache immediately
ScriptHost:AddWatchForCode("reach_cache_watcher", "*", invalidate_reach_cache)

local STARTING_ZONE_BY_STAGE = {
    [0] = "Eunorus Plains",    -- Stage 0: Mist Continent
    [1] = "Donna Plains",      -- Stage 1: Outer Continent
    [2] = "Seaways Canyon",    -- Stage 2: Forgotten Continent
    [3] = "Gulug Mountains",   -- Stage 3: Lost Continent
    [4] = "Palmnell Island"    -- Stage 4: Salvage Archipelago
}

local function traverse_graph(start_region)
    local visited = { [start_region] = true }
    local queue = { start_region }
    local head = 1

    while head <= #queue do
        local curr = queue[head]
        head = head + 1

        local edges = GRAPH[curr]
        if edges then
            for _, edge in ipairs(edges) do
                if not visited[edge.target] then
                    if edge.rule == nil or edge.rule() then
                        visited[edge.target] = true
                        table.insert(queue, edge.target)
                    end
                end
            end
        end
    end

    return visited
end

local function set_reachable()
    local start_region = "Eunorus Plains"
    local zone_obj = Tracker:FindObjectForCode("starting_zone")
    if zone_obj and zone_obj.CurrentStage ~= nil then
        start_region = STARTING_ZONE_BY_STAGE[zone_obj.CurrentStage] or "Eunorus Plains"
    end

    -- opt_awaken_chocobo ON (true / 1) = pre-awakened; OFF (false / 0) = must reach King Ed Plains
    CHOCO_IS_AWAKENED = has("choco_awakened")

    -- Pass 1: Traverse with initial Chocobo state
    local visited = traverse_graph(start_region)

    -- Pass 2: If Chocobo wasn't pre-awakened, awaken it once King Ed Plains (Chocobo's Forest) is reachable
    if not CHOCO_IS_AWAKENED and visited["King Ed Plains"] and has("progressive_chocobo", 1) then
        CHOCO_IS_AWAKENED = true
        visited = traverse_graph(start_region)
    end

    return visited
end

local function can_reach(target_region)
    if REACHABLE_CACHE == nil then
        REACHABLE_CACHE = set_reachable()
    end
    return REACHABLE_CACHE[target_region] == true
end

-- Maps named destinations/gates to a function or requirement list
local ACCESS_RULES = {
    -- Mist Continent Towns & Dungeons
    ["alexandria"]              = function(disc) return can_reach("Alexandria Plateau") and has("progressive_alexandria_pass", tonumber(disc) or 1) end,
    ["evil_forest"]             = function() return can_reach("Gunitas Basin") and has("evil_forest_pass") end,
    ["ice_cavern"]              = function() return can_reach("Gunitas Basin") and has("ice_cavern_pass") end,
    ["lindblum"]                = function(tier) return can_reach("Eunorus Plains") and has("progressive_lindblum_pass", tonumber(tier) or 1) end,
    ["pinnacle_rocks"]          = function() return can_reach("Lindblum Plateau") end,
    ["dali"]                    = function(tier) return can_reach("Nolrich Heights") and has("progressive_dali_pass", tonumber(tier) or 1) end,
    ["observatory_mountain"]    = function() return can_reach("Nolrich Heights") end,
    ["treno"]                   = function(tier) return can_reach("Bentini Heights") and has("progressive_treno_crest", tonumber(tier) or 1) end,
    ["gizamaluke"]              = function() return can_reach("Eunorus Plains") and has("gizamaluke_bell") end,
    ["burmecia"]                = function() return (can_reach("Daines-Horse Basin") or (can_reach("Eunorus Plains") and has("gizamaluke_bell"))) and has("protection_bell") end,
    ["cleyra"]                  = function() return (can_reach("Vube Desert") and has("cleyra_pass")) end,
    ["fossil_roo"]              = function() return (can_reach("Eunorus Plains") or can_reach("Donna Plains")) and has("continental_gate_key") end,
    ["quans_cave"]              = function() return can_reach("Bentini Heights") end,

    -- Continental Gates
    ["summit_station"]          = function() return can_reach("Nolrich Heights") and has("continental_gate_key") end,
    ["treno_arch"]              = function() return can_reach("Zamo Basin") end,
    ["bohden_arch"]             = function() return can_reach("King Ed Plains") end,
    ["melda_arch"]              = function() return can_reach("Gunitas Basin") end,
    ["burmecian_arch"]          = function() return can_reach("Daines-Horse Basin") end,

    -- Outer Continent Towns & Dungeons
    ["conde_petie"]             = function() return can_reach("Donna Plains") and has("conde_petie_pass") end,
    ["bmv"]                     = function(tier) return can_reach("Magdalene Forest") and has("progressive_black_mage_pass", tonumber(tier) or 1) end,
    ["madain_sari"]             = function() return can_reach("Lucid Plains") and has("madain_sari_pass") end,
    ["iifa_tree"]               = function() return can_reach("Pualei Plains") and has("iifa_tree_spores") end,
    ["desert_palace"]           = function() return can_reach("Kiera Desert") and has("desert_palace_key") and (has_desert_palace_member) end,
    ["earth_shrine"]            = function() return can_reach("Triquai Plains") and has("earth_mirror") end,

    -- Forgotten, Lost, Salvage & Endgame
    ["oeilvert"]                = function() return can_reach("Seaways Canyon") and has("gulug_stone") end,
    ["ipsen"]                   = function() return can_reach("Hadris Basin") and has("ipsen_mirror") end,
    ["esto_gaza"]               = function() return can_reach("Gulug Mountains") and has("esto_gaza_pass") end,
    ["mount_gulug"]             = function() return can_reach("Gulug Mountains") and has("esto_gaza_pass") and has("gulug_crest") end,
    ["daguerreo"]               = function() return can_reach("Sacrobless Island") and has("daguerreo_token") end,
    ["terra"]                   = function() return can_reach("Shimmering Island") and has("shimmering_pearl") and has_sky_or_air() and has_party(2) end,
    ["memoria"]                 = function() return can_reach("Sky and Airship Travel") and has_all_mirrors() and has("memoria_shard") and (has_invincible() or has_chocobo(5)) end,

    -- Qu's Marsh
    ["marsh"]                   =  function() return can_reach("Lachenta Wetlands") or can_reach("Donna Plains") or can_reach("Blairsurpass Plains") or can_reach("Lanar Island") end,
}

function has_access(...)
    local args = { ... }
    if #args == 0 then return true end

    local i = 1
    while i <= #args do
        local token = args[i]
        local rule = ACCESS_RULES[token]

        if type(rule) == "function" then
            -- Pass next argument if it's a numeric tier (e.g., "alexandria|2")
            local next_arg = args[i + 1]
            if next_arg and tonumber(next_arg) then
                if not rule(tonumber(next_arg)) then return false end
                i = i + 2
            else
                if not rule() then return false end
                i = i + 1
            end
        elseif GRAPH and GRAPH[token] then
            -- Direct sub-continent check (e.g., "$access|King Ed Plains")
            if not can_reach(token) then return false end
            i = i + 1
        else
            print("[Logic Warning] Unknown access token: " .. tostring(token))
            return false
        end
    end

    return true
end
