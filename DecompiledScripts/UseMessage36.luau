return function() --[[ Line: 11 ]] --[[ Name: getMsg ]]
    local v0 = require(script.Parent.Requirements);
    if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v0) then
        return "An empty plate... Where's the Beesmas Feast, Polar Bear?", "Red", true, true;
    else
        return "Dig in to the Beesmas Feast", nil, nil, false;
    end;
end;