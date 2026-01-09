local v0 = -1;
return function() --[[ Line: 5 ]] --[[ Name: getMsg ]]
    -- upvalues: v0 (ref)
    local v1 = os.clock();
    local v2 = require(game.ReplicatedStorage.ClientStatCache);
    if v1 - v0 > 2 then
        v0 = v1;
        v2:Update();
    end;
    local v3 = v2:Get();
    if not v3 then
        return "";
    else
        local v4 = require(game.ReplicatedStorage.ChallengeTools).GetScore(v3, "DmgToAPuffshroom");
        return "The most damage you've done to a single Puffshroom is " .. require(game.ReplicatedStorage.NumberCommas)(v4), nil, true;
    end;
end;