return function() --[[ Line: 11 ]] --[[ Name: getMsg ]]
    local v0 = require(script.Parent.Requirements);
    if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v0) then
        return "This satellite dish isn't working, but it still emits bad vibes...", "Red", true, true;
    else
        return "Activate the Gummy Beacon", nil, nil, false;
    end;
end;