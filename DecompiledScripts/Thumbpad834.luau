local l_Players_0 = game:GetService("Players");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_GuiService_0 = game:GetService("GuiService");
local v3 = {};
local v4 = require(script.Parent);
while not l_Players_0.LocalPlayer do
    wait();
end;
local _ = l_Players_0.LocalPlayer;
local v6 = nil;
local v7 = nil;
local v8 = nil;
local v9 = nil;
local v10 = nil;
local v11 = Vector3.new(0, 0, 0, 0);
local function _(v12, v13, v14, v15, v16, v17) --[[ Line: 35 ]] --[[ Name: createArrowLabel ]]
    local l_ImageLabel_0 = Instance.new("ImageLabel");
    l_ImageLabel_0.Name = v12;
    l_ImageLabel_0.Image = "rbxasset://textures/ui/DPadSheet.png";
    l_ImageLabel_0.ImageRectOffset = v16;
    l_ImageLabel_0.ImageRectSize = v17;
    l_ImageLabel_0.BackgroundTransparency = 1;
    l_ImageLabel_0.ImageColor3 = Color3.new(0.7450980392156863, 0.7450980392156863, 0.7450980392156863);
    l_ImageLabel_0.Size = v15;
    l_ImageLabel_0.Position = v14;
    l_ImageLabel_0.Parent = v13;
    return l_ImageLabel_0;
end;
v3.Enable = function(_) --[[ Line: 51 ]] --[[ Name: Enable ]]
    -- upvalues: v6 (ref)
    v6.Visible = true;
end;
v3.Disable = function(_) --[[ Line: 55 ]] --[[ Name: Disable ]]
    -- upvalues: v6 (ref), v8 (ref)
    v6.Visible = false;
    v8();
