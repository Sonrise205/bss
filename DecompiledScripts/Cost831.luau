return function(v0) --[[ Line: 15 ]] --[[ Name: getCost ]]
    if not v0 then
        return nil;
    elseif not v0.Transient then
        return nil;
    else
        local l_RetroChallengeData_0 = v0.Transient.RetroChallengeData;
        if not l_RetroChallengeData_0 then
            return nil;
        else
            local l_BricksBought_0 = l_RetroChallengeData_0.BricksBought;
            local v3 = require(game.ReplicatedStorage.RetroChallengeUtils).GetBrickCost(100, l_BricksBought_0);
            return {
                Category = "Honey", 
                Amount = v3
            };
        end;
    end;
end;