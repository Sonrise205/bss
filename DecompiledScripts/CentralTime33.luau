local v0 = {};
local function v3(v1) --[[ Line: 22 ]] --[[ Name: getSecondSundayOfMarch ]]
    local v2 = os.time({
        year = v1, 
        month = 3, 
        day = 1
    });
    return 8 + (7 - os.date("*t", v2).wday + 1) % 7;
end;
local function v6(v4) --[[ Line: 28 ]] --[[ Name: getFirstSundayOfNovember ]]
    local v5 = os.time({
        year = v4, 
        month = 11, 
        day = 1
    });
    return (7 - os.date("*t", v5).wday + 1) % 7 + 1;
end;
local function _() --[[ Line: 35 ]] --[[ Name: isDST ]]
    -- upvalues: v3 (copy), v6 (copy)
    local v7 = os.time();
    local v8 = os.date("*t", v7);
    local v9 = os.time({
        year = v8.year, 
        month = 3, 
        day = v3(v8.year), 
        hour = 2
    });
    local v10 = os.time({
        year = v8.year, 
        month = 11, 
        day = v6(v8.year), 
        hour = 2
    });
    local v11 = false;
    if v9 <= v7 then
        v11 = v7 < v10;
    end;
    return v11;
end;
v0.IsDST = function() --[[ Line: 46 ]] --[[ Name: IsDST ]]
    return false;
end;
v0.GetTime = function() --[[ Line: 50 ]] --[[ Name: GetTime ]]
    -- upvalues: v0 (copy)
    return os.time() + (v0.IsDST() and -18000 or -21600);
end;
v0.GetDayOfMonth = function() --[[ Line: 58 ]] --[[ Name: GetDayOfMonth ]]
    -- upvalues: v0 (copy)
    local v13 = v0.GetTime();
    return (tonumber(os.date("%d", v13)));
end;
v0.GetMonthOfYear = function() --[[ Line: 64 ]] --[[ Name: GetMonthOfYear ]]
    -- upvalues: v0 (copy)
    local v14 = v0.GetTime();
    return (tonumber(os.date("%m", v14)));
end;
v0.GetWeekOfYear = function() --[[ Line: 69 ]] --[[ Name: GetWeekOfYear ]]
    -- upvalues: v0 (copy)
    local v15 = v0.GetTime();
    return (tonumber(os.date("%W", v15)));
end;
v0.GetYear = function() --[[ Line: 74 ]] --[[ Name: GetYear ]]
    -- upvalues: v0 (copy)
    local v16 = v0.GetTime();
    return (tonumber(os.date("%Y", v16)));
end;
v0.GetHourSinceEpoch = function() --[[ Line: 80 ]] --[[ Name: GetHourSinceEpoch ]]
    -- upvalues: v0 (copy)
    local v17 = v0.GetTime();
    local v18 = math.floor(v17 * 2.777777777777778E-4);
    return v18, 3600 - (v17 - v18 * 3600);
end;
v0.GetDaySinceEpoch = function() --[[ Line: 88 ]] --[[ Name: GetDaySinceEpoch ]]
    -- upvalues: v0 (copy)
    local v19 = v0.GetTime();
    local v20 = math.floor(v19 * 1.1574074074074073E-5);
    return v20, 86400 - (v19 - v20 * 86400);
end;
v0.GetMonthSinceEpoch = function() --[[ Line: 96 ]] --[[ Name: GetMonthSinceEpoch ]]
    -- upvalues: v0 (copy)
    local v21 = v0.GetMonthOfYear();
    return (v0.GetYear() - 1) * 12 + v21;
end;
v0.GetWeekSinceEpoch = function() --[[ Line: 103 ]] --[[ Name: GetWeekSinceEpoch ]]
    -- upvalues: v0 (copy)
    local v22 = v0.GetWeekOfYear();
    return math.floor((v0.GetYear() - 1) * 52.1429) + v22;
end;
v0.GetEpochID = function(v23) --[[ Line: 111 ]] --[[ Name: GetEpochID ]]
    -- upvalues: v0 (copy)
    return v0["Get" .. v23 .. "SinceEpoch"]();
end;
v0.SecondsUntilNextDayOld = function() --[[ Line: 117 ]] --[[ Name: SecondsUntilNextDayOld ]]
    -- upvalues: v0 (copy)
    local v24 = v0.GetTime();
    return os.time(os.date("*t", v24)) + 86400 - os.date("%S", v24) - os.date("%M", v24) * 60 - os.date("%H", v24) * 3600 - v24;
end;
v0.SecondsUntilNextHour = function() --[[ Line: 126 ]] --[[ Name: SecondsUntilNextHour ]]
    -- upvalues: v0 (copy)
    return (v0.GetHourSinceEpoch() + 1) * 3600 - v0.GetTime();
end;
v0.SecondsUntilNextDay = function() --[[ Line: 139 ]] --[[ Name: SecondsUntilNextDay ]]
    -- upvalues: v0 (copy)
    return (v0.GetDaySinceEpoch() + 1) * 86400 - v0.GetTime();
end;
v0.SecondsUntilNextWeek = function() --[[ Line: 155 ]] --[[ Name: SecondsUntilNextWeek ]]
    -- upvalues: v0 (copy)
    local v25 = v0.GetTime();
    local v26 = os.date("*t", v25);
    local v27 = v26.wday == 1 and 7 or 8 - v26.wday;
    return os.time({
        year = v26.year, 
        month = v26.month, 
        day = v26.day, 
        hour = 23, 
        min = 59, 
        sec = 59
    }) + (v27 - 1) * 86400 - v25;
end;
v0.SecondsUntilNextMonth = function() --[[ Line: 166 ]] --[[ Name: SecondsUntilNextMonth ]]
    -- upvalues: v0 (copy)
    local v28 = v0.GetTime();
    local v29 = os.date("*t", v28);
    local l_year_0 = v29.year;
    local v31 = v29.month + 1;
    if v31 > 12 then
        l_year_0 = l_year_0 + 1;
        v31 = 1;
    end;
    return os.time({
        year = l_year_0, 
        month = v31, 
        day = 1, 
        hour = 0, 
        min = 0, 
        sec = 0
    }) - 1 - v28;
end;
v0.SecondsUntilNextYear = function() --[[ Line: 183 ]] --[[ Name: SecondsUntilNextYear ]]
    -- upvalues: v0 (copy)
    local v32 = v0.GetTime();
    local v33 = os.date("*t", v32);
    return os.time({
        year = v33.year + 1, 
        month = 1, 
        day = 1, 
        hour = 0, 
        min = 0, 
        sec = 0
    }) - 1 - v32;
end;
v0.TestDate = function() --[[ Line: 199 ]] --[[ Name: TestDate ]]
    -- upvalues: v0 (copy)
    local v34 = v0.GetTime();
    local _ = os.date("*t", v34);
    local v36 = v0.GetMonthOfYear();
    local v37 = v0.GetDayOfMonth();
    local v38 = os.date("%W", v34);
    local v39 = v0.GetYear();
    print("year", v39, "month", v36, "day", v37, "week", v38);
    print("since epoch: month", v0.GetMonthSinceEpoch(), "week", v0.GetWeekSinceEpoch(), "day", v0.GetDaySinceEpoch());
    print((type(v36)));
end;
v0.TestSecondsUntilInterval = function() --[[ Line: 217 ]] --[[ Name: TestSecondsUntilInterval ]]
    -- upvalues: v0 (copy)
    local v40 = require(game.ReplicatedStorage.TimeString);
    local v41 = v0.SecondsUntilNextYear();
    print(v41);
    print(v40(v41));
end;
return v0;