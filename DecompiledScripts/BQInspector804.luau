local v0 = {};
v0.__index = v0;
local l_BeequipGeneralInfoBox_0 = script.BeequipGeneralInfoBox;
local l_Size_0 = script.BeequipGeneralInfoBoxSmall.Size;
local l_Size_1 = l_BeequipGeneralInfoBox_0.Size;
local l_TextColor3_0 = l_BeequipGeneralInfoBox_0.BoxColor.TextLabel.TextColor3;
local _ = script.OnlyFor;
local v6 = {
    l_BeequipGeneralInfoBox_0.BoxColor, 
    l_BeequipGeneralInfoBox_0.BoxLevel, 
    l_BeequipGeneralInfoBox_0.BoxLimit, 
    l_BeequipGeneralInfoBox_0.BoxQuality, 
    l_BeequipGeneralInfoBox_0.TagsFrame.ProtoTagBeesmas
};
for _, v8 in ipairs(v6) do
    local l_TextButton_0 = Instance.new("TextButton");
    l_TextButton_0.Name = "ButtonOverlay";
    l_TextButton_0.Size = UDim2.new(1, 0, 1, 0);
    l_TextButton_0.Text = "";
    l_TextButton_0.BackgroundTransparency = 1;
    l_TextButton_0.BorderSizePixel = 0;
    l_TextButton_0.AutoButtonColor = 0;
    l_TextButton_0.Parent = v8;
end;
v0.new = function(v10) --[[ Line: 50 ]] --[[ Name: new ]]
    -- upvalues: l_BeequipGeneralInfoBox_0 (copy), v0 (copy)
    local v11 = require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipStatsBox);
    local v12 = require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipReqsBox);
    local v13 = {
        BeequipFile = nil, 
        GeneralInfoGuiBox = l_BeequipGeneralInfoBox_0:Clone(), 
        StatsBox = v11.new(nil, true), 
        ReqsBox = v12.new(nil, true)
    };
    setmetatable(v13, v0);
    if v10 then
        v13:SetBeequipFile(v10);
    end;
    return v13;
