return {
    Base = function(_) --[[ Line: 7 ]] --[[ Name: Base ]]
        return 1;
    end, 
    Description = function(v1, _) --[[ Line: 9 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = "";
        if v1.Op == "Add" then
            v4 = v4 .. "+" .. require(game.ReplicatedStorage.NumberCommas)(l_Value_0);
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. l_Value_0;
        end;
        v4 = v4 .. " Gathering Flames Chance";
        return (require(game.ReplicatedStorage.Utils.StatStrUpgradeInt)(v4, v1));
    end, 
    Effect = function(_, _, _, _, _) --[[ Line: 31 ]] --[[ Name: Effect ]]

    end
};