local v0 = {};
local v1 = require(game.ReplicatedStorage.Gui.MouseoverBox);
local v2 = require(game.ReplicatedStorage.ScreenInfo).GetTileScale();
local v8 = (function() --[[ Line: 17 ]] --[[ Name: makeProtoTile ]]
    local l_Frame_0 = Instance.new("Frame");
    l_Frame_0.Name = "IconTile";
    l_Frame_0.BackgroundColor3 = Color3.fromRGB(35, 35, 35);
    l_Frame_0.BackgroundTransparency = 1;
    l_Frame_0.AnchorPoint = Vector2.new(0.5, 0.5);
    l_Frame_0.Size = UDim2.new(1, 0, 1, 0);
    l_Frame_0.BorderSizePixel = 0;
    local l_Frame_1 = Instance.new("Frame");
    l_Frame_1.Name = "BG";
    l_Frame_1.BackgroundColor3 = Color3.fromRGB(35, 35, 35);
    l_Frame_1.BackgroundTransparency = 0.5;
    l_Frame_1.AnchorPoint = Vector2.new(0.5, 0.5);
    l_Frame_1.Position = UDim2.new(0.5, 0, 0.5, 0);
    l_Frame_1.Size = UDim2.new(1, 0, 1, 0);
    l_Frame_1.Parent = l_Frame_0;
    l_Frame_1.BorderSizePixel = 0;
    l_Frame_1.ClipsDescendants = true;
    local l_Frame_2 = Instance.new("Frame");
    l_Frame_2.Name = "Bar";
    l_Frame_2.BackgroundColor3 = Color3.fromRGB(0, 255, 0);
    l_Frame_2.BackgroundTransparency = 0;
    l_Frame_2.AnchorPoint = Vector2.new(0.5, 1);
    l_Frame_2.Position = UDim2.new(0.5, 0, 1, 0);
    l_Frame_2.Parent = l_Frame_1;
    l_Frame_2.Size = UDim2.new(1, 0, 1, 0);
    l_Frame_2.BorderSizePixel = 0;
    local l_ImageButton_0 = Instance.new("ImageButton");
    l_ImageButton_0.Name = "Icon";
    l_ImageButton_0.Parent = l_Frame_1;
    l_ImageButton_0.BackgroundTransparency = 1;
    l_ImageButton_0.ImageTransparency = 0;
    l_ImageButton_0.AnchorPoint = Vector2.new(0.5, 0.5);
    l_ImageButton_0.Position = UDim2.new(0.5, 0, 0.5, 0);
    l_ImageButton_0.Size = UDim2.new(1, 0, 1, 0);
    l_ImageButton_0.ImageTransparency = 0.1;
    l_ImageButton_0.BorderSizePixel = 0;
    local l_TextLabel_0 = Instance.new("TextLabel");
    l_TextLabel_0.Name = "Text";
    l_TextLabel_0.Text = "";
    l_TextLabel_0.AnchorPoint = Vector2.new(1, 1);
    l_TextLabel_0.TextSize = 10;
    l_TextLabel_0.Size = UDim2.new(1, 0, 0.1, 0);
    l_TextLabel_0.Position = UDim2.new(0.96, 0, 1, 0);
    l_TextLabel_0.Parent = l_Frame_1;
    l_TextLabel_0.TextXAlignment = Enum.TextXAlignment.Right;
    l_TextLabel_0.TextYAlignment = Enum.TextYAlignment.Bottom;
    l_TextLabel_0.BackgroundTransparency = 1;
    l_TextLabel_0.BorderSizePixel = 0;
    l_TextLabel_0.Font = "Highway";
    l_TextLabel_0.TextColor3 = Color3.new(0.95, 0.95, 0.95);
    l_TextLabel_0.TextStrokeTransparency = 0.25;
    return l_Frame_0;
end)();
local v69 = {
    GetTileAt = function(v9, v10, v11) --[[ Line: 123 ]]
        local v12 = v9.Tiles[v11];
        if not v12 then
            return nil;
        else
            return v12[v10];
        end;
    end, 
    SetTileAt = function(v13, v14, v15, v16) --[[ Line: 131 ]]
        local v17 = v13.Tiles[v15];
        if not v17 then
            v17 = {};
            v13.Tiles[v15] = v17;
        end;
        v17[v14] = v16;
        if v16 then
            v16.SlotX = v14;
            v16.SlotY = v15;
            v16.SlotId = v13:SlotXYToId(v14, v15);
        end;
    end, 
    GetTile = function(v18, v19) --[[ Line: 161 ]]
        local v20, v21 = v18:SlotIdToXY(v19);
        return v18:GetTileAt(v20, v21);
    end, 
    SetTile = function(v22, v23, v24) --[[ Line: 171 ]]
        local v25, v26 = v22:SlotIdToXY(v23);
        return v22:SetTileAt(v25, v26, v24);
    end, 
    GetTileByTag = function(v27, v28) --[[ Line: 180 ]]
        return v27.TilesByTag[v28];
    end, 
    GetLastId = function(v29) --[[ Line: 188 ]]
        local v30 = 0;
        for _, v32 in ipairs(v29.TileList) do
            if v30 < v32.SlotId then
                v30 = v32.SlotId;
            end;
        end;
        return v30;
    end, 
    SlotPos = function(v33, v34, v35) --[[ Line: 203 ]]
        local v36 = v33.TileStrideX * (v34 - 1) + v33.TileOffsetX;
        local v37 = v33.TileStrideY * (v35 - 1) + v33.TileOffsetY;
        return UDim2.new(v36, 0, v37, 0);
    end, 
    SlotXYToId = function(v38, v39, v40) --[[ Line: 212 ]]
        local v41 = nil;
        v41 = if v38.ReverseY then v38.SizeY * v38.SizeX - v40 * v38.SizeX else (v40 - 1) * v38.SizeX;
        if v38.ReverseX then
            return v41 + v38.SizeX - (v39 - 1) % v38.SizeX;
        else
            return v41 + 1 + (v39 - 1) % v38.SizeX;
        end;
    end, 
    SlotIdToY = function(v42, v43) --[[ Line: 242 ]]
        if v42.ReverseY then
            return v42.SizeY - math.floor((v43 - 1) / v42.SizeX);
        else
            return math.floor((v43 - 1) / v42.SizeX) + 1;
        end;
    end, 
    SlotIdToX = function(v44, v45) --[[ Line: 252 ]]
        if v44.ReverseX then
            return v44.SizeX - (v45 - 1) % v44.SizeX;
        else
            return 1 + (v45 - 1) % v44.SizeX;
        end;
    end, 
    SlotIdToXY = function(v46, v47) --[[ Line: 263 ]]
        return v46:SlotIdToX(v47), v46:SlotIdToY(v47);
    end, 
    SlotPosById = function(v48, v49) --[[ Line: 269 ]]
        local v50, v51 = v48:SlotIdToXY(v49);
        return v48:SlotPos(v50, v51);
    end, 
    AddTile = function(v52, v53, v54, v55) --[[ Line: 277 ]]
        v53.Grid = v52;
        v53.Obj.Size = v52.TileSizeUDim2;
        v53.Obj.BG.Text.TextSize = v52.TextSize;
        v53:CalibrateTextSize();
        v53.Obj.Parent = v52.Obj;
        if v53.Tag then
            v52.TilesByTag[v53.Tag] = v53;
        end;
        local v56 = nil;
        if not v54 then
            local v57, v58 = v52:SlotIdToXY(v52:GetLastId() + 1);
            v54 = v57;
            v55 = v58;
        elseif not v55 then
            local v59, v60 = v52:SlotIdToXY(v54);
            v54 = v59;
            v55 = v60;
        else
            v56 = v52:SlotXYToId(v54, v55);
        end;
        v52:SetTileAt(v54, v55, v53);
        v53:TeleportToSlot(true);
        v53:Pop();
        table.insert(v52.TileList, v53);
    end, 
    RemoveTile = function(v61, v62) --[[ Line: 332 ]]
        if not v62.SlotId then
            return;
        else
            v61:SetTileAt(v62.SlotX, v62.SlotY, nil);
            if v62.Tag then
                v61.TilesByTag[v62.Tag] = nil;
            end;
            for v63, v64 in ipairs(v61.TileList) do
                if v64 == v62 then
                    table.remove(v61.TileList, v63);
                    break;
                end;
            end;
            v62.SlotX = nil;
            v62.SlotY = nil;
            v62.SlotId = nil;
            v62.Obj.Parent = nil;
            v62.Grid = nil;
            return;
        end;
    end, 
    ArrangeGuiObjects = function(v65) --[[ Line: 363 ]]
        local l_Obj_0 = v65.Obj;
        local v67 = #v65.TileList;
        while v67 > 0 do
            local v68 = v65.TileList[v67];
            v68.Obj.Parent = nil;
            v68.Obj.Parent = l_Obj_0;
            v67 = v67 - 1;
        end;
    end
};
local function v72(v70, v71) --[[ Line: 379 ]] --[[ Name: tileSortById ]]
    return v70.SlotId < v71.SlotId;
