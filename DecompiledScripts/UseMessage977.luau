return function() --[[ Line: 2 ]] --[[ Name: getMsg ]]
    local v0 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v1 = require(game.ReplicatedStorage.HoneycombFileTools).Count(v0.Honeycomb, {
        Gifted = true
    });
    if v1 <= 0 then
        return "Claim 1 Royal Jelly per Gifted Bee.";
    else
        local l_v1_0 = v1;
        return "Claim 1 Royal Jelly per Gifted Bee (" .. if v1 > 1 then l_v1_0 .. " Royal Jellies)." else l_v1_0 .. " Royal Jelly).";
    end;
end;