local l_Players_0 = game:GetService("Players");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_GuiService_0 = game:GetService("GuiService");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local _ = UserSettings().GameSettings;
local v6 = require(script.Parent);
local v7 = {};
local v8 = false;
while not l_Players_0.LocalPlayer do
    l_Players_0.PlayerAdded:wait();
end;
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local _ = {};
local v11 = nil;
local v12 = false;
local v13 = nil;
local v14 = nil;
local v15 = nil;
local v16 = {};
local v17 = nil;
local v18 = nil;
local v19 = nil;
local v20 = nil;
local v21 = nil;
local v22 = nil;
local v23 = nil;
local v24 = Vector3.new(0, 0, 0, 0);
local v25 = true;
local v26 = {
    0.10999999999999999, 
    0.30000000000000004, 
    0.4, 
    0.5, 
    0.6, 
    0.7, 
    0.75
};
local v27 = #v26;
local v28 = false;
local v29 = false;
local v30 = nil;
local v31 = nil;
local v32 = 0.3;
local v33 = 0.5;
local v34 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut);
local function _() --[[ Line: 85 ]] --[[ Name: isDynamicThumbstickEnabled ]]
    -- upvalues: v18 (ref)
    return v18 and v18.Visible;
end;
local function _(v36) --[[ Line: 89 ]] --[[ Name: enableAutoJump ]]
    -- upvalues: v18 (ref), l_LocalPlayer_0 (copy), v12 (ref)
    if v36 and v18 and v18.Visible then
        v12 = v36.AutoJumpEnabled == false and l_LocalPlayer_0.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice;
        v36.AutoJumpEnabled = true;
    end;
end;
local function v44(v38) --[[ Line: 99 ]] --[[ Name: onCharacterAdded ]]
    -- upvalues: l_LocalPlayer_0 (copy), v11 (ref), v18 (ref), v12 (ref)
    for _, v40 in ipairs(l_LocalPlayer_0.Character:GetChildren()) do
        if v40:IsA("Tool") then
            v11 = v40;
        end;
    end;
    v38.ChildAdded:Connect(function(v41) --[[ Line: 105 ]]
        -- upvalues: v11 (ref), v18 (ref), l_LocalPlayer_0 (ref), v12 (ref)
        if v41:IsA("Tool") then
            v11 = v41;
            return;
        else
            if v41:IsA("Humanoid") and v41 and v18 and v18.Visible then
                v12 = v41.AutoJumpEnabled == false and l_LocalPlayer_0.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice;
                v41.AutoJumpEnabled = true;
            end;
            return;
        end;
    end);
    v38.ChildRemoved:Connect(function(v42) --[[ Line: 112 ]]
        -- upvalues: v11 (ref)
        if v42:IsA("Tool") and v42 == v11 then
            v11 = nil;
        end;
    end);
    local l_Humanoid_0 = v38:FindFirstChildOfClass("Humanoid");
    if l_Humanoid_0 and l_Humanoid_0 and v18 and v18.Visible then
        v12 = l_Humanoid_0.AutoJumpEnabled == false and l_LocalPlayer_0.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice;
        l_Humanoid_0.AutoJumpEnabled = true;
    end;
end;
l_LocalPlayer_0.CharacterAdded:Connect(v44);
if l_LocalPlayer_0.Character then
    v44(l_LocalPlayer_0.Character);
end;
v7.Enable = function(_) --[[ Line: 134 ]] --[[ Name: Enable ]]
    -- upvalues: v8 (ref), v18 (ref), v6 (copy), l_LocalPlayer_0 (copy), v12 (ref)
    v8 = true;
    v18.Visible = true;
    local l_v6_Humanoid_0 = v6:GetHumanoid();
    if l_v6_Humanoid_0 and v18 and v18.Visible then
        v12 = l_v6_Humanoid_0.AutoJumpEnabled == false and l_LocalPlayer_0.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice;
        l_v6_Humanoid_0.AutoJumpEnabled = true;
    end;
end;
v7.Disable = function(_) --[[ Line: 141 ]] --[[ Name: Disable ]]
    -- upvalues: v8 (ref), v12 (ref), v6 (copy), v18 (ref), v19 (ref)
    v8 = false;
    if v12 then
        local l_v6_Humanoid_1 = v6:GetHumanoid();
        if l_v6_Humanoid_1 then
            l_v6_Humanoid_1.AutoJumpEnabled = false;
        end;
    end;
    v18.Visible = false;
    v19();
