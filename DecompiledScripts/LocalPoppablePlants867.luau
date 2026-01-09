local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Workspace_0 = game:GetService("Workspace");
local l_RunService_0 = game:GetService("RunService");
local l_Events_0 = require(l_ReplicatedStorage_0:WaitForChild("Events"));
local l_ModelScaler_0 = require(l_ReplicatedStorage_0:WaitForChild("ModelScaler"));
local l_NumberTween_0 = require(l_ReplicatedStorage_0:WaitForChild("NumberTween"));
local l_NumberCommas_0 = require(l_ReplicatedStorage_0:WaitForChild("NumberCommas"));
local l_RadialTimer_0 = require(l_ReplicatedStorage_0:WaitForChild("Gui"):WaitForChild("RadialTimer"));
local l_PetalTypes_0 = require(l_ReplicatedStorage_0:WaitForChild("PetalTypes"));
local l_Models_0 = script:WaitForChild("Models");
local v11 = {};
local v12 = Color3.fromRGB(31, 231, 68);
local v13 = Color3.fromRGB(0, 0, 0);
local function v30(v14, v15) --[[ Line: 32 ]] --[[ Name: generatePetals ]]
    -- upvalues: l_PetalTypes_0 (copy)
    local v16 = v14:FindFirstChild("CorePart") or v14.PrimaryPart;
    local l_Petal_0 = v14:FindFirstChild("Petal");
    if not v16 or not l_Petal_0 then
        return;
    else
        local l_CFrame_0 = v16.CFrame;
        local v19 = l_CFrame_0:Inverse() * l_Petal_0.CFrame;
        local v20 = math.atan2(v19.Z, v19.X);
        local v21 = l_Petal_0:Clone();
        for _, v23 in pairs(v14:GetChildren()) do
            if v23.Name == "Petal" then
                v23:Destroy();
            end;
        end;
        local v24 = #v15;
        if v24 == 0 then
            return;
        else
            for v25, v26 in ipairs(v15) do
                local v27 = v21:Clone();
                local v28 = l_PetalTypes_0[v26];
                if v28 and v28.Color then
                    v27.Color = v28.Color;
                else
                    v27.Color = Color3.new(1, 1, 1);
                end;
                local v29 = math.rad(v25 / v24 * 360) - v20;
                v27.CFrame = l_CFrame_0 * CFrame.Angles(0, -v29, 0) * v19;
                v27.Parent = v14;
            end;
            return;
        end;
    end;
