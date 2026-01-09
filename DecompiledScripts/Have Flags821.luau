return {
    Validate = function(_) --[[ Line: 6 ]] --[[ Name: Validate ]]
        return true;
    end, 
    UnitName = function(v1) --[[ Line: 13 ]] --[[ Name: UnitName ]]
        return v1.UnitName;
    end, 
    Description = function(v2, _) --[[ Line: 19 ]] --[[ Name: Description ]]
        return v2.Description;
    end, 
    GetStat = function(v4, v5, v6) --[[ Line: 26 ]] --[[ Name: GetStat ]]
        if v6 then
            return 0;
        else
            local v7 = v4.Flags or {
                v4.Flag
            };
            if require(game.ReplicatedStorage.StatTools).HasFlags(v5, v7) then
                return 1;
            else
                return 0;
            end;
        end;
    end, 
    Fulfill = function(v8, v9) --[[ Line: 54 ]] --[[ Name: Fulfill ]]
        local v10 = v8.Flags or {
            v8.Flag
        };
        require(game.ServerStorage.PlayerTools).SetFlags(v9, v10);
    end
};