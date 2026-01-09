local v0 = {};
local v1 = nil;
local v2 = nil;
v0.GetScreenGui = function() --[[ Line: 7 ]] --[[ Name: GetScreenGui ]]
    -- upvalues: v1 (ref), v2 (ref), v0 (copy)
    local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
    if not l_LocalPlayer_0 then
        return nil;
    else
        while not v1 do
            v1 = l_LocalPlayer_0:WaitForChild("PlayerGui", 5);
        end;
        while not v2 do
            v2 = v1:WaitForChild("ScreenGui", 5);
        end;
        v0.GetScreenGui = function() --[[ Line: 25 ]]
            -- upvalues: v2 (ref)
            return v2;
        end;
        return v2;
    end;
end;
v0.GetScreenSize = function(v4) --[[ Line: 32 ]] --[[ Name: GetScreenSize ]]
    -- upvalues: v0 (copy)
    if not v4 then
        v4 = v0.GetScreenGui();
    end;
    local l_X_0 = v4.AbsoluteSize.X;
    local l_Y_0 = v4.AbsoluteSize.Y;
    local _ = nil;
    local _ = nil;
    if l_Y_0 < l_X_0 then
        return l_X_0, l_Y_0;
    else
        return l_Y_0, l_X_0;
    end;
end;
local v9 = nil;
local v10 = nil;
v0.GetTileSize = function(v11) --[[ Line: 83 ]] --[[ Name: GetTileSize ]]
    -- upvalues: v9 (ref), v10 (ref), v0 (copy)
    if v9 then
        return v9, v10;
    else
        local _, v13 = v0.GetScreenSize(v11);
        v9 = 80;
        v10 = 1;
        if v13 < 500 then
            v10 = 50 / v9;
            v9 = 50;
        end;
        return v9, v10;
    end;
end;
v0.GetTileScale = function() --[[ Line: 111 ]] --[[ Name: GetTileScale ]]
    -- upvalues: v0 (copy), v10 (ref)
    v0.GetTileSize();
    return v10;
end;
v0.ResizeGui = function(v14, v15, v16) --[[ Line: 117 ]] --[[ Name: ResizeGui ]]
    -- upvalues: v0 (copy)
    local _, v18 = v0.GetTileSize(v15);
    if v18 > 0.99 and v18 < 1.01 then
        return;
    else
        local v19 = v16 or v18;
        local v20 = {};
        local function v21(v22) --[[ Line: 129 ]] --[[ Name: storeVisibleSettings ]]
            -- upvalues: v20 (copy), v21 (copy)
            if v22:IsA("GuiObject") then
                v20[v22] = v22.Visible;
                v22.Visible = true;
            end;
            for _, v24 in ipairs(v22:GetChildren()) do
                v21(v24);
            end;
        end;
        v21(v14);
        local function _(v25) --[[ Line: 143 ]] --[[ Name: resizeUDim2 ]]
            -- upvalues: v18 (copy)
            local l_X_1 = v25.X;
            local l_Y_1 = v25.Y;
            return UDim2.new(l_X_1.Scale, l_X_1.Offset * v18, l_Y_1.Scale, l_Y_1.Offset * v18);
        end;
        local function v29(v30) --[[ Line: 149 ]] --[[ Name: resizeOffsets ]]
            -- upvalues: v19 (copy), v29 (copy), v18 (copy)
            if v30:FindFirstChild("ScreenScaler") then
                local l_ScreenScaler_0 = v30.ScreenScaler;
                l_ScreenScaler_0.Scale = l_ScreenScaler_0.Scale * v19;
                return;
            else
                for _, v33 in ipairs(v30:GetChildren()) do
                    v29(v33);
                end;
                if v30:IsA("GuiObject") then
                    if not v30:FindFirstChild("SkipResizeSize") then
                        local l_Size_0 = v30.Size;
                        local l_X_2 = l_Size_0.X;
                        local l_Y_2 = l_Size_0.Y;
                        v30.Size = UDim2.new(l_X_2.Scale, l_X_2.Offset * v18, l_Y_2.Scale, l_Y_2.Offset * v18);
                    end;
                    if not v30:FindFirstChild("SkipResizePosition") then
                        local l_Position_0 = v30.Position;
                        local l_X_3 = l_Position_0.X;
                        local l_Y_3 = l_Position_0.Y;
                        v30.Position = UDim2.new(l_X_3.Scale, l_X_3.Offset * v18, l_Y_3.Scale, l_Y_3.Offset * v18);
                    end;
                    if v30:IsA("TextLabel") or v30:IsA("TextButton") then
                        v30.TextSize = v30.TextSize * v18;
                        return;
                    elseif v30:IsA("ScrollingFrame") then
                        v30.ScrollBarThickness = v30.ScrollBarThickness * v18;
                        return;
                    end;
                elseif v30:IsA("UICorner") then
                    local l_CornerRadius_0 = v30.CornerRadius;
                    v30.CornerRadius = UDim.new(l_CornerRadius_0.Scale, l_CornerRadius_0.Offset * v18);
                    return;
                elseif v30:IsA("UIStroke") then
                    v30.Thickness = v30.Thickness * v18;
                    return;
                elseif v30:IsA("UIListLayout") then
                    local l_Padding_0 = v30.Padding;
                    v30.Padding = UDim.new(l_Padding_0.Scale, l_Padding_0.Offset * v18);
                    return;
                elseif v30:IsA("UIGridLayout") then
                    local l_CellSize_0 = v30.CellSize;
                    local l_X_4 = l_CellSize_0.X;
                    local l_Y_4 = l_CellSize_0.Y;
                    v30.CellSize = UDim2.new(l_X_4.Scale, l_X_4.Offset * v18, l_Y_4.Scale, l_Y_4.Offset * v18);
                    l_CellSize_0 = v30.CellPadding;
                    l_X_4 = l_CellSize_0.X;
                    l_Y_4 = l_CellSize_0.Y;
                    v30.CellPadding = UDim2.new(l_X_4.Scale, l_X_4.Offset * v18, l_Y_4.Scale, l_Y_4.Offset * v18);
                end;
                return;
            end;
        end;
        v29(v14);
        for v45, v46 in pairs(v20) do
            v45.Visible = v46;
        end;
        return;
    end;
end;
v0.CheckIfMobile = function() --[[ Line: 211 ]] --[[ Name: CheckIfMobile ]]
    -- upvalues: v0 (copy)
    return v0.GetTileScale() < 0.99;
end;
v0.IsMobile = v0.CheckIfMobile;
return v0;