end;
local function v41(_, v32) --[[ Line: 93 ]] --[[ Name: createHealthBar ]]
    -- upvalues: v13 (copy), v12 (copy)
    local l_BillboardGui_0 = Instance.new("BillboardGui");
    l_BillboardGui_0.Name = "PlantHealthGui";
    l_BillboardGui_0.Size = UDim2.new(9, 0, 3, 0);
    l_BillboardGui_0.StudsOffset = Vector3.new(0, 4.5, 0, 0);
    l_BillboardGui_0.AlwaysOnTop = true;
    l_BillboardGui_0.MaxDistance = 100;
    local l_TextLabel_0 = Instance.new("TextLabel");
    l_TextLabel_0.Name = "NameLabel";
    l_TextLabel_0.Parent = l_BillboardGui_0;
    l_TextLabel_0.BackgroundTransparency = 1;
    l_TextLabel_0.Position = UDim2.new(0.3, 0, 0.05, 0);
    l_TextLabel_0.Size = UDim2.new(0.7, 0, 0.35, 0);
    l_TextLabel_0.Font = Enum.Font.Highway;
    l_TextLabel_0.Text = v32;
    l_TextLabel_0.TextColor3 = Color3.new(1, 1, 1);
    l_TextLabel_0.TextStrokeTransparency = 0.4;
    l_TextLabel_0.TextScaled = true;
    local l_UITextSizeConstraint_0 = Instance.new("UITextSizeConstraint");
    l_UITextSizeConstraint_0.MaxTextSize = 32;
    l_UITextSizeConstraint_0.Parent = l_TextLabel_0;
    local l_Frame_0 = Instance.new("Frame");
    l_Frame_0.Name = "BarBackground";
    l_Frame_0.Parent = l_BillboardGui_0;
    l_Frame_0.BackgroundColor3 = v13;
    l_Frame_0.BackgroundTransparency = 0.5;
    l_Frame_0.Position = UDim2.new(0.3, 0, 0.45, 0);
    l_Frame_0.Size = UDim2.new(0.7, 0, 0.5, 0);
    l_Frame_0.BorderSizePixel = 0;
    local l_UICorner_0 = Instance.new("UICorner");
    l_UICorner_0.CornerRadius = UDim.new(0.5, 0);
    l_UICorner_0.Parent = l_Frame_0;
    local l_Frame_1 = Instance.new("Frame");
    l_Frame_1.Name = "Fill";
    l_Frame_1.Parent = l_Frame_0;
    l_Frame_1.BackgroundColor3 = v12;
    l_Frame_1.Size = UDim2.new(1, 0, 1, 0);
    l_Frame_1.BorderSizePixel = 0;
    l_Frame_1.ZIndex = 1;
    l_UICorner_0:Clone().Parent = l_Frame_1;
    local l_TextLabel_1 = Instance.new("TextLabel");
    l_TextLabel_1.Name = "StatsLabel";
    l_TextLabel_1.Parent = l_Frame_0;
    l_TextLabel_1.BackgroundTransparency = 1;
    l_TextLabel_1.Size = UDim2.new(1, 0, 1, 0);
    l_TextLabel_1.Font = Enum.Font.Highway;
    l_TextLabel_1.Text = "\240\159\140\186 ...";
    l_TextLabel_1.TextColor3 = Color3.new(1, 1, 1);
    l_TextLabel_1.TextStrokeTransparency = 0.5;
    l_TextLabel_1.TextScaled = true;
    l_TextLabel_1.ZIndex = 2;
    local l_UITextSizeConstraint_1 = Instance.new("UITextSizeConstraint");
    l_UITextSizeConstraint_1.MaxTextSize = 24;
    l_UITextSizeConstraint_1.Parent = l_TextLabel_1;
    return l_BillboardGui_0;
end;
local function v50(v42, v43) --[[ Line: 154 ]] --[[ Name: updateGui ]]
    -- upvalues: l_NumberCommas_0 (copy)
    local l_Gui_0 = v42.Gui;
    local l_StatsLabel_0 = l_Gui_0.BarBackground.StatsLabel;
    local l_Fill_0 = l_Gui_0.BarBackground.Fill;
    local l_MaxHP_0 = v42.MaxHP;
    local v48 = math.clamp(v43, 0, l_MaxHP_0);
    l_StatsLabel_0.Text = "\240\159\140\186 " .. l_NumberCommas_0(v48) .. " / " .. l_NumberCommas_0(l_MaxHP_0);
    local v49 = math.clamp(v48 / l_MaxHP_0, 0, 1);
    l_Fill_0.Size = UDim2.new(v49, 0, 1, 0);
