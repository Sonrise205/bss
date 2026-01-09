local v0 = {};
local v1 = {};
local l_script_Children_0 = script:GetChildren();
for _, v4 in pairs(l_script_Children_0) do
    v1[v4.Name] = v4;
end;
local function v13(v5, v6, ...) --[[ Line: 17 ]] --[[ Name: safeInvokeClient ]]
    local v7 = nil;
    local v8 = false;
    local v9 = {
        ...
    };
    task.spawn(function() --[[ Line: 23 ]]
        -- upvalues: v5 (copy), v6 (copy), v9 (copy), v7 (ref), v8 (ref)
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 25 ]]
            -- upvalues: v5 (ref), v6 (ref), v9 (ref)
            return v5:InvokeClient(v6, unpack(v9));
        end);
        if l_status_0 then
            v7 = l_result_0;
        end;
        v8 = true;
    end);
    local v12 = os.clock();
    while true do
        if not v8 then
            if os.clock() - v12 > 10 then
                warn("TIMEOUT: Client " .. v6.Name .. " failed to return data for " .. v5.Name);
                return nil;
            else
                task.wait();
            end;
        else
            return v7;
        end;
    end;
end;
local function _() --[[ Line: 47 ]] --[[ Name: isServer ]]
    return game:GetService("RunService"):IsServer();
end;
local function _() --[[ Line: 51 ]] --[[ Name: isClient ]]
    return game:GetService("RunService"):IsClient();
end;
v0.Create = function(v16, v17) --[[ Line: 59 ]] --[[ Name: Create ]]
    -- upvalues: v1 (copy)
    if v1[v16] then
        warn("Events.Create: There is already an event named " .. v16);
        return;
    else
        local v18 = v17 and "RemoteFunction" or "RemoteEvent";
        local v19 = Instance.new(v18);
        v19.Name = v16;
        v19.Parent = script;
        v1[v16] = v19;
        return;
    end;
end;
v0.ClientCall = function(v20, ...) --[[ Line: 73 ]] --[[ Name: ClientCall ]]
    -- upvalues: v1 (copy)
    if not game:GetService("RunService"):IsClient() then
        return nil;
    else
        local v21 = v1[v20];
        if v21 == nil then
            error("Events.ClientCall: No event named \"" .. v20 .. "\"");
            return nil;
        elseif v21:IsA("RemoteFunction") then
            return v21:InvokeServer(...);
        else
            v21:FireServer(...);
            return nil;
        end;
    end;
end;
v0.ServerCall = function(v22, ...) --[[ Line: 90 ]] --[[ Name: ServerCall ]]
    -- upvalues: v1 (copy), v13 (copy)
    if not game:GetService("RunService"):IsServer() then
        return nil;
    else
        local v23 = v1[v22];
        if v23 == nil then
            error("Events.ServerCall: No event named \"" .. tostring(v22) .. "\"");
            return nil;
        elseif v23:IsA("RemoteFunction") then
            local v24 = {
                ...
            };
            local v25 = table.remove(v24, 1);
            if typeof(v25) ~= "Instance" or not v25:IsA("Player") then
                error("Events.ServerCall: First argument must be a Player for RemoteFunctions");
            end;
            return v13(v23, v25, unpack(v24));
        else
            v23:FireClient(...);
            return nil;
        end;
    end;
end;
v0.ServerCallToAll = function(v26, ...) --[[ Line: 118 ]] --[[ Name: ServerCallToAll ]]
    -- upvalues: v1 (copy), v13 (copy)
    if not game:GetService("RunService"):IsServer() then
        return nil;
    else
        local v27 = v1[v26];
        if v27 == nil then
            error("Events.ServerCallToAll: No event named \"" .. tostring(v26) .. "\"");
            return nil;
        elseif v27:IsA("RemoteFunction") then
            warn("Events.ServerCallToAll used on RemoteFunction '" .. v26 .. "'. This is bad practice.");
            local l_Players_0 = game.Players:GetPlayers();
            local v29 = {};
            for _, v31 in ipairs(l_Players_0) do
                table.insert(v29, v13(v27, v31, ...));
            end;
            return v29;
        else
            v27:FireAllClients(...);
            return nil;
        end;
    end;
end;
v0.ServerCallToPlayers = function(v32, v33, ...) --[[ Line: 143 ]] --[[ Name: ServerCallToPlayers ]]
    -- upvalues: v0 (copy), v1 (copy), v13 (copy)
    if not v33 then
        return v0.ServerCallToAll(v32, ...);
    elseif not game:GetService("RunService"):IsServer() then
        return nil;
    else
        local v34 = v1[v32];
        if v34 == nil then
            error("Events.ServerCallToPlayers: No event named \"" .. v32 .. "\"");
            return nil;
        elseif v34:IsA("RemoteFunction") then
            local v35 = {};
            for _, v37 in pairs(v33) do
                table.insert(v35, (v13(v34, v37, ...)));
            end;
            return v35;
        else
            for _, v39 in pairs(v33) do
                v34:FireClient(v39, ...);
            end;
            return nil;
        end;
    end;
end;
v0.ClientListen = function(v40, ...) --[[ Line: 172 ]] --[[ Name: ClientListen ]]
    -- upvalues: v1 (copy)
    if not game:GetService("RunService"):IsClient() then
        return nil;
    else
        local v41 = v1[v40];
        if v41 == nil then
            error("Events.ClientListen: No event named \"" .. tostring(v40) .. "\"");
            return nil;
        elseif v41:IsA("RemoteFunction") then
            v41.OnClientInvoke = ...;
            return;
        else
            v41.OnClientEvent:Connect(...);
            return;
        end;
    end;
end;
v0.ServerListen = function(v42, v43, v44) --[[ Line: 188 ]] --[[ Name: ServerListen ]]
    -- upvalues: v1 (copy)
    if not game:GetService("RunService"):IsServer() then
        return nil;
    else
        local v45 = v1[v42];
        if v45 == nil then
            error("Events.ServerListen: No event named \"" .. tostring(v42) .. "\"");
            return nil;
        else
            local v46 = 0;
            local v47 = nil;
            if type(v43) == "number" then
                v46 = v43;
                v47 = v44;
            else
                v47 = v43;
            end;
            if type(v47) ~= "function" then
                error("Events.ServerListen: Expected function for event '" .. v42 .. "', got " .. type(v47));
            end;
            return require(game.ServerStorage.ServerSideEvents).ServerListen(v45, v42, v46, v47);
        end;
    end;
end;
return v0;