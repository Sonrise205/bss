return function() --[[ Line: 11 ]] --[[ Name: getMsg ]]
    local v0 = require(script.Parent.Requirements);
    if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v0) then
        return "This art is missing something. It's not very impactful...", "Red", true, true;
    else
        return "Gander at Onett's Lid Art", nil, nil, false;
    end;
end;