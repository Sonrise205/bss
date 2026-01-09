local _ = require(game.ReplicatedStorage.EggTypes);
local _ = require(game.ReplicatedStorage.NumberCommas);
return {
    Validate = function(v2) --[[ Line: 25 ]] --[[ Name: Validate ]]
        if not v2.Amount then
            return false, "no amount specified for give present";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 34 ]] --[[ Name: UnitName ]]
        return "Presents";
    end, 
    Description = function(v4, v5) --[[ Line: 40 ]] --[[ Name: Description ]]
        local l_Amount_0 = v4.Amount;
        if type(l_Amount_0) ~= "number" then
            l_Amount_0 = l_Amount_0(v5);
        end;
        if l_Amount_0 == 1 then
            return "Deliver a Present.";
        else
            return "Deliver " .. tostring(l_Amount_0) .. " Presents.";
        end;
    end, 
    GetStat = function(_, v8, v9) --[[ Line: 58 ]] --[[ Name: GetStat ]]
        if v9 then
            return 0;
        elseif not v8 then
            return 0;
        else
            return require(game.ReplicatedStorage.XmasTreeTools).CountStatsOrnaments(v8) or 0;
        end;
    end, 
    Fulfill = function(v10, v11) --[[ Line: 74 ]] --[[ Name: Fulfill ]]
        local v12 = require(game.ServerStorage.PlayerTools);
        local v13 = v12.GetStats(v11);
        if not v13.Return then

        end;
        local v14 = v13.Totals.PresentsGiven2020 or 0;
        v13.Totals.PresentsGiven2020 = v14 + (v10.Amount or 1);
        v12.CacheReset(v11);
    end
};