local v0 = require(script.Parent.GuiSlot);
local _ = require(script.Parent.GuiTile);
local v2 = {};
v2.__index = v2;
local v3 = script.GuiGrid:Clone();
v2.new = function(v4) --[[ Line: 21 ]] --[[ Name: new ]]
    -- upvalues: v2 (copy), v3 (copy), v0 (copy)
    if not v4 then
        v4 = {};
    end;
    local v5 = {};
    setmetatable(v5, v2);
    if v4.Stride then
        if type(v4.Stride) == "number" then
            v4.StrideX = v4.StrideX or v4.Stride;
            v4.StrideY = v4.StrideY or v4.Stride;
        else
            v4.StrideX = v4.StrideX or v4.Stride.X;
            v4.StrideY = v4.StrideY or v4.Stride.Y;
        end;
    end;
    v5.Alive = true;
    v5.NumCols = v4.NumCols or 1;
    v5.NumRows = v4.NumRows or 1;
    v5.NumSlots = v5.NumCols * v5.NumRows;
    v5.SlotSizeX = v4.NumCols;
    v5.SlotSizeY = v4.NumRows;
    v5.StrideX = v4.StrideX or 1;
    v5.StrideY = v4.StrideY or 1;
    v5.InputActive = true;
    v5.PadX = v5.StrideX % 1 / 2;
    v5.PadY = v5.StrideY % 1 / 2;
    v5.TileSize = v4.TileSize or Vector2.new(32, 32);
    v5.Slots = nil;
    v5.SlotArray = {};
    v5.Obj = v3:Clone();
    v5.Obj.BackgroundTransparency = 1;
    v5.Obj.Size = UDim2.new(0, v5.TileSize.X * v5.StrideX * v5.NumCols, 0, v5.TileSize.Y * v5.StrideY * v5.NumRows);
    local v6 = v5.Obj:Clone();
    v6.Parent = v5.Obj;
    v6.Name = "GridBackStage";
    v5.BackStage = v6;
    v5.SlotStage = v3:Clone();
    v5.SlotStage.Name = "GridSlotStage";
    v5.SlotStage.BackgroundTransparency = 1;
    local v7 = v5.TileSize.X / v5.Obj.Size.X.Offset;
    local v8 = v5.TileSize.Y / v5.Obj.Size.Y.Offset;
    v5.SlotStage.Size = UDim2.new(v7, 0, v8, 0);
    v5.SlotStage.Parent = v5.Obj;
    v5.SlotStage.Position = UDim2.new(0, 0, 0, 0);
    v5.FloatStage = v5.SlotStage:Clone();
    v5.FloatStage.Name = "GridFloatStage";
    v5.FloatStage.Parent = v5.Obj;
    v5.FloatStage.BackgroundTransparency = 1;
    v5.FloatStage.BackgroundColor3 = Color3.fromRGB(255, 0, 0);
    local v9 = {};
    for v10 = 1, v5.NumRows do
        local v11 = {};
        for v12 = 1, v5.NumCols do
            local v13 = v0.new({
                Y = v10, 
                X = v12, 
                Index = v5:SlotToIndex(v12, v10), 
                Grid = v5, 
                Simple = v4.SimpleSlots
            });
            v13:SetPosition(v5:SlotToPos(v12, v10));
            v13:GetObj().Parent = v5.SlotStage;
            table.insert(v5.SlotArray, v13);
            v11[v12] = v13;
        end;
        v9[v10] = v11;
    end;
    v5.Slots = v9;
    return v5;
end;
v2.SetInputActive = function(v14, v15) --[[ Line: 144 ]] --[[ Name: SetInputActive ]]
    v14.InputActive = v15;
end;
v2.GetObj = function(v16) --[[ Line: 148 ]] --[[ Name: GetObj ]]
    return v16.Obj;
end;
v2.GetNumCols = function(v17) --[[ Line: 153 ]] --[[ Name: GetNumCols ]]
    return v17.NumCols;
end;
v2.GetNumRows = function(v18) --[[ Line: 157 ]] --[[ Name: GetNumRows ]]
    return v18.NumRows;
