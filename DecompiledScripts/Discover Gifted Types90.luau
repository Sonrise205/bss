local v0 = require(game.ReplicatedStorage.StatReqs);
return {
    Validate = function(v1) --[[ Line: 8 ]] --[[ Name: Validate ]]
        if not v1.Amount then
            return false, "No amount";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 14 ]] --[[ Name: UnitName ]]
        return "error";
    end, 
    Description = function(v3) --[[ Line: 20 ]] --[[ Name: Description ]]
        -- upvalues: v0 (copy)
        return v0.Desc(v3) .. ".";
    end, 
    GetStat = function(_, v5, v6) --[[ Line: 28 ]] --[[ Name: GetStat ]]
        if v6 then
            return 0;
        else
            return (require(game.ReplicatedStorage.StatTools).GetDiscoveredGiftedTypesCount(v5));
        end;
    end, 
    Fulfill = function(_, _) --[[ Line: 39 ]] --[[ Name: Fulfill ]]
        print("fulfill for Discover Gifted Bee Types not implemented");
    end
};