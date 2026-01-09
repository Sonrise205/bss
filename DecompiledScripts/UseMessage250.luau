return function() --[[ Line: 2 ]] --[[ Name: getMsg ]]
    local v0 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v0 then
        return "";
    else
        local v1 = require(game.ReplicatedStorage.ChallengeTools).GetScore(v0, "StickBug", nil, nil) or 0;
        return "Your Highscore: " .. require(game.ReplicatedStorage.NumberCommas)(v1), nil, true;
    end;
end;