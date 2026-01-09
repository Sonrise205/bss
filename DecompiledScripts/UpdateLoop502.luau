local v0 = {};
local v9 = {
    Register = function(v1, v2, v3, v4, v5) --[[ Line: 7 ]]
        if v5 == nil then
            v5 = v1.SafeCall;
        end;
        local v6 = v1.FpsGroups[v2];
        if v6 == nil then
            v6 = {
                NextTime = 0, 
                TimeStep = 1 / v2, 
                Calls = {}, 
                SafeCalls = {}
            };
            v1.FpsGroups[v2] = v6;
        end;
        local v7 = {
            Script = v3, 
            Module = require(v3), 
            FuncName = v4
        };
        local _ = nil;
        table.insert(if v5 then v6.SafeCalls else v6.Calls, v7);
    end
};
local function v23(v10, v11) --[[ Line: 46 ]] --[[ Name: updateUL ]]
    local v12 = 1 / v11;
    while true do
        task.wait(v12);
        if v10.Active then
            local v13 = os.clock();
            for _, v15 in pairs(v10.FpsGroups) do
                if v15.NextTime <= v13 then
                    local l_TimeStep_0 = v15.TimeStep;
                    v15.NextTime = os.clock() + l_TimeStep_0;
                    for _, v18 in ipairs(v15.Calls) do
                        v18.Module[v18.FuncName](v18.Module, l_TimeStep_0);
                    end;
                    for _, v20 in ipairs(v15.SafeCalls) do
                        local l_status_0, l_result_0 = pcall(v20.Module[v20.FuncName], v20.Module, l_TimeStep_0);
                        if not l_status_0 then
                            warn("UpdateLoopError: " .. v20.Script.Name .. "::" .. v20.FuncName .. ": \"" .. tostring(l_result_0));
                        end;
                    end;
                end;
            end;
        else
            break;
        end;
    end;
end;
v9.Run = function(v24, v25) --[[ Line: 78 ]]
    -- upvalues: v23 (copy)
    if not v25 then
        v25 = 60;
    end;
    v24.Active = true;
    task.spawn(function() --[[ Line: 81 ]]
        -- upvalues: v23 (ref), v24 (copy), v25 (ref)
        v23(v24, v25);
        if v24.Critical then

        end;
    end);
end;
v0.new = function(v26) --[[ Line: 107 ]] --[[ Name: new ]]
    -- upvalues: v9 (copy)
    local v27 = {
        Active = false, 
        SafeCall = true, 
        FpsGroups = {}, 
        Critical = v26
    };
    for v28, v29 in pairs(v9) do
        v27[v28] = v29;
    end;
    return v27;
end;
return v0;