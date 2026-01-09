return {
    Validate = function(v0) --[[ Line: 5 ]] --[[ Name: Validate ]]
        if not v0.Amount then
            return false, "No amount";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 11 ]] --[[ Name: UnitName ]]
        return "Honey";
    end, 
    Description = function(v2, v3) --[[ Line: 15 ]] --[[ Name: Description ]]
        local l_Amount_0 = v2.Amount;
        if type(l_Amount_0) ~= "number" then
            l_Amount_0 = l_Amount_0(v3);
        end;
        return "Make " .. require(game.ReplicatedStorage.NumberCommas)(l_Amount_0) .. " Honey.";
    end, 
    GetStat = function(v5, v6) --[[ Line: 24 ]] --[[ Name: GetStat ]]
        local v7 = nil;
        v7 = if v5.Farmed then if v5.Challenge then v6.Totals.ChallengeHoney or 0 else v6.Totals.FarmedHoney or 0 else v6.Totals.Honey or 0;
        if not v5.Challenge then
            v7 = v7 - (v6.Totals.ChallengeHoney or 0);
        end;
        return v7;
    end, 
    Fulfill = function(v8, v9) --[[ Line: 52 ]] --[[ Name: Fulfill ]]
        local v10 = {
            Category = "Honey", 
            Amount = v8.Amount, 
            Alert = true, 
            Source = "Fulfillment"
        };
        local v11 = require(game.ServerStorage.PlayerStatManager).GetStats(v9);
        require(game.ReplicatedStorage.ItemPackages).Give(v10, v11, v9);
    end
};