end;
v2.SlotToPos = function(v19, v20, v21) --[[ Line: 161 ]] --[[ Name: SlotToPos ]]
    local v22 = v19.PadX + v19.StrideX * (v20 - 1);
    local v23 = v19.PadY + v19.StrideY * (v21 - 1);
    return UDim2.new(v22, 0, v23, 0);
end;
v2.SlotToOffsetPos = function(v24, v25, v26) --[[ Line: 186 ]] --[[ Name: SlotToOffsetPos ]]
    local v27 = v24.TileSize.X * v24.StrideX;
    local v28 = v24.TileSize.Y * v24.StrideY;
    local v29 = (v25 - 1) * v27;
    local v30 = (v26 - 1) * v28;
    v29 = v29 + (v27 - v24.TileSize.X) * 0.5;
    v30 = v30 + (v28 - v24.TileSize.Y) * 0.5;
    return UDim2.new(0, v29, 0, v30);
end;
v2.SlotToIndex = function(v31, v32, v33) --[[ Line: 204 ]] --[[ Name: SlotToIndex ]]
    local v34 = v32 - 1;
    return 1 + (v33 - 1) * v31.NumCols + v34;
end;
v2.IndexToSlot = function(v35, v36) --[[ Line: 211 ]] --[[ Name: IndexToSlot ]]
    local v37 = math.floor((v36 - 1) / v35.NumCols) + 1;
    return 1 + (v36 - 1) % v35.NumCols, v37;
end;
v2.CheckInputActive = function(v38) --[[ Line: 219 ]] --[[ Name: CheckInputActive ]]
    return v38.InputActive;
end;
v2.FirstEmptySlot = function(v39) --[[ Line: 223 ]] --[[ Name: FirstEmptySlot ]]
    for _, v41 in ipairs(v39.SlotArray) do
        if not v41:HasTile() then
            return v41;
        end;
    end;
    return nil;
end;
v2.GetSlot = function(v42, v43, v44) --[[ Line: 236 ]] --[[ Name: GetSlot ]]
    if not v44 then
        return v42.SlotArray[v43];
    elseif not v42.Slots[v44] then
        return nil;
    else
        return v42.Slots[v44][v43];
    end;
end;
v2.GetTileAtIndex = function(v45, v46) --[[ Line: 250 ]] --[[ Name: GetTileAtIndex ]]
    local v47, v48 = v45:IndexToSlot(v46);
    local l_v45_Slot_0 = v45:GetSlot(v47, v48);
    if not l_v45_Slot_0 then
        return nil;
    else
        return l_v45_Slot_0:GetTile();
    end;
end;
v2.AddTile = function(v50, v51, v52, v53) --[[ Line: 259 ]] --[[ Name: AddTile ]]
    local v54 = nil;
    v54 = if not v52 then v50:FirstEmptySlot() else v50:GetSlot(v52, v53);
    if not v54 then
        return nil;
    else
        v54:SetTile(v51);
        return v54;
    end;
end;
v2.GetTile = function(v55, v56, v57) --[[ Line: 279 ]] --[[ Name: GetTile ]]
    return v55:GetSlot(v56, v57).Tile;
end;
v2.AddTileAtIndex = function(v58, v59, v60) --[[ Line: 285 ]] --[[ Name: AddTileAtIndex ]]
    local v61 = v58.SlotArray[v60];
    if not v60 then
        return nil;
    else
        v61:SetTile(v59);
        return v61;
    end;
end;
v2.ForEachTile = function(v62, v63) --[[ Line: 298 ]] --[[ Name: ForEachTile ]]
    for _, v65 in ipairs(v62.SlotArray) do
        if v65.Tile then
            v63(v65.Tile);
        end;
    end;
end;
v2.ForEachSlot = function(v66, v67) --[[ Line: 307 ]] --[[ Name: ForEachSlot ]]
    for _, v69 in ipairs(v66.SlotArray) do
        v67(v69);
    end;
end;
v2.RemoveTileAt = function(v70, v71, v72) --[[ Line: 315 ]] --[[ Name: RemoveTileAt ]]
    local l_v70_Slot_0 = v70:GetSlot(v71, v72);
    if not l_v70_Slot_0 then
        return nil;
    else
        return l_v70_Slot_0:RemoveTile();
    end;
