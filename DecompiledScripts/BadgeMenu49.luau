local v0 = {};
local _ = require(game.ReplicatedStorage.Quests);
local v2 = require(game.ReplicatedStorage.Badges);
local v3 = require(game.ReplicatedStorage.Menus);
local v4 = require(game.ReplicatedStorage.ClientStatCache);
local _ = require(game.ReplicatedStorage.Events);
local v6 = require(game.ReplicatedStorage.Translate);
local l_Value_0 = script:WaitForChild("Color").Value;
local _ = l_Value_0:lerp(Color3.fromRGB(255, 255, 255), 0.25);
local function _(v9, v10) --[[ Line: 31 ]] --[[ Name: udim2 ]]
    return UDim2.new(v9, 0, v10, 0);
end;
local v12 = false;
local l_BadgeBox_0 = game.ReplicatedStorage.Gui.BadgeBox;
local l_Bonus1_0 = l_BadgeBox_0:FindFirstChild("Bonus1");
local l_Bonus3_0 = l_BadgeBox_0:FindFirstChild("Bonus3");
local v16 = {
    On = {
        BackgroundColor3 = l_Bonus3_0.BackgroundColor3, 
        BorderColor3 = l_Bonus3_0.BorderColor3, 
        BorderSizePixel = l_Bonus3_0.BorderSizePixel, 
        BackgroundTransparency = l_Bonus3_0.BackgroundTransparency, 
        TextTransparency = l_Bonus3_0.BackgroundTransparency
    }, 
    Off = {
        BackgroundColor3 = l_Bonus1_0.BackgroundColor3, 
        BorderColor3 = l_Bonus1_0.BorderColor3, 
        BorderSizePixel = l_Bonus1_0.BorderSizePixel, 
        BackgroundTransparency = l_Bonus1_0.BackgroundTransparency, 
        TextTransparency = l_Bonus1_0.BackgroundTransparency
    }
};
local l_Size_0 = l_BadgeBox_0.TaskBar.TicketIcon.Size;
local v18 = l_Size_0:Lerp(UDim2.new(0, 0, 0, 0), 0.5);
local l_Size_1 = l_Bonus1_0.Size;
local v20 = l_Size_1:Lerp(UDim2.new(0, 0, 0, 0), 0.5);
local function _(v21, v22) --[[ Line: 88 ]] --[[ Name: setBonusAppearance ]]
    -- upvalues: v16 (copy)
    local v23 = nil;
    v23 = if v22 then v16.On else v16.Off;
    for v24, v25 in pairs(v23) do
        v21[v24] = v25;
    end;
end;
require(game.ReplicatedStorage.ScreenInfo).ResizeGui(l_BadgeBox_0);
local function v34(v27) --[[ Line: 112 ]] --[[ Name: makeBadgeBox ]]
    -- upvalues: v2 (copy), l_BadgeBox_0 (copy)
    local v28 = v2.GetSet(v27);
    if not v28 then
        print("no set of badges named " .. v27);
        return nil;
    else
        local v29 = {
            Set = v27, 
            Pos = UDim2.new(0, 0, 0, 0), 
            Height = 0, 
            Obj = l_BadgeBox_0:Clone(), 
            LastTier = -1, 
            LastAmount = nil, 
            ButtonConnection = nil, 
            Height = 1.8333333333333335
        };
        v29.Obj.BonusName.Text = v28.BonusName;
        v29.Obj.BonusName.TextScaled = string.len(v28.BonusName) >= 13;
        if string.len(v28.BonusName) > 16 then
            v29.Obj.BonusName.TextSize = v29.Obj.BonusName.TextSize * 0.84375;
        end;
        local l_Count_0 = v28.Count;
        for v31 = 1, l_Count_0 do
            local l_FirstChild_0 = v29.Obj:FindFirstChild("Bonus" .. v31);
            l_FirstChild_0.Text = v28.BonusLabels[v31];
            l_FirstChild_0.Visible = true;
            if string.len(l_FirstChild_0.Text) > 4 then
                l_FirstChild_0.TextSize = l_FirstChild_0.TextSize * 0.875;
            end;
        end;
        if l_Count_0 < v2.MaxNumTiers then
            for v33 = l_Count_0 + 1, v2.MaxNumTiers do
                v29.Obj:FindFirstChild("Bonus" .. v33).Visible = false;
            end;
        end;
        return v29;
    end;
