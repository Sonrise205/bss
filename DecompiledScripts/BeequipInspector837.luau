local v0 = {};
v0.__index = v0;
local v1 = require(game.ReplicatedStorage.ScreenInfo);
local l_BeequipGeneralInfoBox_0 = script.BeequipGeneralInfoBox;
v1.ResizeGui(l_BeequipGeneralInfoBox_0);
v1.ResizeGui(script.BeequipGeneralInfoBoxSmall);
local l_Size_0 = script.BeequipGeneralInfoBoxSmall.Size;
local l_Size_1 = l_BeequipGeneralInfoBox_0.Size;
local l_TextColor3_0 = l_BeequipGeneralInfoBox_0.BoxColor.TextLabel.TextColor3;
local v6, _ = v1.GetTileSize();
local l_OnlyFor_0 = script.OnlyFor;
v1.ResizeGui(l_OnlyFor_0);
v1.ResizeGui(script.BeequipOptionsRowCase);
v1.ResizeGui(script.BeequipOptionsRowInbox);
v1.ResizeGui(script.BeequipOptionsRowPermanents);
v1.ResizeGui(script.BeequipOptionsRowStorage);
v1.ResizeGui(script.BeequipHelpTextBox);
v1.ResizeGui(script.BeequipWaxRow);
local v9 = {
    l_BeequipGeneralInfoBox_0.BoxColor, 
    l_BeequipGeneralInfoBox_0.BoxLevel, 
    l_BeequipGeneralInfoBox_0.BoxLimit, 
    l_BeequipGeneralInfoBox_0.BoxQuality, 
    l_BeequipGeneralInfoBox_0.TagsFrame.ProtoTagBeesmas
};
for _, v11 in ipairs(v9) do
    local l_TextButton_0 = Instance.new("TextButton");
    l_TextButton_0.Name = "ButtonOverlay";
    l_TextButton_0.Size = UDim2.new(1, 0, 1, 0);
    l_TextButton_0.Text = "";
    l_TextButton_0.BackgroundTransparency = 1;
    l_TextButton_0.BorderSizePixel = 0;
    l_TextButton_0.AutoButtonColor = 0;
    l_TextButton_0.Parent = v11;
end;
v0.new = function(v13) --[[ Line: 83 ]] --[[ Name: new ]]
    -- upvalues: l_BeequipGeneralInfoBox_0 (copy), v0 (copy)
    local v14 = require(script.Parent.BeequipStatsBox);
    local v15 = require(script.Parent.BeequipReqsBox);
    local v16 = {
        BeequipFile = nil, 
        Menu = nil, 
        MenuType = v13, 
        GeneralInfoGuiBox = l_BeequipGeneralInfoBox_0:Clone(), 
        StatsBox = v14.new(), 
        ReqsBox = v15.new(), 
        HighlightedCells = {}, 
        HelpMenu = nil, 
        HelpTitle = nil, 
        HelpText = nil
    };
    setmetatable(v16, v0);
    v16:CreateOptionsRow();
    v16:CreateMenu();
    return v16;
