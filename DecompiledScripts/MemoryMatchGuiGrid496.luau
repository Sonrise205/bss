local v0 = require(script.Parent.MemoryMatchGuiSlot);
local _ = require(script.Parent.MemoryMatchGuiTile);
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
        v4.StrideX = v4.StrideX or v4.Stride.X;
        v4.StrideY = v4.StrideY or v4.Stride.Y;
    end;
    v5.Alive = true;
    v5.NumCols = v4.NumCols or 1;
    v5.NumRows = v4.NumRows or 1;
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
    v5.SlotStage = v3:Clone();
    v5.SlotStage.BackgroundTransparency = 1;
    v5.SlotStage.Size = UDim2.new(0, v5.TileSize.X, 0, v5.TileSize.Y);
    v5.SlotStage.Parent = v5.Obj;
    v5.SlotStage.Position = UDim2.new(0, 0, 0, 0);
    v5.FloatStage = v5.SlotStage:Clone();
    v5.FloatStage.Parent = v5.Obj;
    v5.FloatStage.BackgroundTransparency = 1;
    v5.FloatStage.BackgroundColor3 = Color3.fromRGB(255, 0, 0);
    local v6 = {};
    for v7 = 1, v5.NumRows do
        local v8 = {};
        for v9 = 1, v5.NumCols do
            local v10 = v0.new({
                Y = v7, 
                X = v9, 
                Index = v5:SlotToIndex(v9, v7), 
                Grid = v5
            });
            v10:SetPosition(v5:SlotToPos(v9, v7));
            v10:GetObj().Parent = v5.SlotStage;
            table.insert(v5.SlotArray, v10);
            v8[v9] = v10;
        end;
        v6[v7] = v8;
    end;
    v5.Slots = v6;
    return v5;
end;
v2.SetInputActive = function(v11, v12) --[[ Line: 119 ]] --[[ Name: SetInputActive ]]
    v11.InputActive = v12;
end;
v2.GetObj = function(v13) --[[ Line: 123 ]] --[[ Name: GetObj ]]
    return v13.Obj;
end;
v2.GetNumCols = function(v14) --[[ Line: 128 ]] --[[ Name: GetNumCols ]]
    return v14.NumCols;
end;
v2.GetNumRows = function(v15) --[[ Line: 132 ]] --[[ Name: GetNumRows ]]
    return v15.NumRows;
end;
v2.SlotToPos = function(v16, v17, v18) --[[ Line: 136 ]] --[[ Name: SlotToPos ]]
    local v19 = v16.PadX + v16.StrideX * (v17 - 1);
    local v20 = v16.PadY + v16.StrideY * (v18 - 1);
    return UDim2.new(v19, 0, v20, 0);
end;
v2.SlotToIndex = function(v21, v22, v23) --[[ Line: 143 ]] --[[ Name: SlotToIndex ]]
    local v24 = v22 - 1;
    return 1 + (v23 - 1) * v21.NumCols + v24;
end;
v2.IndexToSlot = function(v25, v26) --[[ Line: 154 ]] --[[ Name: IndexToSlot ]]
    local v27 = math.floor((v26 - 1) / v25.NumCols) + 1;
    return 1 + (v26 - 1) % v25.NumCols, v27;
end;
v2.CheckInputActive = function(v28) --[[ Line: 164 ]] --[[ Name: CheckInputActive ]]
    return v28.InputActive;
end;
v2.FirstEmptySlot = function(v29) --[[ Line: 168 ]] --[[ Name: FirstEmptySlot ]]
    for _, v31 in ipairs(v29.SlotArray) do
        if not v31:HasTile() then
            return v31;
        end;
    end;
    return nil;
end;
v2.GetSlot = function(v32, v33, v34) --[[ Line: 181 ]] --[[ Name: GetSlot ]]
    return v32.Slots[v34][v33];
end;
v2.GetTileAtIndex = function(v35, v36) --[[ Line: 186 ]] --[[ Name: GetTileAtIndex ]]
    local v37, v38 = v35:IndexToSlot(v36);
    local l_v35_Slot_0 = v35:GetSlot(v37, v38);
    if not l_v35_Slot_0 then
        return nil;
    else
        return l_v35_Slot_0:GetTile();
    end;
end;
v2.AddTile = function(v40, v41, v42, v43) --[[ Line: 195 ]] --[[ Name: AddTile ]]
    local v44 = nil;
    v44 = if not v42 then v40:FirstEmptySlot() else v40:GetSlot(v42, v43);
    if not v44 then
        return nil;
    else
        v44:SetTile(v41);
        return v44;
    end;
end;
v2.RemoveTileAt = function(v45, v46, v47) --[[ Line: 218 ]] --[[ Name: RemoveTileAt ]]
    local l_v45_Slot_0 = v45:GetSlot(v46, v47);
    if not l_v45_Slot_0 then
        return nil;
    else
        return l_v45_Slot_0:RemoveTile();
    end;
end;
v2.Destroy = function(v49) --[[ Line: 226 ]] --[[ Name: Destroy ]]
    if not v49.Alive then
        return;
    else
        v49.Alive = false;
        for _, v51 in ipairs(v49.SlotArray) do
            v51:Destroy();
        end;
        v49.Obj:Destroy();
        return;
    end;
end;
return v2;