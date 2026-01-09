local _ = {};
local _ = require(game.ReplicatedStorage.ParticleTools);
local v2 = nil;
local v3 = {};
local function v18(v4, v5) --[[ Line: 9 ]] --[[ Name: updateStar ]]
    v4.Age = v4.Age + v5;
    local l_Age_0 = v4.Age;
    local v7 = 2 / (3 - math.cos(2 * l_Age_0));
    local v8 = v7 * math.cos(l_Age_0);
    local v9 = v7 * math.sin(2 * l_Age_0);
    local l_Min_0 = v4.Bounds.Min;
    local l_Max_0 = v4.Bounds.Max;
    local v12 = l_Max_0.X - l_Min_0.X;
    local v13 = l_Max_0.Z - l_Min_0.Z;
    local v14 = l_Min_0.X + v12 * 0.5 + v12 * v8 * 0.5 * 0.5;
    local v15 = l_Min_0.Z + v13 * 0.5 + v13 * v9 * 0.5 * 0.5;
    local v16 = Vector3.new(v14, v4.Model.Position.Y, v15);
    local v17 = CFrame.new(v16, (Vector3.new(v16.X, v16.Y + 1, v16.Z))):ToWorldSpace(CFrame.Angles(l_Age_0 * 2, 0, 0));
    v4.Model.CFrame = v17;
end;
local function v29() --[[ Line: 43 ]] --[[ Name: initStars ]]
    -- upvalues: v2 (ref), v18 (copy), v3 (copy)
    if v2 then
        return;
    else
        v2 = {};
        local _ = CFrame.Angles(1.5707963267948966, 0, 0);
        local function v27(v20) --[[ Line: 52 ]] --[[ Name: onRenderStepped ]]
            -- upvalues: v2 (ref), v18 (ref), v3 (ref)
            for _, v22 in pairs(v2) do
                for _, v24 in pairs(v22) do
                    v18(v24, v20);
                end;
            end;
            for v25, _ in pairs(v3) do
                v18(v25, v20);
            end;
        end;
        local _ = game:GetService("RunService").RenderStepped:Connect(v27);
        return;
    end;
end;
return function(v30) --[[ Line: 79 ]] --[[ Name: run ]]
    -- upvalues: v29 (copy), v2 (ref), v3 (copy)
    v29();
    local l_Zone_0 = v30.Zone;
    local l_Type_0 = v30.Type;
    local _ = v30.Action;
    local v34 = v2[l_Zone_0];
    if not v34 then
        v34 = {};
        v2[l_Zone_0] = v34;
    end;
    local v35 = v34[l_Type_0];
    if v30.Action == "Destroy" then
        if not v35 then
            return;
        else
            v34[l_Type_0] = nil;
            v3[v35] = true;
            for _, v37 in ipairs(v35.Model:GetChildren()) do
                if v37:IsA("ParticleEmitter") then
                    v37.Enabled = false;
                end;
            end;
            local l_TweenService_0 = game:GetService("TweenService");
            local v39 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
            local v40 = l_TweenService_0:Create(v35.Model, v39, {
                Size = Vector3.new(0, 0, 0, 0)
            });
            v40.Completed:Connect(function() --[[ Line: 119 ]]
                -- upvalues: v3 (ref), v35 (ref)
                v3[v35] = nil;
                wait(2);
                v35.Model:Destroy();
            end);
            v40:Play();
        end;
    end;
    if v30.Action == "Make" then
        if v35 then
            return;
        else
            local l_BoundingBox_0 = v30.BoundingBox;
            v35 = {
                Model = script:FindFirstChild(l_Type_0):Clone(), 
                Age = 0, 
                Bounds = l_BoundingBox_0
            };
            local v42 = (l_BoundingBox_0.Min + l_BoundingBox_0.Max) / 2;
            v35.Model.Position = v42 + Vector3.new(0, 12, 0, 0);
            v35.Model.Parent = workspace.Particles;
            v34[l_Type_0] = v35;
        end;
    end;
end;