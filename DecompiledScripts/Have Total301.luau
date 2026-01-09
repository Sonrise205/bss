local _ = nil;
return {
    Validate = function(_) --[[ Line: 10 ]] --[[ Name: Validate ]]
        return true;
    end, 
    UnitName = function(v2) --[[ Line: 17 ]] --[[ Name: UnitName ]]
        return v2.UnitName;
    end, 
    Description = function(v3, _) --[[ Line: 21 ]] --[[ Name: Description ]]
        return v3.Description;
    end, 
    GetStat = function(v5, v6, v7) --[[ Line: 38 ]] --[[ Name: GetStat ]]
        if not v5.Temporary and v7 then
            return 0;
        else
            local v8 = require(game.ReplicatedStorage.StatTools);
            local v9 = v8.GetTotal(v6, v5.Tag);
            if v5.SubtractTag then
                v9 = v9 - v8.GetTotal(v6, v5.SubtractTag);
            end;
            return v9;
        end;
    end, 
    Fulfill = function(v10, v11) --[[ Line: 58 ]] --[[ Name: Fulfill ]]
        require(game.ServerStorage.PlayerTools).IncrementTotal(v11, v10.Tag, v10.Amount, true);
    end
};