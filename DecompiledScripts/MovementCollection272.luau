return {
    Base = function(_) --[[ Line: 5 ]] --[[ Name: Base ]]
        return 0;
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
        v4 = v4 .. " Movement Collection";
        return (require(game.ReplicatedStorage.Utils.StatStrUpgradeInt)(v4, v1));
    end, 
    Effect = function(_, _, v7, _, v9) --[[ Line: 32 ]] --[[ Name: Effect ]]
        if v7 == nil then
            return;
        else
            local l_Character_0 = v7.Character;
            if l_Character_0 == nil then
                return nil;
            else
                local v11 = l_Character_0:WaitForChild("LowerTorso", 5);
                if not v11 then
                    return;
                else
                    local v12 = require(game.ServerStorage.CollectorActions);
                    if v9 <= 0 then
                        v12.DisableMovementGather(v11);
                        return;
                    else
                        local _ = {
                            Red = v9, 
                            White = v9, 
                            Blue = v9
                        };
                        spawn(function() --[[ Line: 55 ]]
                            -- upvalues: v7 (copy), l_Character_0 (copy), v9 (copy)
                            wait(1);
                            if not v7 or not v7.Parent then
                                return;
                            else
                                local l_LowerTorso_0 = l_Character_0:WaitForChild("LowerTorso");
                                if not l_LowerTorso_0 then
                                    return;
                                else
                                    local v15 = require(game.ServerStorage.CollectorActions);
                                    if v9 <= 0 then
                                        v15.DisableMovementGather(l_LowerTorso_0);
                                        return;
                                    else
                                        local v16 = {
                                            Red = v9, 
                                            White = v9, 
                                            Blue = v9
                                        };
                                        local v17 = require(game.ServerStorage.StatModManager);
                                        local function v20() --[[ Line: 78 ]]
                                            -- upvalues: v17 (copy), v7 (ref)
                                            local v18 = v17.Get(v7, "MovementGoo");
                                            local v19 = false;
                                            if v18 ~= nil then
                                                v19 = v18 > 1.0E-5;
                                            end;
                                            if v19 then
                                                return 5, "Point";
                                            else
                                                return nil;
                                            end;
                                        end;
                                        v15.EnableMovementGather(l_LowerTorso_0, v7, v16, nil, nil, nil, 12, v20, {
                                            "Movement Collection"
                                        });
                                        return;
                                    end;
                                end;
                            end;
                        end);
                        return;
                    end;
                end;
            end;
        end;
    end, 
    ForceEffect = true
};