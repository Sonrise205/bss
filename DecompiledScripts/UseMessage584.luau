return function() --[[ Line: 3 ]] --[[ Name: getMsg ]]
    local v0 = require(game.ReplicatedStorage.LocalNectarPots).GetTagPotData(script.Parent.NectarPotTag.Value);
    if not v0 or not v0.Type then
        return "Inspect the Nectar Pot", "Blue", false;
    else
        return "Claim " .. v0.Type .. " Nectar from the Pot?", "Blue", false;
    end;
end;