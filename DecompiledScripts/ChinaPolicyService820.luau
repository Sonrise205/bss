local v0 = {};
local l_RunService_0 = game:GetService("RunService");
local l_Players_0 = game:GetService("Players");
local l_PolicyService_0 = game:GetService("PolicyService");
local v4 = nil;
local v5 = false;
local v6 = false;
local l_BindableEvent_0 = Instance.new("BindableEvent");
local l_BindableEvent_1 = Instance.new("BindableEvent");
local v9 = false;
local v10 = true;
for _, v12 in pairs(script:GetChildren()) do
    if v12:IsA("BoolValue") then
        if v12.Name == "Forced" then
            v9 = v12.Value;
        elseif v12.Name == "DisableGroupCheck" then
            v10 = not v12.Value;
        end;
    end;
end;
local function v18(v13, v14) --[[ Line: 71 ]] --[[ Name: retry ]]
    for v15 = 1, v13 do
        local l_status_0, l_result_0 = pcall(v14);
        if l_status_0 then
            return l_result_0;
        else
            wait(v15 / 2);
        end;
    end;
end;
local v19 = {};
local v20 = {};
local function v23(v21) --[[ Line: 85 ]] --[[ Name: getPolicyActive ]]
    -- upvalues: v19 (copy), v9 (ref), v18 (copy), l_PolicyService_0 (copy), v10 (ref), l_Players_0 (copy), v20 (copy)
    if v19[v21] == nil then
        local v22 = nil;
        if v9 then
            v22 = true;
        else
            v22 = v18(3, function() --[[ Line: 95 ]]
                -- upvalues: l_PolicyService_0 (ref), v21 (copy)
                return l_PolicyService_0:GetPolicyInfoForPlayerAsync(v21).IsSubjectToChinaPolicies;
            end);
            if v10 and not v22 and v21.UserId > 0 and v18(3, function() --[[ Line: 101 ]]
                -- upvalues: v21 (copy)
                return v21:IsInGroup(9170755);
            end) then
                v22 = true;
            end;
        end;
        if v21.Parent == l_Players_0 then
            if v22 == nil then
                v19[v21] = false;
            else
                v19[v21] = v22;
            end;
            v20[v21] = v22 == nil;
        end;
    end;
    return v19[v21], v20[v21];
end;
l_Players_0.PlayerRemoving:Connect(function(v24) --[[ Line: 135 ]]
    -- upvalues: v19 (copy), v20 (copy)
    v19[v24] = nil;
    v20[v24] = nil;
end);
if l_RunService_0:IsServer() then
    v4 = v9;
    if not v4 then
        local v25 = nil;
        do
            local l_v25_0 = v25;
            local function v30(v27) --[[ Line: 150 ]] --[[ Name: onPlayerAdded ]]
                -- upvalues: l_v25_0 (ref), v4 (ref), v6 (ref), v23 (copy), v5 (ref), l_BindableEvent_0 (copy), l_BindableEvent_1 (copy)
                if not l_v25_0 then
                    return;
                else
                    l_v25_0:Disconnect();
                    l_v25_0 = nil;
                    local v28, v29 = v23(v27);
                    v4 = v28;
                    v6 = v29;
                    v5 = true;
                    if v4 then
                        l_BindableEvent_0:Fire(v4, v6);
                    end;
                    l_BindableEvent_1:Fire(v4, v6);
                    return;
                end;
            end;
            l_v25_0 = l_Players_0.PlayerAdded:Connect(v30);
            if #l_Players_0:GetPlayers() > 0 then
                local v31 = l_Players_0:GetPlayers()[1];
                if l_v25_0 then
                    l_v25_0:Disconnect();
                    l_v25_0 = nil;
                    local v32, v33 = v23(v31);
                    v4 = v32;
                    v6 = v33;
                    v5 = true;
                    if v4 then
                        l_BindableEvent_0:Fire(v4, v6);
                    end;
                    l_BindableEvent_1:Fire(v4, v6);
                end;
            end;
        end;
    else
        v5 = true;
    end;
else
    local v34, v35 = v23(l_Players_0.LocalPlayer);
    v4 = v34;
    v6 = v35;
    v5 = true;
end;
v0.IsActive = function(_) --[[ Line: 193 ]] --[[ Name: IsActive ]]
    -- upvalues: v4 (ref), v6 (ref)
    return v4, v6;
end;
v0.IsReady = function(_) --[[ Line: 198 ]] --[[ Name: IsReady ]]
    -- upvalues: v5 (ref)
    return v5;
end;
v0.WaitForReady = function(_) --[[ Line: 203 ]] --[[ Name: WaitForReady ]]
    -- upvalues: v5 (ref), v4 (ref), v6 (ref), l_BindableEvent_1 (copy)
    if v5 then
        return v4, v6;
    else
        return l_BindableEvent_1.Event:Wait();
    end;
end;
v0.Changed = l_BindableEvent_0.Event;
v0.IsActiveForPlayer = function(_, v40) --[[ Line: 217 ]] --[[ Name: IsActiveForPlayer ]]
    -- upvalues: v23 (copy)
    if typeof(v40) ~= "Instance" or not v40:IsA("Player") then
        error("bad argument #1 to 'IsActiveForPlayer' (Player expected, got " .. typeof(v40) .. ")", 2);
    end;
    return v23(v40);
end;
return v0;