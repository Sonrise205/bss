local v0 = {};
local _ = require(game.ReplicatedStorage.CellTools);
local v2 = require(game.ReplicatedStorage.HCCellTypes);
local v3 = require(game.ReplicatedStorage.EggTypes);
local v4 = require(game.ReplicatedStorage.Menus);
local _ = require(game.ReplicatedStorage.Events);
local v6 = require(game.ReplicatedStorage.ClientStatCache);
local v7 = require(game.ReplicatedStorage.ScreenInfo);
local v8 = require(game.ReplicatedStorage.HoneycombTools);
local v9 = UDim2.new(0, 90, 0, 90);
local l_UserInputService_0 = game:GetService("UserInputService");
local _ = require(game.ReplicatedFirst.PlaceInfo).IsHiveHub;
local function _(v12, v13) --[[ Line: 24 ]] --[[ Name: udim2 ]]
    return UDim2.new(v12, 0, v13, 0);
end;
local l_Value_0 = script:WaitForChild("Color").Value;
local l_EggRow_0 = script:WaitForChild("EggRow");
v7.ResizeGui(l_EggRow_0);
if v7.CheckIfMobile() then
    l_EggRow_0.BackgroundColor3 = Color3.fromRGB(143, 150, 147);
end;
local l_Size_0 = l_EggRow_0.Size;
local v18 = nil;
local v19 = nil;
local function _() --[[ Line: 64 ]] --[[ Name: menuActive ]]
    -- upvalues: v19 (ref), v18 (ref)
    return v19 and v19.IsOpen and v18;
end;
v0.ArrangeRows = function(v21) --[[ Line: 68 ]] --[[ Name: ArrangeRows ]]
    -- upvalues: v19 (ref), v18 (ref), l_Size_0 (copy)
    if not (v19 and v19.IsOpen and v18) then
        return;
    else
        local v22 = {};
        for _, v24 in ipairs(v18) do
            if v24.Update() then
                table.insert(v22, v24);
            end;
        end;
        local v25 = UDim2.new(0, 0, 0, l_Size_0.Y.Offset * 1.125);
        local v26 = UDim2.new(0, 0, 0, 0);
        for _, v28 in ipairs(v22) do
            v28.Position = v26;
            v26 = v26 + v25;
        end;
        local l_Offset_0 = v26.Y.Offset;
        if v19.SubmenuButtonsRow then
            l_Offset_0 = l_Offset_0 + v19.SubmenuButtonsRow.AbsoluteSize.Y * 1.5;
        end;
        v19.ForcedContentCanvasSize = UDim2.new(1, 0, 0, l_Offset_0);
        if v19.Canvas ~= nil then
            v19.Canvas.CanvasSize = v19.ForcedContentCanvasSize;
        end;
        for _, v31 in ipairs(v22) do
            if v21 then
                v31.Obj.Position = v31.Position;
            else
                v31.Obj:TweenPosition(v31.Position, "Out", "Elastic", 0.7, true);
            end;
        end;
        return;
    end;
end;
v0.Resize = function() --[[ Line: 120 ]] --[[ Name: Resize ]]

