return function() --[[ Line: 11 ]] --[[ Name: getMsg ]]
    local v0 = require(script.Parent.Requirements);
    if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v0) then
        return "This Beesmas Lights aren't powering on...", "Red", true, true;
    else
        return "The Beesmas Lights are on! Now Falling Lights will spawn in the fields as you gather.", nil, true, true;
    end;
end;