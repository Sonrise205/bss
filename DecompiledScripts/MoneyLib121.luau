local v0 = {
    Suffixes = {
        "k", 
        "M", 
        "B", 
        "T", 
        "qd", 
        "Qn", 
        "sx", 
        "Sp", 
        "O", 
        "N", 
        "de", 
        "Ud", 
        "DD", 
        "tdD", 
        "qdD", 
        "QnD", 
        "sxD", 
        "SpD", 
        "OcD", 
        "NvD", 
        "Vgn", 
        "UVg", 
        "DVg", 
        "TVg", 
        "qtV", 
        "QnV", 
        "SeV", 
        "SPG", 
        "OVG", 
        "NVG", 
        "TGN", 
        "UTG", 
        "DTG", 
        "tsTG", 
        "qtTG", 
        "QnTG", 
        "ssTG", 
        "SpTG", 
        "OcTG", 
        "NoTG", 
        "QdDR", 
        "uQDR", 
        "dQDR", 
        "tQDR", 
        "qdQDR", 
        "QnQDR", 
        "sxQDR", 
        "SpQDR", 
        "OQDDr", 
        "NQDDr", 
        "qQGNT", 
        "uQGNT", 
        "dQGNT", 
        "tQGNT", 
        "qdQGNT", 
        "QnQGNT", 
        "sxQGNT", 
        "SpQGNT", 
        "OQQGNT", 
        "NQQGNT", 
        "SXGNTL"
    }, 
    LongSuffixes = {
        "Thousand", 
        "Million", 
        "Billion", 
        "Trillion", 
        "Quadrillion", 
        "Quintillion", 
        "sx", 
        "Sp", 
        "O", 
        "N", 
        "de", 
        "Ud", 
        "DD", 
        "tdD", 
        "qdD", 
        "QnD", 
        "sxD", 
        "SpD", 
        "OcD", 
        "NvD", 
        "Vgn", 
        "UVg", 
        "DVg", 
        "TVg", 
        "qtV", 
        "QnV", 
        "SeV", 
        "SPG", 
        "OVG", 
        "NVG", 
        "TGN", 
        "UTG", 
        "DTG", 
        "tsTG", 
        "qtTG", 
        "QnTG", 
        "ssTG", 
        "SpTG", 
        "OcTG", 
        "NoTG", 
        "QdDR", 
        "uQDR", 
        "dQDR", 
        "tQDR", 
        "qdQDR", 
        "QnQDR", 
        "sxQDR", 
        "SpQDR", 
        "OQDDr", 
        "NQDDr", 
        "qQGNT", 
        "uQGNT", 
        "dQGNT", 
        "tQGNT", 
        "qdQGNT", 
        "QnQGNT", 
        "sxQGNT", 
        "SpQGNT", 
        "OQQGNT", 
        "NQQGNT", 
        "SXGNTL"
    }, 
    CachedShorts = {}
};
local function _(v1) --[[ Line: 29 ]] --[[ Name: sqrtfac ]]
    return math.floor(v1 ^ 0.5714285714285714 * 38.48334897033503 / 1) * 2.3999999999999998E-4;
end;
v0.RebornPrice = function(v3) --[[ Line: 34 ]]
    local l_v3_0 = v3;
    if l_v3_0 > 5000 then
        l_v3_0 = 5000;
    end;
    local _ = v3 - l_v3_0;
    local v6 = math.floor(l_v3_0 / 1) * 2.3999999999999998E-4;
    local v7 = 0;
    if v3 > 5000 then
        v7 = math.floor(v3 ^ 0.5714285714285714 * 38.48334897033503 / 1) * 2.3999999999999998E-4 - 1.19976;
    end;
    local v8 = v6 + 1 + v7;
    local v9 = ((math.floor(v3 / 5) * 2 + 1) * (math.floor(v3 / 25) * 100 + 1) * (math.floor(v3 / 500) * 1000 + 1) * 2.5E19) ^ v8;
    if v9 > 2.4999999999999998E181 then
        v9 = 2.4999999999999998E181;
    end;
    return v9;
end;
v0.LifeSkips = function(v10, v11) --[[ Line: 61 ]]
    -- upvalues: v0 (copy)
    local v12 = v0.RebornPrice(v10);
    for v13 = 20, 1, -1 do
        if v12 * 10 ^ (3 * v13) < v11 then
            return v13;
        end;
    end;
    return 0;
