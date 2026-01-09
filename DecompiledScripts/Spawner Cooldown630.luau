return {
    Description = function(_) --[[ Line: 5 ]] --[[ Name: Description ]]
        return "";
    end, 
    Check = function(v1, v2) --[[ Line: 9 ]] --[[ Name: Check ]]
        local l_Spawner_0 = v1.Spawner;
        local l_FirstChild_0 = game.Workspace:WaitForChild("MonsterSpawners"):FindFirstChild(l_Spawner_0);
        if not l_FirstChild_0 then
            return false;
        else
            local v5 = v2.MonsterTimes[l_Spawner_0];
            if not v5 then
                return false;
            else
                local l_MonsterType_0 = l_FirstChild_0:FindFirstChild("MonsterType");
                if not l_MonsterType_0 then
                    print("spawner has no monster type defined");
                    return false;
                else
                    local v7 = require(game.ReplicatedStorage.MonsterTypes).Get(l_MonsterType_0.Value);
                    if not v7 then
                        print("invalid monster type " .. tostring(l_MonsterType_0.Value));
                        return false;
                    else
                        local l_RespawnCooldown_0 = v7.Stats.RespawnCooldown;
                        if not l_RespawnCooldown_0 then
                            return false;
                        else
                            local v9 = require(game.ReplicatedStorage.StatModifiers).ParamsTag();
                            local l_Value_0 = v2.ModifierCaches.Value;
                            if l_Value_0 and l_Value_0.MonsterCooldownReduction and l_Value_0.MonsterCooldownReduction[v9] then
                                l_RespawnCooldown_0 = l_RespawnCooldown_0 * (1 - l_Value_0.MonsterCooldownReduction[v9]);
                            end;
                            return require(game.ReplicatedStorage.OsTime)() - v5 <= l_RespawnCooldown_0;
                        end;
                    end;
                end;
            end;
        end;
    end
};