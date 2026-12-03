-- Room to Tracker Map

-- Cities, Dungeons, Other
local mapArray = {
    {"Alexandria", 50, 167, 955, 955, 1200, 1250, 1800, 1866, 2001, 2054, 2400, 2458},
    {"Black Mage Village", 1450, 1464, 3050, 3059},
    {"Bran Bal", 2650, 2661},
    {"Cleyra", 1050, 1110, 1150, 1153},
    {"Conde Petie", 1500, 1509},
    {"Daguerreo", 2800, 2803},
    {"Dali", 350, 454, 500, 507},
    {"Esto Gaza", 2300, 2305},
    {"Lindblum", 550, 620, 1300, 1370, 2100, 2173},
    {"Madain Sari", 1600, 1609, 1700, 1707},
    {"Treno", 900, 930, 1900, 1917},
    {"Burmecia", 750, 768},
    {"Cleyra's Trunk", 1000, 1018},
    {"Desert Palace", 2200, 2222},
    {"Earth Shrine", 2552, 2554},
    {"Evil Forest", 200, 262},
    {"Fossil Roo", 1400, 1425},
    {"Gargan Roo", 950, 954, 956, 957},
    {"Gizamaluke's Grotto", 701, 707},
    {"Ice Cavern", 300, 312},
    {"Iifa Tree", 1650, 1663, 1750, 1759},
    {"Ipsen's Castle", 2500, 2513},
    {"Memoria", 2900, 2928},
    {"Mount Gulug", 2350, 2365},
    {"Mountain Path", 1550, 1557},
    {"Oeilvert", 2250, 2260},
    {"Pandemonium", 2700, 2720},
    {"Pinnacle Rocks", 1251, 1256},
    {"Terra", 2600, 2608},
    {"Chocobo", 2950, 2955},
    {"Continental Gates", 800, 856},
    {"Hilde Garde 3", 2850, 2853},
    {"Mognet Central", 3100, 3100},
    {"Observatory Mountain", 455, 457},
    {"Quan's Cave", 1950, 1953},
    {"Qu's Marsh", 650, 663},
    {"Ships", 2750, 2755}
}

local cities = {
  "Alexandria",
  "Black Mage Village",
  "Bran Bal",
  "Cleyra",
  "Conde Petie",
  "Daguerreo",
  "Dali",
  "Esto Gaza",
  "Lindblum",
  "Madain Sari",
  "Treno"
}

local dungeons = {
  "Burmecia",
  "Cleyra's Trunk",
  "Desert Palace",
  "Earth Shrine",
  "Evil Forest",
  "Fossil Roo",
  "Gargan Roo",
  "Gizamaluke's Grotto",
  "Ice Cavern",
  "Iifa Tree",
  "Ipsen's Castle",
  "Memoria",
  "Mount Gulug",
  "Mountain Path",
  "Oeilvert",
  "Pandemonium",
  "Pinnacle Rocks",
  "Terra"
}

local other = {
  "Chocobo",
  "Continental Gates",
  "Mognet Central",
  "Observatory Mountain",
  "Quan's Cave",
  "Qu's Marsh",
  "Ships"
}

local continentalGates = {
    "Summit Station",
    "S. Treno Arch",
    "S. Bohden Arch",
    "N. Burm. Arch",
    "N. Melda Arch"
}

local duplicateAlexandria = {
    {61, 62, 67},
    {100, 1850, 2050, 2450},
    {101, 1851, 2051},
    {102, 1852, 2052, 2451},
    {103, 1853, 2053, 2452},
    {105, 1854, 2453},
    {106, 1855, 2454},
    {107, 1856},
    {108, 1857},
    {109, 1858},
    {110, 1859},
    {111, 1860, 2455},
    {112, 1861},
    {113, 1862},
    {114, 1863},
    {115, 1865, 2456},
    {117, 1864, 2457},
    {1866, 2458},
    {150, 1213, 1803},
    {151, 1200, 1250, 2009},
    {153, 1214, 1806},
    {154, 1215, 1807},
    {155, 1216, 1808},
    {156, 1217, 1809},
    {157, 1218, 1810},
    {158, 1219, 1811},
    {159, 1220, 1812, 1815, 1816, 2404},
    {160, 1221, 1813, 2405},
    {161, 1222, 1814},
    {162, 1210, 1820, 2406},
    {167, 1226, 1822},
    {1802, 1207, 2001},
    {1223, 1206, 1225, 1801},
    {1224, 1821},
    {1227, 1824},
    {1817, 2400},
    {1818, 2401},
    {1819, 2402, 2403}
}

local duplicateLindblum = {
    {550, 1300, 2100},
    {551, 1301, 2101},
    {552, 1302, 2102},
    {553, 1303, 2103},
    {554, 1304, 2104},
    {555, 1305, 2105},
    {558, 1306, 2106},
    {559, 1307, 2107},
    {560, 1308, 2108},
    {562, 1309, 2109},
    {563, 1310, 2110},
    {564, 1311, 2111},
    {565, 1312, 2112},
    {566, 1313, 2113},
    {567, 1314, 2114},
    {600, 1350, 1356, 2150},
    {601, 1351, 2151},
    {602, 1352, 2152},
    {603, 1353, 2153},
    {604, 1354, 1461, 2154, 2173},
    {605, 1355, 2155},
    {607, 1357, 2157},
    {608, 1358, 2158},
    {609, 1359, 2159},
    {610, 1360, 2160},
    {611, 1361, 2161},
    {612, 1362, 2162},
    {613, 1363, 2163},
    {614, 1364, 2164, 2165},
    {615, 1365, 2166},
    {616, 1366, 2167},
    {617, 1367, 2168},
    {618, 1368, 2169},
    {619, 1369, 2170, 2172},
    {620, 1370, 2171}
}