end;
v0.SetBeequipFile = function(v14, v15) --[[ Line: 79 ]] --[[ Name: SetBeequipFile ]]
    -- upvalues: l_TextColor3_0 (copy), l_Size_1 (copy), l_Size_0 (copy)
    if v14.BeequipFile == v15 then
        return;
    else
        v14.BeequipFile = v15;
        v14.StatsBox:SetBeequipFile(v15);
        v14.ReqsBox:SetBeequipFile(v15);
        local l_v15_TypeDef_0 = v15:GetTypeDef();
        local l_GeneralInfoGuiBox_0 = v14.GeneralInfoGuiBox;
        l_GeneralInfoGuiBox_0.BoxIcon.Icon.Image = l_v15_TypeDef_0.Icon;
        l_GeneralInfoGuiBox_0.BoxLevel.TextLabel.Text = l_v15_TypeDef_0.Requirements.Lvl or 1;
        local l_EquipLimit_0 = l_v15_TypeDef_0.EquipLimit;
        if l_EquipLimit_0 then
            l_GeneralInfoGuiBox_0.BoxLimit.TextLabel.Text = tostring(l_EquipLimit_0);
        else
            l_GeneralInfoGuiBox_0.BoxLimit.TextLabel.Text = "\226\136\158";
        end;
        local v19 = math.floor((v15:GetQuality() or 0.5) / 0.2 + 0.5);
        local v20 = 5 - v19;
        local v21 = "";
        while v19 > 0 do
            v21 = v21 .. "\226\152\133";
            v19 = v19 - 1;
        end;
        while v20 > 0 do
            v21 = v21 .. "\226\152\134";
            v20 = v20 - 1;
        end;
        l_GeneralInfoGuiBox_0.BoxQuality.TextLabel.Text = v21;
        v19 = l_GeneralInfoGuiBox_0.BoxColor;
        v20 = l_v15_TypeDef_0.Requirements.Color;
        if not v20 then
            v20 = "Any";
        elseif v20 == "None" then
            v20 = "Colorless";
        end;
        v21 = 0;
        local v22 = nil;
        local v23 = nil;
        if v20 == "Red" then
            v22 = Color3.fromRGB(252, 72, 47);
            v23 = Color3.new(1, 1, 1):lerp(v22, 0.25);
        elseif v20 == "Blue" then
            v22 = Color3.fromRGB(86, 165, 255);
            v23 = Color3.new(1, 1, 1):lerp(v22, 0.25);
        elseif v20 == "Colorless" then
            v22 = Color3.new(1, 1, 1);
            v23 = Color3.new(1, 1, 1);
        else
            v22 = Color3.fromRGB(133, 146, 154);
            v23 = Color3.new(1, 1, 1);
            v21 = 0.5;
        end;
        v19.BackgroundColor3 = v22;
        v19.BackgroundTransparency = v21;
        local l_TextLabel_0 = v19.TextLabel;
        l_TextLabel_0.Text = v20;
        l_TextLabel_0.TextColor3 = v23;
        if v20 == "Any" then
            l_TextLabel_0.TextStrokeTransparency = 1;
            l_TextLabel_0.TextColor3 = l_TextColor3_0;
        else
            l_TextLabel_0.TextTransparency = 0;
            l_TextLabel_0.TextStrokeTransparency = 0;
            l_TextLabel_0.TextStrokeColor3 = l_TextColor3_0;
        end;
        l_GeneralInfoGuiBox_0.TagsFrame.ProtoTagBeesmas.Visible = l_v15_TypeDef_0.Beesmas == true;
        if l_v15_TypeDef_0.Beesmas == true then
            l_GeneralInfoGuiBox_0.Size = l_Size_1;
            return;
        else
            l_GeneralInfoGuiBox_0.Size = l_Size_0;
            return;
        end;
    end;
end;
v0.ConstructGui = function(v25) --[[ Line: 213 ]] --[[ Name: ConstructGui ]]
    local l_Frame_0 = Instance.new("Frame");
    l_Frame_0.BackgroundTransparency = 0;
    local v27 = v25.GeneralInfoGuiBox:Clone();
    l_Frame_0.Size = v27.Size + UDim2.new(0, 8, 0, 0);
    local v28 = nil;
    local l_BeequipFile_0 = v25.BeequipFile;
    v28 = if l_BeequipFile_0 then l_BeequipFile_0:GetTypeDef().DisplayName else "Error";
    local v30 = 0;
    local function _(v31) --[[ Line: 236 ]] --[[ Name: pushRow ]]
        -- upvalues: l_Frame_0 (copy), v30 (ref)
        v31.Parent = l_Frame_0;
        local l_Size_2 = v31.Size;
        local v33 = (l_Frame_0.Size.X.Offset - v31.Size.X.Offset) / 2;
        local l_v30_0 = v30;
        v31.Position = UDim2.new(0, v33, 0, l_v30_0);
        v30 = v30 + (l_Size_2.Y.Offset + 4);
    end;
    v27.Parent = l_Frame_0;
    local l_Size_3 = v27.Size;
    local v37 = (l_Frame_0.Size.X.Offset - v27.Size.X.Offset) / 2;
    local l_v30_1 = v30;
    v27.Position = UDim2.new(0, v37, 0, l_v30_1);
    v30 = v30 + (l_Size_3.Y.Offset + 4);
    l_Size_3 = v25.ReqsBox:FetchGui();
    if l_Size_3 then
        v37 = l_Size_3:Clone();
        v37.Parent = l_Frame_0;
        l_v30_1 = v37.Size;
        local v39 = (l_Frame_0.Size.X.Offset - v37.Size.X.Offset) / 2;
        local l_v30_2 = v30;
        v37.Position = UDim2.new(0, v39, 0, l_v30_2);
        v30 = v30 + (l_v30_1.Y.Offset + 4);
    end;
    v37, l_v30_1 = v25.StatsBox:FetchGui(v25);
    if v37 then
        local v41 = v37:Clone();
        v41.Parent = l_Frame_0;
        local l_Size_4 = v41.Size;
        local v43 = (l_Frame_0.Size.X.Offset - v41.Size.X.Offset) / 2;
        local l_v30_3 = v30;
        v41.Position = UDim2.new(0, v43, 0, l_v30_3);
        local v45 = l_Size_4.Y.Offset + 4;
        v30 = v30 + v45;
    end;
    local l_v25_WaxHistoryRow_0 = v25:GetWaxHistoryRow();
    if l_v25_WaxHistoryRow_0 then
        local v47 = l_v25_WaxHistoryRow_0:Clone();
        v47.Parent = l_Frame_0;
        local l_Size_5 = v47.Size;
        local v49 = (l_Frame_0.Size.X.Offset - v47.Size.X.Offset) / 2;
        local l_v30_4 = v30;
        v47.Position = UDim2.new(0, v49, 0, l_v30_4);
        local v51 = l_Size_5.Y.Offset + 4;
        v30 = v30 + v51;
    end;
    l_Frame_0.Size = UDim2.new(0, l_Frame_0.Size.X.Offset, 0, v30);
    v25.Frame = l_Frame_0;
    return l_Frame_0, v28;