end;
v3.Create = function(_, v23) --[[ Line: 60 ]] --[[ Name: Create ]]
    -- upvalues: v6 (ref), v9 (ref), v10 (ref), v4 (copy), v11 (ref), v7 (ref), l_UserInputService_0 (copy), v8 (ref), l_GuiService_0 (copy)
    if v6 then
        v6:Destroy();
        v6 = nil;
        if v9 then
            v9:disconnect();
            v9 = nil;
        end;
        if v10 then
            v10:disconnect();
            v10 = nil;
        end;
    end;
    local v24 = math.min(v23.AbsoluteSize.x, v23.AbsoluteSize.y) <= 500;
    local v25 = v24 and 70 or 120;
    local v26 = v24 and UDim2.new(0, v25 * 1.25, 1, -v25 - 20) or UDim2.new(0, v25 / 2 - 10, 1, -v25 * 1.75 - 10);
    v6 = Instance.new("Frame");
    v6.Name = "ThumbpadFrame";
    v6.Visible = false;
    v6.Active = true;
    v6.Size = UDim2.new(0, v25 + 20, 0, v25 + 20);
    v6.Position = v26;
    v6.BackgroundTransparency = 1;
    local l_ImageLabel_1 = Instance.new("ImageLabel");
    l_ImageLabel_1.Name = "OuterImage";
    l_ImageLabel_1.Image = "rbxasset://textures/ui/TouchControlsSheet.png";
    l_ImageLabel_1.ImageRectOffset = Vector2.new(0, 0);
    l_ImageLabel_1.ImageRectSize = Vector2.new(220, 220);
    l_ImageLabel_1.BackgroundTransparency = 1;
    l_ImageLabel_1.Size = UDim2.new(0, v25, 0, v25);
    l_ImageLabel_1.Position = UDim2.new(0, 10, 0, 10);
    l_ImageLabel_1.Parent = v6;
    local v28 = v24 and UDim2.new(0, 32, 0, 32) or UDim2.new(0, 64, 0, 64);
    local v29 = UDim2.new(0, v28.X.Offset * 2, 0, v28.Y.Offset * 2);
    local v30 = Vector2.new(110, 110);
    local v31 = v24 and -4 or -9;
    local v32 = v24 and -28 or -55;
    local v33 = UDim2.new(0.5, -v28.X.Offset / 2, 1, v32);
    local v34 = Vector2.new(8, 8);
    local l_ImageLabel_2 = Instance.new("ImageLabel");
    l_ImageLabel_2.Name = "DownArrow";
    l_ImageLabel_2.Image = "rbxasset://textures/ui/DPadSheet.png";
    l_ImageLabel_2.ImageRectOffset = v34;
    l_ImageLabel_2.ImageRectSize = v30;
    l_ImageLabel_2.BackgroundTransparency = 1;
    l_ImageLabel_2.ImageColor3 = Color3.new(0.7450980392156863, 0.7450980392156863, 0.7450980392156863);
    l_ImageLabel_2.Size = v28;
    l_ImageLabel_2.Position = v33;
    l_ImageLabel_2.Parent = l_ImageLabel_1;
    local l_l_ImageLabel_2_0 = l_ImageLabel_2;
    v34 = UDim2.new(0.5, -v28.X.Offset / 2, 0, v31);
    l_ImageLabel_2 = Vector2.new(8, 266);
    local l_ImageLabel_3 = Instance.new("ImageLabel");
    l_ImageLabel_3.Name = "UpArrow";
    l_ImageLabel_3.Image = "rbxasset://textures/ui/DPadSheet.png";
    l_ImageLabel_3.ImageRectOffset = l_ImageLabel_2;
    l_ImageLabel_3.ImageRectSize = v30;
    l_ImageLabel_3.BackgroundTransparency = 1;
    l_ImageLabel_3.ImageColor3 = Color3.new(0.7450980392156863, 0.7450980392156863, 0.7450980392156863);
    l_ImageLabel_3.Size = v28;
    l_ImageLabel_3.Position = v34;
    l_ImageLabel_3.Parent = l_ImageLabel_1;
    v33 = l_ImageLabel_3;
    l_ImageLabel_2 = UDim2.new(0, v31, 0.5, -v28.Y.Offset / 2);
    l_ImageLabel_3 = Vector2.new(137, 137);
    local l_ImageLabel_4 = Instance.new("ImageLabel");
    l_ImageLabel_4.Name = "LeftArrow";
    l_ImageLabel_4.Image = "rbxasset://textures/ui/DPadSheet.png";
    l_ImageLabel_4.ImageRectOffset = l_ImageLabel_3;
    l_ImageLabel_4.ImageRectSize = v30;
    l_ImageLabel_4.BackgroundTransparency = 1;
    l_ImageLabel_4.ImageColor3 = Color3.new(0.7450980392156863, 0.7450980392156863, 0.7450980392156863);
    l_ImageLabel_4.Size = v28;
    l_ImageLabel_4.Position = l_ImageLabel_2;
    l_ImageLabel_4.Parent = l_ImageLabel_1;
    v34 = l_ImageLabel_4;
    l_ImageLabel_3 = UDim2.new(1, v32, 0.5, -v28.Y.Offset / 2);
    l_ImageLabel_4 = Vector2.new(8, 137);
    local l_ImageLabel_5 = Instance.new("ImageLabel");
    l_ImageLabel_5.Name = "RightArrow";
    l_ImageLabel_5.Image = "rbxasset://textures/ui/DPadSheet.png";
    l_ImageLabel_5.ImageRectOffset = l_ImageLabel_4;
    l_ImageLabel_5.ImageRectSize = v30;
    l_ImageLabel_5.BackgroundTransparency = 1;
    l_ImageLabel_5.ImageColor3 = Color3.new(0.7450980392156863, 0.7450980392156863, 0.7450980392156863);
    l_ImageLabel_5.Size = v28;
    l_ImageLabel_5.Position = l_ImageLabel_3;
    l_ImageLabel_5.Parent = l_ImageLabel_1;
    l_ImageLabel_2 = l_ImageLabel_5;
    l_ImageLabel_3 = function(v40, v41, v42) --[[ Line: 109 ]] --[[ Name: doTween ]]
        v40:TweenSizeAndPosition(v41, v42, Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
    end;
    l_ImageLabel_4 = nil;
    l_ImageLabel_5 = false;
    local v43 = false;
    local v44 = false;
    local v45 = false;
    local function v62(v46) --[[ Line: 118 ]] --[[ Name: doMove ]]
        -- upvalues: v4 (ref), v11 (ref), l_ImageLabel_4 (ref), v25 (copy), v44 (ref), v45 (ref), v33 (copy), v29 (copy), v28 (copy), v31 (copy), l_l_ImageLabel_2_0 (copy), v32 (copy), l_ImageLabel_5 (ref), v43 (ref), l_ImageLabel_2 (copy), v34 (copy)
        v4:AddToPlayerMovement(-v11);
        v11 = (Vector2.new(v46.x, v46.y) - l_ImageLabel_4) / (v25 / 2);
        local l_magnitude_0 = v11.magnitude;
        if l_magnitude_0 < 0.1 then
            v11 = Vector3.new(0, 0, 0, 0);
        else
            v11 = v11.unit * ((l_magnitude_0 - 0.1) / 0.9);
            if v11.magnitude == 0 then
                v11 = Vector3.new(0, 0, 0, 0);
            else
                v11 = Vector3.new(v11.x, 0, v11.y).Unit;
            end;
        end;
        v4:AddToPlayerMovement(v11);
        local v48 = v11:Dot((Vector3.new(0, 0, -1, 0)));
        local v49 = v11:Dot((Vector3.new(1, 0, 0, 0)));
        if v48 > 0.5 then
            if not v44 then
                local v50 = true;
                local v51 = false;
                v44 = v50;
                v45 = v51;
                v33:TweenSizeAndPosition(v29, UDim2.new(0.5, -v28.X.Offset, 0, v31 - v28.Y.Offset * 1.5), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
                l_l_ImageLabel_2_0:TweenSizeAndPosition(v28, UDim2.new(0.5, -v28.X.Offset / 2, 1, v32), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
            end;
        elseif v48 < -0.5 then
            if not v45 then
                local v52 = true;
                local v53 = false;
                v45 = v52;
                v44 = v53;
                l_l_ImageLabel_2_0:TweenSizeAndPosition(v29, UDim2.new(0.5, -v28.X.Offset, 1, v32 + v28.Y.Offset / 2), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
                v33:TweenSizeAndPosition(v28, UDim2.new(0.5, -v28.X.Offset / 2, 0, v31), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
            end;
        else
            local v54 = false;
            local v55 = false;
            v44 = v54;
            v45 = v55;
            l_l_ImageLabel_2_0:TweenSizeAndPosition(v28, UDim2.new(0.5, -v28.X.Offset / 2, 1, v32), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
            v33:TweenSizeAndPosition(v28, UDim2.new(0.5, -v28.X.Offset / 2, 0, v31), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
        end;
        if v49 > 0.5 then
            if not l_ImageLabel_5 then
                local v56 = true;
                local v57 = false;
                l_ImageLabel_5 = v56;
                v43 = v57;
                l_ImageLabel_2:TweenSizeAndPosition(v29, UDim2.new(1, v32 + v28.X.Offset / 2, 0.5, -v28.Y.Offset), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
                v34:TweenSizeAndPosition(v28, UDim2.new(0, v31, 0.5, -v28.Y.Offset / 2), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
                return;
            end;
        elseif v49 < -0.5 then
            if not v43 then
                local v58 = true;
                local v59 = false;
                v43 = v58;
                l_ImageLabel_5 = v59;
                v34:TweenSizeAndPosition(v29, UDim2.new(0, v31 - v28.X.Offset * 1.5, 0.5, -v28.Y.Offset), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
                l_ImageLabel_2:TweenSizeAndPosition(v28, UDim2.new(1, v32, 0.5, -v28.Y.Offset / 2), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
                return;
            end;
        else
            local v60 = false;
            local v61 = false;
            l_ImageLabel_5 = v60;
            v43 = v61;
            v34:TweenSizeAndPosition(v28, UDim2.new(0, v31, 0.5, -v28.Y.Offset / 2), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
            l_ImageLabel_2:TweenSizeAndPosition(v28, UDim2.new(1, v32, 0.5, -v28.Y.Offset / 2), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
        end;
    end;
    v6.InputBegan:connect(function(v63) --[[ Line: 180 ]]
        -- upvalues: v7 (ref), v6 (ref), l_ImageLabel_4 (ref), v62 (copy)
        if v7 or v63.UserInputType ~= Enum.UserInputType.Touch or v63.UserInputState ~= Enum.UserInputState.Begin then
            return;
        else
            v6.Position = UDim2.new(0, v63.Position.x - v6.AbsoluteSize.x / 2, 0, v63.Position.y - v6.Size.Y.Offset / 2);
            l_ImageLabel_4 = Vector2.new(v6.AbsolutePosition.x + v6.AbsoluteSize.x / 2, v6.AbsolutePosition.y + v6.AbsoluteSize.y / 2);
            v62(v63.Position);
            v7 = v63;
            return;
        end;
    end);
    v9 = l_UserInputService_0.TouchMoved:connect(function(v64, _) --[[ Line: 195 ]]
        -- upvalues: v7 (ref), v62 (copy)
        if v64 == v7 then
            v62(v7.Position);
        end;
    end);
    v8 = function() --[[ Line: 201 ]]
        -- upvalues: v4 (ref), v11 (ref), v6 (ref), v26 (copy), v7 (ref), v44 (ref), v45 (ref), v43 (ref), l_ImageLabel_5 (ref), l_l_ImageLabel_2_0 (copy), v28 (copy), v32 (copy), v33 (copy), v31 (copy), v34 (copy), l_ImageLabel_2 (copy)
        v4:AddToPlayerMovement(-v11);
        v11 = Vector3.new(0, 0, 0, 0);
        v4:SetIsJumping(false);
        v6.Position = v26;
        v7 = nil;
        local v66 = false;
        local v67 = false;
        local v68 = false;
        local v69 = false;
        v44 = v66;
        v45 = v67;
        v43 = v68;
        l_ImageLabel_5 = v69;
        l_l_ImageLabel_2_0:TweenSizeAndPosition(v28, UDim2.new(0.5, -v28.X.Offset / 2, 1, v32), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
        v33:TweenSizeAndPosition(v28, UDim2.new(0.5, -v28.X.Offset / 2, 0, v31), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
        v34:TweenSizeAndPosition(v28, UDim2.new(0, v31, 0.5, -v28.Y.Offset / 2), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
        l_ImageLabel_2:TweenSizeAndPosition(v28, UDim2.new(1, v32, 0.5, -v28.Y.Offset / 2), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
    end;
    v10 = l_UserInputService_0.TouchEnded:connect(function(v70) --[[ Line: 215 ]]
        -- upvalues: v7 (ref), v8 (ref)
        if v70 == v7 then
            v8();
        end;
    end);
    l_GuiService_0.MenuOpened:connect(function() --[[ Line: 221 ]]
        -- upvalues: v7 (ref), v8 (ref)
        if v7 then
            v8();
        end;
    end);
    v6.Parent = v23;
end;
return v3;