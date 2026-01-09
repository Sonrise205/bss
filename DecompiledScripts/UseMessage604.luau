return function() --[[ Line: 2 ]] --[[ Name: getMsg ]]
    local l_DailyTotal_0 = require(game.ReplicatedStorage.ClientStatCache):GetDailyTotal({
        "Pollen", 
        "Colors", 
        "White"
    });
    l_DailyTotal_0 = require(game.ReplicatedStorage.NumberCommas)(l_DailyTotal_0);
    local _, v2 = require(game.ReplicatedStorage.OsDay)();
    local _ = require(game.ReplicatedStorage.TimeString)(v2);
    return "You've collected " .. l_DailyTotal_0 .. " White Pollen today", nil, true;
end;