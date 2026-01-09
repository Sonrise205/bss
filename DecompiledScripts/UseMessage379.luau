return function() --[[ Line: 11 ]] --[[ Name: getMsg ]]
    local v0 = require(script.Parent.Requirements);
    if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v0) then
        return "This Wreath looks frankly uninspired...", "Red", true, true;
    else
        return "Admire the Honey Wreath", nil, nil, false;
    end;
end;