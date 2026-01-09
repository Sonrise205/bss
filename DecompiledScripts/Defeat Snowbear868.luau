local _ = require(game.ReplicatedStorage.NumberCommas);
return {
    Validate = function(v1) --[[ Line: 11 ]] --[[ Name: Validate ]]
        if not v1.Amount then
            return false, "no lvl specified for task Defeat Snowbear";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 20 ]] --[[ Name: UnitName ]]
        return "Snowbear Level";
    end, 
    Description = function(v3, v4) --[[ Line: 26 ]] --[[ Name: Description ]]
        local l_Amount_0 = v3.Amount;
        return "Summon and Defeat a Level " .. (if type(l_Amount_0) == "number" then "" .. l_Amount_0 else "" .. l_Amount_0(v4)) .. " Snowbear.";
    end, 
    GetStat = function(_, v7, v8) --[[ Line: 40 ]] --[[ Name: GetStat ]]
        if v8 then
            return 0;
        else
            return (math.max(0, v7.Totals.Kills.Snowbear or 0));
        end;
    end, 
    Fulfill = function(_, v10) --[[ Line: 53 ]] --[[ Name: Fulfill ]]
        local v11 = require(game.ServerStorage.PlayerTools).GetStats(v10);
        if not v11.Return then

        end;
        local v12 = v11.Totals.Kills.Snowbear or 0;
        v11.Totals.Kills.Snowbear = v12 + 1;
    end
};