end;
local function v54(v32, v33, v34, v35) --[[ Line: 141 ]] --[[ Name: makeDraggable ]]
    -- upvalues: v19 (ref), l_UserInputService_0 (copy)
    local v36 = nil;
    local v37 = 0;
    v32.InputBegan:Connect(function(v38) --[[ Line: 147 ]]
        -- upvalues: v19 (ref), v34 (copy), v33 (copy), v35 (copy), v37 (ref), v32 (copy), l_UserInputService_0 (ref), v36 (ref)
        if v19 and v19:ChildIsOpen() then
            return;
        elseif v38.UserInputType ~= Enum.UserInputType.MouseButton1 and v38.UserInputType ~= Enum.UserInputType.Touch then
            return;
        elseif v38.UserInputState ~= Enum.UserInputState.Begin then
            return;
        else
            if v34 then
                v34();
            end;
            if not v33.Draggable then
                if v33.Pressable then
                    v38.Changed:Connect(function(_) --[[ Line: 171 ]]
                        -- upvalues: v38 (copy), v35 (ref)
                        if v38.UserInputState == Enum.UserInputState.End and v35 then
                            v35();
                        end;
                    end);
                end;
                return;
            else
                local v40 = true;
                local l_Position_0 = v38.Position;
                local v42 = v37 + 1;
                v37 = v42;
                local l_Position_1 = v32.Position;
                local l_l_Position_1_0 = l_Position_1;
                local function _(v45) --[[ Line: 206 ]] --[[ Name: update ]]
                    -- upvalues: v40 (ref), l_l_Position_1_0 (ref), l_Position_0 (copy), v32 (ref), l_Position_1 (copy)
                    if not v40 then
                        return;
                    elseif v45 == l_l_Position_1_0 then
                        return;
                    else
                        l_l_Position_1_0 = v45;
                        local v46 = v45 - l_Position_0;
                        v32.Position = UDim2.new(l_Position_1.X.Scale, l_Position_1.X.Offset + v46.X, l_Position_1.Y.Scale, l_Position_1.Y.Offset + v46.Y);
                        return;
                    end;
                end;
                v38.Changed:Connect(function(_) --[[ Line: 216 ]]
                    -- upvalues: v38 (copy), v40 (ref), l_l_Position_1_0 (ref), l_Position_0 (copy), v32 (ref), l_Position_1 (copy), v35 (ref)
                    if v38.UserInputState == Enum.UserInputState.Change then
                        local l_Position_2 = v38.Position;
                        if not v40 then
                            return;
                        elseif l_Position_2 == l_l_Position_1_0 then
                            return;
                        else
                            l_l_Position_1_0 = l_Position_2;
                            local v50 = l_Position_2 - l_Position_0;
                            v32.Position = UDim2.new(l_Position_1.X.Scale, l_Position_1.X.Offset + v50.X, l_Position_1.Y.Scale, l_Position_1.Y.Offset + v50.Y);
                            return;
                        end;
                    else
                        if v38.UserInputState == Enum.UserInputState.End then
                            v40 = false;
                            if v35 then
                                v35();
                            end;
                        end;
                        return;
                    end;
                end);
                if (l_UserInputService_0.MouseEnabled or l_UserInputService_0.GamepadEnabled) and v38.UserInputType == Enum.UserInputType.MouseButton1 then
                    while v40 and v42 == v37 do
                        if v36 then
                            local l_Position_3 = v36.Position;
                            if v40 and l_Position_3 ~= l_l_Position_1_0 then
                                l_l_Position_1_0 = l_Position_3;
                                local v52 = l_Position_3 - l_Position_0;
                                v32.Position = UDim2.new(l_Position_1.X.Scale, l_Position_1.X.Offset + v52.X, l_Position_1.Y.Scale, l_Position_1.Y.Offset + v52.Y);
                            end;
                        end;
                        wait();
                    end;
                end;
                return;
            end;
        end;
    end);
    v32.InputChanged:Connect(function(v53) --[[ Line: 249 ]]
        -- upvalues: v33 (copy), v36 (ref)
        if not v33.Draggable then
            return;
        else
            if v53.UserInputType == Enum.UserInputType.MouseMovement or v53.UserInputType == Enum.UserInputType.Touch then
                v36 = v53;
            end;
            return;
        end;
    end);
