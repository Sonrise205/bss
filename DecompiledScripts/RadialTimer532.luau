local v0 = {};
v0.__index = v0;
local v1 = Color3.fromRGB(0, 0, 0);
local v2 = Color3.fromRGB(255, 255, 255);
v0.new = function(v3, v4, v5, v6) --[[ Line: 9 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v2 (copy), v1 (copy)
    local v7 = setmetatable({}, v0);
    v6 = v6 or {};
    local v8 = v6.FillColor or v2;
    local v9 = v6.BackgroundColor or v1;
    local v10 = v6.Transparency or 0;
    local l_Frame_0 = Instance.new("Frame");
    l_Frame_0.Name = "RadialTimer";
    l_Frame_0.Parent = v3;
    l_Frame_0.BackgroundTransparency = 1;
    l_Frame_0.Position = v4 or UDim2.new(0, 0, 0, 0);
    l_Frame_0.Size = v5 or UDim2.new(1, 0, 1, 0);
    l_Frame_0.SizeConstraint = Enum.SizeConstraint.RelativeYY;
    local l_Frame_1 = Instance.new("Frame");
    l_Frame_1.Name = "Background";
    l_Frame_1.Parent = l_Frame_0;
    l_Frame_1.BackgroundColor3 = v9;
    l_Frame_1.BackgroundTransparency = v10;
    l_Frame_1.Size = UDim2.new(1, 0, 1, 0);
    l_Frame_1.BorderSizePixel = 0;
    local l_UICorner_0 = Instance.new("UICorner");
    l_UICorner_0.CornerRadius = UDim.new(1, 0);
    l_UICorner_0.Parent = l_Frame_1;
    local l_Frame_2 = Instance.new("Frame");
    l_Frame_2.Name = "RightClip";
    l_Frame_2.Parent = l_Frame_1;
    l_Frame_2.BackgroundTransparency = 1;
    l_Frame_2.ClipsDescendants = true;
    l_Frame_2.Size = UDim2.new(0.5, 0, 1, 0);
    l_Frame_2.Position = UDim2.new(0.5, 0, 0, 0);
    local l_Frame_3 = Instance.new("Frame");
    l_Frame_3.Name = "Spinner";
    l_Frame_3.Parent = l_Frame_2;
    l_Frame_3.BackgroundColor3 = v8;
    l_Frame_3.AnchorPoint = Vector2.new(0.5, 0.5);
    l_Frame_3.Position = UDim2.new(0, 0, 0.5, 0);
    l_Frame_3.Size = UDim2.new(2, 0, 1, 0);
    l_Frame_3.BorderSizePixel = 0;
    l_Frame_3.Rotation = 0;
    local l_UICorner_1 = Instance.new("UICorner");
    l_UICorner_1.CornerRadius = UDim.new(0.5, 0);
    l_UICorner_1.Parent = l_Frame_3;
    local l_UIGradient_0 = Instance.new("UIGradient");
    l_UIGradient_0.Parent = l_Frame_3;
    l_UIGradient_0.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1), 
        NumberSequenceKeypoint.new(0.5, 1), 
        NumberSequenceKeypoint.new(0.501, v10), 
        NumberSequenceKeypoint.new(1, v10)
    });
    local l_Frame_4 = Instance.new("Frame");
    l_Frame_4.Name = "LeftClip";
    l_Frame_4.Parent = l_Frame_1;
    l_Frame_4.BackgroundTransparency = 1;
    l_Frame_4.ClipsDescendants = true;
    l_Frame_4.Size = UDim2.new(0.5, 0, 1, 0);
    l_Frame_4.Position = UDim2.new(0, 0, 0, 0);
    local l_Frame_5 = Instance.new("Frame");
    l_Frame_5.Name = "Spinner";
    l_Frame_5.Parent = l_Frame_4;
    l_Frame_5.BackgroundColor3 = v8;
    l_Frame_5.AnchorPoint = Vector2.new(0.5, 0.5);
    l_Frame_5.Position = UDim2.new(1, 0, 0.5, 0);
    l_Frame_5.Size = UDim2.new(2, 0, 1, 0);
    l_Frame_5.BorderSizePixel = 0;
    l_Frame_5.Rotation = 0;
    local l_UICorner_2 = Instance.new("UICorner");
    l_UICorner_2.CornerRadius = UDim.new(0.5, 0);
    l_UICorner_2.Parent = l_Frame_5;
    local l_UIGradient_1 = Instance.new("UIGradient");
    l_UIGradient_1.Parent = l_Frame_5;
    l_UIGradient_1.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, v10), 
        NumberSequenceKeypoint.new(0.5, v10), 
        NumberSequenceKeypoint.new(0.501, 1), 
        NumberSequenceKeypoint.new(1, 1)
    });
    local l_TextLabel_0 = Instance.new("TextLabel");
    l_TextLabel_0.Name = "TimeLabel";
    l_TextLabel_0.Parent = l_Frame_1;
    l_TextLabel_0.BackgroundTransparency = 1;
    l_TextLabel_0.Size = UDim2.new(0.8, 0, 0.8, 0);
    l_TextLabel_0.Position = UDim2.new(0.1, 0, 0.1, 0);
    l_TextLabel_0.Font = Enum.Font.Highway;
    l_TextLabel_0.Text = "...";
    l_TextLabel_0.TextColor3 = Color3.new(1, 1, 1);
    l_TextLabel_0.TextStrokeTransparency = 0.5;
    l_TextLabel_0.TextScaled = true;
    l_TextLabel_0.ZIndex = 5;
    v7.Container = l_Frame_0;
    v7.RightSpinner = l_Frame_3;
    v7.LeftSpinner = l_Frame_5;
    v7.RightGradient = l_UIGradient_0;
    v7.LeftGradient = l_UIGradient_1;
    v7.Label = l_TextLabel_0;
    return v7;
end;
v0.Update = function(v23, v24, v25) --[[ Line: 133 ]] --[[ Name: Update ]]
    local v26 = math.clamp(v24, 0, 1);
    if v26 > 0.99 then
        v26 = 1;
    end;
    if v26 > 0.5 then
        v23.RightSpinner.Visible = true;
        v23.LeftGradient.Rotation = 0;
        local v27 = (1 - v26) * 2;
        v23.RightGradient.Rotation = v27 * 180;
    else
        v23.RightSpinner.Visible = false;
        v23.RightGradient.Rotation = 180;
        local v28 = (0.5 - v26) * 2;
        v23.LeftGradient.Rotation = v28 * 180;
    end;
    if v25 then
        v23.Label.Text = tostring((math.ceil(v25)));
    end;
end;
v0.SetVisible = function(v29, v30) --[[ Line: 162 ]] --[[ Name: SetVisible ]]
    v29.Container.Visible = v30;
end;
v0.Destroy = function(v31) --[[ Line: 166 ]] --[[ Name: Destroy ]]
    if v31.Container then
        v31.Container:Destroy();
    end;
    v31.Container = nil;
    v31.RightSpinner = nil;
    v31.LeftSpinner = nil;
    v31.RightGradient = nil;
    v31.LeftGradient = nil;
    v31.Label = nil;
end;
return v0;