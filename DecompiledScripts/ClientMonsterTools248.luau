local v0 = {};
local v1 = require(game.ReplicatedStorage.ClientStatCache);
local v2 = require(game.ReplicatedStorage.StatModifiers);
local v3 = require(game.ReplicatedStorage.MonsterTypes);
local l_MonsterSpawners_0 = game.Workspace:WaitForChild("MonsterSpawners");
v0.GetSpawner = function(v5) --[[ Line: 11 ]] --[[ Name: GetSpawner ]]
    -- upvalues: l_MonsterSpawners_0 (copy)
    return (l_MonsterSpawners_0:FindFirstChild(v5));
end;
v0.GetMonsterCooldownReduction = function() --[[ Line: 20 ]] --[[ Name: GetMonsterCooldownReduction ]]
    -- upvalues: v1 (copy), v2 (copy)
    local l_Value_0 = v1:Get().ModifierCaches.Value;
    if not l_Value_0 then
        return nil;
    else
        local v7 = v2.ParamsTag();
        local l_MonsterCooldownReduction_0 = l_Value_0.MonsterCooldownReduction;
        if not l_MonsterCooldownReduction_0 then
            return nil;
        else
            return l_MonsterCooldownReduction_0[v7];
        end;
    end;
end;
v0.GetSpawnerCooldown = function(v9) --[[ Line: 42 ]] --[[ Name: GetSpawnerCooldown ]]
    -- upvalues: v0 (copy), v1 (copy), v3 (copy)
    local v10 = v0.GetSpawner(v9);
    if not v10 then
        return nil;
    else
        local _ = v1:Get();
        local l_Value_1 = v10.MonsterType.Value;
        local v13 = v3.Get(l_Value_1);
        if not v13 then
            return nil;
        else
            local l_RespawnCooldown_0 = v13.Stats.RespawnCooldown;
            if not l_RespawnCooldown_0 then
                return 0;
            else
                local v15 = v0.GetMonsterCooldownReduction();
                if v15 then
                    l_RespawnCooldown_0 = l_RespawnCooldown_0 * (1 - v15);
                end;
                return l_RespawnCooldown_0;
            end;
        end;
    end;
end;
v0.CheckSpawnerCooldown = function(v16) --[[ Line: 75 ]] --[[ Name: CheckSpawnerCooldown ]]
    -- upvalues: v0 (copy), v1 (copy)
    local v17 = v0.GetSpawnerCooldown(v16);
    if not v17 then
        print("invalid spawner, no cooldown");
        return false;
    else
        local v18 = v1:Get().MonsterTimes[v16];
        if not v18 then
            print("havent killed it yet");
            return false;
        else
            return require(game.ReplicatedStorage.OsTime)() - v18 <= v17;
        end;
    end;
end;
return v0;