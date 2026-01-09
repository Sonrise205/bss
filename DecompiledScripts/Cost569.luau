return function(v0) --[[ Line: 25 ]] --[[ Name: getCost ]]
    if not v0 then
        return nil;
    elseif not v0.Transient then
        return nil;
    else
        local l_RetroChallengeData_0 = v0.Transient.RetroChallengeData;
        if not l_RetroChallengeData_0 then
            return nil;
        else
            local l_UnlockedBeeCount_0 = l_RetroChallengeData_0.UnlockedBeeCount;
            if l_UnlockedBeeCount_0 >= 50 then
                return nil;
            else
                local v3 = math.ceil((5 + l_UnlockedBeeCount_0 * 5 + math.pow(l_UnlockedBeeCount_0, 1.25) * 5) / 5) * 5;
                return {
                    Category = "Eggs", 
                    Type = "Brick", 
                    Amount = v3
                };
            end;
        end;
    end;
end;