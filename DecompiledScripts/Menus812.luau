local v0 = {};
local v1 = nil;
v0.GetCursorLayer = function() --[[ Line: 10 ]] --[[ Name: GetCursorLayer ]]
    -- upvalues: v1 (ref)
    if v1 then
        return v1;
    else
        v1 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("CursorLayer");
        return v1;
    end;
end;
local v2 = require(game.ReplicatedStorage.Gui.MouseoverBox);
local v3 = require(game.ReplicatedStorage.ScreenInfo);
local v4, v5 = v3.GetTileSize();
local v6 = nil;
local v7 = nil;
local v8, v9 = v3.GetScreenSize();
v6 = v8;
v7 = v9;
v8 = nil;
if v5 < 0.7 then
    v8 = 5.5;
else
    v8 = math.max(math.floor((v7 - v4) / v4), 7);
    if not game:GetService("UserInputService").KeyboardEnabled then
        v8 = math.max(5.5, v8 - 2);
    end;
end;
v9 = UDim2.new(0, v4 * 4, 0, v4 * v8);
local v10 = UDim2.new(0, v4 * 4, 0, v4);
local _ = v4 * 0.125;
local v12 = UDim2.new(0, v4 * 0.7, 0, v4 * 0.7);
local v13 = v12:lerp(UDim2.new(), 0.15000000000000002);
local l_TitleBar_0 = script:WaitForChild("TitleBar");
v3.ResizeGui(l_TitleBar_0);
v0.GetDefaultRowSize = function(_) --[[ Line: 117 ]] --[[ Name: GetDefaultRowSize ]]
    -- upvalues: v10 (copy)
    return v10 + UDim2.new();
end;
local function _(v16) --[[ Line: 128 ]] --[[ Name: newGuiElem ]]
    local v17 = Instance.new(v16);
    v17.BorderSizePixel = 2;
    return v17;
end;
local function _(v19, v20) --[[ Line: 134 ]] --[[ Name: eSetColor ]]
    v19.BackgroundColor3 = v20;
    v19.BorderColor3 = v20:lerp(Color3.new(0, 0, 0), 0.2);
