return function() --[[ Line: 2 ]] --[[ Name: getMsg ]]
    local v0 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v1 = require(game.ReplicatedStorage.ChallengeTools).GetScore(v0, "CoconutCrab", nil, nil, true);
    return "Your fastest Coconut Crab slaying: " .. require(game.ReplicatedStorage.TimeString)(v1), nil, true;
end;