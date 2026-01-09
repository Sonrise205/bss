return function() --[[ Line: 11 ]] --[[ Name: getMsg ]]
    local v0 = require(script.Parent.Requirements);
    if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v0) then
        return "The Red Bees are having trouble lighting the candles...", "Red", true, true;
    else
        return "Admire the Honeyday Candles", nil, nil, false;
    end;
end;