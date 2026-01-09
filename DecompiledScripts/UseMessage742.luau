return function() --[[ Line: 2 ]] --[[ Name: getMsg ]]
    local v0 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v0 then
        return "";
    else
        return "You've made " .. require(game.ReplicatedStorage.NumberCommas)(v0.Totals.Honey) .. " Honey", nil, true;
    end;
end;