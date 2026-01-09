local v0 = require(game.ReplicatedStorage.StatReqs["Earn Badges"]);
return {
    Validate = function(_) --[[ Line: 10 ]] --[[ Name: Validate ]]
        return true;
    end, 
    UnitName = function(v2) --[[ Line: 18 ]] --[[ Name: UnitName ]]
        -- upvalues: v0 (copy)
        return v0.UnitName(v2);
    end, 
    Description = function(v3, _) --[[ Line: 24 ]] --[[ Name: Description ]]
        -- upvalues: v0 (copy)
        return v0.Description(v3);
    end, 
    GetStat = function(v5, v6, v7) --[[ Line: 35 ]] --[[ Name: GetStat ]]
        if v7 then
            return 0;
        else
            return (require(game.ReplicatedStorage.Badges).Count(v6, v5.Tier, v5.Set));
        end;
    end, 
    Fulfill = function(_, _) --[[ Line: 50 ]] --[[ Name: Fulfill ]]
        print("full get badges not implemented");
    end
};