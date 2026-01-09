local v0 = {};
local l_RunService_0 = game:GetService("RunService");
local v2 = require(game.ReplicatedStorage.OsTime);
local v3 = require(game.ReplicatedStorage.Events);
local v4 = require(game.ReplicatedFirst.PlaceInfo);
local v10 = {
    CanActivate = function(v5, v6, v7) --[[ Line: 34 ]]
        local v8, v9 = v5:IsOnCooldown(v6, v7);
        if v8 then
            return false, v9;
        elseif not v5:CanAfford(v6) then
            return false;
        else
            return true;
        end;
    end
};
if l_RunService_0:IsServer() then
    local v11 = require(game.ServerStorage.PlayerActivesServer).GetInstanceFuncs();
    for v12, v13 in pairs(v11) do
        v10[v12] = v13;
    end;
else
    v10.ClientActivate = function(v14, v15) --[[ Line: 65 ]]
        -- upvalues: v4 (copy), v3 (copy)
        if not v15 and not v14:CanActivate() then
            return;
        elseif v14.HiveHubDisable and v4.IsHiveHub then
            local v16 = "Cannot use " .. v14.Name .. " in the Hive Hub";
            require(game.ReplicatedStorage.AlertBoxes):Push(v16, nil, "Red");
            return;
        else
            if v14.Tile then
                v14.Tile:Pop();
            end;
            if v14.ClientEffect then
                v14.ClientEffect();
            end;
            v3.ClientCall("PlayerActivesCommand", {
                Name = v14.Name
            });
            return;
        end;
    end;
    v10.ClientRegisterUse = function(v17, _) --[[ Line: 98 ]]
        -- upvalues: v2 (copy)
        v17.LastUseTime = v2();
        local v19 = require(game.ReplicatedStorage.ClientStatCache):Get();
        local l_PlayerActiveTimes_0 = v19.PlayerActiveTimes;
        if not l_PlayerActiveTimes_0 then
            l_PlayerActiveTimes_0 = {};
            v19.PlayerActiveTimes = l_PlayerActiveTimes_0;
        end;
        l_PlayerActiveTimes_0[v17.Name] = v17.LastUseTime;
        if v17.Tile then
            v17.Tile:Refresh();
        end;
    end;
    v10.ClientLoad = function(v21) --[[ Line: 130 ]]
        v21.LastUseTime = (require(game.ReplicatedStorage.ClientStatCache):Get().PlayerActiveTimes or {})[v21.Name] or 0;
        if v21.Tile then
            v21.Tile:Refresh();
        end;
    end;
    v10.IsOnCooldown = function(v22, v23) --[[ Line: 144 ]]
        -- upvalues: v2 (copy)
        if not v22.Cooldown or v22.Cooldown <= 0 then
            return false;
        elseif not v22.LastUseTime then
            return false;
        else
            local v24 = v2() - v22.LastUseTime;
            local v25 = v22.Cooldown - (v24 + (v23 or 1.0E-4));
            return v25 > -1.0E-4, v25;
        end;
    end;
    v10.CanAfford = function(v26) --[[ Line: 161 ]]
        if not v26.Cost then
            return true;
        else
            return require(game.ReplicatedStorage.ClientStatTools).HasItem(v26.Cost);
        end;
    end;
end;
local v27 = {};
v0.new = function(v28) --[[ Line: 176 ]] --[[ Name: new ]]
    -- upvalues: l_RunService_0 (copy), v10 (copy), v27 (copy)
    if not v28 then
        v28 = {};
    end;
    local v29 = {};
    for v30, v31 in pairs(v28) do
        v29[v30] = v31;
    end;
    v29.BaseCooldown = v28.Cooldown;
    local l_Cost_0 = v29.Cost;
    if l_Cost_0 and l_Cost_0.Category == "Eggs" and l_Cost_0.Amount == 1 and l_RunService_0:IsClient() then
        v29.CountFetch = function() --[[ Line: 229 ]]
            -- upvalues: l_Cost_0 (copy)
            return (require(game.ReplicatedStorage.ClientStatTools).GetEggCount(l_Cost_0.Type));
        end;
        v29.CountSet = function(v33) --[[ Line: 235 ]]
            -- upvalues: l_Cost_0 (copy)
            if not v33.NextCount then
                return;
            else
                require(game.ReplicatedStorage.ClientStatTools).SetEggCount(l_Cost_0.Type, v33.NextCount);
                return;
            end;
        end;
    end;
    for v34, v35 in pairs(v10) do
        v29[v34] = v35;
    end;
    v27[v29.Name] = v29;
    return v29;
end;
v0.Get = function(v36) --[[ Line: 302 ]] --[[ Name: Get ]]
    -- upvalues: v27 (copy)
    return v27[v36];
end;
v0.ClientInit = function() --[[ Line: 309 ]] --[[ Name: ClientInit ]]
    -- upvalues: v27 (copy), v3 (copy)
    local v39 = {
        Use = function(v37) --[[ Line: 314 ]]
            -- upvalues: v27 (ref)
            local v38 = v27[v37.Name];
            if not v38 then
                error("no playeractive by name " .. tostring(v37.Name));
                return;
            else
                v38:ClientRegisterUse();
                return;
            end;
        end
    };
    v3.ClientListen("PlayerActivesCommand", function(v40) --[[ Line: 329 ]]
        -- upvalues: v39 (copy)
        local v41 = v39[v40.Action];
        if not v41 then
            return;
        else
            v41(v40);
            return;
        end;
    end);
end;
v0.ServerInit = function() --[[ Line: 346 ]] --[[ Name: ServerInit ]]
    require(game.ServerStorage.PlayerActivesServer).Init();
end;
if l_RunService_0:IsServer() then
    v0.ServerInit();
    return v0;
else
    v0.ClientInit();
    return v0;
end;