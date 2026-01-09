local v0 = {};
local v1 = require(game.ReplicatedStorage.ClientStatCache);
v0.GetCache = function() --[[ Line: 6 ]] --[[ Name: GetCache ]]
    -- upvalues: v1 (copy)
    return v1:Get();
end;
v0.GetEggCount = function(v2) --[[ Line: 11 ]] --[[ Name: GetEggCount ]]
    -- upvalues: v1 (copy)
    return v1:Get().Eggs[v2] or 0;
end;
v0.SetEggCount = function(v3, v4) --[[ Line: 17 ]] --[[ Name: SetEggCount ]]
    -- upvalues: v1 (copy)
    local v5 = v1:Get();
    if (v5.Eggs[v3] or 0) == v4 then
        return;
    else
        v5.Eggs[v3] = v4;
        require(game.ReplicatedStorage.Gui.EggMenu).Update();
        return;
    end;
end;
v0.HasItem = function(v6) --[[ Line: 33 ]] --[[ Name: HasItem ]]
    -- upvalues: v1 (copy)
    local v7 = v1:Get();
    return require(game.ReplicatedStorage.ItemPackages).PlayerHas(v6, v7);
end;
v0.HasFlag = function(v8) --[[ Line: 40 ]] --[[ Name: HasFlag ]]
    -- upvalues: v1 (copy)
    local v9 = v1:Get();
    if not v9 then
        return false;
    else
        return require(game.ReplicatedStorage.StatTools).HasFlag(v9, v8);
    end;
end;
v0.TakeItem = function(v10) --[[ Line: 48 ]] --[[ Name: TakeItem ]]
    -- upvalues: v1 (copy)
    local v11 = v1:Get();
    return require(game.ReplicatedStorage.ItemPackages).TakeItem(v10, v11);
end;
v0.HasBadge = function(v12, v13) --[[ Line: 54 ]] --[[ Name: HasBadge ]]
    -- upvalues: v1 (copy)
    local v14 = v1:Get();
    if not v14 then
        return false;
    else
        return require(game.ReplicatedStorage.StatTools).HasBadge(v14, v12, v13);
    end;
end;
v0.SetSetting = function(v15, v16) --[[ Line: 64 ]] --[[ Name: SetSetting ]]
    -- upvalues: v1 (copy)
    local v17 = v1:Get();
    if not v17 then
        return;
    else
        if not v17.Settings then
            v17.Setting = {};
        end;
        v17.Settings[v15] = v16;
        require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", v15, v16);
        return;
    end;
end;
v0.GetSetting = function(v18, v19) --[[ Line: 81 ]] --[[ Name: GetSetting ]]
    -- upvalues: v1 (copy)
    local v20 = v1:Get(nil, true);
    if not v20 then
        return v19;
    elseif not v20.Settings then
        return v19;
    else
        local v21 = v20.Settings[v18];
        if v21 == nil then
            v21 = v19;
        end;
        return v21;
    end;
end;
v0.CheckReqs = function(v22) --[[ Line: 104 ]] --[[ Name: CheckReqs ]]
    -- upvalues: v1 (copy)
    local v23 = require(game.ReplicatedStorage.StatReqs);
    local v24 = v1:Get();
    return v23.Check(v24, v22);
end;
v0.CheckIfRoboBearChallengeIsActive = function() --[[ Line: 111 ]] --[[ Name: CheckIfRoboBearChallengeIsActive ]]
    -- upvalues: v1 (copy)
    local v25 = v1:Get();
    if not v25 then
        return false;
    else
        return require(game.ReplicatedStorage.StatTools).CheckIfRoboBearChallengeIsActive(v25);
    end;
end;
v0.CheckIfRoboBearChallengeRoundIsRunning = function() --[[ Line: 120 ]] --[[ Name: CheckIfRoboBearChallengeRoundIsRunning ]]
    -- upvalues: v1 (copy)
    local v26 = v1:Get();
    if not v26 then
        return false;
    else
        return require(game.ReplicatedStorage.StatTools).CheckIfRoboBearChallengeRoundIsRunning(v26);
    end;
end;
v0.ResolveStatMod = function(v27) --[[ Line: 128 ]] --[[ Name: ResolveStatMod ]]
    -- upvalues: v1 (copy)
    local v28 = v1:Get();
    if not v28 then
        return nil;
    else
        return require(game.ReplicatedStorage.StatModifiers).Resolve(v28, nil, v27);
    end;
end;
v0.CheckCooldown = function(v29, v30) --[[ Line: 137 ]] --[[ Name: CheckCooldown ]]
    -- upvalues: v1 (copy)
    local v31 = v1:Get();
    if not v31 then
        return nil;
    else
        return require(game.ReplicatedStorage.StatTools).CheckCooldown(v31, v29, v30);
    end;
end;
return v0;