end;
v2.Destroy = function(v74) --[[ Line: 323 ]] --[[ Name: Destroy ]]
    if not v74.Alive then
        return;
    else
        v74.Alive = false;
        if v74.OnDestroys then
            for _, v76 in pairs(v74.OnDestroys) do
                v76();
            end;
        end;
        for _, v78 in ipairs(v74.SlotArray) do
            v78:Destroy();
        end;
        v74.Obj:Destroy();
        return;
    end;
end;
v2.DrawGridLines = function(v79, v80, v81) --[[ Line: 343 ]] --[[ Name: DrawGridLines ]]
    local v82 = v79.BackStage:Clone();
    for _, v84 in ipairs(v82:GetChildren()) do
        v84:Destroy();
    end;
    local v85 = script.GridRoundedBG:Clone();
    v85.ImageTransparency = 1;
    v85.BackgroundTransparency = v81 and 0 or 1;
    v85.BackgroundColor3 = v81 or Color3.fromRGB(255, 249, 64);
    v85.Size = v82.Size;
    v85.Parent = v79.BackStage;
    local l_X_0 = v79.TileSize.X;
    v85.UICorner.CornerRadius = UDim.new(0, l_X_0 / 8);
    local v87 = v82:Clone();
    v87.Parent = v79.BackStage;
    local v88 = l_X_0 / 12;
    local v89 = v88 / 2;
    local v90 = v80 or Color3.fromRGB(15, 15, 15);
    for v91 = 1, v79.NumRows - 1 do
        local _ = v91 * v79.TileSize.Y * v79.StrideY - v89;
        local l_Frame_0 = Instance.new("Frame");
        l_Frame_0.BackgroundColor3 = v90;
        l_Frame_0.BackgroundTransparency = 0;
        l_Frame_0.BorderSizePixel = 0;
        l_Frame_0.Size = UDim2.new(1, 0, 0, v88);
        local v94 = v91 / v79.NumRows;
        l_Frame_0.Position = UDim2.new(0, 0, v94, -v89);
        l_Frame_0.Parent = v87;
    end;
    for v95 = 1, v79.NumCols - 1 do
        local _ = v95 * v79.TileSize.X * v79.StrideX - v89;
        local l_Frame_1 = Instance.new("Frame");
        l_Frame_1.BackgroundColor3 = v90;
        l_Frame_1.BackgroundTransparency = 0;
        l_Frame_1.BorderSizePixel = 0;
        l_Frame_1.Size = UDim2.new(0, v88, 1, 0);
        local v98 = v95 / v79.NumCols;
        l_Frame_1.Position = UDim2.new(v98, -v89, 0, 0);
        l_Frame_1.Parent = v87;
    end;
end;
v2.DoOnDestroy = function(v99, v100) --[[ Line: 399 ]] --[[ Name: DoOnDestroy ]]
    if not v99.OnDestroys then
        v99.OnDestroys = {
            v100
        };
        return;
    else
        table.insert(v99.OnDestroys, v100);
        return;
    end;
end;
v2.ShiftTilesPastIndex = function(v101, v102) --[[ Line: 408 ]] --[[ Name: ShiftTilesPastIndex ]]
    local l_NumSlots_0 = v101.NumSlots;
    if v102 < 1 then
        v102 = 1;
    elseif l_NumSlots_0 < v102 then
        return;
    end;
    local v104 = v101.SlotArray[l_NumSlots_0];
    if v104.Tile then
        v104.Tile:Destroy();
    end;
    local v105 = l_NumSlots_0 - 1;
    while v102 <= v105 do
        local v106 = v101.SlotArray[v105];
        local l_Tile_0 = v106.Tile;
        if l_Tile_0 then
            v106:RemoveTile(l_Tile_0, true);
            v101.SlotArray[v105 + 1]:SetTile(l_Tile_0);
        end;
        v105 = v105 - 1;
    end;
