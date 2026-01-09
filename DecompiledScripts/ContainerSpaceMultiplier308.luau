return {
    Base = function(_) --[[ Line: 7 ]] --[[ Name: Base ]]
        return 1;
    end, 
    Description = function(v1, v2) --[[ Line: 9 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = "";
        if v1.Op == "Add" then
            v4 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(l_Value_0);
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. l_Value_0;
        end;
        if v2 then
            if v2.Zone then
                v4 = v4 .. " " .. v2.Zone;
            elseif v2.Color then
                v4 = v4 .. " " .. v2.Color .. " Field";
            end;
        end;
        v4 = v4 .. " Capacity";
        return (require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v4, v1));
    end, 
    Effect = function(_, _, v7, _, _) --[[ Line: 43 ]] --[[ Name: Effect ]]
        if not v7 then
            print("no player sent to containerspacemultiplier");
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