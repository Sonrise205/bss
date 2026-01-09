local v0 = {
    10, 
    20, 
    40, 
    50, 
    70, 
    90, 
    110, 
    130, 
    150, 
    200, 
    250, 
    300, 
    350, 
    400, 
    450, 
    500, 
    550, 
    600, 
    650, 
    700, 
    750, 
    800, 
    850, 
    1000
};
return function(v1) --[[ Line: 88 ]] --[[ Name: getCost ]]
    -- upvalues: v0 (copy)
    if not v1 then
        return nil;
    elseif not v1.Transient then
        return nil;
    else
        local l_RetroChallengeData_0 = v1.Transient.RetroChallengeData;
        if not l_RetroChallengeData_0 then
            return nil;
        elseif not l_RetroChallengeData_0.RentalBeeCount or l_RetroChallengeData_0.RentalBeeCount <= 0 then
            return nil, "No Rental Bees";
        else
            local l_RentalBeeLevel_0 = l_RetroChallengeData_0.RentalBeeLevel;
            if l_RentalBeeLevel_0 >= 25 then
                return nil, "Max Lvl Unlocked";
            else
                local v4 = v0[math.min(l_RentalBeeLevel_0, #v0)];
                return {
                    Category = "Eggs", 
                    Type = "Brick", 
                    Amount = v4
                };
            end;
        end;
    end;
end;