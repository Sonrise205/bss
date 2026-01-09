return function() --[[ Line: 2 ]] --[[ Name: getMsg ]]
    local v0 = require(game.ReplicatedStorage.ClientStatCache);
    if not v0:Get() then
        return "error";
    else
        local v1 = v0:GetDailyTotal("Honey") - (v0:GetDailyTotal("ChallengeHoney") or 0) - (v0:GetDailyTotal({
            "EggsReceived", 
            "SysHoney"
        }) or 0);
        return "You've made " .. require(game.ReplicatedStorage.NumberCommas)(v1) .. " Honey today", nil, true;
    end;
end;