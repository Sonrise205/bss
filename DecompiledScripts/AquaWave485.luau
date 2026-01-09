local _ = {};
local v1 = CFrame.Angles(0, -1.5707963267948966, 0);
local v2 = script["Wave Small"];
local v3 = script["Wave Large"];
local _ = script["Wave Huge"];
return function(v5) --[[ Line: 16 ]] --[[ Name: run ]]
    -- upvalues: v2 (copy), v3 (copy), v1 (copy)
    local v6 = v5.Power or 0;
    local v7 = nil;
    if v5.Huge then
        v7 = script["Wave Huge"]:Clone();
    else
        v7 = script["Wave Small"]:Clone();
        for v8 = 1, 3 do
            local v9 = "Wave" .. v8;
            local v10 = v7[v9];
            v10.Size = v2:FindFirstChild(v9).Size:Lerp(v3:FindFirstChild(v9).Size, v6);
            v10.Position = v2:FindFirstChild(v9).Position:Lerp(v3:FindFirstChild(v9).Position, v6);
        end;
    end;
    local l_StartPos_0 = v5.StartPos;
    local l_GoalPos_0 = v5.GoalPos;
    local _ = v5.Y;
    l_StartPos_0 = Vector3.new(l_StartPos_0.X, v5.Y, l_StartPos_0.Y);
    l_GoalPos_0 = Vector3.new(l_GoalPos_0.X, v5.Y, l_GoalPos_0.Y);
    local _ = (l_StartPos_0 - l_GoalPos_0).Magnitude;
    local l_Dur_0 = v5.Dur;
    local v16 = l_Dur_0 - 0.75;
    local function v17(v18, v19) --[[ Line: 73 ]] --[[ Name: setModelTrans ]]
        -- upvalues: v17 (copy)
        if v18:IsA("BasePart") then
            v18.Transparency = v19;
        end;
        for _, v21 in ipairs(v18:GetChildren()) do
            v17(v21, v19);
        end;
    end;
    v7:SetPrimaryPartCFrame(CFrame.new(l_StartPos_0, l_GoalPos_0) * v1);
    local v22 = v7:Clone();
    v7.Parent = workspace.Particles;
    local l_Wave1_0 = v7:FindFirstChild("Wave1");
    if l_Wave1_0 then
        l_Wave1_0 = l_Wave1_0:FindFirstChild("Sound");
        if l_Wave1_0 then
            l_Wave1_0:Play();
        end;
    end;
    local v24 = {};
    local v25 = {};
    local l_PrimaryPart_0 = v7.PrimaryPart;
    local v27 = {};
    for v28 = 1, 3 do
        local l_v7_FirstChild_0 = v7:FindFirstChild("Wave" .. v28);
        v24[l_v7_FirstChild_0] = l_v7_FirstChild_0.Size;
        v27[v28] = l_v7_FirstChild_0;
        v25[l_v7_FirstChild_0] = l_v7_FirstChild_0.Position.Y - l_PrimaryPart_0.Position.Y;
    end;
    local v30 = false;
    local function v50(v31, v32) --[[ Line: 118 ]] --[[ Name: updateWave ]]
        -- upvalues: l_Dur_0 (copy), v30 (ref), v7 (ref), v16 (copy), v22 (copy), l_StartPos_0 (ref), l_GoalPos_0 (ref), v1 (ref)
        if l_Dur_0 < v32 then
            if not v30 then
                v30 = true;
                v7.Wave1.WaterParticle.Enabled = false;
                v7.Wave3.WaterParticle.Enabled = false;
                v7.Wave1.Transparency = 1;
                v7.Wave2.Transparency = 1;
                v7.Wave3.Transparency = 1;
            end;
            return;
        else
            if v16 < v32 then
                local v33 = (v32 - v16) * 1.3333333333333333;
                local v34 = 0.25 + 0.75 * (v33 * v33);
                v7.Wave1.Transparency = v34;
                v7.Wave2.Transparency = v34;
                v7.Wave3.Transparency = v34;
            end;
            local v35 = math.abs((v31 - 0.5) * 2);
            v35 = 1 - v35 * v35;
            local v36 = v22:Clone();
            for v37 = 1, 3 do
                local l_v36_FirstChild_0 = v36:FindFirstChild("Wave" .. v37);
                local l_Size_0 = l_v36_FirstChild_0.Size;
                local v40 = (math.cos((v32 - v37 * 0.2) * 14) + 1) * 0.5;
                local v41 = l_Size_0.Y * v35;
                v41 = v41 * 0.5 + v41 * 0.5 * v40;
                local v42 = l_v36_FirstChild_0.Position.Y - l_Size_0.Y * 0.5 + v41 * 0.5;
                l_v36_FirstChild_0.Position = Vector3.new(l_v36_FirstChild_0.Position.X, v42, l_v36_FirstChild_0.Position.Z);
                l_v36_FirstChild_0.Size = Vector3.new(l_Size_0.X, v41, l_Size_0.Z);
            end;
            local v43 = l_StartPos_0:Lerp(l_GoalPos_0, v31);
            local v44 = v36.PrimaryPart.Size.Y * 0.5;
            local v45 = Vector3.new(v43.X, v43.Y + v44, v43.Z);
            local v46 = Vector3.new(l_GoalPos_0.X, l_GoalPos_0.Y + v44, l_GoalPos_0.Z);
            v36:SetPrimaryPartCFrame(CFrame.new(v45, v46) * v1);
            for v47 = 1, 3 do
                local l_v36_FirstChild_1 = v36:FindFirstChild("Wave" .. v47);
                local l_v7_FirstChild_1 = v7:FindFirstChild("Wave" .. v47);
                if l_v7_FirstChild_1 and l_v36_FirstChild_1 then
                    l_v7_FirstChild_1.Size = l_v36_FirstChild_1.Size;
                    l_v7_FirstChild_1.CFrame = l_v36_FirstChild_1.CFrame;
                end;
            end;
            v36:Destroy();
            return;
        end;
    end;
    local v51 = 0;
    local v52 = 1 / l_Dur_0;
    local v53 = nil;
    local function v56(v54) --[[ Line: 271 ]] --[[ Name: onRenderStepped ]]
        -- upvalues: v51 (ref), v52 (copy), v50 (copy), l_Dur_0 (copy), v53 (ref), v7 (ref)
        v51 = v51 + v54;
        local v55 = v51 * v52;
        v50(v55, v51);
        if v51 >= l_Dur_0 + 1 then
            v53:Disconnect();
            v7:Destroy();
        end;
    end;
    v53 = game:GetService("RunService").RenderStepped:Connect(v56);
end;