end;
local function v74(v51, v52) --[[ Line: 170 ]] --[[ Name: spawnPlant ]]
    -- upvalues: v11 (copy), l_Models_0 (copy), v30 (copy), l_Workspace_0 (copy), l_ModelScaler_0 (copy), v41 (copy), l_RadialTimer_0 (copy), l_NumberTween_0 (copy), v50 (copy)
    if v11[v51.ID] then
        return;
    else
        local l_l_Models_0_FirstChild_0 = l_Models_0:FindFirstChild(v51.Type);
        if not l_l_Models_0_FirstChild_0 then
            return;
        else
            local v54 = l_l_Models_0_FirstChild_0:Clone();
            if v51.Petals and #v51.Petals > 0 then
                v30(v54, v51.Petals);
            end;
            if v51.Params.Shaker then
                warn("This is a shaker plant!");
                v54:FindFirstChild("CorePart"):FindFirstChild("ShakerSound"):Play();
            end;
            local l_SpawnSound_0 = v54:FindFirstChild("CorePart"):FindFirstChild("SpawnSound");
            if l_SpawnSound_0 then
                if v52 then
                    l_SpawnSound_0:Destroy();
                    l_SpawnSound_0 = nil;
                else
                    if l_SpawnSound_0.Playing then
                        l_SpawnSound_0:Stop();
                    end;
                    l_SpawnSound_0.Playing = false;
                end;
            end;
            local l_Happenings_0 = l_Workspace_0:WaitForChild("Happenings");
            local l_PoppablePlants_0 = l_Happenings_0:FindFirstChild("PoppablePlants");
            if not l_PoppablePlants_0 then
                l_PoppablePlants_0 = Instance.new("Folder");
                l_PoppablePlants_0.Name = "PoppablePlants";
                l_PoppablePlants_0.Parent = l_Happenings_0;
            end;
            v54.Parent = l_PoppablePlants_0;
            local v58 = l_ModelScaler_0.New(v54);
            local v59 = CFrame.new(v51.Pos);
            local v60 = v54.PrimaryPart or v54:WaitForChild("CorePart");
            local v61 = v54:FindFirstChild("GuiAttach", true) or v60;
            local v62 = v41(v54, v51.Type .. " (Lvl " .. v51.Level .. ")");
            v62.Parent = v61;
            local v63 = l_RadialTimer_0.new(v62, UDim2.new(0.02, 0, 0.14, 0), UDim2.new(0.72, 0, 0.72, 0), {
                FillColor = Color3.fromRGB(240, 188, 105), 
                BackgroundColor = Color3.fromRGB(85, 37, 28), 
                Transparency = 0.25
            });
            if not v52 then
                local v64 = l_SpawnSound_0 or script:FindFirstChild("SpawnSound");
                if v64 then
                    local v65 = v64 == l_SpawnSound_0 and v64 or v64:Clone();
                    if v65 ~= l_SpawnSound_0 then
                        v65.Parent = v60;
                    end;
                    v65.PlaybackSpeed = v65.PlaybackSpeed * 0.95 + v65.PlaybackSpeed * 0.1 * math.random();
                    v65:Play();
                    if v65 ~= l_SpawnSound_0 then
                        local l_v65_0 = v65 --[[ copy: 14 -> 17 ]];
                        task.delay(v65.TimeLength + 1, function() --[[ Line: 240 ]]
                            -- upvalues: l_v65_0 (copy)
                            if l_v65_0 then
                                l_v65_0:Destroy();
                            end;
                        end);
                    end;
                end;
            end;
            local l_l_Workspace_0_ServerTimeNow_0 = l_Workspace_0:GetServerTimeNow();
            local v68 = math.max(0, (v51.ExpirationTime or l_l_Workspace_0_ServerTimeNow_0) - l_l_Workspace_0_ServerTimeNow_0);
            local v69 = v51.LifeTime or 300;
            local v70 = {
                ID = v51.ID, 
                Model = v54, 
                Scaler = v58, 
                AnchorCF = v59, 
                Gui = v62, 
                Timer = v63, 
                MaxHP = v51.HP, 
                TargetScale = v51.Scale, 
                ExpirationTime = v51.ExpirationTime or l_l_Workspace_0_ServerTimeNow_0 + v69, 
                TotalDuration = v69, 
                Petals = v51.Petals
            };
            v11[v51.ID] = v70;
            if v52 then
                v58:Transform(v70.TargetScale, v59);
            else
                l_NumberTween_0.new({
                    Dur = 2, 
                    Start = 0.1, 
                    Goal = 1, 
                    EasingStyle = Enum.EasingStyle.Elastic, 
                    EasingDir = Enum.EasingDirection.Out, 
                    OnUpdate = function(v71) --[[ Line: 269 ]] --[[ Name: OnUpdate ]]
                        -- upvalues: v54 (copy), v58 (copy), v70 (copy), v59 (copy)
                        if not v54.Parent then
                            return;
                        else
                            local v72 = 6.283185307179586 * (1 - v71);
                            local v73 = CFrame.Angles(0, v72, 0);
                            v58:Transform(v71 * v70.TargetScale, v59 * v73);
                            return;
                        end;
                    end
                }):Play();
            end;
            v50(v70, v51.CurrentPollen or 0);
            v63:Update(math.clamp(v68 / v69, 0, 1), v68);
            return;
        end;
    end;
