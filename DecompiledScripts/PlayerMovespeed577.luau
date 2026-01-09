return {
    Base = function(_) --[[ Line: 5 ]] --[[ Name: Base ]]
        return 20;
    end, 
    Description = function(v1, _) --[[ Line: 10 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = "";
        if v1.Op == "Add" then
            v4 = if l_Value_0 < 0 then v4 .. "-" .. tostring((math.abs(l_Value_0))) else v4 .. "+" .. tostring(l_Value_0);
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. l_Value_0;
        elseif v1.Op == "Set" then
            v4 = v4 .. l_Value_0;
        end;
        v4 = v4 .. " Player Movespeed";
        return (require(game.ReplicatedStorage.Utils.StatStrUpgradeInt)(v4, v1));
    end, 
    Effect = function(_, _, v7, _, v9) --[[ Line: 38 ]] --[[ Name: Effect ]]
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
                    l_Humanoid_0.WalkSpeed = v9;
                    require(game.ServerStorage.CubManager).UpdatePlayerCubMovespeeds(v7, v9);
                    return;
                end;
            end;
        end;
    end, 
    ForceEffect = true
};