end;
v69.PackDown = function(v73) --[[ Line: 385 ]]
    -- upvalues: v72 (copy)
    table.sort(v73.TileList, v72);
    for v74, v75 in ipairs(v73.TileList) do
        v75.SlotId = v74;
        v75.SlotX = v73:SlotIdToX(v74);
        v75.SlotY = v73:SlotIdToY(v74);
    end;
    v73:ArrangeGuiObjects();
    for _, v77 in ipairs(v73.TileList) do
        v77:SnapToSlot();
    end;
end;
v0.NewGrid = function(v78, v79, v80, v81) --[[ Line: 410 ]] --[[ Name: NewGrid ]]
    -- upvalues: v2 (copy), v69 (copy)
    if not v81 then
        v81 = 4;
    end;
    local v82 = v78 * v2;
    local v83 = v81 * v2;
    local v84 = v82 + v83;
    local v85 = v83 + v79 * v84;
    local v86 = v83 + v80 * v84;
    local v87 = v82 / v85;
    local v88 = v82 / v86;
    local l_Frame_3 = Instance.new("Frame");
    l_Frame_3.Name = "TileGrid";
    l_Frame_3.BackgroundTransparency = 0.5;
    l_Frame_3.AnchorPoint = Vector2.new(0, 0);
    l_Frame_3.Size = UDim2.new(0, v85, 0, v86);
    l_Frame_3.BorderSizePixel = 0;
    local v90 = {
        ReverseX = false, 
        ReverseY = true, 
        SizeX = v79, 
        SizeY = v80, 
        TileSize = v78, 
        PadSize = v81, 
        TileScaleX = v87, 
        TileScaleY = v88, 
        TileSizeUDim2 = UDim2.new(v87, 0, v88, 0), 
        TileStrideX = v84 / v85, 
        TileStrideY = v84 / v86, 
        TileOffsetX = (v83 + v82 / 2) / v85, 
        TileOffsetY = (v83 + v82 / 2) / v86, 
        TextSize = v2 * v78 * 0.5, 
        Obj = l_Frame_3, 
        Tiles = {}, 
        TileList = {}, 
        TilesByTag = {}
    };
    for v91, v92 in pairs(v69) do
        v90[v91] = v92;
    end;
    return v90;
