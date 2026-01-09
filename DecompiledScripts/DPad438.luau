local l_Players_0 = game:GetService("Players");
local l_GuiService_0 = game:GetService("GuiService");
local v2 = {};
local v3 = require(script.Parent);
while not l_Players_0.LocalPlayer do
    wait();
end;
local _ = l_Players_0.LocalPlayer;
local v5 = nil;
local v6 = nil;
local v7 = nil;
local v8 = {
    Vector3.new(1, 0, 0, 0), 
    Vector3.new(1, 0, 1, 0).Unit, 
    Vector3.new(0, 0, 1, 0), 
    Vector3.new(-1, 0, 1, 0).Unit, 
    Vector3.new(-1, 0, 0, 0), 
    Vector3.new(-1, 0, -1, 0).Unit, 
    Vector3.new(0, 0, -1, 0), 
    Vector3.new(1, 0, -1, 0).Unit
};
local l_atan2_0 = math.atan2;
local l_floor_0 = math.floor;
local function _(v11, v12, v13, v14, v15) --[[ Line: 45 ]] --[[ Name: createArrowLabel ]]
    -- upvalues: v5 (ref)
    local l_ImageLabel_0 = Instance.new("ImageLabel");
    l_ImageLabel_0.Name = v11;
    l_ImageLabel_0.Image = "rbxasset://textures/ui/DPadSheet.png";
    l_ImageLabel_0.ImageRectOffset = v14;
    l_ImageLabel_0.ImageRectSize = v15;
    l_ImageLabel_0.BackgroundTransparency = 1;
    l_ImageLabel_0.Size = v13;
    l_ImageLabel_0.Position = v12;
    l_ImageLabel_0.Parent = v5;
    return l_ImageLabel_0;
end;
local function _() --[[ Line: 59 ]] --[[ Name: getCenterPosition ]]
    -- upvalues: v5 (ref)
    return Vector2.new(v5.AbsolutePosition.x + v5.AbsoluteSize.x / 2, v5.AbsolutePosition.y + v5.AbsoluteSize.y / 2);
end;
v2.Enable = function(_) --[[ Line: 64 ]] --[[ Name: Enable ]]
    -- upvalues: v5 (ref)
    v5.Visible = true;
end;
v2.Disable = function(_) --[[ Line: 68 ]] --[[ Name: Disable ]]
    -- upvalues: v5 (ref), v7 (ref)
    v5.Visible = false;
    v7();
