local l_Players_0 = game:GetService("Players");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_GuiService_0 = game:GetService("GuiService");
local v3 = require(script.Parent);
local v4 = {};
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
v4.Enable = function(_) --[[ Line: 34 ]] --[[ Name: Enable ]]
    -- upvalues: v6 (ref)
    v6.Visible = true;
end;
v4.Disable = function(_) --[[ Line: 38 ]] --[[ Name: Disable ]]
    -- upvalues: v6 (ref), v8 (ref)
    v6.Visible = false;
    v8();
end;
v4.Create = function(_, v15) --[[ Line: 43 ]] --[[ Name: Create ]]
    -- upvalues: v6 (ref), v9 (ref), v10 (ref), v3 (copy), v11 (ref), v7 (ref), l_UserInputService_0 (copy), v8 (ref), l_GuiService_0 (copy)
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
    local v16 = math.min(v15.AbsoluteSize.x, v15.AbsoluteSize.y) <= 500;
    local v17 = v16 and 70 or 120;
    local v18 = v16 and UDim2.new(0, v17 / 2 - 10, 1, -v17 - 20) or UDim2.new(0, v17 / 2, 1, -v17 * 1.75);
    v6 = Instance.new("Frame");
    v6.Name = "ThumbstickFrame";
    v6.Active = true;
    v6.Visible = false;
    v6.Size = UDim2.new(0, v17, 0, v17);
    v6.Position = v18;
    v6.BackgroundTransparency = 1;
    local l_ImageLabel_0 = Instance.new("ImageLabel");
    l_ImageLabel_0.Name = "OuterImage";
    l_ImageLabel_0.Image = "rbxasset://textures/ui/TouchControlsSheet.png";
    l_ImageLabel_0.ImageRectOffset = Vector2.new();
    l_ImageLabel_0.ImageRectSize = Vector2.new(220, 220);
    l_ImageLabel_0.BackgroundTransparency = 1;
    l_ImageLabel_0.Size = UDim2.new(0, v17, 0, v17);
    l_ImageLabel_0.Position = UDim2.new(0, 0, 0, 0);
    l_ImageLabel_0.Parent = v6;
    local l_ImageLabel_1 = Instance.new("ImageLabel");
    l_ImageLabel_1.Name = "StickImage";
    l_ImageLabel_1.Image = "rbxasset://textures/ui/TouchControlsSheet.png";
    l_ImageLabel_1.ImageRectOffset = Vector2.new(220, 0);
    l_ImageLabel_1.ImageRectSize = Vector2.new(111, 111);
    l_ImageLabel_1.BackgroundTransparency = 1;
    l_ImageLabel_1.Size = UDim2.new(0, v17 / 2, 0, v17 / 2);
    l_ImageLabel_1.Position = UDim2.new(0, v17 / 2 - v17 / 4, 0, v17 / 2 - v17 / 4);
    l_ImageLabel_1.ZIndex = 2;
    l_ImageLabel_1.Parent = v6;
    local v21 = nil;
    local function _(v22) --[[ Line: 94 ]] --[[ Name: doMove ]]
        -- upvalues: v3 (ref), v11 (ref), v17 (copy)
        v3:AddToPlayerMovement(-v11);
        v11 = v22 / (v17 / 2);
        local l_magnitude_0 = v11.magnitude;
        if l_magnitude_0 < 0.05 then
            v11 = Vector3.new();
        else
            v11 = v11.unit * ((l_magnitude_0 - 0.05) / 0.95);
            v11 = Vector3.new(v11.x, 0, v11.y);
        end;
        v3:AddToPlayerMovement(v11);
    end;
    local function v28(v25) --[[ Line: 113 ]] --[[ Name: moveStick ]]
        -- upvalues: v21 (ref), v6 (ref), l_ImageLabel_1 (copy)
        local v26 = Vector2.new(v25.x - v21.x, v25.y - v21.y);
        local v27 = math.min(v26.magnitude, v6.AbsoluteSize.x / 2);
        v26 = v26.unit * v27;
        l_ImageLabel_1.Position = UDim2.new(0, v26.x + l_ImageLabel_1.AbsoluteSize.x / 2, 0, v26.y + l_ImageLabel_1.AbsoluteSize.y / 2);
    end;
    v6.InputBegan:connect(function(v29) --[[ Line: 130 ]]
        -- upvalues: v7 (ref), v6 (ref), v21 (ref)
        if v7 or v29.UserInputType ~= Enum.UserInputType.Touch or v29.UserInputState ~= Enum.UserInputState.Begin then
            return;
        else
            v7 = v29;
            v6.Position = UDim2.new(0, v29.Position.x - v6.Size.X.Offset / 2, 0, v29.Position.y - v6.Size.Y.Offset / 2);
            v21 = Vector2.new(v6.AbsolutePosition.x + v6.AbsoluteSize.x / 2, v6.AbsolutePosition.y + v6.AbsoluteSize.y / 2);
            local _ = Vector2.new(v29.Position.x - v21.x, v29.Position.y - v21.y);
            return;
        end;
    end);
    v9 = l_UserInputService_0.TouchMoved:connect(function(v31, _) --[[ Line: 145 ]]
        -- upvalues: v7 (ref), v21 (ref), v6 (ref), v3 (ref), v11 (ref), v17 (copy), v28 (copy)
        if v31 == v7 then
            v21 = Vector2.new(v6.AbsolutePosition.x + v6.AbsoluteSize.x / 2, v6.AbsolutePosition.y + v6.AbsoluteSize.y / 2);
            local v33 = Vector2.new(v31.Position.x - v21.x, v31.Position.y - v21.y);
            v3:AddToPlayerMovement(-v11);
            v11 = v33 / (v17 / 2);
            local l_magnitude_1 = v11.magnitude;
            if l_magnitude_1 < 0.05 then
                v11 = Vector3.new();
            else
                v11 = v11.unit * ((l_magnitude_1 - 0.05) / 0.95);
                v11 = Vector3.new(v11.x, 0, v11.y);
            end;
            v3:AddToPlayerMovement(v11);
            v28(v31.Position);
        end;
    end);
    v8 = function() --[[ Line: 155 ]]
        -- upvalues: v6 (ref), v18 (copy), l_ImageLabel_1 (copy), v17 (copy), v7 (ref), v3 (ref), v11 (ref)
        v6.Position = v18;
        l_ImageLabel_1.Position = UDim2.new(0, v6.Size.X.Offset / 2 - v17 / 4, 0, v6.Size.Y.Offset / 2 - v17 / 4);
        v7 = nil;
        v3:AddToPlayerMovement(-v11);
        v11 = Vector3.new(0, 0, 0, 0);
        v3:SetIsJumping(false);
    end;
    v10 = l_UserInputService_0.TouchEnded:connect(function(v35, _) --[[ Line: 165 ]]
        -- upvalues: v7 (ref), v8 (ref)
        if v35 == v7 then
            v8();
        end;
    end);
    l_GuiService_0.MenuOpened:connect(function() --[[ Line: 171 ]]
        -- upvalues: v7 (ref), v8 (ref)
        if v7 then
            v8();
        end;
    end);
    v6.Parent = v15;
end;
return v4;