return function() --[[ Line: 11 ]] --[[ Name: getMsg ]]
    local v0 = require(script.Parent.Requirements);
    if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v0) then
        return "This Gingerbread House is far from complete...", "Red", true, true;
    else
        return "Check inside the Gingerbread House", nil, nil, false;
    end;
end;