end;
v7.GetInputObject = function(_) --[[ Line: 153 ]] --[[ Name: GetInputObject ]]
    -- upvalues: v17 (ref)
    return v17;
end;
v7.Create = function(_, v51) --[[ Line: 157 ]] --[[ Name: Create ]]
    -- upvalues: v18 (ref), v20 (ref), v21 (ref), v23 (ref), v22 (ref), v13 (ref), v14 (ref), v15 (ref), v27 (copy), v16 (copy), v26 (copy), v17 (ref), v25 (ref), l_TweenService_0 (copy), v34 (copy), v32 (ref), v33 (ref), v30 (ref), v6 (copy), v24 (ref), l_LocalPlayer_0 (copy), v29 (ref), v28 (ref), l_UserInputService_0 (copy), v19 (ref), l_RunService_0 (copy), v31 (ref), l_GuiService_0 (copy)
    if v18 then
        v18:Destroy();
        v18 = nil;
        if v20 then
            v20:disconnect();
            v20 = nil;
        end;
        if v21 then
            v21:disconnect();
            v21 = nil;
        end;
        if v23 then
            v23:disconnect();
            v23 = nil;
        end;
        if v22 then
            v22:disconnect();
            v22 = nil;
        end;
    end;
    local v52 = 45;
    local v53 = 20;
    local v54 = 10;
    local v55 = v54 + 4;
    local v56 = 2;
    local v57 = 50;
    local l_AbsoluteSize_0 = v51.AbsoluteSize;
    if math.min(l_AbsoluteSize_0.x, l_AbsoluteSize_0.y) > 500 then
        v52 = v52 * 2;
        v53 = v53 * 2;
        v54 = v54 * 2;
        v55 = v55 * 2;
        v56 = v56 * 2;
        v57 = v57 * 2;
    end;
    local _ = Color3.fromRGB(255, 255, 255);
    local function v61(v60) --[[ Line: 199 ]] --[[ Name: layoutThumbstickFrame ]]
        -- upvalues: v18 (ref), v13 (ref)
        if v60 then
            v18.Size = UDim2.new(1, 0, 0.4, 0);
            v18.Position = UDim2.new(0, 0, 0.6, 0);
            v13.Size = UDim2.new(1, 0, 0.6, 0);
            v13.Position = UDim2.new(0, 0, 0, 0);
            return;
        else
            v18.Size = UDim2.new(0.4, 0, 0.6666666666666666, 0);
            v18.Position = UDim2.new(0, 0, 0.3333333333333333, 0);
            v13.Size = UDim2.new(1, 0, 1, 0);
            v13.Position = UDim2.new(0, 0, 0, 0);
            return;
        end;
    end;
    v13 = Instance.new("Frame");
    v13.Name = "GestureArea";
    v13.Active = false;
    v13.Visible = true;
    v13.BackgroundTransparency = 1;
    v13.BackgroundColor3 = Color3.fromRGB(0, 0, 0);
    v18 = Instance.new("Frame");
    v18.Name = "DynamicThumbstickFrame";
    v18.Active = false;
    v18.Visible = false;
    v18.BackgroundTransparency = 1;
    v18.BackgroundColor3 = Color3.fromRGB(0, 0, 0);
    v61();
    v14 = Instance.new("ImageLabel");
    v14.Name = "ThumbstickStart";
    v14.Visible = true;
    v14.BackgroundTransparency = 1;
    v14.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png";
    v14.ImageRectOffset = Vector2.new(1, 1);
    v14.ImageRectSize = Vector2.new(144, 144);
    v14.ImageColor3 = Color3.new(0, 0, 0);
    v14.AnchorPoint = Vector2.new(0.5, 0.5);
    v14.Position = UDim2.new(0, v53 * 3.3, 1, -v53 * 2.8);
    v14.Size = UDim2.new(0, v53 * 3.7, 0, v53 * 3.7);
    v14.ZIndex = 10;
    v14.Parent = v18;
    v15 = Instance.new("ImageLabel");
    v15.Name = "ThumbstickEnd";
    v15.Visible = true;
    v15.BackgroundTransparency = 1;
    v15.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png";
    v15.ImageRectOffset = Vector2.new(1, 1);
    v15.ImageRectSize = Vector2.new(144, 144);
    v15.AnchorPoint = Vector2.new(0.5, 0.5);
    v15.Position = v14.Position;
    v15.Size = UDim2.new(0, v52 * 0.8, 0, v52 * 0.8);
    v15.ZIndex = 10;
    v15.Parent = v18;
    for v62 = 1, v27 do
        v16[v62] = Instance.new("ImageLabel");
        v16[v62].Name = "ThumbstickMiddle";
        v16[v62].Visible = false;
        v16[v62].BackgroundTransparency = 1;
        v16[v62].Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png";
        v16[v62].ImageRectOffset = Vector2.new(1, 1);
        v16[v62].ImageRectSize = Vector2.new(144, 144);
        v16[v62].ImageTransparency = v26[v62];
        v16[v62].AnchorPoint = Vector2.new(0.5, 0.5);
        v16[v62].ZIndex = 9;
        v16[v62].Parent = v18;
    end;
    local v63 = nil;
    local function v70() --[[ Line: 271 ]] --[[ Name: onCurrentCameraChanged ]]
        -- upvalues: v63 (ref), v61 (copy)
        if v63 then
            v63:Disconnect();
            v63 = nil;
        end;
        local l_CurrentCamera_0 = workspace.CurrentCamera;
        if l_CurrentCamera_0 then
            local function v67() --[[ Line: 278 ]] --[[ Name: onViewportSizeChanged ]]
                -- upvalues: l_CurrentCamera_0 (copy), v61 (ref)
                local l_ViewportSize_0 = l_CurrentCamera_0.ViewportSize;
                local v66 = l_ViewportSize_0.X < l_ViewportSize_0.Y;
                v61(v66);
            end;
            v63 = l_CurrentCamera_0:GetPropertyChangedSignal("ViewportSize"):Connect(v67);
            local l_ViewportSize_1 = l_CurrentCamera_0.ViewportSize;
            local v69 = l_ViewportSize_1.X < l_ViewportSize_1.Y;
            v61(v69);
        end;
    end;
    workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(v70);
    if workspace.CurrentCamera then
        v70();
    end;
    v17 = nil;
    local v71 = nil;
    local v72 = nil;
    local v73 = nil;
    local v74 = nil;
    local v75 = {};
    local function v80(v76) --[[ Line: 297 ]] --[[ Name: fadeThumbstick ]]
        -- upvalues: v17 (ref), v25 (ref), v73 (ref), v74 (ref), v16 (ref), v75 (copy), l_TweenService_0 (ref), v14 (ref), v34 (ref), v15 (ref), v26 (ref)
        if not v76 and v17 then
            return;
        elseif v25 then
            return;
        else
            if v73 then
                v73:Cancel();
            end;
            if v74 then
                v74:Cancel();
            end;
            for v77 = 1, #v16 do
                if v75[v77] then
                    v75[v77]:Cancel();
                end;
            end;
            if v76 then
                v73 = l_TweenService_0:Create(v14, v34, {
                    ImageTransparency = 0
                });
                v73:Play();
                v74 = l_TweenService_0:Create(v15, v34, {
                    ImageTransparency = 0.2
                });
                v74:Play();
                for v78 = 1, #v16 do
                    v75[v78] = l_TweenService_0:Create(v16[v78], v34, {
                        ImageTransparency = v26[v78]
                    });
                    v75[v78]:Play();
                end;
                return;
            else
                v73 = l_TweenService_0:Create(v14, v34, {
                    ImageTransparency = 1
                });
                v73:Play();
                v74 = l_TweenService_0:Create(v15, v34, {
                    ImageTransparency = 1
                });
                v74:Play();
                for v79 = 1, #v16 do
                    v75[v79] = l_TweenService_0:Create(v16[v79], v34, {
                        ImageTransparency = 1
                    });
                    v75[v79]:Play();
                end;
                return;
            end;
        end;
    end;
    local function _(v81, v82) --[[ Line: 339 ]] --[[ Name: fadeThumbstickFrame ]]
        -- upvalues: v32 (ref), v33 (ref), v30 (ref)
        v32 = v81 * 0.5;
        v33 = v82;
        v30 = tick();
    end;
    local function v85(v84) --[[ Line: 345 ]] --[[ Name: doMove ]]
        -- upvalues: v6 (ref), v24 (ref), v56 (ref), v57 (ref)
        v6:AddToPlayerMovement(-v24);
        v24 = v84;
        if v24.magnitude < v56 then
            v24 = Vector3.new();
        else
            v24 = v24.unit * (1 - math.max(0, (v57 - v24.magnitude) / v57));
            v24 = Vector3.new(v24.x, 0, v24.y);
        end;
        v6:AddToPlayerMovement(v24);
    end;
    local function v100(v86, v87) --[[ Line: 362 ]] --[[ Name: layoutMiddleImages ]]
        -- upvalues: v52 (ref), v54 (ref), v53 (ref), v55 (ref), v27 (ref), v16 (ref)
        local v88 = v52 / 2 + v54;
        local v89 = v87 - v86;
        local v90 = v89.magnitude - v53 / 2 - v54;
        local l_unit_0 = v89.unit;
        local v92 = v55 * v27;
        local l_v55_0 = v55;
        if v92 < v90 then
            l_v55_0 = v90 / v27;
        end;
        for v94 = 1, v27 do
            local v95 = v16[v94];
            local v96 = v88 + l_v55_0 * (v94 - 2);
            local v97 = v88 + l_v55_0 * (v94 - 1);
            if v96 < v90 then
                local v98 = v87 - l_unit_0 * v97;
                local v99 = math.clamp(1 - (v97 - v90) / l_v55_0, 0, 1);
                v95.Visible = true;
                v95.Position = UDim2.new(0, v98.X, 0, v98.Y);
                v95.Size = UDim2.new(0, v54 * v99, 0, v54 * v99);
            else
                v95.Visible = false;
            end;
        end;
    end;
    local function v105(v101) --[[ Line: 393 ]] --[[ Name: moveStick ]]
        -- upvalues: v72 (ref), v18 (ref), v15 (ref), v100 (copy)
        local v102 = Vector2.new(v72.X, v72.Y) - v18.AbsolutePosition;
        local v103 = Vector2.new(v101.X, v101.Y) - v18.AbsolutePosition;
        local v104 = v103 - v102;
        v104 = v104 * math.min(v104.magnitude, v18.AbsoluteSize.X);
        v15.Position = UDim2.new(0, v103.X, 0, v103.Y);
        v100(v102, v103);
    end;
    v18.InputBegan:connect(function(v106) --[[ Line: 409 ]]
        -- upvalues: v17 (ref), v25 (ref), l_TweenService_0 (ref), v14 (ref), v15 (ref), v52 (ref), v71 (ref), v72 (ref), v18 (ref), v80 (copy), v105 (copy), l_LocalPlayer_0 (ref), v29 (ref), v28 (ref), v32 (ref), v33 (ref), v30 (ref)
        if v106.UserInputType ~= Enum.UserInputType.Touch or v106.UserInputState ~= Enum.UserInputState.Begin then
            return;
        elseif v17 then
            return;
        else
            if v25 then
                v25 = false;
                local v107 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0);
                l_TweenService_0:Create(v14, v107, {
                    Size = UDim2.new(0, 0, 0, 0)
                }):Play();
                l_TweenService_0:Create(v15, v107, {
                    Size = UDim2.new(0, v52, 0, v52), 
                    ImageColor3 = Color3.new(0, 0, 0)
                }):Play();
            end;
            v17 = v106;
            v71 = tick();
            v72 = v106.Position;
            local v108 = Vector2.new(v106.Position.X - v18.AbsolutePosition.X, v106.Position.Y - v18.AbsolutePosition.Y);
            v14.Visible = true;
            v14.Position = UDim2.new(0, v108.X, 0, v108.Y);
            v15.Visible = true;
            v15.Position = v14.Position;
            v80(true);
            v105(v106.Position);
            local l_PlayerGui_0 = l_LocalPlayer_0:FindFirstChildOfClass("PlayerGui");
            local v110 = false;
            if l_PlayerGui_0 then
                if l_PlayerGui_0.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeLeft or l_PlayerGui_0.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeRight then
                    v110 = v29;
                    v29 = true;
                elseif l_PlayerGui_0.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait then
                    v110 = v28;
                    v28 = true;
                end;
            end;
            if not v110 then
                v32 = 0.3;
                v33 = 0.5;
                v30 = tick();
            end;
            return;
        end;
    end);
    v20 = l_UserInputService_0.TouchMoved:connect(function(v111, _) --[[ Line: 461 ]]
        -- upvalues: v17 (ref), v72 (ref), v85 (copy), v105 (copy)
        if v111 == v17 then
            local v113 = Vector2.new(v111.Position.x - v72.x, v111.Position.y - v72.y);
            if math.abs(v113.x) > 0 or math.abs(v113.y) > 0 then
                v85(v113);
                v105(v111.Position);
            end;
        end;
    end);
    v19 = function(v114) --[[ Line: 472 ]]
        -- upvalues: v72 (ref), v17 (ref), v80 (copy), v6 (ref), v24 (ref)
        if v114 then
            local _ = Vector2.new(v114.Position.x - v72.x, v114.Position.y - v72.y);
        end;
        v17 = nil;
        v80(false);
        v6:AddToPlayerMovement(-v24);
        v24 = Vector3.new(0, 0, 0, 0);
    end;
    v23 = l_RunService_0.RenderStepped:Connect(function(_) --[[ Line: 484 ]]
        -- upvalues: v30 (ref), v32 (ref), v33 (ref), v18 (ref), v31 (ref)
        if v30 ~= nil then
            local v117 = tick() - v30;
            local v118 = v32 * 2 * v33;
            v18.BackgroundTransparency = 1 - math.min(v117 / v118, 1) * 0.35;
            if v118 < v117 then
                v31 = tick();
                v30 = nil;
                return;
            end;
        elseif v31 ~= nil then
            local v119 = tick() - v31;
            local v120 = v32 * 2 - v32 * 2 * v33;
            v18.BackgroundTransparency = math.min(v119 / v120, 1) * 0.35 + 0.65;
            if v120 < v119 then
                v31 = nil;
            end;
        end;
    end);
    v21 = l_UserInputService_0.TouchEnded:connect(function(v121, _) --[[ Line: 503 ]]
        -- upvalues: v17 (ref), v19 (ref)
        if v121 == v17 then
            v19(v121);
        end;
    end);
    l_GuiService_0.MenuOpened:connect(function() --[[ Line: 510 ]]
        -- upvalues: v17 (ref), v19 (ref)
        if v17 then
            v19(nil);
        end;
    end);
    local l_PlayerGui_1 = l_LocalPlayer_0:FindFirstChildOfClass("PlayerGui");
    while not l_PlayerGui_1 do
        l_LocalPlayer_0.ChildAdded:wait();
        l_PlayerGui_1 = l_LocalPlayer_0:FindFirstChildOfClass("PlayerGui");
    end;
    local v124 = nil;
    local v125 = true;
    if l_PlayerGui_1.CurrentScreenOrientation ~= Enum.ScreenOrientation.LandscapeLeft then
        v125 = l_PlayerGui_1.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeRight;
    end;
    local function _() --[[ Line: 526 ]] --[[ Name: longShowBackground ]]
        -- upvalues: v32 (ref), v33 (ref), v30 (ref)
        v32 = 2.5;
        v33 = 0.05;
        v30 = tick();
    end;
    v124 = l_PlayerGui_1.Changed:connect(function(v127) --[[ Line: 532 ]]
        -- upvalues: v125 (copy), l_PlayerGui_1 (ref), v124 (ref), v32 (ref), v33 (ref), v30 (ref), v28 (ref), v29 (ref)
        if v127 == "CurrentScreenOrientation" and (v125 and l_PlayerGui_1.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait or not v125 and l_PlayerGui_1.CurrentScreenOrientation ~= Enum.ScreenOrientation.Portrait) then
            v124:disconnect();
            v32 = 2.5;
            v33 = 0.05;
            v30 = tick();
            if v125 then
                v28 = true;
                return;
            else
                v29 = true;
            end;
        end;
    end);
    v13.Parent = v51.Parent;
    v18.Parent = v51;
    spawn(function() --[[ Line: 551 ]]
        -- upvalues: v32 (ref), v33 (ref), v30 (ref)
        if game:IsLoaded() then
            v32 = 2.5;
            v33 = 0.05;
            v30 = tick();
            return;
        else
            game.Loaded:Wait();
            v32 = 2.5;
            v33 = 0.05;
            v30 = tick();
            return;
        end;
    end);
end;
return v7;