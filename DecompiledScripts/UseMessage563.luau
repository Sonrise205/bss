return function() --[[ Line: 2 ]] --[[ Name: getMsg ]]
    local v0 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v0 then
        return "";
    else
        return "Earn 15 Badges to Enter the Badge Bearer's Guild " .. require(game.ReplicatedStorage.StatReqs).ProgressDescription(v0, {
            Type = "Earn Badges", 
            Amount = 15
        }), nil, true;
    end;
end;