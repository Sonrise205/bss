return {
    Base = function(_) --[[ Line: 3 ]] --[[ Name: Base ]]
        return 0;
    end, 
    Description = function(v1, _) --[[ Line: 5 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = "";
        if v1.Op == "Add" then
            v4 = v4 .. "+" .. require(game.ReplicatedStorage.NumberCommas)(l_Value_0);
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. l_Value_0;
        end;
        v4 = v4 .. " Capacity";
        return (require(game.ReplicatedStorage.Utils.StatStrUpgradeInt)(v4, v1));
    end, 
    Effect = function(_, _, v7, _, _) --[[ Line: 28 ]] --[[ Name: Effect ]]
        if not v7 or not v7.Parent then
            return;
        else
            local v10 = v7:WaitForChild("CoreStats", 1);
            if not v10 then
                return;
            else
                local l_Capacity_0 = v10:FindFirstChild("Capacity");
                if not l_Capacity_0 then
                    l_Capacity_0 = Instance.new("NumberValue");
                    l_Capacity_0.Name = "Capacity";
                    l_Capacity_0.Parent = v10;
                end;
                l_Capacity_0.Value = require(game.ServerStorage.PollenTools).GetCapacity(v7);
                return;
            end;
        end;
    end
};