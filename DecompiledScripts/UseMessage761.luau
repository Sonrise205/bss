return function() --[[ Line: 11 ]] --[[ Name: getMsg ]]
    local v0 = require(script.Parent.Requirements);
    if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v0) then
        return "There aren't any names on the Naughty List. That can't be right...", "Red", true, true;
    else
        return "Punish those on B.B.M.'s Naughty List", nil, nil, false;
    end;
end;