end;
local _ = {};
local v182 = {
    Open = function(v23, v24) --[[ Line: 145 ]]
        -- upvalues: v12 (copy)
        if v23.IsOpen then
            return;
        else
            v23.IsOpen = true;
            v23.AlertOn = false;
            v23.UpdateAlert();
            if v23.Tab ~= nil then
                local l_Tab_0 = v23.Tab;
                local l_Icon_0 = l_Tab_0.Icon;
                if l_Icon_0 then
                    if v23.Decal == nil then
                        l_Icon_0.BackgroundTransparency = 0;
                    else
                        l_Icon_0.ImageTransparency = 0;
                    end;
                end;
                if v24 then
                    l_Tab_0.Size = v12;
                else
                    local l_l_Tab_0_0 = l_Tab_0 --[[ copy: 2 -> 8 ]];
                    spawn(function() --[[ Line: 168 ]]
                        -- upvalues: l_l_Tab_0_0 (copy), v12 (ref)
                        l_l_Tab_0_0:TweenSize(v12, "Out", "Quad", 0.1, true);
                    end);
                end;
            end;
            if v23.Parent ~= nil then
                local l_Children_0 = v23.Parent.Children;
                for _, v30 in pairs(l_Children_0) do
                    if v30 ~= v23 then
                        v30.Close(v24);
                    end;
                end;
            end;
            local l_Frame_0 = v23.Frame;
            if l_Frame_0 ~= nil then
                v23.ConstructContent();
                local v32 = nil;
                v32 = v23.OpenRightToLeft and -1 or 0;
                if v24 then
                    l_Frame_0.Position = UDim2.new(v32, 0, 0, 0);
                else
                    l_Frame_0:TweenPosition(UDim2.new(v32, 0, 0, 0), "Out", "Quint", 0.25, true);
                end;
            end;
            for _, v34 in ipairs(v23.OnOpen) do
                v34();
            end;
            return;
        end;
    end, 
    Close = function(v35, v36) --[[ Line: 251 ]]
        -- upvalues: v13 (copy)
        if not v35.IsOpen then
            return;
        else
            v35.IsOpen = false;
            if v35.OnClose then
                for _, v38 in ipairs(v35.OnClose) do
                    v38(v35);
                end;
            end;
            if v35.Tab ~= nil then
                local l_Tab_1 = v35.Tab;
                local l_Icon_1 = l_Tab_1.Icon;
                if l_Icon_1 then
                    if v35.Decal == nil then
                        l_Icon_1.BackgroundTransparency = 0.2;
                    else
                        l_Icon_1.ImageTransparency = 0.2;
                    end;
                end;
                if v36 then
                    l_Tab_1.Size = v13;
                else
                    l_Tab_1:TweenSize(v13, "Out", "Quad", 0.1, true);
                end;
            end;
            for _, v42 in ipairs(v35.Children) do
                v42.Close(v36);
            end;
            local l_Frame_1 = v35.Frame;
            if l_Frame_1 ~= nil then
                local v44 = nil;
                v44 = v35.OpenRightToLeft and 0.01 or -1.01;
                if v36 then
                    l_Frame_1.Position = UDim2.new(v44, 0, 0, 0);
                    v35.ClearContent();
                    return;
                else
                    l_Frame_1:TweenPosition(UDim2.new(v44, 0, 0, 0), "Out", "Quint", 0.25, true, function() --[[ Line: 345 ]]
                        -- upvalues: v35 (copy)
                        if not v35.IsOpen then
                            v35.ClearContent();
                        end;
                    end);
                end;
            end;
            return;
        end;
    end, 
    OpenWithParent = function(v45, _) --[[ Line: 362 ]]
        if v45.Parent then
            v45.Parent.OpenWithParent();
            v45.Open();
        end;
    end, 
    CloseWithParent = function(v47, _) --[[ Line: 372 ]]
        if v47.Parent then
            v47.Parent.CloseWithParent();
            return;
        else
            v47.Close();
            return;
        end;
    end, 
    Toggle = function(v49, v50) --[[ Line: 383 ]]
        if v49.IsOpen then
            v49.Close(v50);
            return;
        else
            v49.Open(v50);
            return;
        end;
    end, 
    AddChild = function(v51, v52) --[[ Line: 400 ]]
        table.insert(v51.Children, v52);
        v51.ChildrenByName[v52.Name] = v52;
        v52.Parent = v51;
        if v51.MenuSize and not v52.MenuSize then
            v52.MenuSize = v51.MenuSize;
        end;
    end, 
    MakeChild = function(v53, v54, v55) --[[ Line: 412 ]]
        -- upvalues: v0 (copy)
        if v55 == nil then
            v55 = v53.Color;
        end;
        local v56 = v0.Make(v54, v55);
        v53.AddChild(v56);
        return v56;
    end, 
    GetChild = function(v57, v58) --[[ Line: 419 ]]
        return v57.ChildrenByName[v58];
    end, 
    AddRow = function(v59, v60, v61) --[[ Line: 423 ]]
        if v61 then
            local l_v60_0 = v60;
            v60 = function() --[[ Line: 430 ]]
                -- upvalues: l_v60_0 (copy), v61 (copy)
                local v63 = l_v60_0();
                if type(v63) ~= "userdata" then
                    return v63;
                else
                    if v61.Center then
                        local l_BoolValue_0 = Instance.new("BoolValue");
                        l_BoolValue_0.Name = "MenuCenterX";
                        l_BoolValue_0.Value = true;
                        l_BoolValue_0.Parent = v63;
                    end;
                    if v61.SkipPadY then
                        local l_BoolValue_1 = Instance.new("BoolValue");
                        l_BoolValue_1.Name = "SkipPadY";
                        l_BoolValue_1.Value = true;
                        l_BoolValue_1.Parent = v63;
                    end;
                    return v63;
                end;
            end;
        end;
        table.insert(v59.Rows, v60);
    end, 
    Construct = function(v66) --[[ Line: 460 ]]
        -- upvalues: v13 (copy), v2 (copy)
        if v66.Frame ~= nil then
            v66.Frame:Destroy();
        end;
        local v67 = v66.CreateFrame();
        local v68 = 0;
        for _, v70 in ipairs(v66.Children) do
            if v70.HasTab then
                v68 = v68 + 1;
                break;
            end;
        end;
        if v66.GamepadDoOnOpen then
            v66.RemoveOnOpen(v66.GamepadDoOnOpen);
            v66.GamepadDoOnOpen = nil;
        end;
        if v66.GamepadDoOnClose then
            v66.RemoveOnClose(v66.GamepadDoOnClose);
            v66.GamepadDoOnClose = nil;
        end;
        local v71 = nil;
        local v72 = "ButtonBCloseMenu" .. tostring(v66);
        v71 = function() --[[ Line: 498 ]]
            -- upvalues: v72 (copy), v66 (copy)
            local l_ContextActionService_0 = game:GetService("ContextActionService");
            l_ContextActionService_0:BindAction(v72, function(_, v75, _) --[[ Line: 503 ]]
                -- upvalues: v66 (ref)
                if v75 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass;
                else
                    v66.Close();
                    return;
                end;
            end, false, Enum.KeyCode.ButtonB);
            local v77 = nil;
            local l_Content_0 = v66.Frame:FindFirstChild("Content");
            if l_Content_0 then
                v77 = l_Content_0:GetPropertyChangedSignal("CanvasPosition"):Connect(function() --[[ Line: 516 ]]
                    -- upvalues: l_Content_0 (copy)
                    l_Content_0.CanvasPosition = Vector2.new(0, l_Content_0.CanvasPosition.Y);
                end);
            end;
            local v79 = require(game.ReplicatedStorage.Gui.GamepadUtil);
            if not v79.UseGamepadUI() then
                local v80 = nil;
                v80 = function() --[[ Line: 526 ]]
                    -- upvalues: l_ContextActionService_0 (copy), v72 (ref), v80 (ref), v66 (ref), v77 (ref)
                    l_ContextActionService_0:UnbindAction(v72);
                    if v80 then
                        v66.RemoveOnClose(v80);
                        v80 = nil;
                    end;
                    if v77 then
                        v77:Disconnect();
                        v77 = nil;
                    end;
                    v66.GamepadDoOnClose = nil;
                end;
                v66.DoOnClose(v80);
                v66.GamepadDoOnClose = v80;
                return;
            elseif game.GamepadService.GamepadCursorEnabled then
                local v81 = nil;
                v81 = function() --[[ Line: 563 ]]
                    -- upvalues: l_ContextActionService_0 (copy), v72 (ref), v81 (ref), v66 (ref), v77 (ref)
                    l_ContextActionService_0:UnbindAction(v72);
                    if v81 then
                        v66.RemoveOnClose(v81);
                        v81 = nil;
                    end;
                    if v77 then
                        v77:Disconnect();
                        v77 = nil;
                    end;
                    v66.GamepadDoOnClose = nil;
                end;
                v66.DoOnClose(v81);
                v66.GamepadDoOnClose = v81;
                return;
            else
                v79.EnableCursor(v66.Tab);
                local v82 = nil;
                v82 = function() --[[ Line: 589 ]]
                    -- upvalues: l_ContextActionService_0 (copy), v72 (ref), v79 (copy), v82 (ref), v66 (ref), v77 (ref)
                    l_ContextActionService_0:UnbindAction(v72);
                    v79.DisableCursor();
                    if v82 then
                        v66.RemoveOnClose(v82);
                        v82 = nil;
                    end;
                    if v77 then
                        v77:Disconnect();
                        v77 = nil;
                    end;
                    v66.GamepadDoOnClose = nil;
                end;
                v66.DoOnClose(v82);
                v66.GamepadDoOnClose = v82;
                return;
            end;
        end;
        v66.DoOnOpen(v71);
        v66.GamepadDoOnOpen = v71;
        if v68 > 0 then
            local v83 = v66.RowSize.X.Offset * 0.25 * 0.7;
            local v84 = v66.RowSize.Y.Offset * 0.7;
            local _ = UDim2.new(0, v83, 0, v84);
            local l_Frame_2 = Instance.new("Frame");
            l_Frame_2.BackgroundColor3 = Color3.fromRGB(0, 0, 0);
            l_Frame_2.BackgroundTransparency = 1;
            l_Frame_2.BorderSizePixel = 0;
            l_Frame_2.Size = UDim2.new(0, v83 * 6, 0, v84);
            l_Frame_2.Parent = v67.ChildTabs;
            l_Frame_2.Position = UDim2.new(0, 0, 0, v66.RowSize.Y.Offset * 0.15000000000000002);
            v68 = 0;
            for _, v88 in ipairs(v66.Children) do
                if v88.HasTab then
                    local l_ImageButton_0 = Instance.new("ImageButton");
                    l_ImageButton_0.BorderSizePixel = 0;
                    l_ImageButton_0.AutoButtonColor = false;
                    l_ImageButton_0.AnchorPoint = Vector2.new(0.5, 1);
                    l_ImageButton_0.Size = v13;
                    l_ImageButton_0.BackgroundColor3 = v88.Color;
                    l_ImageButton_0.BackgroundTransparency = 0.5;
                    l_ImageButton_0.BackgroundTransparency = 1;
                    l_ImageButton_0.ImageTransparency = 1;
                    local v90 = (v68 + 0.5) * v83;
                    if v66.TabsRightToLeft then
                        v90 = -v90;
                    end;
                    l_ImageButton_0.Position = UDim2.new(0, v90, 0, v84 * 1.15);
                    l_ImageButton_0.Parent = v67.ChildTabs;
                    l_ImageButton_0.MouseButton1Click:Connect(function(_) --[[ Line: 661 ]]
                        -- upvalues: v88 (copy)
                        v88.Toggle();
                    end);
                    local l_ImageLabel_0 = Instance.new("ImageLabel");
                    l_ImageLabel_0.Name = "Icon";
                    l_ImageLabel_0.Parent = l_ImageButton_0;
                    l_ImageLabel_0.AnchorPoint = Vector2.new(0.5, 0.5);
                    l_ImageLabel_0.Position = UDim2.new(0.5, 0, 0.5, 0);
                    l_ImageLabel_0.Size = UDim2.new(1, 0, 1, 0);
                    local l_ImageButton_1 = Instance.new("ImageButton");
                    l_ImageButton_1.Name = "Alert";
                    l_ImageButton_1.AnchorPoint = Vector2.new(0.45, 0.45);
                    l_ImageButton_1.Parent = l_ImageButton_0;
                    l_ImageButton_1.Size = UDim2.new(0, 0, 0, 0);
                    l_ImageButton_1.Image = script.AlertDecal.Texture;
                    l_ImageButton_1.Position = UDim2.new(0.9, 0, 0.15, 0);
                    l_ImageButton_1.BackgroundTransparency = 1;
                    l_ImageButton_1.BorderSizePixel = 0;
                    v88.Tab = l_ImageButton_0;
                    if v88.Decal ~= nil then
                        l_ImageButton_0.Icon.Image = v88.Decal;
                        l_ImageButton_0.Icon.BackgroundTransparency = 1;
                    end;
                    v68 = v68 + 1;
                    local v94 = v88.DisplayName or v88.Name;
                    v2.Register(l_ImageButton_0, "   " .. v94);
                end;
            end;
        end;
        local l_Children_1 = v67:WaitForChild("Children");
        for _, v97 in ipairs(v66.Children) do
            v97.Construct().Parent = l_Children_1;
        end;
        if v66.Parent == nil then
            v66.Close(true);
        end;
        if v66.OnConstruct then
            for _, v99 in pairs(v66.OnConstruct) do
                v99();
            end;
        end;
        return v67;
    end, 
    ConstructContent = function(v100) --[[ Line: 737 ]]
        -- upvalues: l_TitleBar_0 (copy)
        if not v100.ContentVisible then
            if v100.Frame then
                v100.Frame.Active = false;
            end;
            return;
        elseif not v100.Frame then
            return;
        else
            v100.Frame.Active = true;
            local l_Content_1 = v100.Frame:FindFirstChild("Content");
            v100.Canvas = l_Content_1;
            l_Content_1.ScrollBarThickness = v100.ScrollBarThickness;
            l_Content_1.ScrollingEnabled = true;
            l_Content_1.ScrollingDirection = Enum.ScrollingDirection.Y;
            l_Content_1:ClearAllChildren();
            local l_RowPadY_0 = v100.RowPadY;
            local l_l_RowPadY_0_0 = l_RowPadY_0;
            local v104 = 0;
            local function _(v105) --[[ Line: 778 ]]
                -- upvalues: l_l_RowPadY_0_0 (ref)
                v105.Position = UDim2.new(0, 0, 0, l_l_RowPadY_0_0);
            end;
            local l_Offset_0 = l_Content_1.Size.X.Offset;
            if v100.ForceVerticalScrollBarVisible then
                l_Offset_0 = l_Offset_0 - v100.ScrollBarThickness;
            end;
            local v108 = nil;
            v108 = v100.RowsUnsized and function(v109) --[[ Line: 794 ]]
                -- upvalues: l_Offset_0 (ref), l_l_RowPadY_0_0 (ref), l_RowPadY_0 (copy)
                local l_MenuCenterX_0 = v109:FindFirstChild("MenuCenterX");
                if l_MenuCenterX_0 and l_MenuCenterX_0.Value then
                    local l_Offset_1 = v109.Size.X.Offset;
                    local v112 = (l_Offset_0 - l_Offset_1) * 0.5;
                    v109.Position = UDim2.new(0, v112, 0, l_l_RowPadY_0_0);
                else
                    v109.Position = UDim2.new(0, 0, 0, l_l_RowPadY_0_0);
                end;
                local l_Offset_2 = v109.Size.Y.Offset;
                if not v109:FindFirstChild("SkipPadY") then
                    l_Offset_2 = l_Offset_2 + l_RowPadY_0;
                end;
                l_l_RowPadY_0_0 = l_l_RowPadY_0_0 + l_Offset_2;
            end or function(v114) --[[ Line: 818 ]]
                -- upvalues: v100 (copy), l_l_RowPadY_0_0 (ref), v104 (ref), l_RowPadY_0 (copy)
                v114.Size = v100.RowSize;
                v114.Position = UDim2.new(0, 0, 0, l_l_RowPadY_0_0);
                v104 = v104 + 1;
                local l_Offset_3 = v100.RowSize.Y.Offset;
                if not v114:FindFirstChild("SkipPadY") then
                    l_Offset_3 = l_Offset_3 + l_RowPadY_0;
                end;
                l_l_RowPadY_0_0 = l_l_RowPadY_0_0 + l_Offset_3;
            end;
            local function v116(v117) --[[ Line: 834 ]] --[[ Name: addRow ]]
                -- upvalues: l_l_RowPadY_0_0 (ref), l_RowPadY_0 (copy), l_TitleBar_0 (ref), v100 (copy), v116 (copy), l_Content_1 (copy), v108 (ref), v104 (ref)
                if typeof(v117) == "table" then
                    for v118, v119 in pairs(v117) do
                        if v118 == "TitleBar" then
                            l_l_RowPadY_0_0 = l_l_RowPadY_0_0 - l_RowPadY_0;
                            local v120 = l_TitleBar_0:Clone();
                            local v121 = v119.Color or v100.Color;
                            v120.BackgroundColor3 = v121;
                            v120.TextLabel.BackgroundColor3 = v121;
                            v120.TextLabel.Text = v119.Name;
                            if v119.TextSize then
                                v120.TextLabel.TextSize = v119.TextSize;
                            else
                                v120.TextLabel.TextScaled = string.len(v119.Name) >= 18;
                            end;
                            v120.MouseButton1Click:Connect(function(_) --[[ Line: 862 ]]
                                -- upvalues: v100 (ref)
                                v100.Toggle();
                            end);
                            v116(v120);
                        end;
                    end;
                    return;
                else
                    local l_status_0, l_result_0 = pcall(function() --[[ Line: 877 ]]
                        -- upvalues: v117 (copy), l_Content_1 (ref)
                        v117.Parent = l_Content_1;
                    end);
                    if not l_status_0 then
                        print("Menu error: " .. l_result_0);
                        print("Suspect: " .. v117.Name);
                    end;
                    v108(v117);
                    v104 = v104 + 1;
                    return;
                end;
            end;
            for _, v126 in ipairs(v100.Rows) do
                local v127 = v126(l_Content_1);
                if v127 then
                    v116(v127);
                end;
            end;
            if v100.ForcedContentCanvasSize ~= nil then
                l_Content_1.CanvasSize = v100.ForcedContentCanvasSize;
                return;
            else
                if v100.ForceVerticalScrollBarVisible and l_l_RowPadY_0_0 < l_Content_1.Size.Y.Offset then
                    l_l_RowPadY_0_0 = l_Content_1.Size.Y.Offset + 1;
                end;
                l_Content_1.CanvasSize = UDim2.new(1, 0, 0, l_l_RowPadY_0_0);
                return;
            end;
        end;
    end, 
    ClearContent = function(v128) --[[ Line: 949 ]]
        if not v128.ContentVisible then
            return;
        elseif v128.Frame == nil then
            return;
        else
            local l_Content_2 = v128.Frame:FindFirstChild("Content");
            if not v128.PreserveScrollPosition then
                l_Content_2.CanvasPosition = Vector2.new(0, 0);
            end;
            l_Content_2:ClearAllChildren();
            if v128.OnClearContent then
                for _, v131 in ipairs(v128.OnClearContent) do
                    v131(v128);
                end;
            end;
            return;
        end;
    end, 
    CreateFrame = function(v132) --[[ Line: 969 ]]
        -- upvalues: v9 (copy), v10 (copy)
        local l_Name_0 = v132.Name;
        local l_Color_0 = v132.Color;
        local v135 = nil;
        v135 = v132.BlockMouse and "ImageButton" or "Frame";
        local v136 = nil;
        v136 = if v132.MenuSize then v132.MenuSize else if v132.SizeYScale then UDim2.new(v9.X.Scale, v9.X.Offset, v9.Y.Scale * v132.SizeYScale, v9.Y.Offset * v132.SizeYScale) else v9;
        local v137 = Instance.new(v135);
        v137.Name = l_Name_0;
        v137.Size = v136;
        v137.BackgroundTransparency = 1;
        v137.Active = false;
        v137.Selectable = v132.FrameSelectable;
        if v132.BlockMouse then
            v137.AutoButtonColor = false;
        end;
        local l_Frame_3 = Instance.new("Frame");
        l_Frame_3.BackgroundTransparency = 1;
        l_Frame_3.Size = UDim2.new(1, 0, 1, 0);
        l_Frame_3.Name = "Backstage";
        l_Frame_3.Parent = v137;
        if v132.ContentVisible then
            local l_ScrollingFrame_0 = Instance.new("ScrollingFrame");
            l_ScrollingFrame_0.BorderSizePixel = 2;
            local l_l_ScrollingFrame_0_0 = l_ScrollingFrame_0;
            l_l_ScrollingFrame_0_0.Name = "Content";
            l_ScrollingFrame_0 = v132.ContentColor or l_Color_0:lerp(Color3.new(0, 0, 0), 0.2);
            l_l_ScrollingFrame_0_0.BackgroundColor3 = l_ScrollingFrame_0;
            l_l_ScrollingFrame_0_0.BorderColor3 = l_ScrollingFrame_0:lerp(Color3.new(0, 0, 0), 0.2);
            l_l_ScrollingFrame_0_0.Size = UDim2.new(0, v136.Width.Offset, 0, v136.Height.Offset - v10.Height.Offset);
            l_l_ScrollingFrame_0_0.CanvasSize = v136;
            l_l_ScrollingFrame_0_0.ScrollBarThickness = v132.ScrollBarThickness;
            l_l_ScrollingFrame_0_0.Parent = v137;
            l_l_ScrollingFrame_0_0.Position = UDim2.new(0, 0, 0, v10.Y.Offset);
            l_l_ScrollingFrame_0_0.BackgroundTransparency = v132.BackgroundTransparency;
        end;
        local l_Frame_4 = Instance.new("Frame");
        l_Frame_4.BackgroundTransparency = 1;
        l_Frame_4.Size = UDim2.new(1, 0, 1, 0);
        l_Frame_4.Name = "Children";
        l_Frame_4.Parent = v137;
        local l_Frame_5 = Instance.new("Frame");
        l_Frame_5.BackgroundTransparency = 1;
        l_Frame_4.Size = UDim2.new(1, 0, 1, 0);
        l_Frame_5.Name = "ChildTabs";
        l_Frame_5.Parent = v137;
        v132.Frame = v137;
        return v137;
    end, 
    ForceContentCanvasSize = function(v143, v144) --[[ Line: 1070 ]]
        if not v144 then
            v143.ForcedContentCanvasSize = nil;
            return;
        else
            v143.ForcedContentCanvasSize = v144;
            if v143.Frame and v143.Frame.Content then
                v143.Frame.Content.CanvasSize = v144;
            end;
            return;
        end;
    end, 
    VisibleRowSize = function(v145) --[[ Line: 1086 ]]
        local l_RowSize_0 = v145.RowSize;
        return UDim2.new(l_RowSize_0.X.Scale, l_RowSize_0.X.Offset - v145.ScrollBarThickness, l_RowSize_0.Y.Scale, l_RowSize_0.Y.Offset);
    end, 
    SetRowHeightScale = function(v147, v148) --[[ Line: 1099 ]]
        -- upvalues: v10 (copy)
        v147.RowSize = UDim2.new(v10.X.Scale, v10.X.Offset, v10.Y.Scale, (math.floor(v10.Y.Offset * v148 + 0.5)));
    end, 
    Alert = function(v149) --[[ Line: 1111 ]]
        v149.ShakeTab();
        if not v149.AlertOn and not v149.IsOpen then
            v149.AlertOn = true;
            v149.UpdateAlert();
        end;
    end, 
    ShakeTab = function(v150) --[[ Line: 1126 ]]
        local l_Tab_2 = v150.Tab;
        if not l_Tab_2 then
            return;
        else
            local l_Icon_2 = l_Tab_2.Icon;
            if not l_Icon_2 then
                return;
            else
                l_Icon_2.Size = UDim2.new(0.75, 0, 0.75, 0);
                l_Icon_2:TweenSize(UDim2.new(1, 0, 1, 0), "Out", "Elastic", 1, true);
                return;
            end;
        end;
    end, 
    UpdateAlert = function(v153) --[[ Line: 1147 ]]
        if v153.Tab == nil then
            return;
        elseif v153.Tab.Icon == nil then
            return;
        else
            local l_Alert_0 = v153.Tab.Alert;
            if l_Alert_0 == nil then
                return;
            elseif v153.AlertOn then
                l_Alert_0:TweenSize(UDim2.new(0.4, 0, 0.4, 0), "Out", "Elastic", 0.5, true);
                return;
            else
                l_Alert_0:TweenSize(UDim2.new(0, 0, 0, 0), "Out", "Quad", 0.25, true);
                return;
            end;
        end;
    end, 
    UpdateAlerts = function(v155) --[[ Line: 1181 ]]
        v155.UpdateAlert();
        for _, v157 in ipairs(v155.Children) do
            v157.UpdateAlerts();
        end;
    end, 
    MakeContentInvisible = function(v158) --[[ Line: 1191 ]]
        v158.ContentVisible = false;
    end, 
    ShowGuiObject = function(v159) --[[ Line: 1201 ]]
        v159.Frame.Visible = true;
    end, 
    HideGuiObject = function(v160) --[[ Line: 1210 ]]
        v160.Frame.Visible = false;
    end, 
    DoOnClearContent = function(v161, v162) --[[ Line: 1220 ]]
        if not v161.OnClearContent then
            v161.OnClearContent = {
                v162
            };
            return;
        else
            table.insert(v161.OnClearContent, v162);
            return;
        end;
    end, 
    DoOnOpen = function(v163, v164) --[[ Line: 1231 ]]
        if not v163.OnOpen then
            v163.OnOpen = {
                v164
            };
            return;
        else
            table.insert(v163.OnOpen, v164);
            return;
        end;
    end, 
    DoOnClose = function(v165, v166) --[[ Line: 1243 ]]
        if not v165.OnClose then
            v165.OnClose = {
                v166
            };
            return;
        else
            table.insert(v165.OnClose, v166);
            return;
        end;
    end, 
    DoOnConstruct = function(v167, v168) --[[ Line: 1257 ]]
        if not v167.OnConstruct then
            v167.OnConstruct = {
                v168
            };
            return;
        else
            table.insert(v167.OnConstruct, v168);
            return;
        end;
    end, 
    RemoveOnOpen = function(v169, v170) --[[ Line: 1268 ]]
        if not v169.OnOpen then
            return;
        else
            local v171 = {};
            for _, v173 in ipairs(v169.OnOpen) do
                if v173 ~= v170 then
                    table.insert(v171, v173);
                end;
            end;
            v169.OnOpen = v171;
            return;
        end;
    end, 
    RemoveOnClose = function(v174, v175) --[[ Line: 1280 ]]
        if not v174.OnClose then
            return;
        else
            local v176 = {};
            for _, v178 in ipairs(v174.OnClose) do
                if v178 ~= v175 then
                    table.insert(v176, v178);
                end;
            end;
            v174.OnClose = v176;
            return;
        end;
    end, 
    ChildIsOpen = function(v179) --[[ Line: 1295 ]]
        for _, v181 in ipairs(v179.Children) do
            if v181.IsOpen then
                return true;
            else
                return v181:ChildIsOpen();
            end;
        end;
        return false;
    end
};
v0.Make = function(v183, v184) --[[ Line: 1306 ]] --[[ Name: Make ]]
    -- upvalues: v5 (copy), v10 (copy), v4 (copy), v182 (copy)
    local v185 = {
        Name = v183, 
        Parent = nil, 
        IsOpen = true, 
        Frame = nil, 
        HasTab = false, 
        ScrollBarThickness = 12 * v5, 
        ForceVerticalScrollBarVisible = false, 
        RowSize = v10, 
        RowsUnsized = true, 
        RowPadY = v4 * 0.125, 
        BackgroundTransparency = 0, 
        Tab = nil, 
        ContentVisible = true, 
        ForcedContentCanvasSize = nil, 
        Decal = nil, 
        Color = v184, 
        Rows = {}, 
        RowsByName = {}, 
        Children = {}, 
        ChildrenByName = {}, 
        PreserveScrollPosition = false, 
        OnOpen = {}, 
        OnClose = {}, 
        OnClearContent = {}, 
        AlertOn = false
    };
    for v186, v187 in pairs(v182) do
        v185[v186] = function(...) --[[ Line: 1349 ]]
            -- upvalues: v187 (copy), v185 (copy)
            return v187(v185, ...);
        end;
    end;
    return v185;
end;
return v0;