end;
v0.HandleLife = function(v14) --[[ Line: 74 ]] --[[ Name: HandleLife ]]
    local v15 = nil;
    local v16 = tonumber((string.sub(tostring(v14), (string.len((tostring(v14)))))));
    v15 = v14 <= 20 and v14 >= 10 and "th" or v16 == 1 and "st" or v16 == 2 and "nd" or v16 == 3 and "rd" or "th";
    return tostring(v14) .. v15;
end;
v0.ShortToLong = function(v17) --[[ Line: 91 ]]
    -- upvalues: v0 (copy)
    if v0.CachedShorts[v17] ~= nil then
        return v0.CachedShorts[v17];
    else
        local v18 = nil;
        local v19 = string.find(v17, "e%+");
        if v19 ~= nil then
            v18 = tonumber((string.sub(tostring(v17), 1, 1))) * 10 ^ tonumber((string.sub(tostring(v17), v19 + 2)));
        else
            for v20, v21 in pairs(v0.Suffixes) do
                if string.find(v17, v21) ~= nil and string.sub(v17, string.len(v17) - string.len(v21) + 1) == v21 then
                    v18 = tonumber((string.sub(v17, 1, string.len(v17) - string.len(v21)))) * 10 ^ (3 * v20);
                end;
            end;
        end;
        v0.CachedShorts[v17] = v18;
        return v18;
    end;
end;
local function v28(v22) --[[ Line: 120 ]] --[[ Name: shorten ]]
    -- upvalues: v0 (copy)
    local v23 = v22 < 0;
    v22 = math.abs(v22);
    local v24 = false;
    for v25, _ in pairs(v0.Suffixes) do
        if 10 ^ (3 * v25) > v22 then
            v22 = v22 / 10 ^ (3 * (v25 - 1));
            local v27 = string.find(tostring(v22), ".") and string.sub(tostring(v22), 4, 4) ~= ".";
            v22 = string.sub(tostring(v22), 1, v27 and 4 or 3) .. (v0.Suffixes[v25 - 1] or "");
            v24 = true;
            break;
        end;
    end;
    if not v24 then
        v22 = tostring((math.floor(v22)));
    end;
    if v23 then
        return "-" .. v22;
    else
        return v22;
    end;
end;
local function v40(v29, v30, v31) --[[ Line: 145 ]] --[[ Name: shortenLeaderboard ]]
    -- upvalues: v0 (copy)
    local v32 = v29 < 0;
    v29 = math.abs(v29);
    if not v30 then
        v30 = 3;
    end;
    local v33 = false;
    for v34, _ in pairs(v0.Suffixes) do
        if 10 ^ (3 * v34) > v29 then
            v29 = v29 / 10 ^ (3 * (v34 - 1));
            local v36 = string.find(tostring(v29), ".");
            if v36 then
                local _ = string.sub(tostring(v29), 4, 4) ~= ".";
            end;
            local v38 = nil;
            v38 = if v31 then v0.LongSuffixes else v0.Suffixes;
            v29 = tostring(v29);
            local v39 = nil;
            v39 = if v36 then v30 + 1 else v30;
            v29 = string.sub(v29, 1, v39);
            if v30 ~= 3 then
                if v36 then
                    while string.len(v29) < v39 do
                        v29 = v29 .. "0";
                    end;
                end;
                v29 = v29 .. " ";
            end;
            v29 = v29 .. (v38[v34 - 1] or "");
            v33 = true;
            break;
        end;
    end;
    if not v33 then
        v29 = tostring((math.floor(v29)));
    end;
    if v32 then
        return "-" .. v29;
    else
        return v29;
    end;
end;
v0.HandleMoney = function(v41, v42) --[[ Line: 219 ]]
    -- upvalues: v28 (copy)
    if v41 < 0 then
        return "(-" .. v28(math.abs(v41), v42) .. ")";
    else
        return (v28(v41, v42));
    end;
end;
v0.DealWithPoints = function(v43) --[[ Line: 229 ]] --[[ Name: DealWithPoints ]]
    -- upvalues: v28 (copy)
    return (v28(v43));
end;
v0.NumToString = function(v44, v45, v46) --[[ Line: 233 ]] --[[ Name: NumToString ]]
    -- upvalues: v28 (copy)
    return (v28(v44, v45, v46));
end;
v0.ToString = function(v47, v48, v49) --[[ Line: 237 ]] --[[ Name: ToString ]]
    -- upvalues: v28 (copy)
    return (v28(v47, v48, v49));
end;
v0.ToStringLeaderboard = function(v50, v51, v52) --[[ Line: 243 ]] --[[ Name: ToStringLeaderboard ]]
    -- upvalues: v40 (copy)
    return (v40(v50, v51, v52));
end;
return v0;