local duplicateBlackMageVillage = {
    {1450, 3050},
    {1451, 3051},
    {1452, 3052},
    {1454, 3053},
    {1455, 3054},
    {1456, 3055},
    {1457, 3056},
    {1458, 3057},
    {1459, 3058},
    {1460, 3059}
}

local duplicateTreno = {
    {900, 1900},
    {901, 1901},
    {902, 1902},
    {903, 1903},
    {904, 1904},
    {905, 1905},
    {906, 1906},
    {907, 1907},
    {908, 1908},
    {909, 1909},
    {910, 1910, 1916, 1917}
}

local duplicateCleyrasTrunk = {
    {1015, 1016},
    {1017, 1018}
}

local duplicateCleyra = {
    {1050, 1100},
    {1051, 1101},
    {1052, 1102},
    {1053, 1103},
    {1054, 1104},
    {1055, 1105},
    {1056, 1106},
    {1057, 1107},
    {1058, 1108},
    {1059, 1109},
    {1100, 1060}
}


local duplicateMadainSari = {
    {1600, 1700},
    {1601, 1701},
    {1602, 1702},
    {1603, 1703},
    {1604, 1704},
    {1606, 1705},
    {1607, 1706},
    {1608, 1707}
}

local duplicateIifaTree = {
    {1650, 1757},
    {1651, 1758},
    {1652, 1759}
}

local duplicateIpsensCastle = {
    {2500, 2501},
    {2510, 2512}
}

local duplicateSummitStation = {
    {809, 812}
}

local duplicatePinnacleRocks = {
    {1256, 1255}
}

local duplicateEstoGaza = {
    {2301, 2302}
}

local function ranges_of(maps)
    local i = 0
    return function()
        i = i + 2
        if maps[i] ~= nil then
            return maps[i], maps[i + 1]
        end
    end
end

local function isValueInRange(maps, value)
    for a, b in ranges_of(maps) do
        if value >= a and value <= b then
            return true
        end
    end
    return false
end

local function getChildTab(value)
    for _, maps in ipairs(mapArray) do
        if isValueInRange(maps, value) then
            return maps[1]
        end
    end
    return nil
end

local function arrayContains(array, targetValue)
    for _, value in ipairs(array) do
        -- print(("Auto Comparing Values: %s || %s"):format(value, targetValue))
        if value == targetValue then
            return true
        end
    end
    return false
end

local function strContains(str, targetValue)
    return string.find(str, targetValue)
end

local function getTargetMap(duplicates, value)
    for _, maps in ipairs(duplicates) do
        if arrayContains(maps, value) then
            return maps[1]
        end
    end
        return value
end

local function duplicateHandler(childTab, value)
    if childTab == "Alexandria" then
        return getTargetMap(duplicateAlexandria, value)
    elseif childTab == "Lindblum" then
        return getTargetMap(duplicateLindblum, value)
    elseif childTab == "Black Mage Village" then
        return getTargetMap(duplicateBlackMageVillage, value)
    elseif childTab == "Treno" then
        return getTargetMap(duplicateTreno, value)
    elseif childTab == "Cleyra's Trunk" then
        return getTargetMap(duplicateCleyrasTrunk, value)
    elseif childTab == "Cleyra" then
        return getTargetMap(duplicateCleyra, value)
    elseif childTab == "Madain Sari" then
        return getTargetMap(duplicateMadainSari, value)
    elseif childTab == "Iifa Tree" then
        return getTargetMap(duplicateIifaTree, value)
    elseif childTab == "Ipsen's Castle" then
        return getTargetMap(duplicateIpsensCastle, value)
    elseif childTab == "Summit Station" then
        return getTargetMap(duplicateSummitStation, value)
    elseif childTab == "Pinnacle Rocks" then
        return getTargetMap(duplicatePinnacleRocks, value)
    elseif childTab == "Esto Gaza" then
        return getTargetMap(duplicateEstoGaza, value)
    else
        return value
    end
end

local function getOverlayTab(childTab)
    if arrayContains(cities, childTab) then
        return "Cities"
    elseif arrayContains(dungeons, childTab) then
        return "Dungeons"
    elseif arrayContains(other, childTab) then
        return "Other"
    end
end

function autoTab(value)
    if value == nil then
        return
    end

    local overlayTab = nil
    local childTab = getChildTab(value)

    if childTab ~= nil then
        overlayTab = getOverlayTab(childTab)
    end

    if overlayTab == nil then
        print("Auto Tabbing to: Overworld")
        Tracker:UiHint("ActivateTab", "Overworld")
    else
        print(("Auto Tabbing to: %s -> %s -> %s"):format(overlayTab, childTab, value))
        Tracker:UiHint("ActivateTab", overlayTab)     
        if arrayContains(continentalGates, childTab) then
            Tracker:UiHint("ActivateTab", "Continental Gates")
        end
        Tracker:UiHint("ActivateTab", childTab)
        if strContains(childTab, "Alexandria") then
            if value < 150 then Tracker:UiHint("ActivateTab", "Districts")
            else Tracker:UiHint("ActivateTab", "Castle") end
        elseif strContains(childTab, "Lindblum") then
            if value < 600 then Tracker:UiHint("ActivateTab", "Districts")
            else Tracker:UiHint("ActivateTab", "Castle") end
        end
        Tracker:UiHint("ActivateTab", duplicateHandler(childTab, value))
    end
end