end;
local function v88(v55) --[[ Line: 273 ]] --[[ Name: makeRow ]]
    -- upvalues: v3 (copy), l_EggRow_0 (copy), v6 (copy), v7 (copy), v2 (copy), v0 (copy), v19 (ref), v9 (copy), v8 (copy), v54 (copy)
    local l_v3_Type_0 = v3:GetType(v55);
    if l_v3_Type_0.Hidden or l_v3_Type_0.HideRow then
        return nil;
    else
        if not l_v3_Type_0 then
            print("there is no egg of type " .. v55);
        end;
        local v57 = l_EggRow_0:Clone();
        local l_Description_0 = v57.Description;
        local l_TypeName_0 = v57.TypeName;
        local l_EggSlot_0 = v57.EggSlot;
        local l_Count_0 = l_EggSlot_0.Count;
        local l_OnOff_0 = l_EggSlot_0.OnOff;
        local l_EggIcon_0 = v57.EggSlot.EggIcon;
        local l_Size_1 = l_EggIcon_0.Size;
        local _ = l_EggIcon_0.Position;
        local _ = l_EggIcon_0.AbsolutePosition;
        l_EggSlot_0.Image = l_v3_Type_0.Icon;
        l_EggIcon_0.Image = l_v3_Type_0.Icon;
        l_Description_0.Text = l_v3_Type_0.Description;
        l_Description_0.TextScaled = l_v3_Type_0.Description:len() > 90;
        l_TypeName_0.Text = l_v3_Type_0.DisplayName;
        if #l_v3_Type_0.DisplayName >= 21 then
            l_TypeName_0.TextSize = l_TypeName_0.TextSize * 0.8;
        end;
        if not l_v3_Type_0.DisplaySetting then
            l_OnOff_0:Destroy();
        end;
        local v67 = nil;
        local v68 = false;
        local v69 = 0;
        local v70 = {
            EggType = v55, 
            Pos = UDim2.new(0, 0, 0, 0), 
            Visible = false, 
            Obj = v57, 
            Icon = l_EggIcon_0, 
            Draggable = false
        };
        v70.Update = function() --[[ Line: 332 ]] --[[ Name: Update ]]
            -- upvalues: v6 (ref), v55 (copy), v70 (copy), l_EggIcon_0 (copy), l_v3_Type_0 (copy), v3 (ref), l_OnOff_0 (copy), v7 (ref), l_Count_0 (copy), l_EggSlot_0 (copy), v2 (ref)
            local v71 = v6:Get({
                "Eggs", 
                v55
            }) or 0;
            local v72 = v71 > 0;
            v70.Visible = v72;
            v70.Obj.Visible = v72;
            l_EggIcon_0.Draggable = false;
            v70.Draggable = v72 and (not (l_v3_Type_0.Draggable ~= nil) or l_v3_Type_0.Draggable == true) and (l_v3_Type_0.PlayerActive or not l_v3_Type_0.Unhatchable);
            v70.Pressable = l_v3_Type_0.Pressable;
            local l_v3_Type_1 = v3:GetType(v55);
            if l_v3_Type_1.DisplaySetting then
                v70.UpdateSettingDisplay = function() --[[ Line: 354 ]]
                    -- upvalues: l_v3_Type_1 (copy), l_OnOff_0 (ref), v7 (ref)
                    local v74 = require(game.ReplicatedStorage.ClientStatTools).GetSetting(l_v3_Type_1.DisplaySetting);
                    if v74 == nil then
                        v74 = true;
                    end;
                    l_OnOff_0.TextScaled = false;
                    l_OnOff_0.TextSize = 20 * v7.GetTileScale();
                    if v74 then
                        l_OnOff_0.Text = "ON";
                        l_OnOff_0.TextColor3 = Color3.fromRGB(41, 255, 91);
                        return;
                    else
                        l_OnOff_0.Text = "OFF";
                        l_OnOff_0.TextColor3 = Color3.fromRGB(255, 73, 76);
                        return;
                    end;
                end;
                v70.UpdateSettingDisplay();
            end;
            if l_v3_Type_1.Permanent then
                l_Count_0.Text = "";
            elseif l_v3_Type_1.Capacity then
                l_Count_0.Text = v71 .. "/" .. l_v3_Type_1.Capacity;
            else
                l_Count_0.Text = "x" .. v71;
            end;
            l_EggSlot_0.ImageTransparency = 0;
            l_EggIcon_0.ImageTransparency = 0;
            if v72 and l_v3_Type_1.Unique and not l_v3_Type_1.Unhatchable then
                local v75 = v6:Get("Honeycomb");
                if not v75 then
                    v70.Draggable = false;
                    l_EggIcon_0.ImageTransparency = 1;
                    l_EggSlot_0.ImageTransparency = 0.5;
                    return v72;
                else
                    local l_v2_BeeType_0 = v2:GetBeeType(l_v3_Type_1.CellType);
                    for _, v78 in pairs(v75) do
                        for _, v80 in pairs(v78) do
                            if l_v2_BeeType_0 == v80.Type then
                                v70.Draggable = false;
                                l_EggIcon_0.ImageTransparency = 1;
                                l_EggSlot_0.ImageTransparency = 0.5;
                                break;
                            end;
                        end;
                        if not v70.Draggable then
                            break;
                        end;
                    end;
                end;
            end;
            return v72;
        end;
        v70.GrabIcon = function() --[[ Line: 435 ]] --[[ Name: GrabIcon ]]
            -- upvalues: l_EggIcon_0 (copy), l_EggSlot_0 (copy), l_Size_1 (copy), l_Count_0 (copy)
            l_EggIcon_0.Parent = l_EggSlot_0;
            l_EggIcon_0.Size = l_Size_1;
            l_EggIcon_0.Position = UDim2.new(0.5, 0, 0.5, 0);
            l_EggIcon_0.ImageTransparency = 0;
            l_Count_0.Parent = nil;
            l_Count_0.Parent = l_EggSlot_0;
        end;
        v70.StopDrag = function() --[[ Line: 450 ]] --[[ Name: StopDrag ]]
            -- upvalues: v70 (copy), v68 (ref), v67 (ref), v55 (copy), v0 (ref)
            if not v70.Draggable then
                return;
            elseif not v68 then
                return;
            else
                v68 = false;
                v70.GrabIcon();
                if v67 then
                    v67.EggDragUpdate();
                    local _, v82, _ = v67.EggDragEnd(v55);
                    v67 = nil;
                    if v82 then
                        require(game.ReplicatedStorage.Gui.QuestMenu).Update();
                        require(game.ReplicatedStorage.GateManager).UpdateGateColors();
                    end;
                end;
                v0.Update();
                return;
            end;
        end;
        v70.StartDrag = function() --[[ Line: 493 ]] --[[ Name: StartDrag ]]
            -- upvalues: v70 (copy), l_v3_Type_0 (copy), v19 (ref), v68 (ref), v69 (ref), l_EggIcon_0 (copy), l_EggSlot_0 (copy), v9 (ref), v67 (ref), v8 (ref), v55 (copy)
            if not v70.Draggable then
                local l_Pressable_0 = v70.Pressable;
                if l_Pressable_0 then
                    local l_BannedPlaceTypes_0 = l_v3_Type_0.BannedPlaceTypes;
                    if l_BannedPlaceTypes_0 then
                        l_Pressable_0 = not l_BannedPlaceTypes_0[require(game.ReplicatedFirst.PlaceInfo).PlaceType];
                    end;
                end;
                if l_Pressable_0 then
                    l_v3_Type_0.PressEffect(v70);
                end;
                return;
            elseif not v19 then
                return;
            else
                v68 = true;
                v69 = os.clock();
                l_EggIcon_0.Parent = l_EggSlot_0;
                l_EggIcon_0.Position = UDim2.new(0.5, 0, 0.5, 0);
                l_EggIcon_0.Size = v9;
                l_EggIcon_0.ImageTransparency = 0.6;
                local l_AbsolutePosition_1 = v19.Frame.AbsolutePosition;
                local v87 = l_EggIcon_0.AbsolutePosition - l_AbsolutePosition_1;
                l_EggIcon_0.Parent = v19.Frame;
                l_EggIcon_0.Position = UDim2.new(0, v87.X + v9.X.Offset * 0.5, 0, v87.Y + v9.Y.Offset * 0.5);
                v67 = v8.BuildEditor(v55, v19.Frame);
                v67.EggDragStart();
                v67.EggDragUpdate();
                spawn(function() --[[ Line: 563 ]]
                    -- upvalues: v68 (ref), v67 (ref)
                    while v68 and v67 ~= nil do
                        v67.EggDragUpdate();
                        wait(0.06666666666666667);
                    end;
                end);
                return;
            end;
        end;
        v54(l_EggIcon_0, v70, v70.StartDrag, v70.StopDrag);
        return v70;
    end;