end;
v0.SetBeequipFile = function(v17, v18) --[[ Line: 127 ]] --[[ Name: SetBeequipFile ]]
    -- upvalues: l_TextColor3_0 (copy), l_Size_1 (copy), l_Size_0 (copy)
    if v17.BeequipFile == v18 then
        return;
    else
        v17.BeequipFile = v18;
        v17.StatsBox:SetBeequipFile(v18);
        v17.ReqsBox:SetBeequipFile(v18);
        local l_v18_TypeDef_0 = v18:GetTypeDef();
        local l_GeneralInfoGuiBox_0 = v17.GeneralInfoGuiBox;
        l_GeneralInfoGuiBox_0.BoxIcon.Icon.Image = l_v18_TypeDef_0.Icon;
        l_GeneralInfoGuiBox_0.BoxLevel.TextLabel.Text = l_v18_TypeDef_0.Requirements.Lvl or 1;
        local l_EquipLimit_0 = l_v18_TypeDef_0.EquipLimit;
        if l_EquipLimit_0 then
            l_GeneralInfoGuiBox_0.BoxLimit.TextLabel.Text = tostring(l_EquipLimit_0);
        else
            l_GeneralInfoGuiBox_0.BoxLimit.TextLabel.Text = "\226\136\158";
        end;
        local v22 = math.floor((v18:GetQuality() or 0.5) / 0.2 + 0.5);
        local v23 = 5 - v22;
        local v24 = "";
        while v22 > 0 do
            v24 = v24 .. "\226\152\133";
            v22 = v22 - 1;
        end;
        while v23 > 0 do
            v24 = v24 .. "\226\152\134";
            v23 = v23 - 1;
        end;
        l_GeneralInfoGuiBox_0.BoxQuality.TextLabel.Text = v24;
        v22 = l_GeneralInfoGuiBox_0.BoxColor;
        v23 = l_v18_TypeDef_0.Requirements.Color;
        if not v23 then
            v23 = "Any";
        elseif v23 == "None" then
            v23 = "Colorless";
        end;
        v24 = 0;
        local v25 = nil;
        local v26 = nil;
        if v23 == "Red" then
            v25 = Color3.fromRGB(252, 72, 47);
            v26 = Color3.new(1, 1, 1):lerp(v25, 0.25);
        elseif v23 == "Blue" then
            v25 = Color3.fromRGB(86, 165, 255);
            v26 = Color3.new(1, 1, 1):lerp(v25, 0.25);
        elseif v23 == "Colorless" then
            v25 = Color3.new(1, 1, 1);
            v26 = Color3.new(1, 1, 1);
        else
            v25 = Color3.fromRGB(133, 146, 154);
            v26 = Color3.new(1, 1, 1);
            v24 = 0.5;
        end;
        v22.BackgroundColor3 = v25;
        v22.BackgroundTransparency = v24;
        local l_TextLabel_0 = v22.TextLabel;
        l_TextLabel_0.Text = v23;
        l_TextLabel_0.TextColor3 = v26;
        if v23 == "Any" then
            l_TextLabel_0.TextStrokeTransparency = 1;
            l_TextLabel_0.TextColor3 = l_TextColor3_0;
        else
            l_TextLabel_0.TextTransparency = 0;
            l_TextLabel_0.TextStrokeTransparency = 0;
            l_TextLabel_0.TextStrokeColor3 = l_TextColor3_0;
        end;
        l_GeneralInfoGuiBox_0.TagsFrame.ProtoTagBeesmas.Visible = l_v18_TypeDef_0.Beesmas == true;
        if l_v18_TypeDef_0.Beesmas == true then
            l_GeneralInfoGuiBox_0.Size = l_Size_1;
            return;
        else
            l_GeneralInfoGuiBox_0.Size = l_Size_0;
            return;
        end;
    end;
end;
v0.GetCaseEntry = function(v28) --[[ Line: 259 ]] --[[ Name: GetCaseEntry ]]
    local v29 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v29 then
        return nil;
    else
        local l_BeequipFile_0 = v28.BeequipFile;
        if not l_BeequipFile_0 then
            return nil, v29;
        else
            return l_BeequipFile_0:ToCaseEntry(v29), v29;
        end;
    end;