end;
local v35 = Color3.fromRGB(254, 208, 145);
local v36 = {
    Color3.fromRGB(217, 103, 35), 
    Color3.fromRGB(223, 223, 223), 
    Color3.fromRGB(250, 194, 0), 
    Color3.fromRGB(93, 250, 240), 
    Color3.fromRGB(100, 221, 81)
};
local function v58(v37, v38, v39) --[[ Line: 190 ]] --[[ Name: badgeBoxUpdate ]]
    -- upvalues: v2 (copy), v36 (copy), v35 (copy), v16 (copy), v18 (copy), l_Size_0 (copy), v20 (copy), l_Size_1 (copy), v6 (copy)
    local l_Set_0 = v37.Set;
    local v41 = v2.GetSetData(l_Set_0, v38);
    local v42 = nil;
    if v37.LastTier ~= v41.LastTier then
        v37.Obj.TitleBar.Text = v41.TierName;
        local l_TicketIcon_0 = v37.Obj.TaskBar.TicketIcon;
        local l_Count_1 = l_TicketIcon_0.Count;
        if v41.NextTier then
            l_Count_1.Text = "x" .. v2.TierTickets[v41.NextTier];
        else
            l_Count_1.Text = "";
        end;
        if v41.LastTier then
            v37.Obj.BackgroundColor3 = v36[v41.LastTier];
        else
            v37.Obj.BackgroundColor3 = v35;
        end;
        for v45 = 1, v41.Set.Count do
            local l_FirstChild_1 = v37.Obj:FindFirstChild("Bonus" .. v45);
            local v47 = v45 == v41.LastTier;
            local v48 = nil;
            v48 = if v47 then v16.On else v16.Off;
            for v49, v50 in pairs(v48) do
                l_FirstChild_1[v49] = v50;
            end;
        end;
        if v37.LastTier ~= -1 then
            l_TicketIcon_0.Size = v18;
            l_TicketIcon_0:TweenSize(l_Size_0, "Out", "Elastic", 0.5, true);
            if v41.LastTier then
                local l_FirstChild_2 = v37.Obj:FindFirstChild("Bonus" .. v41.LastTier);
                l_FirstChild_2.Size = v20;
                l_FirstChild_2:TweenSize(l_Size_1, "Out", "Elastic", 0.5, true);
            end;
        end;
        v37.LastTier = v41.LastTier;
        v37.LastAmount = nil;
        v42 = v6(v41.TierDesc);
        v37.Obj.TaskBar.Description.Text = v42;
    end;
    local l_CurrentAmount_0 = v41.CurrentAmount;
    if not v39 and l_CurrentAmount_0 == v37.LastAmount then
        return;
    else
        v37.LastAmount = l_CurrentAmount_0;
        local l_TaskBar_0 = v37.Obj.TaskBar;
        local l_PercentProgress_0 = v41.PercentProgress;
        local v55 = UDim2.new(l_PercentProgress_0, 0, 1, 0);
        if v39 then
            l_TaskBar_0.FillBar.Size = v55;
        else
            l_TaskBar_0.FillBar:TweenSize(v55, "Out", "Quad", 0.4, true);
        end;
        l_TaskBar_0.FillBar.AutoButtonColor = v41.Collectible;
        if v41.Collectible then
            if not v37.ButtonConnection then
                local v56 = false;
                do
                    local l_v56_0 = v56;
                    v37.ButtonConnection = l_TaskBar_0.FillBar.MouseButton1Click:Connect(function() --[[ Line: 291 ]]
                        -- upvalues: l_v56_0 (ref), v2 (ref), l_Set_0 (copy)
                        if l_v56_0 then
                            return;
                        else
                            l_v56_0 = true;
                            v2.ClientCollect(l_Set_0);
                            wait(0.2);
                            l_v56_0 = false;
                            return;
                        end;
                    end);
                end;
            end;
        elseif v37.ButtonConnection then
            v37.ButtonConnection:Disconnect();
            v37.ButtonConnection = nil;
        end;
        if not v42 then
            v42 = v6(v41.TierDesc);
        end;
        l_TaskBar_0.Description.Text = v42;
        return;
    end;