end;
v2.SetScrollingFrameWrapper = function(v108, v109) --[[ Line: 441 ]] --[[ Name: SetScrollingFrameWrapper ]]
    v108.ScrollingFrame = v109;
    v108.Obj.Parent = v109;
    v109.CanvasSize = v108.Obj.Size;
    v109.Changed:Connect(function(v110) --[[ Line: 447 ]]
        -- upvalues: v109 (copy)
        if v110 ~= "CanvasPosition" then
            return;
        else
            v109.CanvasPosition = Vector2.new(0, v109.CanvasPosition.Y);
            return;
        end;
    end);
end;
v2.CountOccupiedSlots = function(v111) --[[ Line: 456 ]] --[[ Name: CountOccupiedSlots ]]
    local v112 = 0;
    for _, v114 in ipairs(v111.SlotArray) do
        if v114.Tile then
            v112 = v112 + 1;
        end;
    end;
    return v112;
end;
v2.CountEmptySlots = function(v115) --[[ Line: 468 ]] --[[ Name: CountEmptySlots ]]
    return v115.NumSlots - v115:CountOccupiedSlots();
end;
v2.ResizeToSlotCount = function(v116, v117) --[[ Line: 473 ]] --[[ Name: ResizeToSlotCount ]]
    -- upvalues: v0 (copy)
    local v118 = math.ceil(math.max(v116.MinNumSlots or 1, v117) / v116.NumCols);
    local l_NumRows_0 = v116.NumRows;
    v118 = math.clamp(v118, v116.MinNumRows or 1, v116.MaxNumRows or 1000000);
    if v118 == l_NumRows_0 then
        return false;
    else
        local v120 = v116.NumCols * v118;
        if l_NumRows_0 < v118 then
            for v121 = 1, v118 - l_NumRows_0 do
                local v122 = l_NumRows_0 + v121;
                local v123 = {};
                for v124 = 1, v116.NumCols do
                    local v125 = v0.new({
                        Y = v122, 
                        X = v124, 
                        Index = v116:SlotToIndex(v124, v122), 
                        Grid = v116
                    });
                    v125:SetPosition(v116:SlotToPos(v124, v122));
                    v125:GetObj().Parent = v116.SlotStage;
                    table.insert(v116.SlotArray, v125);
                    v123[v124] = v125;
                end;
                v116.Slots[v122] = v123;
            end;
        else
            for v126 = v118 + 1, l_NumRows_0 do
                local v127 = v116.Slots[v126];
                for _, v129 in ipairs(v127) do
                    v129:Destroy();
                end;
                v116.Slots[v126] = nil;
            end;
            local v130 = {};
            table.move(v116.SlotArray, 1, v120, 1, v130);
            v116.SlotArray = v130;
        end;
        v116.NumRows = v118;
        v116.NumSlots = v120;
        print("resized grid to numSlots ", v120);
        local v131 = UDim2.new(0, v116.TileSize.X * v116.StrideX * v116.NumCols, 0, v116.TileSize.Y * v116.StrideY * v116.NumRows);
        v116.Obj.Size = v131;
        v116.BackStage.Size = v131;
        v116.FloatStage.Size = v131;
        local v132 = v116.TileSize.X / v116.Obj.Size.X.Offset;
        local v133 = v116.TileSize.Y / v116.Obj.Size.Y.Offset;
        v116.SlotStage.Size = UDim2.new(v132, 0, v133, 0);
        if v116.ScrollingFrame then
            v116.ScrollingFrame.CanvasSize = v131;
        end;
        return;
    end;
end;
v2.PackEmptySlots = function(v134) --[[ Line: 574 ]] --[[ Name: PackEmptySlots ]]
    local v135 = {};
    local v136 = 0;
    for _, v138 in ipairs(v134.SlotArray) do
        local l_Tile_1 = v138.Tile;
        if l_Tile_1 then
            local v140 = v135[1];
            if v140 then
                v138:RemoveTile(true);
                v140:SetTile(l_Tile_1);
                v140:GrabTile();
                table.remove(v135, 1);
            end;
        else
            v136 = v136 + 1;
        end;
        if not v138.Tile then
            table.insert(v135, v138);
        end;
    end;
    return v136;
end;
v2.ResizeToTiles = function(v141) --[[ Line: 605 ]] --[[ Name: ResizeToTiles ]]
    v141:ResizeToSlotCount((v141:CountOccupiedSlots()));
end;
return v2;