end;
v2.Create = function(_, v22) --[[ Line: 73 ]] --[[ Name: Create ]]
    -- upvalues: v5 (ref), v3 (copy), l_atan2_0 (copy), l_floor_0 (copy), v8 (copy), v6 (ref), v7 (ref), l_GuiService_0 (copy)
    if v5 then
        v5:Destroy();
        v5 = nil;
    end;
    local v23 = UDim2.new(0, 10, 1, -230);
    v5 = Instance.new("Frame");
    v5.Name = "DPadFrame";
    v5.Active = true;
    v5.Visible = false;
    v5.Size = UDim2.new(0, 192, 0, 192);
    v5.Position = v23;
    v5.BackgroundTransparency = 1;
    local v24 = UDim2.new(0, 23, 0, 23);
    local v25 = UDim2.new(0, 64, 0, 64);
    local v26 = Vector2.new(46, 46);
    local v27 = Vector2.new(128, 128);
    local v28 = UDim2.new(0.5, -32, 1, -64);
    local v29 = Vector2.new(0, 0);
    local l_ImageLabel_1 = Instance.new("ImageLabel");
    l_ImageLabel_1.Name = "BackButton";
    l_ImageLabel_1.Image = "rbxasset://textures/ui/DPadSheet.png";
    l_ImageLabel_1.ImageRectOffset = v29;
    l_ImageLabel_1.ImageRectSize = v27;
    l_ImageLabel_1.BackgroundTransparency = 1;
    l_ImageLabel_1.Size = v25;
    l_ImageLabel_1.Position = v28;
    l_ImageLabel_1.Parent = v5;
    local _ = l_ImageLabel_1;
    v29 = UDim2.new(0.5, -32, 0, 0);
    l_ImageLabel_1 = Vector2.new(0, 258);
    local l_ImageLabel_2 = Instance.new("ImageLabel");
    l_ImageLabel_2.Name = "ForwardButton";
    l_ImageLabel_2.Image = "rbxasset://textures/ui/DPadSheet.png";
    l_ImageLabel_2.ImageRectOffset = l_ImageLabel_1;
    l_ImageLabel_2.ImageRectSize = v27;
    l_ImageLabel_2.BackgroundTransparency = 1;
    l_ImageLabel_2.Size = v25;
    l_ImageLabel_2.Position = v29;
    l_ImageLabel_2.Parent = v5;
    v28 = l_ImageLabel_2;
    l_ImageLabel_1 = UDim2.new(0, 0, 0.5, -32);
    l_ImageLabel_2 = Vector2.new(129, 129);
    local l_ImageLabel_3 = Instance.new("ImageLabel");
    l_ImageLabel_3.Name = "LeftButton";
    l_ImageLabel_3.Image = "rbxasset://textures/ui/DPadSheet.png";
    l_ImageLabel_3.ImageRectOffset = l_ImageLabel_2;
    l_ImageLabel_3.ImageRectSize = v27;
    l_ImageLabel_3.BackgroundTransparency = 1;
    l_ImageLabel_3.Size = v25;
    l_ImageLabel_3.Position = l_ImageLabel_1;
    l_ImageLabel_3.Parent = v5;
    v29 = l_ImageLabel_3;
    l_ImageLabel_2 = UDim2.new(1, -64, 0.5, -32);
    l_ImageLabel_3 = Vector2.new(0, 129);
    local l_ImageLabel_4 = Instance.new("ImageLabel");
    l_ImageLabel_4.Name = "RightButton";
    l_ImageLabel_4.Image = "rbxasset://textures/ui/DPadSheet.png";
    l_ImageLabel_4.ImageRectOffset = l_ImageLabel_3;
    l_ImageLabel_4.ImageRectSize = v27;
    l_ImageLabel_4.BackgroundTransparency = 1;
    l_ImageLabel_4.Size = v25;
    l_ImageLabel_4.Position = l_ImageLabel_2;
    l_ImageLabel_4.Parent = v5;
    l_ImageLabel_1 = l_ImageLabel_4;
    l_ImageLabel_3 = UDim2.new(0.5, -32, 0.5, -32);
    l_ImageLabel_4 = Vector2.new(129, 0);
    local l_ImageLabel_5 = Instance.new("ImageLabel");
    l_ImageLabel_5.Name = "JumpButton";
    l_ImageLabel_5.Image = "rbxasset://textures/ui/DPadSheet.png";
    l_ImageLabel_5.ImageRectOffset = l_ImageLabel_4;
    l_ImageLabel_5.ImageRectSize = v27;
    l_ImageLabel_5.BackgroundTransparency = 1;
    l_ImageLabel_5.Size = v25;
    l_ImageLabel_5.Position = l_ImageLabel_3;
    l_ImageLabel_5.Parent = v5;
    l_ImageLabel_2 = l_ImageLabel_5;
    l_ImageLabel_4 = UDim2.new(0, 35, 0, 35);
    l_ImageLabel_5 = Vector2.new(129, 258);
    local l_ImageLabel_6 = Instance.new("ImageLabel");
    l_ImageLabel_6.Name = "ForwardLeftButton";
    l_ImageLabel_6.Image = "rbxasset://textures/ui/DPadSheet.png";
    l_ImageLabel_6.ImageRectOffset = l_ImageLabel_5;
    l_ImageLabel_6.ImageRectSize = v26;
    l_ImageLabel_6.BackgroundTransparency = 1;
    l_ImageLabel_6.Size = v24;
    l_ImageLabel_6.Position = l_ImageLabel_4;
    l_ImageLabel_6.Parent = v5;
    l_ImageLabel_3 = l_ImageLabel_6;
    l_ImageLabel_5 = UDim2.new(1, -55, 0, 35);
    l_ImageLabel_6 = Vector2.new(176, 258);
    local l_ImageLabel_7 = Instance.new("ImageLabel");
    l_ImageLabel_7.Name = "ForwardRightButton";
    l_ImageLabel_7.Image = "rbxasset://textures/ui/DPadSheet.png";
    l_ImageLabel_7.ImageRectOffset = l_ImageLabel_6;
    l_ImageLabel_7.ImageRectSize = v26;
    l_ImageLabel_7.BackgroundTransparency = 1;
    l_ImageLabel_7.Size = v24;
    l_ImageLabel_7.Position = l_ImageLabel_5;
    l_ImageLabel_7.Parent = v5;
    l_ImageLabel_4 = l_ImageLabel_7;
    l_ImageLabel_3.Visible = false;
    l_ImageLabel_4.Visible = false;
    l_ImageLabel_2.InputBegan:connect(function(_) --[[ Line: 104 ]]
        -- upvalues: v3 (ref)
        v3:DoJump();
    end);
    l_ImageLabel_5 = Vector3.new(0, 0, 0, 0);
    l_ImageLabel_6 = function(v39) --[[ Line: 109 ]] --[[ Name: normalizeDirection ]]
        -- upvalues: l_ImageLabel_2 (copy), v5 (ref), l_atan2_0 (ref), l_floor_0 (ref), l_ImageLabel_5 (ref), v8 (ref), l_ImageLabel_3 (copy), l_ImageLabel_4 (copy)
        local v40 = l_ImageLabel_2.AbsoluteSize.x / 2;
        local v41 = Vector2.new(v5.AbsolutePosition.x + v5.AbsoluteSize.x / 2, v5.AbsolutePosition.y + v5.AbsoluteSize.y / 2);
        local v42 = Vector2.new(v39.x - v41.x, v39.y - v41.y);
        if v40 < v42.magnitude then
            l_ImageLabel_5 = v8[l_floor_0(l_atan2_0(v42.y, v42.x) * 8 / 6.283185307179586 + 8.5) % 8 + 1];
        end;
        if not l_ImageLabel_3.Visible and l_ImageLabel_5 == v8[7] then
            l_ImageLabel_3.Visible = true;
            l_ImageLabel_4.Visible = true;
        end;
    end;
    v5.InputBegan:connect(function(v43) --[[ Line: 126 ]]
        -- upvalues: v6 (ref), v3 (ref), l_ImageLabel_5 (ref), l_ImageLabel_6 (copy)
        if v6 or v43.UserInputType ~= Enum.UserInputType.Touch then
            return;
        else
            v3:AddToPlayerMovement(-l_ImageLabel_5);
            v6 = v43;
            l_ImageLabel_6(v6.Position);
            v3:AddToPlayerMovement(l_ImageLabel_5);
            return;
        end;
    end);
    v5.InputChanged:connect(function(v44) --[[ Line: 139 ]]
        -- upvalues: v6 (ref), v3 (ref), l_ImageLabel_5 (ref), l_ImageLabel_6 (copy)
        if v44 == v6 then
            v3:AddToPlayerMovement(-l_ImageLabel_5);
            l_ImageLabel_6(v6.Position);
            v3:AddToPlayerMovement(l_ImageLabel_5);
            v3:SetIsJumping(false);
        end;
    end);
    v7 = function() --[[ Line: 148 ]]
        -- upvalues: v6 (ref), l_ImageLabel_3 (copy), l_ImageLabel_4 (copy), v3 (ref), l_ImageLabel_5 (ref)
        v6 = nil;
        l_ImageLabel_3.Visible = false;
        l_ImageLabel_4.Visible = false;
        v3:AddToPlayerMovement(-l_ImageLabel_5);
        l_ImageLabel_5 = Vector3.new(0, 0, 0, 0);
    end;
    v5.InputEnded:connect(function(v45) --[[ Line: 157 ]]
        -- upvalues: v6 (ref), v7 (ref)
        if v45 == v6 then
            v7();
        end;
    end);
    l_GuiService_0.MenuOpened:connect(function() --[[ Line: 163 ]]
        -- upvalues: v6 (ref), v7 (ref)
        if v6 then
            v7();
        end;
    end);
    v5.Parent = v22;
end;
return v2;