end;
local function v95() --[[ Line: 601 ]] --[[ Name: createObj ]]
    -- upvalues: v18 (ref), v4 (copy), v7 (copy), v3 (copy), v88 (copy), v0 (copy)
    v18 = {};
    local l_Frame_0 = Instance.new("Frame");
    l_Frame_0.Name = "EggRows";
    l_Frame_0.BackgroundTransparency = 1;
    l_Frame_0.BorderSizePixel = 0;
    local l_TextLabel_0 = Instance.new("TextLabel");
    l_TextLabel_0.Name = "EmptyMessage";
    l_TextLabel_0.Size = v4:GetDefaultRowSize();
    l_TextLabel_0.BackgroundTransparency = 1;
    l_TextLabel_0.BorderSizePixel = 0;
    l_TextLabel_0.TextSize = 34 * v7.GetTileScale();
    l_TextLabel_0.Font = "Highway";
    l_TextLabel_0.TextTransparency = 0.5;
    l_TextLabel_0.Text = "(No eggs or items)";
    l_TextLabel_0.Parent = l_Frame_0;
    local l_v3_OrderedNames_0 = v3:GetOrderedNames();
    for _, v93 in ipairs(l_v3_OrderedNames_0) do
        local v94 = v88(v93);
        if v94 then
            v94.Obj.Parent = l_Frame_0;
            table.insert(v18, v94);
        end;
    end;
    v0.ArrangeRows(true);
    return l_Frame_0;
