return function() --[[ Line: 11 ]] --[[ Name: getMsg ]]
    local v0 = require(script.Parent.Requirements);
    if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v0) then
        return "The Snow Machine is missing some integral parts...", "Red", true, true;
    else
        return "Activate the Snow Machine", nil, nil, false;
    end;
end;