return function() --[[ Line: 11 ]] --[[ Name: getMsg ]]
    local v0 = require(script.Parent.Requirements);
    if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v0) then
        return "This mantle looks so barren without Stockings on the hooks...", "Red", true, true;
    else
        return "Check inside the Stockings", nil, nil, false;
    end;
end;