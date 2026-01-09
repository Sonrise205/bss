local v0 = require(game.ReplicatedStorage.EggTypes);
local _ = require(game.ReplicatedStorage.NumberCommas);
return {
    Validate = function(v2) --[[ Line: 9 ]] --[[ Name: Validate ]]
        if not v2.Amount then
            return false, "no amount specified for have item task";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 18 ]] --[[ Name: UnitName ]]
        return "Ornaments";
    end, 
    Description = function(v4, v5) --[[ Line: 24 ]] --[[ Name: Description ]]
        -- upvalues: v0 (copy)
        local _ = v0.Get(v4.Item);
        local l_Amount_0 = v4.Amount;
        l_Amount_0 = if type(l_Amount_0) == "number" then "" .. l_Amount_0 else "" .. l_Amount_0(v5);
        if l_Amount_0 == 1 then
            return "Put 1 Ornament on the Beesmas Tree.";
        else
            return "Put " .. l_Amount_0 .. " Ornaments on the Beesmas Tree.";
        end;
    end, 
    GetStat = function(_, v9, v10) --[[ Line: 45 ]] --[[ Name: GetStat ]]
        if v10 then
            return 0;
        else
            return require(game.ReplicatedStorage.XmasTreeTools).CountStatsOrnaments(v9);
        end;
    end, 
    Fulfill = function(_, _) --[[ Line: 56 ]] --[[ Name: Fulfill ]]
        print("fulfill not implemented for task type Have Ornaments");
    end
};