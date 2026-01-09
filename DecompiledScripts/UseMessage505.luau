return function() --[[ Line: 2 ]] --[[ Name: getMsg ]]
    local v0 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v0 then
        return "";
    else
        local v1 = v0.Totals.Pollen.Colors.Blue or 0;
        return "You've collected " .. require(game.ReplicatedStorage.NumberCommas)(v1) .. " Blue Pollen", nil, true;
    end;
end;