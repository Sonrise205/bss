return {
    Validate = function(v0) --[[ Line: 12 ]] --[[ Name: Validate ]]
        if not v0.Amount then
            return false, "No amount";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 18 ]] --[[ Name: UnitName ]]
        return "Pollen";
    end, 
    Description = function(v2) --[[ Line: 22 ]] --[[ Name: Description ]]
        local l_Amount_0 = v2.Amount;
        local v4 = require(game.ReplicatedStorage.NumberCommas);
        local _ = nil;
        if v2.AtHive then
            return "Convert " .. v4(l_Amount_0) .. " Pollen at the Hive.";
        else
            return "Convert " .. v4(l_Amount_0) .. " Pollen into Honey.";
        end;
    end, 
    GetStat = function(v6, v7, _) --[[ Line: 44 ]] --[[ Name: GetStat ]]
        local _ = nil;
        if v6.AtHive then
            return v7.Totals.Pollen.ConvertedAtHive or 0;
        else
            return v7.Totals.Pollen.Converted or 0;
        end;
    end, 
    Fulfill = function(v10, v11) --[[ Line: 64 ]] --[[ Name: Fulfill ]]
        local v12 = require(game.ServerStorage.PlayerTools);
        local v13 = v12.GetStats(v11);
        local l_Pollen_0 = v13.Totals.Pollen;
        l_Pollen_0.Converted = l_Pollen_0.Converted + v10.Amount;
        if v10.AtHive then
            v13.Totals.Pollen.ConvertedAtHive = (v13.Totals.Pollen.ConvertedAtHive or 0) + v10.Amount;
            v12.CacheResetStat(v11, {
                "Totals", 
                "Pollen", 
                "ConvertedAtHive"
            });
        end;
        v12.CacheResetStat(v11, {
            "Totals", 
            "Pollen", 
            "Converted"
        });
    end
};