end;
v0.CreateOptionsRow = function(v31, v32) --[[ Line: 273 ]] --[[ Name: CreateOptionsRow ]]
    local v33 = script["BeequipOptionsRow" .. v31.MenuType]:Clone();
    local function _(v34, v35) --[[ Line: 280 ]] --[[ Name: assignButton ]]
        local v36 = false;
        v34.MouseButton1Click:Connect(function() --[[ Line: 282 ]]
            -- upvalues: v36 (ref), v34 (copy), v35 (copy)
            if v36 then
                return;
            else
                v36 = true;
                if v34.AutoButtonColor then
                    v35();
                end;
                wait(0.1);
                v36 = false;
                return;
            end;
        end);
    end;
    local v38 = require(game.ReplicatedStorage.Beequips.BeequipFile);
    local v39 = require(game.ReplicatedStorage.Gui.QuestionBox);
    local l_ButtonPutInCase_0 = v33:FindFirstChild("ButtonPutInCase");
    if l_ButtonPutInCase_0 then
        local function v44() --[[ Line: 301 ]]
            -- upvalues: v31 (copy), v38 (copy), v39 (copy), v32 (copy)
            local l_BeequipFile_1 = v31.BeequipFile;
            if not l_BeequipFile_1 then
                return;
            else
                local v42 = "Move " .. v38.FromData(l_BeequipFile_1):GetDisplayName() .. " to Case?";
                if not v39.Ask(v42, false) then
                    return;
                else
                    local v43 = {
                        BeequipIDs = v31.BeequipFile.IDs
                    };
                    require(game.ReplicatedStorage.Events).ClientCall("BeequipEvent", "MoveToCase", v43);
                    v32.Close();
                    return;
                end;
            end;
        end;
        local v45 = false;
        local l_v44_0 = v44 --[[ copy: 7 -> 16 ]];
        do
            local l_v45_0 = v45;
            l_ButtonPutInCase_0.MouseButton1Click:Connect(function() --[[ Line: 282 ]]
                -- upvalues: l_v45_0 (ref), l_ButtonPutInCase_0 (copy), l_v44_0 (copy)
                if l_v45_0 then
                    return;
                else
                    l_v45_0 = true;
                    if l_ButtonPutInCase_0.AutoButtonColor then
                        l_v44_0();
                    end;
                    wait(0.1);
                    l_v45_0 = false;
                    return;
                end;
            end);
        end;
    end;
    local l_ButtonDiscard_0 = v33:FindFirstChild("ButtonDiscard");
    if l_ButtonDiscard_0 then
        local function v57() --[[ Line: 330 ]]
            -- upvalues: v31 (copy), v38 (copy), v32 (copy)
            local v49 = nil;
            local v50 = nil;
            if not v31.BeequipFile then
                return;
            else
                local l_v31_CaseEntry_0, v52 = v31:GetCaseEntry();
                if l_v31_CaseEntry_0 then
                    v49 = l_v31_CaseEntry_0:FetchBeequip(v52, false);
                    v50 = l_v31_CaseEntry_0.IDs;
                else
                    v49 = v31.BeequipFile;
                    v50 = v31.BeequipFile.IDs;
                end;
                v49 = v38.FromData(v49);
                local l_v49_TypeDef_0 = v49:GetTypeDef();
                local v54 = nil;
                v54 = if l_v49_TypeDef_0.Permanent then "Move " .. v49:GetDisplayName() .. " to Storage?" else "Discard " .. v49:GetDisplayName() .. "?";
                local v55 = require(game.ReplicatedStorage.Gui.QuestionBox);
                if not v55.Ask(v54, false) then
                    return;
                elseif not l_v49_TypeDef_0.Permanent and v31.MenuType ~= "Inbox" and not v55.Ask("This item will be permanently deleted. Proceed?", true) then
                    return;
                else
                    local v56 = {
                        BeequipIDs = v50
                    };
                    require(game.ReplicatedStorage.Events).ClientCall("BeequipEvent", "Discard", v56);
                    v32.Close();
                    return;
                end;
            end;
        end;
        local v58 = false;
        local l_v57_0 = v57 --[[ copy: 8 -> 15 ]];
        do
            local l_v58_0 = v58;
            l_ButtonDiscard_0.MouseButton1Click:Connect(function() --[[ Line: 282 ]]
                -- upvalues: l_v58_0 (ref), l_ButtonDiscard_0 (copy), l_v57_0 (copy)
                if l_v58_0 then
                    return;
                else
                    l_v58_0 = true;
                    if l_ButtonDiscard_0.AutoButtonColor then
                        l_v57_0();
                    end;
                    wait(0.1);
                    l_v58_0 = false;
                    return;
                end;
            end);
        end;
    end;
    local l_ButtonKeep_0 = v33:FindFirstChild("ButtonKeep");
    if l_ButtonKeep_0 then
        local function v65() --[[ Line: 386 ]]
            -- upvalues: v31 (copy), v38 (copy), v39 (copy), v32 (copy)
            local l_BeequipFile_2 = v31.BeequipFile;
            if not l_BeequipFile_2 then
                return;
            else
                local v63 = "Claim " .. v38.FromData(l_BeequipFile_2):GetDisplayName() .. " from Inbox?";
                if not v39.Ask(v63, false) then
                    return;
                else
                    local v64 = {
                        BeequipIDs = v31.BeequipFile.IDs
                    };
                    require(game.ReplicatedStorage.Events).ClientCall("BeequipEvent", "Keep", v64);
                    v32.Close();
                    return;
                end;
            end;
        end;
        local v66 = false;
        local l_v65_0 = v65 --[[ copy: 9 -> 14 ]];
        do
            local l_v66_0 = v66;
            l_ButtonKeep_0.MouseButton1Click:Connect(function() --[[ Line: 282 ]]
                -- upvalues: l_v66_0 (ref), l_ButtonKeep_0 (copy), l_v65_0 (copy)
                if l_v66_0 then
                    return;
                else
                    l_v66_0 = true;
                    if l_ButtonKeep_0.AutoButtonColor then
                        l_v65_0();
                    end;
                    wait(0.1);
                    l_v66_0 = false;
                    return;
                end;
            end);
        end;
    end;
    local l_ButtonStorage_0 = v33:FindFirstChild("ButtonStorage");
    if l_ButtonStorage_0 then
        local function v75() --[[ Line: 415 ]]
            -- upvalues: v31 (copy), v38 (copy), v39 (copy), v32 (copy)
            local l_v31_CaseEntry_1, v71 = v31:GetCaseEntry();
            if not l_v31_CaseEntry_1 then
                return;
            else
                local v72 = l_v31_CaseEntry_1:FetchBeequip(v71, false);
                if not v72 then
                    return;
                else
                    local v73 = "Move " .. v38.FromData(v72):GetDisplayName() .. " to Storage?";
                    if not v39.Ask(v73, false) then
                        return;
                    else
                        local v74 = {
                            BeequipIDs = v31.BeequipFile.IDs
                        };
                        require(game.ReplicatedStorage.Events).ClientCall("BeequipEvent", "Store", v74);
                        v32.Close();
                        return;
                    end;
                end;
            end;
        end;
        local v76 = false;
        local l_v75_0 = v75 --[[ copy: 10 -> 13 ]];
        do
            local l_v76_0 = v76;
            l_ButtonStorage_0.MouseButton1Click:Connect(function() --[[ Line: 282 ]]
                -- upvalues: l_v76_0 (ref), l_ButtonStorage_0 (copy), l_v75_0 (copy)
                if l_v76_0 then
                    return;
                else
                    l_v76_0 = true;
                    if l_ButtonStorage_0.AutoButtonColor then
                        l_v75_0();
                    end;
                    wait(0.1);
                    l_v76_0 = false;
                    return;
                end;
            end);
        end;
    end;
    local l_ButtonUnequip_0 = v33:FindFirstChild("ButtonUnequip");
    if l_ButtonUnequip_0 then
        local function v86() --[[ Line: 445 ]]
            -- upvalues: v31 (copy), v32 (copy)
            local l_v31_CaseEntry_2, v81 = v31:GetCaseEntry();
            if not l_v31_CaseEntry_2 then
                return;
            else
                local v82 = l_v31_CaseEntry_2:FetchBeeFile(v81);
                if not v82 then
                    return;
                else
                    local v83 = require(game.ReplicatedStorage.Gui.QuestionBox);
                    local v84 = "Unequip from " .. v82.Type .. " Bee?";
                    if not v83.Ask(v84, false) then
                        return;
                    else
                        local v85 = {
                            BeequipIDs = l_v31_CaseEntry_2.IDs
                        };
                        require(game.ReplicatedStorage.Events).ClientCall("BeequipEvent", "Unequip", v85);
                        v32.Close();
                        return;
                    end;
                end;
            end;
        end;
        local v87 = false;
        do
            local l_v87_0 = v87;
            l_ButtonUnequip_0.MouseButton1Click:Connect(function() --[[ Line: 282 ]]
                -- upvalues: l_v87_0 (ref), l_ButtonUnequip_0 (copy), v86 (copy)
                if l_v87_0 then
                    return;
                else
                    l_v87_0 = true;
                    if l_ButtonUnequip_0.AutoButtonColor then
                        v86();
                    end;
                    wait(0.1);
                    l_v87_0 = false;
                    return;
                end;
            end);
        end;
    end;
    v31.OptionsRow = v33;
    v31:UpdateOptionsRow();
    return v33;
