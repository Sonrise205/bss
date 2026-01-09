local l_Cubs_0 = workspace:WaitForChild("Cubs");
local v1 = nil;
local function v14() --[[ Line: 5 ]] --[[ Name: initCogLoop ]]
    -- upvalues: v1 (ref)
    local v2 = 0;
    local v3 = CFrame.Angles(0, 0, 0);
    local v4 = CFrame.Angles(0, 0, 0);
    local function _(v5) --[[ Line: 13 ]] --[[ Name: _UpdateAnimationCache ]]
        -- upvalues: v2 (ref), v3 (ref), v4 (ref)
        v2 = v2 + v5;
        local v6 = v2 * 1.5707963267948966;
        v3 = CFrame.Angles(0, v6, 0);
        v4 = CFrame.Angles(0, -v6, 0);
    end;
    local v8 = 0;
    game:GetService("RunService").RenderStepped:Connect(function(v9) --[[ Line: 23 ]]
        -- upvalues: v8 (ref), v2 (ref), v3 (ref), v4 (ref), v1 (ref)
        v8 = v8 + v9;
        v2 = v2 + v8;
        local v10 = v2 * 1.5707963267948966;
        v3 = CFrame.Angles(0, v10, 0);
        v4 = CFrame.Angles(0, -v10, 0);
        v8 = 0;
        for v11, v12 in pairs(v1) do
            local v13 = v12.Attach.WorldCFrame * v12.Rot;
            v11.CFrame = if v12.RotDir > 0 then v13 * v3 else v13 * v4;
        end;
    end);
end;
local function v15(v16) --[[ Line: 54 ]] --[[ Name: createCogs ]]
    -- upvalues: v1 (ref), v14 (copy), v15 (copy)
    if v16.Name == "CogAttach" then
        if not v1 then
            v1 = {};
            v14();
        end;
        local v17 = script.Cogs:FindFirstChild(v16:WaitForChild("CogName").Value):Clone();
        v17.Parent = workspace;
        local l_Value_0 = v16:WaitForChild("CogRotation").Value;
        v1[v17] = {
            Attach = v16, 
            Rot = CFrame.Angles(math.rad(l_Value_0.X), math.rad(l_Value_0.Y), (math.rad(l_Value_0.Z))), 
            RotDir = if v16:FindFirstChild("CogRotDir") then v16:FindFirstChild("CogRotDir").Value else 1
        };
        v16.AncestryChanged:connect(function() --[[ Line: 72 ]]
            -- upvalues: v16 (copy), v1 (ref), v17 (copy)
            if not v16:IsDescendantOf(game) then
                if not v1[v17] then
                    return;
                else
                    v17:Destroy();
                    v1[v17] = nil;
                end;
            end;
        end);
    end;
    for _, v20 in ipairs(v16:GetChildren()) do
        v15(v20);
    end;
end;
local v21 = nil;
local function _(v22, v23, v24) --[[ Line: 95 ]] --[[ Name: lerp ]]
    return v22 + (v23 - v22) * v24;
end;
local function v45() --[[ Line: 100 ]] --[[ Name: initCloudLoop ]]
    -- upvalues: v21 (ref)
    if v21 then
        return;
    else
        v21 = {};
        local v26 = 0;
        game:GetService("RunService").RenderStepped:Connect(function(v27) --[[ Line: 108 ]]
            -- upvalues: v26 (ref), v21 (ref)
            v26 = v26 + v27;
            local function v41(v28, v29) --[[ Line: 111 ]] --[[ Name: updateCloud ]]
                -- upvalues: v26 (ref), v27 (copy)
                local l_Attachment_0 = v29.Attachment;
                if not l_Attachment_0 or not l_Attachment_0.Parent or not l_Attachment_0:IsDescendantOf(game.Workspace) then
                    v28:Destroy();
                    return false;
                else
                    local v31 = math.sin(v26 * 2.5) * 0.4 + 1.5;
                    local l_WorldPosition_0 = l_Attachment_0.WorldPosition;
                    local v33 = l_WorldPosition_0 + Vector3.new(0, v31, 0);
                    local l_Position_0 = v28.CFrame.Position;
                    local v35 = l_WorldPosition_0 - l_Position_0;
                    local v36 = v35:Dot(v35);
                    local v37 = math.clamp(v27 * 6, 0, 1);
                    local v38 = nil;
                    v38 = if v36 > 2500 then v33 else l_Position_0 + (v33 - l_Position_0) * v37;
                    local l_LookVector_0 = l_Attachment_0.Parent.CFrame.LookVector;
                    local v40 = CFrame.new(v38, v38 + Vector3.new(l_LookVector_0.X, 0, l_LookVector_0.Z));
                    v28.CFrame = CFrame.new(v38, v38 + v28.CFrame.LookVector):Lerp(v40, (math.clamp(v27 * 2, 0, 1)));
                    return true;
                end;
            end;
            local v42 = {};
            for v43, v44 in pairs(v21) do
                if v41(v43, v44) then
                    v42[v43] = v44;
                end;
            end;
            v21 = v42;
        end);
        return;
    end;
end;
local function v46(v47) --[[ Line: 173 ]] --[[ Name: createCloud ]]
    -- upvalues: v46 (copy), v45 (copy), v21 (ref)
    if v47.Name ~= "CloudAttach" then
        for _, v49 in ipairs(v47:GetChildren()) do
            v46(v49);
        end;
        return;
    else
        local v50 = script.CloudPart:Clone();
        v50.Parent = workspace;
        v45();
        v21[v50] = {
            Attachment = v47
        };
        return;
    end;
end;
l_Cubs_0.ChildAdded:Connect(function(v51) --[[ Line: 211 ]]
    -- upvalues: l_Cubs_0 (copy), v15 (copy), v46 (copy)
    wait(0.1);
    if v51.Parent ~= l_Cubs_0 then
        return;
    else
        v15(v51);
        v46(v51);
        return;
    end;
end);
wait(0.1);
for _, v53 in ipairs(l_Cubs_0:GetChildren()) do
    v15(v53);
    v46(v53);
end;