end;
local v96 = {
    GetSlotPos = function(v93) --[[ Line: 525 ]]
        return v93.Grid:SlotPos(v93.SlotX, v93.SlotY);
    end, 
    Destroy = function(v94) --[[ Line: 530 ]]
        local l_Grid_0 = v94.Grid;
        if l_Grid_0 then
            l_Grid_0:RemoveTile(v94);
        end;
        v94.Obj:Destroy();
        v94.Obj = nil;
        v94.Alive = false;
    end
};
local v97 = UDim2.new(0.25, 0, 0.25, 0);
v96.Pop = function(v98, v99) --[[ Line: 551 ]]
    -- upvalues: v97 (copy)
    local l_BG_0 = v98.Obj.BG;
    l_BG_0.Size = v99 or v97;
    l_BG_0:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true);
end;
v96.PopUp = function(v101, v102) --[[ Line: 568 ]]
    local l_BG_1 = v101.Obj.BG;
    l_BG_1:TweenSizeAndPosition(UDim2.new(1.25, 0, 1.25, 0), UDim2.new(0.5, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2, true, function(v104) --[[ Line: 579 ]]
        -- upvalues: v102 (ref), l_BG_1 (copy)
        if v104 ~= Enum.TweenStatus.Completed then
            return;
        else
            if v102 then
                local l_v102_0 = v102;
                v102 = function(v106) --[[ Line: 585 ]]
                    -- upvalues: l_v102_0 (copy)
                    if v106 ~= Enum.TweenStatus.Completed then
                        return;
                    else
                        l_v102_0();
                        return;
                    end;
                end;
            end;
            if not l_BG_1.Parent then
                return;
            else
                l_BG_1:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0.5, 0, 0.5, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.3, true, v102);
                return;
            end;
        end;
    end);
