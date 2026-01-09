local l_RunService_0 = game:GetService("RunService");
local v1 = {};
v1.__index = v1;
v1.new = function() --[[ Line: 17 ]] --[[ Name: new ]]
    -- upvalues: v1 (copy)
    local v2 = setmetatable({}, v1);
    v2.Active = false;
    v2.DefaultSafeCall = true;
    v2.FpsGroups = {};
    v2.Connection = nil;
    return v2;
end;
v1.Register = function(v3, v4, v5, v6, v7) --[[ Line: 28 ]] --[[ Name: Register ]]
    if v7 == nil then
        v7 = v3.DefaultSafeCall;
    end;
    local l_status_0, l_result_0 = pcall(require, v5);
    if not l_status_0 then
        warn("UpdateLoop: Failed to require module " .. v5.Name);
        return function() --[[ Line: 39 ]]

        end;
    else
        if not v3.FpsGroups[v4] then
            v3.FpsGroups[v4] = {
                Interval = 1 / v4, 
                Accumulator = 0, 
                Listeners = {}
            };
        end;
        local v10 = tostring(v5) .. "::" .. v6 .. "::" .. tostring(os.clock());
        local v11 = {
            Module = l_result_0, 
            FuncName = v6, 
            SafeCall = v7, 
            ScriptName = v5.Name
        };
        v3.FpsGroups[v4].Listeners[v10] = v11;
        return function() --[[ Line: 64 ]]
            -- upvalues: v3 (copy), v4 (copy), v10 (copy)
            if v3.FpsGroups[v4] and v3.FpsGroups[v4].Listeners[v10] then
                v3.FpsGroups[v4].Listeners[v10] = nil;
            end;
        end;
    end;
end;
v1.Run = function(v12) --[[ Line: 71 ]] --[[ Name: Run ]]
    -- upvalues: l_RunService_0 (copy)
    if v12.Active then
        return;
    else
        v12.Active = true;
        v12.Connection = l_RunService_0.Heartbeat:Connect(function(v13) --[[ Line: 77 ]]
            -- upvalues: v12 (copy)
            v12:Step(v13);
        end);
        return;
    end;
end;
v1.Step = function(v14, v15) --[[ Line: 82 ]] --[[ Name: Step ]]
    for _, v17 in pairs(v14.FpsGroups) do
        v17.Accumulator = v17.Accumulator + v15;
        if v17.Accumulator >= v17.Interval then
            v17.Accumulator = v17.Accumulator - v17.Interval;
            for _, v19 in pairs(v17.Listeners) do
                local v20 = v19.Module[v19.FuncName];
                if v20 then
                    if v19.SafeCall then
                        local l_status_1, l_result_1 = pcall(v20, v19.Module, v17.Interval);
                        if not l_status_1 then
                            warn(string.format("UpdateLoop Error [%s]: %s", tostring(v19.ScriptName), (tostring(l_result_1))));
                        end;
                    else
                        task.spawn(v20, v19.Module, v17.Interval);
                    end;
                end;
            end;
        end;
    end;
end;
v1.Stop = function(v23) --[[ Line: 114 ]] --[[ Name: Stop ]]
    v23.Active = false;
    if v23.Connection then
        v23.Connection:Disconnect();
        v23.Connection = nil;
    end;
end;
v1.Destroy = function(v24) --[[ Line: 122 ]] --[[ Name: Destroy ]]
    v24:Stop();
    v24.FpsGroups = {};
end;
return v1;