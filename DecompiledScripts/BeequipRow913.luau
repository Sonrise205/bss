local v0 = {};
v0.__index = v0;
local l_UserInputService_0 = game:GetService("UserInputService");
local v2 = script.BeequipRow:Clone();
require(game.ReplicatedStorage.ScreenInfo).ResizeGui(v2);
v0.new = function(v3, v4, v5) --[[ Line: 22 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v6 = {
        Active = true, 
        Type = v4 or "Case", 
        RowSet = v5, 
        File = v3, 
        Gui = nil, 
        GuiWasAlive = false, 
        MenuManager = nil, 
        Position = UDim2.new(0, 0, 0, 0), 
        CachedMods = nil
    };
    setmetatable(v6, v0);
    if v3 then
        v6:UpdateAppearance();
    end;
    return v6;
end;
v0.IsCaseRow = function(v7) --[[ Line: 49 ]] --[[ Name: IsCaseRow ]]
    return v7.Type == "Case";
end;
v0.RefetchFile = function(_, _) --[[ Line: 56 ]] --[[ Name: RefetchFile ]]

end;
local function v49(v10, v11, v12, v13) --[[ Line: 62 ]] --[[ Name: makeIconDraggable ]]
    -- upvalues: v2 (copy), l_UserInputService_0 (copy)
    local v14 = nil;
    local v15 = 0;
    local v16 = nil;
    v16 = v10.InputBegan:Connect(function(v17) --[[ Line: 70 ]]
        -- upvalues: v11 (copy), v15 (ref), v10 (copy), v13 (copy), v2 (ref), v12 (copy), l_UserInputService_0 (ref), v14 (ref)
        if v17.UserInputType == Enum.UserInputType.MouseButton1 or v17.UserInputType == Enum.UserInputType.Touch then
            if v17.UserInputState ~= Enum.UserInputState.Begin then
                return;
            else
                if v11 then
                    v11();
                end;
                local v18 = tick();
                local v19 = true;
                local l_Position_0 = v17.Position;
                local v21 = v15 + 1;
                v15 = v21;
                local l_Position_1 = v10.Position;
                local v23 = nil;
                local v24 = 0;
                local v25 = nil;
                local v26 = nil;
                if v13.Type == "Case" then
                    local v27 = v13.File:ToClientCaseEntry();
                    if v27 and v27:IsEquipped() then
                        local v28 = require(game.ReplicatedStorage.Beequips.BeequipHiveView);
                        v25 = v27.BX;
                        v26 = v27.BY;
                        v28.HighlightCell(v25, v26);
                    end;
                end;
                do
                    local l_v19_0, l_v23_0, l_v24_0, l_v25_0, l_v26_0 = v19, v23, v24, v25, v26;
                    local function v37(v34) --[[ Line: 121 ]] --[[ Name: update ]]
                        -- upvalues: l_v19_0 (ref), l_v23_0 (ref), l_Position_0 (copy), l_v24_0 (ref), v13 (ref), v10 (ref), l_Position_1 (copy)
                        if not l_v19_0 then
                            return;
                        elseif v34 == l_v23_0 then
                            return;
                        else
                            local v35 = nil;
                            v35 = if l_v23_0 ~= nil then v34 - l_v23_0 else Vector3.new(0, 0, 0, 0);
                            l_v23_0 = v34;
                            local v36 = v34 - l_Position_0;
                            l_v24_0 = l_v24_0 + v35.Magnitude;
                            if v13.Type ~= "Inbox" then
                                v10.Position = UDim2.new(l_Position_1.X.Scale, l_Position_1.X.Offset + v36.X, l_Position_1.Y.Scale, l_Position_1.Y.Offset + v36.Y);
                            end;
                            return;
                        end;
                    end;
                    local v38 = nil;
                    v38 = v17.Changed:Connect(function(_) --[[ Line: 152 ]]
                        -- upvalues: v17 (copy), v37 (copy), l_v19_0 (ref), v38 (ref), l_v24_0 (ref), v18 (copy), v13 (ref), l_v25_0 (ref), l_v26_0 (ref), l_Position_1 (copy), v10 (ref), v2 (ref), v12 (ref)
                        if v17.UserInputState == Enum.UserInputState.Change then
                            v37(v17.Position);
                            return;
                        else
                            if v17.UserInputState == Enum.UserInputState.End then
                                l_v19_0 = false;
                                v38:Disconnect();
                                local v40 = nil;
                                local v41 = false;
                                if l_v24_0 < 8 then
                                    if tick() - v18 < 0.2 and v13 and v13.MenuManager then
                                        local l_BeequipInspector_0 = v13.MenuManager.BeequipInspector;
                                        if l_BeequipInspector_0 then
                                            l_BeequipInspector_0:SetBeequipFile(v13.File);
                                            l_BeequipInspector_0:Toggle();
                                            v41 = l_BeequipInspector_0.Menu.IsOpen;
                                            l_BeequipInspector_0:PushHighlightedCell(l_v25_0, l_v26_0);
                                        end;
                                    end;
                                else
                                    local l_Offset_0 = l_Position_1.Y.Offset;
                                    local l_Offset_1 = v10.Position.Y.Offset;
                                    local l_Offset_2 = v2.Size.Y.Offset;
                                    local v46 = l_Offset_1 - l_Offset_0;
                                    local v47 = math.abs(v46);
                                    if l_Offset_2 < v47 and v10.Position.X.Offset < v2.Size.X.Offset then
                                        v40 = math.floor(v47 / l_Offset_2) * math.sign(v46);
                                    end;
                                end;
                                if l_v25_0 and not v41 then
                                    require(game.ReplicatedStorage.Beequips.BeequipHiveView).UnhighlightCell(l_v25_0, l_v26_0);
                                end;
                                if v12 then
                                    v12(v40);
                                end;
                            end;
                            return;
                        end;
                    end);
                    if (l_UserInputService_0.MouseEnabled or l_UserInputService_0.GamepadEnabled) and v17.UserInputType == Enum.UserInputType.MouseButton1 then
                        while l_v19_0 and v21 == v15 do
                            if v14 then
                                v37(v14.Position);
                            end;
                            wait();
                        end;
                    end;
                end;
            end;
        end;
    end);
    v10.InputChanged:Connect(function(v48) --[[ Line: 267 ]]
        -- upvalues: v14 (ref)
        if v48.UserInputType == Enum.UserInputType.MouseMovement or v48.UserInputType == Enum.UserInputType.Touch then
            v14 = v48;
        end;
    end);
end;
v0.DereferenceGuis = function(v50) --[[ Line: 292 ]] --[[ Name: DereferenceGuis ]]
    v50.Gui = nil;
end;
v0.UpdateTimeLeft = function(v51) --[[ Line: 299 ]] --[[ Name: UpdateTimeLeft ]]
    if not v51.Gui then
        return;
    elseif v51.Type ~= "Inbox" then
        return;
    else
        local l_InboxTime_0 = v51.File:GetInboxTime();
        local v53 = require(game.ReplicatedStorage.Beequips);
        local v54 = require(game.ReplicatedStorage.OsTime)() - l_InboxTime_0;
        local l_INBOX_MAX_DUR_0 = v53.INBOX_MAX_DUR;
        local v56 = Color3.fromRGB(229, 6, 10);
        local v57 = Color3.fromRGB(255, 217, 184);
        local v58 = v54 / l_INBOX_MAX_DUR_0;
        local v59 = v57:Lerp(v56, (math.clamp(v58 * v58, 0, 1)));
        local v60 = l_INBOX_MAX_DUR_0 - v54;
        local v61 = require(game.ReplicatedStorage.TimeString);
        local l_EquippedLabel_0 = v51.Gui.BeequipSlot.EquippedLabel;
        l_EquippedLabel_0.TextColor3 = v59;
        l_EquippedLabel_0.Text = "Time Left: " .. v61(v60, true);
        l_EquippedLabel_0.Visible = true;
        return;
    end;
end;
v0.FetchGuiObject = function(v63, v64) --[[ Line: 340 ]] --[[ Name: FetchGuiObject ]]
    -- upvalues: v2 (copy), v49 (copy)
    v63.MenuManager = v64;
    if v63.Gui ~= nil then
        return v63.Gui;
    else
        local v65 = v2:Clone();
        v63.Gui = v65;
        v63.GuiWasAlive = false;
        v65.Position = v63.Position;
        local v66 = false;
        local l_BeequipSlot_0 = v65.BeequipSlot;
        local l_BeequipIcon_0 = l_BeequipSlot_0.BeequipIcon;
        local l_Size_0 = l_BeequipIcon_0.Size;
        local v70 = nil;
        local function v74() --[[ Line: 388 ]] --[[ Name: startDrag ]]
            -- upvalues: v63 (copy), v66 (ref), l_BeequipIcon_0 (copy), l_BeequipSlot_0 (copy), v70 (ref)
            if not v63.Gui then
                print("NOT self.Gui: " .. tostring(v63.Gui));
                return;
            else
                v66 = true;
                l_BeequipIcon_0.Parent = l_BeequipSlot_0;
                l_BeequipIcon_0.Size = UDim2.new(0, 90, 0, 90);
                l_BeequipIcon_0.Position = UDim2.new(0.5, 0, 0.5, 0);
                l_BeequipIcon_0.ImageTransparency = 0.6;
                local v71 = require(game.ReplicatedStorage.Menus).GetCursorLayer();
                local l_AbsolutePosition_0 = v71.AbsolutePosition;
                local v73 = l_BeequipIcon_0.AbsolutePosition - l_AbsolutePosition_0;
                l_BeequipIcon_0.Parent = v71;
                l_BeequipIcon_0.Position = UDim2.new(0, v73.X + l_BeequipIcon_0.Size.X.Offset * 0.5, 0, v73.Y + l_BeequipIcon_0.Size.Y.Offset * 0.5);
                if v63:IsCaseRow() then
                    v70 = require(game.ReplicatedStorage.HoneycombTools).BuildBeequipEquipEditor(v63.File);
                    if v70 then
                        v70.DragStart();
                        v70.DragUpdate();
                        spawn(function() --[[ Line: 431 ]]
                            -- upvalues: v66 (ref), v70 (ref)
                            while v66 and v70 ~= nil and v70.Active do
                                v70.DragUpdate();
                                wait(0.06666666666666667);
                            end;
                        end);
                    end;
                end;
                return;
            end;
        end;
        local function v80(v75) --[[ Line: 447 ]] --[[ Name: stopDrag ]]
            -- upvalues: v66 (ref), l_BeequipIcon_0 (copy), l_BeequipSlot_0 (copy), l_Size_0 (copy), v70 (ref), v65 (copy), v63 (copy)
            if not v66 then
                return;
            else
                v66 = false;
                l_BeequipIcon_0.Parent = l_BeequipSlot_0;
                l_BeequipIcon_0.Size = l_Size_0;
                l_BeequipIcon_0.Position = UDim2.new(0.5, 0, 0.5, 0);
                l_BeequipIcon_0.ImageTransparency = 0;
                if v70 then
                    v70.DragUpdate();
                    local _ = require(game.ReplicatedStorage.Events);
                    local _, _ = v70.DragEnd();
                end;
                local l_EquippedLabel_1 = v65.BeequipSlot.EquippedLabel;
                l_EquippedLabel_1.Parent = v65.BeequipSlot.BeequipIcon;
                l_EquippedLabel_1.Parent = v65.BeequipSlot;
                v63:UpdateAppearance();
                if v75 and v63.RowSet then
                    v63.RowSet:ShiftRow(v63, v75);
                end;
                return;
            end;
        end;
        l_BeequipIcon_0.Draggable = false;
        v49(l_BeequipIcon_0, v74, v80, v63);
        v63:UpdateAppearance();
        return v65;
    end;
end;
v0.SetFile = function(v81, v82, v83) --[[ Line: 504 ]] --[[ Name: SetFile ]]
    if v81.File == v82 then
        return;
    else
        v81.File = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(v82);
        v81.CachedMods = v82:GenerateModifiers();
        if not v83 then
            v81:UpdateAppearance();
        end;
        return;
    end;
end;
v0.UpdateAppearance = function(v84) --[[ Line: 534 ]] --[[ Name: UpdateAppearance ]]
    if not v84.Gui then
        return;
    else
        local l_File_0 = v84.File;
        local l_Gui_0 = v84.Gui;
        if not l_Gui_0.Parent then
            return;
        elseif not l_File_0 then
            l_Gui_0.TypeName.Text = "error";
            l_Gui_0.Description.Text = "nil";
            return;
        else
            local l_l_File_0_TypeDef_0 = l_File_0:GetTypeDef();
            if not l_l_File_0_TypeDef_0 then
                local l_Type_0 = l_File_0.Type;
                warn("Invalid beequip ", l_Type_0);
                return;
            else
                l_Gui_0.TypeName.Text = l_l_File_0_TypeDef_0.DisplayName;
                l_Gui_0.Description.Text = l_l_File_0_TypeDef_0.Description;
                l_Gui_0.BeequipSlot.Image = l_l_File_0_TypeDef_0.Icon;
                if l_Gui_0.BeequipSlot.BeequipIcon then
                    l_Gui_0.BeequipSlot.BeequipIcon.Image = l_l_File_0_TypeDef_0.Icon;
                end;
                if v84.Type == "Case" and l_File_0:ClientIsEquipped() then
                    l_Gui_0.BeequipSlot.EquippedLabel.Text = "Equipped";
                    l_Gui_0.BeequipSlot.EquippedLabel.Visible = true;
                else
                    l_Gui_0.BeequipSlot.EquippedLabel.Visible = false;
                end;
                v84:UpdateTimeLeft();
                return;
            end;
        end;
    end;
end;
v0.SetPosition = function(v89, v90, v91) --[[ Line: 582 ]] --[[ Name: SetPosition ]]
    v89.Position = v90;
    local l_Gui_1 = v89.Gui;
    if not l_Gui_1 then
        return;
    else
        if not v91 and not l_Gui_1:IsDescendantOf(game) then
            v91 = true;
        end;
        if v91 then
            l_Gui_1.Position = v90;
            return;
        else
            l_Gui_1:TweenPosition(v90, "Out", "Elastic", 0.7, true);
            return;
        end;
    end;
end;
v0.GetSize = function(v93) --[[ Line: 605 ]] --[[ Name: GetSize ]]
    if v93.Gui then
        return v93.Gui.Size;
    else
        return script.BeequipRow.Size;
    end;
end;
v0.Destroy = function(v94) --[[ Line: 613 ]] --[[ Name: Destroy ]]
    if not v94.Active then
        return;
    else
        v94.Active = nil;
        if v94.Gui then
            v94.Gui:Destroy();
            v94.Gui = nil;
        end;
        v94.File = nil;
        v94.CachedMods = nil;
        return;
    end;
end;
return v0;