end;
v0.PushHighlightedCell = function(v89, v90, v91) --[[ Line: 488 ]] --[[ Name: PushHighlightedCell ]]
    table.insert(v89.HighlightedCells, {
        v90, 
        v91
    });
end;
v0.CreateHelpMenu = function(v92) --[[ Line: 496 ]] --[[ Name: CreateHelpMenu ]]
    -- upvalues: v6 (copy)
    local v93 = require(game.ReplicatedStorage.Menus);
    local l_Value_0 = script.MenuColor.Value;
    local v95 = v93.Make("BeequipInspectorHelp", l_Value_0);
    v92.HelpMenu = v95;
    v95.RowPadY = v6 * 0.2;
    v95.RowsUnsized = true;
    v95.BlockMouse = true;
    v95.AddRow(function() --[[ Line: 511 ]]
        -- upvalues: v92 (copy), l_Value_0 (copy)
        local v96 = nil;
        local l_BeequipFile_3 = v92.BeequipFile;
        v96 = if l_BeequipFile_3 then l_BeequipFile_3:GetTypeDef().DisplayName else "Error";
        return {
            TitleBar = {
                Name = v92.HelpTitle or "Error", 
                Color = l_Value_0
            }
        };
    end);
    v95.AddRow(function() --[[ Line: 531 ]]
        -- upvalues: v92 (copy)
        local v98 = script.BeequipHelpTextBox:Clone();
        v98.TextBox.Text = v92.HelpText or "";
        return v98;
    end);
    return v95;