end;
v96.TeleportToSlot = function(v107) --[[ Line: 611 ]]
    v107.Obj.Position = v107:GetSlotPos();
end;
v96.SnapToSlot = function(v108) --[[ Line: 618 ]]
    local l_v108_SlotPos_0 = v108:GetSlotPos();
    v108.Obj:TweenPosition(l_v108_SlotPos_0, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true);
end;
v96.SetIconImage = function(v110, v111) --[[ Line: 640 ]]
    v110.Obj.BG.Icon.Image = v111;
end;
v96.SetBackgroundColor = function(v112, v113) --[[ Line: 646 ]]
    if not v113 then
        return;
    else
        v112.Obj.BG.BackgroundColor3 = v113:lerp(Color3.new(0, 0, 0), 0.5);
        v112.Obj.BG.Bar.BackgroundColor3 = v113;
        return;
    end;
end;
v96.SetBackgroundTransparency = function(v114, v115) --[[ Line: 653 ]]
    v114.Obj.BG.BackgroundTransparency = v115;
    v114.Obj.BG.Bar.BackgroundTransparency = v115;
end;
v96.SetIconColor = function(v116, v117) --[[ Line: 658 ]]
    if not v117 then
        return;
    else
        v116.Obj.BG.Icon.ImageColor3 = v117;
        return;
    end;
end;
v96.SetIconTransparency = function(v118, v119) --[[ Line: 663 ]]
    v118.Obj.BG.Icon.ImageTransparency = v119;
end;
v96.CalibrateTextSize = function(v120) --[[ Line: 667 ]]
    local l_Text_0 = v120.Obj.BG.Text;
    local v122 = string.len(l_Text_0.Text);
    if v122 > 3 then
        l_Text_0.TextSize = v120.Grid.TextSize / (math.pow(v122 - 3, 0.8) / 4 + 1);
        return;
    else
        l_Text_0.TextSize = v120.Grid.TextSize;
        return;
    end;
end;
v96.SetText = function(v123, v124) --[[ Line: 686 ]]
    v123.Obj.BG.Text.Text = v124;
    if v123.Grid then
        v123:CalibrateTextSize();
    end;
end;
v96.SetTextTransparency = function(v125, v126) --[[ Line: 716 ]]
    v125.Obj.BG.Text.TextTransparency = v126;
