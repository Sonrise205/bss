return {
    Base = function(_) --[[ Line: 5 ]] --[[ Name: Base ]]
        return 55;
    end, 
    Description = function(v1, _) --[[ Line: 10 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = "";
        if v1.Op == "Add" then
            v4 = v4 .. "+" .. l_Value_0;
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. l_Value_0;
        elseif v1.Op == "Set" then
            v4 = v4 .. l_Value_0;
        end;
        return v4 .. " Jump Power";
    end, 
    Effect = function(_, _, v7, _, v9) --[[ Line: 30 ]] --[[ Name: Effect ]]
        if v7 == nil then
            return;
        else
            local l_Character_0 = v7.Character;
            if l_Character_0 == nil then
                return nil;
            else
                local l_Humanoid_0 = l_Character_0:FindFirstChildOfClass("Humanoid");
                if l_Humanoid_0 == nil then
                    return nil;
                else
                    l_Humanoid_0.JumpPower = v9;
                    return;
                end;
            end;
        end;
    end, 
    ForceEffect = true
};