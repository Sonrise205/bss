return {
    Base = function(_) --[[ Line: 4 ]] --[[ Name: Base ]]
        return 100;
    end, 
    Description = function(v1, _) --[[ Line: 11 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = "";
        if v1.Op == "Add" then
            v4 = if l_Value_0 < 0 then v4 .. "-" .. math.abs(l_Value_0) else v4 .. "+" .. l_Value_0;
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. l_Value_0;
        elseif v1.Op == "Set" then
            v4 = v4 .. l_Value_0;
        end;
        v4 = v4 .. " Player HP";
        return (require(game.ReplicatedStorage.Utils.StatStrUpgradeInt)(v4, v1));
    end, 
    Effect = function(_, _, _, _, _) --[[ Line: 41 ]] --[[ Name: Effect ]]

    end, 
    ForceEffect = true
};