end;
local function _(v75, v76) --[[ Line: 286 ]] --[[ Name: updatePlant ]]
    -- upvalues: v11 (copy), v50 (copy)
    local v77 = v11[v75];
    if v77 then
        v50(v77, v76);
    end;
end;
local function v82(v79) --[[ Line: 291 ]] --[[ Name: removePlant ]]
    -- upvalues: v11 (copy), l_NumberTween_0 (copy)
    local v80 = v11[v79];
    if v80 then
        v11[v79] = nil;
        if v80.Gui then
            v80.Gui.Enabled = false;
        end;
        l_NumberTween_0.new({
            Dur = 0.15, 
            Start = 1, 
            Goal = 0, 
            EasingStyle = Enum.EasingStyle.Back, 
            EasingDir = Enum.EasingDirection.In, 
            OnUpdate = function(v81) --[[ Line: 300 ]] --[[ Name: OnUpdate ]]
                -- upvalues: v80 (copy)
                if not v80.Model.Parent then
                    return;
                else
                    v80.Scaler:Transform(v81 * v80.TargetScale, v80.AnchorCF);
                    return;
                end;
            end
        }):Play();
        task.delay(0.2, function() --[[ Line: 306 ]]
            -- upvalues: v80 (copy)
            if v80.Model then
                v80.Model:Destroy();
            end;
            if v80.Timer then
                v80.Timer:Destroy();
            end;
        end);
    end;
end;
v0.Init = function() --[[ Line: 313 ]] --[[ Name: Init ]]
    -- upvalues: l_Events_0 (copy), v74 (copy), v11 (copy), v50 (copy), v82 (copy), l_RunService_0 (copy), l_Workspace_0 (copy)
    l_Events_0.ClientListen("PoppablePlant_Spawn", function(v83) --[[ Line: 314 ]]
        -- upvalues: v74 (ref)
        v74(v83, false);
    end);
    l_Events_0.ClientListen("PoppablePlant_Update", function(v84, v85) --[[ Line: 315 ]]
        -- upvalues: v11 (ref), v50 (ref)
        local v86 = v11[v84];
        if v86 then
            v50(v86, v85);
        end;
    end);
    l_Events_0.ClientListen("PoppablePlant_Remove", function(v87) --[[ Line: 316 ]]
        -- upvalues: v82 (ref)
        v82(v87);
    end);
    l_Events_0.ClientListen("PoppablePlant_InitPlants", function(v88) --[[ Line: 317 ]]
        -- upvalues: v74 (ref)
        for _, v90 in pairs(v88) do
            v74(v90, true);
        end;
    end);
    l_RunService_0.Heartbeat:Connect(function() --[[ Line: 321 ]]
        -- upvalues: l_Workspace_0 (ref), v11 (ref)
        local l_l_Workspace_0_ServerTimeNow_1 = l_Workspace_0:GetServerTimeNow();
        for _, v93 in pairs(v11) do
            if v93.Timer then
                local v94 = math.max(0, v93.ExpirationTime - l_l_Workspace_0_ServerTimeNow_1);
                local v95 = math.clamp(v94 / v93.TotalDuration, 0, 1);
                v93.Timer:Update(v95, v94);
            end;
        end;
    end);
    task.spawn(function() --[[ Line: 332 ]]
        -- upvalues: l_Events_0 (ref)
        task.wait(1);
        l_Events_0.ClientCall("PoppablePlant_RequestInit");
    end);
end;
return v0;