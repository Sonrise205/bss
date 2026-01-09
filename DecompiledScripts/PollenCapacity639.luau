return {
    Base = function(_) --[[ Line: 3 ]] --[[ Name: Base ]]
        return 1;
    end, 
    Description = function(v1, v2) --[[ Line: 5 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = "";
        if v1.Op == "Add" then
            v4 = v4 .. "+" .. l_Value_0;
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. l_Value_0;
        end;
        if v2 and v2.Color then
            v4 = v4 .. " " .. v2.Color;
        end;
        v4 = v4 .. " Pollen Capacity";
        return (require(game.ReplicatedStorage.Utils.StatStrUpgradeInt)(v4, v1));
    end, 
    Effect = function(_, _, v7, _, v9) --[[ Line: 31 ]] --[[ Name: Effect ]]
        local v10 = v7:WaitForChild("CoreStats", 1);
        if not v10 then
            return;
        else
            local l_Capacity_0 = v10:FindFirstChild("Capacity");
            if not l_Capacity_0 then
                l_Capacity_0 = Instance.new("NumberValue");
                l_Capacity_0.Name = "Capacity";
                l_Capacity_0.value = v9;
                l_Capacity_0.Parent = v10;
            end;
            l_Capacity_0.Value = v9;
            return;
        end;
    end
};