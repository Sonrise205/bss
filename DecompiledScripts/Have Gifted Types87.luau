local v0 = require(game.ReplicatedStorage.HoneycombFileTools);
return {
    Validate = function(v1) --[[ Line: 8 ]] --[[ Name: Validate ]]
        if not v1.Amount then
            return false, "No amount";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 14 ]] --[[ Name: UnitName ]]
        return "Gifted Bee Types";
    end, 
    Description = function(v3) --[[ Line: 20 ]] --[[ Name: Description ]]
        local v4 = "Obtain " .. v3.Amount .. " Gifted Bee Type";
        if v3.Amount > 1 then
            v4 = v4 .. "s";
        end;
        return v4 .. ".";
    end, 
    GetStat = function(_, v6, v7) --[[ Line: 28 ]] --[[ Name: GetStat ]]
        -- upvalues: v0 (copy)
        if v7 then
            return 0;
        else
            return v0.CountUniqueGifteds(v6.Honeycomb);
        end;
    end, 
    Fulfill = function(_, _) --[[ Line: 36 ]] --[[ Name: Fulfill ]]
        print("fulfill for Have Gifted Types not implemented");
    end
};