end;
v0.UpdateEggType = function(v96) --[[ Line: 643 ]] --[[ Name: UpdateEggType ]]
    -- upvalues: v19 (ref), v18 (ref), v0 (copy)
    if not (v19 and v19.IsOpen and v18) then
        return;
    else
        local v97 = nil;
        for _, v99 in ipairs(v18) do
            if v99.EggType == v96 then
                v97 = v99;
                break;
            end;
        end;
        if v97 == nil then
            return;
        else
            if v97.Visible ~= v97.Update() then
                v0.ArrangeRows();
            end;
            return;
        end;
    end;
end;
v0.Update = function() --[[ Line: 671 ]] --[[ Name: Update ]]
    -- upvalues: v19 (ref), v18 (ref), v0 (copy)
    if not (v19 and v19.IsOpen and v18) then
        return;
    else
        v0.ArrangeRows();
        return;
    end;
end;
v0.Create = function() --[[ Line: 680 ]] --[[ Name: Create ]]
    -- upvalues: v19 (ref), v4 (copy), l_Value_0 (copy), v7 (copy), v95 (copy), v6 (copy), v0 (copy)
    local _ = game:GetService("Players").LocalPlayer;
    v19 = v4.Make("Eggs", l_Value_0);
    v19.DisplayName = "Eggs/Items";
    v19.HasTab = true;
    v19.Decal = script:WaitForChild("Icon").Texture;
    v19.BackgroundTransparency = 0.2;
    v19.PreserveScrollPosition = true;
    local _ = l_Value_0:lerp(Color3.fromRGB(255, 255, 255), 0.25);
    local function _(v102, v103) --[[ Line: 700 ]] --[[ Name: assignButton ]]
        local v104 = false;
        v102.MouseButton1Click:Connect(function() --[[ Line: 702 ]]
            -- upvalues: v104 (ref), v103 (copy)
            if v104 then
                return;
            else
                v104 = true;
                v103();
                wait(0.1);
                v104 = false;
                return;
            end;
        end);
    end;
    v19.AddRow(function() --[[ Line: 711 ]]
        -- upvalues: v7 (ref), v19 (ref)
        local v106 = script.SubmenuButtons:Clone();
        v7.ResizeGui(v106);
        v19.SubmenuButtonsRow = v106;
        local l_ButtonTop_0 = v106.ButtonStickerBook.ButtonTop;
        local function v108() --[[ Line: 717 ]]
            require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).Open();
        end;
        local v109 = false;
        local l_v108_0 = v108 --[[ copy: 2 -> 5 ]];
        do
            local l_v109_0 = v109;
            l_ButtonTop_0.MouseButton1Click:Connect(function() --[[ Line: 702 ]]
                -- upvalues: l_v109_0 (ref), l_v108_0 (copy)
                if l_v109_0 then
                    return;
                else
                    l_v109_0 = true;
                    l_v108_0();
                    wait(0.1);
                    l_v109_0 = false;
                    return;
                end;
            end);
        end;
        l_ButtonTop_0 = require(game.ReplicatedStorage.GetLocalPlayerStats)();
        v106.ButtonBeequipCase.Visible = l_ButtonTop_0 and l_ButtonTop_0.Eggs.BeequipCase and l_ButtonTop_0.Eggs.BeequipCase > 0;
        v108 = v106.ButtonBeequipCase.ButtonTop;
        v109 = function() --[[ Line: 727 ]]
            require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager).GetByName("Beequip Case"):Open();
        end;
        local v112 = false;
        v108.MouseButton1Click:Connect(function() --[[ Line: 702 ]]
            -- upvalues: v112 (ref), v109 (copy)
            if v112 then
                return;
            else
                v112 = true;
                v109();
                wait(0.1);
                v112 = false;
                return;
            end;
        end);
        return v106;
    end, {
        Center = true
    });
    v19.AddRow(v95);
    v6:OnRefresh(function() --[[ Line: 738 ]]
        -- upvalues: v0 (ref)
        v0.Update();
    end);
    return v19;
end;
v0.GetSingleton = function() --[[ Line: 748 ]] --[[ Name: GetSingleton ]]
    -- upvalues: v19 (ref)
    return v19;
end;
v0.Alert = function() --[[ Line: 752 ]] --[[ Name: Alert ]]
    -- upvalues: v19 (ref)
    if v19 then
        v19.Alert();
    end;
end;
v0.Open = function() --[[ Line: 759 ]] --[[ Name: Open ]]
    -- upvalues: v19 (ref)
    if not v19 then
        return;
    else
        v19.Open();
        if v19.Frame then
            v19.Frame:FindFirstChild("Content").CanvasPosition = Vector2.new(0, 0);
        end;
        return;
    end;
end;
return v0;