end;
v0.CreateMenu = function(v99) --[[ Line: 550 ]] --[[ Name: CreateMenu ]]
    -- upvalues: v6 (copy), v1 (copy)
    local v100 = require(game.ReplicatedStorage.Menus);
    local l_Value_1 = script.MenuColor.Value;
    local v102 = v100.Make("BeequipInspector", l_Value_1);
    v99.Menu = v102;
    v102.RowPadY = v6 * 0.2;
    v102.RowsUnsized = true;
    v102.ForceVerticalScrollBarVisible = true;
    v102.BlockMouse = true;
    v99.HelpMenu = v99:CreateHelpMenu();
    v102.AddChild(v99.HelpMenu);
    table.insert(v102.OnClose, function() --[[ Line: 574 ]]
        -- upvalues: v99 (copy)
        local v103 = require(game.ReplicatedStorage.Beequips.BeequipHiveView);
        for _, v105 in ipairs(v99.HighlightedCells) do
            if v105[1] and v105[2] then
                v103.UnhighlightCell(v105[1], v105[2]);
            end;
        end;
        v99.HighlightedCells = {};
    end);
    v102.AddRow(function() --[[ Line: 589 ]]
        -- upvalues: v99 (copy), l_Value_1 (copy)
        local _ = nil;
        local l_BeequipFile_4 = v99.BeequipFile;
        return {
            TitleBar = {
                Name = if l_BeequipFile_4 then l_BeequipFile_4:GetTypeDef().DisplayName else "Error", 
                Color = l_Value_1
            }
        };
    end);
    v102.AddRow(function() --[[ Line: 609 ]]
        -- upvalues: v99 (copy)
        local v108 = v99.GeneralInfoGuiBox:Clone();
        v108.BoxColor.ButtonOverlay.MouseButton1Click:Connect(function() --[[ Line: 618 ]]
            -- upvalues: v99 (ref)
            v99.HelpTitle = "\240\159\147\150 Beequip Color";
            v99.HelpText = "If a Beequip's color is Red, Blue, or Colorless, it may only be equipped to bees of matching color.";
            v99.HelpMenu.Open();
        end);
        v108.BoxLimit.ButtonOverlay.MouseButton1Click:Connect(function() --[[ Line: 624 ]]
            -- upvalues: v99 (ref)
            v99.HelpTitle = "\240\159\147\150 Beequip Type Limit";
            v99.HelpText = "Some types of Beequips only allow you to equip a certain number of Beequips of that type at a time.\n\nFor example, if the Limit is 1, only 1 bee in your hive may equip Beequips of that type at a time.\n\nIf the limit is inifinite (\226\136\158), there is no limit.";
            v99.HelpMenu.Open();
        end);
        v108.BoxLevel.ButtonOverlay.MouseButton1Click:Connect(function() --[[ Line: 630 ]]
            -- upvalues: v99 (ref)
            v99.HelpTitle = "\240\159\147\150 Beequip Level";
            v99.HelpText = "In order to equip a Beequip, a Bee's level must be greater than or equal to the Beequip's level.";
            v99.HelpMenu.Open();
        end);
        v108.BoxQuality.ButtonOverlay.MouseButton1Click:Connect(function() --[[ Line: 636 ]]
            -- upvalues: v99 (ref)
            v99.HelpTitle = "\240\159\147\150 Beequip Potential";
            v99.HelpText = "Each Beequip has an innate potential value that may influence the Beequip's stats. In general, higher potential makes better stats more likely, but that isn't always the case.\n\nThe potential may be random, or influenced by how the Beequip was obtained. For example, Beequips rewarded through challenges may have higher potential depending on how well you performed in the challenge.\n\nWhen applying Waxes to Beequips, the potential also influences the benefits gained through the Wax.";
            v99.HelpMenu.Open();
        end);
        v108.TagsFrame.ProtoTagBeesmas.ButtonOverlay.MouseButton1Click:Connect(function() --[[ Line: 642 ]]
            -- upvalues: v99 (ref)
            v99.HelpTitle = "\240\159\147\150 Limited: Beesmas";
            v99.HelpText = "This special seasonal Beequip can only be obtained during Beesmas events.";
            v99.HelpMenu.Open();
        end);
        return v108;
    end);
    v102.AddRow(function() --[[ Line: 660 ]]
        -- upvalues: v99 (copy), v1 (ref)
        local v109 = v99.ReqsBox:FetchGui();
        if not v109 then
            return nil;
        else
            local v110 = v109:Clone();
            v1.ResizeGui(v110);
            return v110;
        end;
    end);
    v102.AddRow(function() --[[ Line: 671 ]]
        -- upvalues: v99 (copy), v1 (ref)
        local v111, v112 = v99.StatsBox:FetchGui(v99);
        if not v111 then
            return nil;
        else
            local v113 = v111:Clone();
            if v112 then
                for v114, v115 in pairs(v112) do
                    v113:FindFirstChild(v115.Name).ButtonOverlay.MouseButton1Click:Connect(function() --[[ Line: 685 ]]
                        -- upvalues: v99 (ref), v114 (copy)
                        v99.HelpTitle = "\240\159\147\150 Ability: " .. v114;
                        v99.HelpText = require(game.ReplicatedStorage.BeeAbilityDefs)()[v114].Description;
                        v99.HelpMenu.Open();
                    end);
                end;
            end;
            v1.ResizeGui(v113);
            return v113;
        end;
    end);
    v102.AddRow(function() --[[ Line: 709 ]]
        -- upvalues: v99 (copy)
        local v116 = script.BeequipWaxRow:Clone();
        local l_BeequipFile_5 = v99.BeequipFile;
        if not l_BeequipFile_5 then
            return nil;
        else
            local v118 = require(game.ReplicatedStorage.Beequips.BeequipFile);
            local l_l_BeequipFile_5_WaxHistory_0 = l_BeequipFile_5:GetWaxHistory();
            if not l_l_BeequipFile_5_WaxHistory_0 or #l_l_BeequipFile_5_WaxHistory_0 <= 0 then
                v116.TitleBar.Text = "Waxes Used: 0";
                for v120 = 1, v118.MAX_WAXES do
                    local l_v116_FirstChild_0 = v116:FindFirstChild("WaxSlot" .. v120);
                    l_v116_FirstChild_0.FailMark.Visible = false;
                    l_v116_FirstChild_0.SuccessMark.Visible = false;
                    l_v116_FirstChild_0.WaxIcon.Visible = false;
                end;
                return v116;
            else
                local v122 = #l_l_BeequipFile_5_WaxHistory_0;
                v116.TitleBar.Text = "Waxes Used: " .. tostring(v122);
                local v123 = require(game.ReplicatedStorage.WaxTypes);
                for v124 = 1, v122 do
                    local v125 = l_l_BeequipFile_5_WaxHistory_0[v124];
                    local v126 = v123.ByID(v125[1]);
                    local v127 = v125[2];
                    local l_v116_FirstChild_1 = v116:FindFirstChild("WaxSlot" .. v124);
                    local l_Texture_0 = game.ReplicatedStorage.EggTypes[v126.Name .. "WaxIcon"].Texture;
                    l_v116_FirstChild_1.WaxIcon.Image = l_Texture_0;
                    l_v116_FirstChild_1.WaxIcon.Visible = true;
                    l_v116_FirstChild_1.FailMark.Visible = not v127;
                    l_v116_FirstChild_1.SuccessMark.Visible = v127;
                end;
                if v122 < v118.MAX_WAXES then
                    for v130 = v122 + 1, v118.MAX_WAXES do
                        local l_v116_FirstChild_2 = v116:FindFirstChild("WaxSlot" .. v130);
                        l_v116_FirstChild_2.FailMark.Visible = false;
                        l_v116_FirstChild_2.SuccessMark.Visible = false;
                        l_v116_FirstChild_2.WaxIcon.Visible = false;
                    end;
                end;
                return v116;
            end;
        end;
    end);
    v102.AddRow(function() --[[ Line: 795 ]]
        -- upvalues: v99 (copy), v102 (copy)
        return v99:CreateOptionsRow(v102);
    end);
    return v102;
