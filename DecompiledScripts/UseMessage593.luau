return function() --[[ Line: 11 ]] --[[ Name: getMsg ]]
    local v0 = require(script.Parent.Requirements);
    if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v0) then
        return "This strange thing is looking a little rusty...", "Red", true, true;
    else
        return "Heat up the Samovar", nil, nil, false;
    end;
end;