end;
local v59 = 1;
local v60 = nil;
local v61 = nil;
local v62 = nil;
local function v86(v63) --[[ Line: 331 ]] --[[ Name: createInstance ]]
    -- upvalues: v59 (ref), v2 (copy), v34 (copy), v12 (ref), v4 (copy), v58 (copy), v62 (ref), v61 (ref)
    v59 = v59 + 1;
    local l_v59_0 = v59;
    local l_RowSize_0 = v63.RowSize;
    local _ = l_RowSize_0.Y.Scale * 1.05;
    local l_Frame_0 = Instance.new("Frame");
    l_Frame_0.BackgroundTransparency = 1;
    l_Frame_0.BorderSizePixel = 0;
    l_Frame_0.Size = l_RowSize_0;
    local v68 = {};
    local v69 = v2.GetOrderedSets();
    for _, v71 in ipairs(v69) do
        local v72 = v34(v71.Name);
        v72.Obj.Parent = l_Frame_0;
        v72.Obj.Size = UDim2.new(0, l_RowSize_0.X.Offset, 0, l_RowSize_0.Y.Offset * v72.Height);
        table.insert(v68, 1, v72);
    end;
    v12 = true;
    local function v84(v73) --[[ Line: 366 ]] --[[ Name: privateInstanceUpdate ]]
        -- upvalues: v12 (ref), l_v59_0 (copy), v59 (ref), v63 (copy), v4 (ref), v68 (copy), v58 (ref), l_RowSize_0 (copy)
        if not v12 then
            return;
        else
            v12 = false;
            if l_v59_0 ~= v59 or not v63.IsOpen then
                return;
            else
                local v74 = v4:Get();
                for _, v76 in ipairs(v68) do
                    v58(v76, v74, v73);
                end;
                local v77 = UDim2.new(0, 0, 0, 0);
                local v78 = l_RowSize_0.Y.Offset * 0.25;
                for _, v80 in ipairs(v68) do
                    v77 = v77 + UDim2.new(0, 0, 0, v80.Obj.Size.Y.Offset + v78);
                end;
                local v81 = v77 + UDim2.new(0, 0, 0, v78);
                for _, v83 in ipairs(v68) do
                    v77 = v77 - (UDim2.new(0, 0, 0.25, 0) + UDim2.new(0, 0, 0, v83.Obj.Size.Y.Offset));
                    if v73 then
                        v83.Obj.Position = v77;
                    else
                        v83.Obj:TweenPosition(v77, "Out", "Elastic", 0.7, true);
                    end;
                end;
                v63.ForceContentCanvasSize(v81);
                return;
            end;
        end;
    end;
    v62 = function(_) --[[ Line: 415 ]] --[[ Name: instanceUpdate ]]
        -- upvalues: v12 (ref)
        v12 = true;
    end;
    v61 = v84;
    v84(true);
    return l_Frame_0;
end;
v0.Create = function() --[[ Line: 439 ]] --[[ Name: Create ]]
    -- upvalues: v3 (copy), l_Value_0 (copy), v86 (copy), v4 (copy), v0 (copy), v60 (ref)
    local v87 = v3.Make("Badges", l_Value_0);
    v87.HasTab = true;
    v87.Decal = script:WaitForChild("Icon").Texture;
    v87.BackgroundTransparency = 0.2;
    v87.RowSize = UDim2.new(0, v87.RowSize.X.Offset, 0, v87.RowSize.Y.Offset * 0.5 * 1.5);
    v87.PreserveScrollPosition = true;
    v87.AddRow(function() --[[ Line: 450 ]]
        -- upvalues: v86 (ref), v87 (copy)
        return (v86(v87));
    end);
    v4:OnFullReset(function() --[[ Line: 452 ]]
        -- upvalues: v0 (ref)
        v0.Update();
    end);
    v60 = v87;
    return v87;
end;
v0.Update = function(_) --[[ Line: 467 ]] --[[ Name: Update ]]
    -- upvalues: v12 (ref)
    v12 = true;
end;
local v89 = -1;
v0.CheckUpdates = function() --[[ Line: 476 ]] --[[ Name: CheckUpdates ]]
    -- upvalues: v61 (ref), v60 (ref), v89 (ref), v0 (copy)
    if v61 then
        v61();
    end;
    if v60 and v60.IsOpen then
        return;
    else
        local v90 = tick();
        if v90 - v89 >= 5 then
            v89 = v90;
            v0.AlertIfReadyToClaim();
        end;
        return;
    end;
end;
v0.Alert = function() --[[ Line: 497 ]] --[[ Name: Alert ]]
    -- upvalues: v60 (ref)
    if v60 then
        v60.Alert();
    end;
end;
v0.AlertIfReadyToClaim = function() --[[ Line: 502 ]] --[[ Name: AlertIfReadyToClaim ]]
    -- upvalues: v60 (ref), v4 (copy), v2 (copy)
    if not v60 then
        return;
    elseif v60.AlertOn then
        return;
    else
        local v91 = v4:Get();
        if not v91 then
            return;
        else
            local v92 = v2.GetOrderedSets();
            for _, v94 in ipairs(v92) do
                if v2.CheckIfSetIsReadyToCollect(v94.Name, v91) then
                    v60.Alert();
                    return;
                end;
            end;
            return;
        end;
    end;
end;
return v0;