end;
v0.Toggle = function(v132) --[[ Line: 809 ]] --[[ Name: Toggle ]]
    return v132.Menu.Toggle();
end;
v0.Open = function(v133) --[[ Line: 817 ]] --[[ Name: Open ]]
    return v133.Menu.Open();
end;
v0.Close = function(v134) --[[ Line: 826 ]] --[[ Name: Close ]]
    return v134.Menu.Close();
end;
v0.UpdateOptionsRow = function(v135) --[[ Line: 833 ]] --[[ Name: UpdateOptionsRow ]]
    local l_OptionsRow_0 = v135.OptionsRow;
    if not l_OptionsRow_0 then
        return;
    elseif not v135.BeequipFile then
        return;
    else
        local v137 = require(game.ReplicatedStorage.ClientStatCache):Get();
        if not v137 then
            return;
        else
            local function _(v138) --[[ Line: 845 ]] --[[ Name: fadeButton ]]
                v138.BackgroundTransparency = 0.75;
                v138.TextTransparency = 0.5;
                v138.AutoButtonColor = false;
            end;
            local function _(v140) --[[ Line: 851 ]] --[[ Name: unfadeButton ]]
                v140.BackgroundTransparency = 0;
                v140.TextTransparency = 0;
                v140.AutoButtonColor = true;
            end;
            local v142 = nil;
            if v135.MenuType == "Case" then
                local l_v135_CaseEntry_0, v144 = v135:GetCaseEntry();
                if not l_v135_CaseEntry_0 then
                    return;
                else
                    v142 = l_v135_CaseEntry_0:FetchBeequip(v144);
                end;
            else
                v142 = v135.BeequipFile;
                v142 = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(v142);
            end;
            local v145 = require(game.ReplicatedStorage.Beequips).PlayerStatsToEmptyCaseEntry(v137) ~= nil;
            local v146 = #v137.Beequips.Storage < v137.Beequips.StorageSize;
            local l_ButtonPutInCase_1 = l_OptionsRow_0:FindFirstChild("ButtonPutInCase");
            if l_ButtonPutInCase_1 then
                if v145 then
                    l_ButtonPutInCase_1.BackgroundTransparency = 0;
                    l_ButtonPutInCase_1.TextTransparency = 0;
                    l_ButtonPutInCase_1.AutoButtonColor = true;
                    l_ButtonPutInCase_1.Text = "Add To Case";
                else
                    l_ButtonPutInCase_1.BackgroundTransparency = 0.75;
                    l_ButtonPutInCase_1.TextTransparency = 0.5;
                    l_ButtonPutInCase_1.AutoButtonColor = false;
                    if v137.Beequips.CaseSize == 0 then
                        l_ButtonPutInCase_1.Text = "No Beequip Case";
                    else
                        l_ButtonPutInCase_1.Text = "Case Is Full";
                    end;
                end;
            end;
            local l_ButtonKeep_1 = l_OptionsRow_0:FindFirstChild("ButtonKeep");
            if l_ButtonKeep_1 then
                if v145 or v146 then
                    l_ButtonKeep_1.BackgroundTransparency = 0;
                    l_ButtonKeep_1.TextTransparency = 0;
                    l_ButtonKeep_1.AutoButtonColor = true;
                    l_ButtonKeep_1.Text = "Keep";
                else
                    l_ButtonKeep_1.BackgroundTransparency = 0.75;
                    l_ButtonKeep_1.TextTransparency = 0.5;
                    l_ButtonKeep_1.AutoButtonColor = false;
                    l_ButtonKeep_1.Text = "Storage Full";
                end;
            end;
            local l_ButtonUnequip_1 = l_OptionsRow_0:FindFirstChild("ButtonUnequip");
            if l_ButtonUnequip_1 then
                local l_v135_CaseEntry_1 = v135:GetCaseEntry();
                if l_v135_CaseEntry_1 and l_v135_CaseEntry_1:IsEquipped() then
                    l_ButtonUnequip_1.BackgroundTransparency = 0;
                    l_ButtonUnequip_1.TextTransparency = 0;
                    l_ButtonUnequip_1.AutoButtonColor = true;
                    l_ButtonUnequip_1.Text = "Unequip";
                else
                    l_ButtonUnequip_1.BackgroundTransparency = 0.75;
                    l_ButtonUnequip_1.TextTransparency = 0.5;
                    l_ButtonUnequip_1.AutoButtonColor = false;
                    l_ButtonUnequip_1.Text = "Not Equipped";
                end;
            end;
            local l_ButtonStorage_1 = l_OptionsRow_0:FindFirstChild("ButtonStorage");
            if l_ButtonStorage_1 then
                local v152 = nil;
                if v135.MenuType == "Case" then
                    local l_v135_CaseEntry_2, v154 = v135:GetCaseEntry();
                    if not l_v135_CaseEntry_2 then
                        return;
                    else
                        v152 = l_v135_CaseEntry_2:FetchBeequip(v154);
                    end;
                else
                    v152 = v135.BeequipFile;
                    v152 = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(v152);
                end;
                local l_v152_TypeDef_0 = v152:GetTypeDef();
                if v146 or l_v152_TypeDef_0.Permanent then
                    l_ButtonStorage_1.BackgroundTransparency = 0;
                    l_ButtonStorage_1.TextTransparency = 0;
                    l_ButtonStorage_1.AutoButtonColor = true;
                    l_ButtonStorage_1.Text = "Put In Storage";
                else
                    l_ButtonStorage_1.BackgroundTransparency = 0.75;
                    l_ButtonStorage_1.TextTransparency = 0.5;
                    l_ButtonStorage_1.AutoButtonColor = false;
                    l_ButtonStorage_1.Text = "Storage Full";
                end;
            end;
            local l_ButtonDiscard_1 = l_OptionsRow_0:FindFirstChild("ButtonDiscard");
            if l_ButtonDiscard_1 then
                if v142 and v142:GetTypeDef().Permanent then
                    l_ButtonDiscard_1.BackgroundTransparency = 0.75;
                    l_ButtonDiscard_1.TextTransparency = 0.5;
                    l_ButtonDiscard_1.AutoButtonColor = false;
                    l_ButtonDiscard_1.Text = "Permanent";
                    return;
                else
                    l_ButtonDiscard_1.BackgroundTransparency = 0;
                    l_ButtonDiscard_1.TextTransparency = 0;
                    l_ButtonDiscard_1.AutoButtonColor = true;
                    l_ButtonDiscard_1.Text = "Discard";
                end;
            end;
            return;
        end;
    end;
end;
v0.Update = function(v157) --[[ Line: 973 ]] --[[ Name: Update ]]
    v157:UpdateOptionsRow();
end;
return v0;