end;
v96.SetTextColor = function(v127, v128) --[[ Line: 722 ]]
    v127.Obj.BG.Text.TextColor3 = v128;
end;
v96.SetMouseoverDesc = function(v129, v130) --[[ Line: 730 ]]
    -- upvalues: v1 (copy)
    if v129.MouseoverConnections then
        for _, v132 in ipairs(v129.MouseoverConnections) do
            v132:Disconnect();
        end;
    end;
    v129.MouseoverConnections = v1.Register(v129.Obj.BG, v130);
end;
v96.SetBarPercent = function(v133, v134) --[[ Line: 748 ]]
    v133.Obj.BG.Bar.Size = UDim2.new(1, 0, v134, 0);
end;
v96.SetTimer = function(v135, v136, v137) --[[ Line: 757 ]]
    v135.TimerStart = v136;
    v135.TimerDur = v137;
    if not v136 or not v137 then
        return;
    else
        local l_Bar_0 = v135.Obj.BG.Bar;
        local v139 = v137 - (require(game.ReplicatedStorage.OsTime)() - v136);
        local v140 = v139 / v137;
        l_Bar_0.Size = UDim2.new(1, 0, v140, 0);
        l_Bar_0:TweenSize(UDim2.new(1, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, v139, true, function(v141) --[[ Line: 785 ]]
            -- upvalues: v135 (copy)
            if v141 ~= Enum.TweenStatus.Completed then
                return;
            else
                local l_Grid_1 = v135.Grid;
                v135:Destroy();
                if l_Grid_1 then
                    l_Grid_1:PackDown();
                end;
                return;
            end;
        end);
        return;
    end;
end;
v96.SetCooldown = function(_, _, _) --[[ Line: 799 ]]

end;
v0.NewTile = function() --[[ Line: 810 ]] --[[ Name: NewTile ]]
    -- upvalues: v8 (copy), v96 (copy)
    local v146 = {
        Alive = true, 
        Type = nil, 
        Tag = nil, 
        Grid = nil, 
        Obj = v8:Clone(), 
        SlotX = nil, 
        SlotY = nil, 
        SlotId = nil, 
        TimerStart = nil, 
        TimerDur = nil
    };
    if not v146.Obj:FindFirstChild("BG") then
        error("no background after making new tile??");
    end;
    for v147, v148 in pairs(v96) do
        v146[v147] = v148;
    end;
    return v146;
end;
v0.Test = function() --[[ Line: 859 ]] --[[ Name: Test ]]
    -- upvalues: v0 (copy)
    local l_ScreenGui_0 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui");
    local v150 = v0.NewGrid(50, 4, 4);
    v150.Obj.Parent = l_ScreenGui_0;
    v150.Obj.Position = UDim2.new(0.5, 0, 0.5, 0);
    local v151 = {};
    for v152 = 1, 10 do
        local v153 = v0.NewTile();
        v153:SetBackgroundColor(Color3.fromRGB(math.random(255), math.random(255), math.random(255)));
        v150:AddTile(v153);
        v151[v152] = v153;
        local v154 = "h";
        for _ = 1, v152 do
            v154 = v154 .. "h";
        end;
        v153:SetText(v154);
        v151[v152]:SetMouseoverDesc("whatta");
    end;
    spawn(function() --[[ Line: 921 ]]
        -- upvalues: v150 (copy), v151 (copy)
        wait(2);
        v150:RemoveTile(v151[4]);
        wait(1);
        v150:PackDown();
        wait(1);
        for v156 = 1, 10 do
            if v156 ~= 4 then
                v151[v156]:PopUp();
                v151[v156]:SetMouseoverDesc(function() --[[ Line: 934 ]]
                    -- upvalues: v156 (copy)
                    return "I'm boc number " .. v156;
                end);
                wait(0.15);
            end;
        end;
    end);
end;
return v0;