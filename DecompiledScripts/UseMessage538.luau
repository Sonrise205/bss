return function() --[[ Line: 2 ]] --[[ Name: getMsg ]]
    local v0 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v0 then
        return "";
    else
        local v1 = 0;
        local l_RoboChallenges_0 = v0.RoboChallenges;
        if l_RoboChallenges_0 then
            v1 = l_RoboChallenges_0.HighestScore or 0;
        end;
        return "Your highest score in Robo Bear's Challenge: " .. require(game.ReplicatedStorage.NumberCommas)(v1), nil, true;
    end;
end;