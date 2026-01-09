local v0 = {
    MAX_PLAYERS = 4, 
    FIRST_WAY_DELAY = 60, 
    WAVE_TIME = 120, 
    SUBWAVE_TIME_MIN = 6, 
    SUBWAVE_TIME_MAX = 7, 
    SUBWAVE_SPAWN_DUR_MAX = 35
};
local function v5(v1) --[[ Line: 14 ]] --[[ Name: nextBrickCost ]]
    local _ = nil;
    local v3 = 10;
    local v4 = 2;
    if v1 < 50 then
        v4 = 1.2;
    elseif v1 < 100 then
        v4 = 1.5;
    elseif v1 < 250 then
        v4 = 1.75;
    elseif v1 < 1000 then
        v4 = 2;
    elseif v1 < 2000 then
        v3 = v3 * 2;
        v4 = 2;
    elseif v1 < 5000 then
        v3 = v3 * 3;
        v4 = 2;
    else
        v3 = v3 * 4;
        v4 = 2;
    end;
    return (math.floor(math.pow(v1, v4) * v3));
end;
v0.GetBrickCost = function(v6, v7) --[[ Line: 78 ]] --[[ Name: GetBrickCost ]]
    -- upvalues: v5 (copy)
    local v8 = 0;
    for v9 = 0, v6 - 1 do
        v8 = v8 + v5(v7 + v9);
    end;
    return v8;
end;
return v0;