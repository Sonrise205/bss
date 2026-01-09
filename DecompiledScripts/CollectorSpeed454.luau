return {
    Base = function(_) --[[ Line: 3 ]] --[[ Name: Base ]]
        return 1;
    end, 
    Description = function(v1, _) --[[ Line: 5 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = "";
        if v1.Op == "Add" then
            v4 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(l_Value_0);
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. l_Value_0;
        end;
        v4 = v4 .. " Tool Swing Speed";
        return (require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v4, v1));
    end, 
    Effect = function(_, _, v7, v8, v9) --[[ Line: 30 ]] --[[ Name: Effect ]]
        if v9 ~= v8.Transient.CollectorSpeed then
            v8.Transient.CollectorSpeed = v9;
            require(game.ServerStorage.PlayerTools).CacheResetStat(v7, {
                "Transient", 
                "CollectorSpeed"
            });
        end;
    end
};