return function(_) --[[ Line: 3 ]] --[[ Name: effect ]]
    spawn(function() --[[ Line: 5 ]]
        local v1 = require(game.ReplicatedStorage.LocalNectarPots);
        local v2 = v1.GetTagPotData(script.Parent.NectarPotTag.Value);
        if v2 and v2.Type then
            v1.ClaimPotByTag(script.Parent.NectarPotTag.Value);
            return;
        else
            v1.OpenGui(script.Parent.NectarPotTag.Value);
            return;
        end;
    end);
end;