end;
v0.GetWaxHistoryRow = function(v52) --[[ Line: 290 ]] --[[ Name: GetWaxHistoryRow ]]
    local v53 = script.BeequipWaxRow:Clone();
    local l_BeequipFile_1 = v52.BeequipFile;
    if not l_BeequipFile_1 then
        return nil;
    else
        local v55 = require(game.ReplicatedStorage.Beequips.BeequipFile);
        local l_l_BeequipFile_1_WaxHistory_0 = l_BeequipFile_1:GetWaxHistory();
        if not l_l_BeequipFile_1_WaxHistory_0 or #l_l_BeequipFile_1_WaxHistory_0 <= 0 then
            v53.TitleBar.Text = "Waxes Used: 0";
            for v57 = 1, v55.MAX_WAXES do
                local l_v53_FirstChild_0 = v53:FindFirstChild("WaxSlot" .. v57);
                l_v53_FirstChild_0.FailMark.Visible = false;
                l_v53_FirstChild_0.SuccessMark.Visible = false;
                l_v53_FirstChild_0.WaxIcon.Visible = false;
            end;
            return v53;
        else
            local v59 = #l_l_BeequipFile_1_WaxHistory_0;
            v53.TitleBar.Text = "Waxes Used: " .. tostring(v59);
            local v60 = require(game.ReplicatedStorage.WaxTypes);
            for v61 = 1, v59 do
                local v62 = l_l_BeequipFile_1_WaxHistory_0[v61];
                local v63 = v60.ByID(v62[1]);
                local v64 = v62[2];
                local l_v53_FirstChild_1 = v53:FindFirstChild("WaxSlot" .. v61);
                local l_Texture_0 = game.ReplicatedStorage.EggTypes[v63.Name .. "WaxIcon"].Texture;
                l_v53_FirstChild_1.WaxIcon.Image = l_Texture_0;
                l_v53_FirstChild_1.WaxIcon.Visible = true;
                l_v53_FirstChild_1.FailMark.Visible = not v64;
                l_v53_FirstChild_1.SuccessMark.Visible = v64;
            end;
            if v59 < v55.MAX_WAXES then
                for v67 = v59 + 1, v55.MAX_WAXES do
                    local l_v53_FirstChild_2 = v53:FindFirstChild("WaxSlot" .. v67);
                    l_v53_FirstChild_2.FailMark.Visible = false;
                    l_v53_FirstChild_2.SuccessMark.Visible = false;
                    l_v53_FirstChild_2.WaxIcon.Visible = false;
                end;
            end;
            return v53;
        end;
    end;
end;
return v0;