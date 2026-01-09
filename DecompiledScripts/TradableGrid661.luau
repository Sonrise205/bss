local v0 = {};
v0.__index = v0;
local v1 = require(game.ReplicatedStorage.Gui.GuiGrid);
setmetatable(v0, v1);
local function _(v2, v3) --[[ Line: 14 ]] --[[ Name: assignButton ]]
    local v4 = false;
    v2.MouseButton1Click:Connect(function() --[[ Line: 16 ]]
        -- upvalues: v4 (ref), v3 (copy)
        if v4 then
            return;
        else
            v4 = true;
            v3();
            wait(0.1);
            v4 = false;
            return;
        end;
    end);
end;
v0.TradablesToGridParams = function(v6, v7, v8, v9) --[[ Line: 27 ]] --[[ Name: TradablesToGridParams ]]
    local v10 = math.ceil(math.max(#v6, v8 or 1) / v7);
    if not v9 then
        v9 = self.SlotSize;
    end;
    return {
        TileSize = Vector2.new(v9, v9), 
        Stride = Vector2.new(1.1, 1.1), 
        NumCols = v7, 
        NumRows = v10, 
        SimpleSlots = true
    };
end;
v0.new = function(v11, v12, v13, v14, v15, _, v17) --[[ Line: 52 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v17 then
        v17 = 64;
    end;
    local v18 = v0.TradablesToGridParams(v11, v12, v13, v17);
    local v19 = v1.new(v18);
    setmetatable(v19, v0);
    v19.MinNumSlots = v13;
    v19.TradableToTile = {};
    v19.IsInventory = v14;
    v19.IsMyOffer = v15;
    local _ = nil;
    v19.TradableGridType = v14 and "Inventory" or v15 and "MyOffer" or "TheirOffer";
    for v21, v22 in ipairs(v11) do
        v19:AddTradable(v22, v21);
    end;
    return v19;
end;
v0.AddTradable = function(v23, v24, v25) --[[ Line: 94 ]] --[[ Name: AddTradable ]]
    if not v25 and v23:CountOccupiedSlots() >= v23.NumSlots then
        print("should resize");
        v23:ResizeToSlotCount(v23.NumSlots + 1);
    end;
    local v26 = require(game.ReplicatedStorage.Gui.GuiTile).new();
    v26:IsolateImage();
    v26:GrowOnHover();
    v26.Tradable = v24;
    v26:SetImage(v24:GetImage(), 1);
    v23.TradableToTile[v24.IDString] = v26;
    v26:DoOnDestroy(function() --[[ Line: 130 ]]
        -- upvalues: v26 (copy), v23 (copy), v24 (copy)
        if not v26.Tradable then
            return;
        else
            v26.Tradable = nil;
            if v23.TradableToTile[v24.IDString] == v26 then
                v23.TradableToTile[v24.IDString] = nil;
            end;
            return;
        end;
    end);
    local v27 = nil;
    local v28 = require(game.ReplicatedStorage.Gui.TradeGui);
    v26:OnClick(function() --[[ Line: 160 ]]
        -- upvalues: v28 (copy), v26 (copy), v27 (ref)
        local v29 = v28.GetItemInspector();
        if v29 then
            if v29.Tile == v26 and require(game.ReplicatedStorage.Gui.GamepadUtil).CursorEnabled() and v27 then
                v27();
            end;
            print("trying to set inspector tile");
            v29:SetTile(v26);
        end;
    end);
    if v23.TradableGridType == "Inventory" then
        local v30 = script.AddButton:Clone();
        v30.Parent = v26.Overlay;
        v26.AddButton = v30;
        local function v35() --[[ Line: 195 ]] --[[ Name: addToOffer ]]
            -- upvalues: v24 (copy), v28 (copy), v26 (copy)
            print("will add to trade ");
            local v31, v32 = v24:CheckClientSideTypeRestricted();
            if v31 then
                require(game.ReplicatedStorage.Gui.MessagePromptBox).Show(v32);
                return;
            elseif not v24:CheckTradeLimits() then
                require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("This Sticker cannot be traded.");
                return;
            else
                local v33, v34 = v28.OtherPlayerCanReceiveTradable(v24);
                if not v33 then
                    require(game.ReplicatedStorage.Gui.MessagePromptBox).Show(v34);
                    return;
                else
                    if v28.AddToMyOffer(v24, v26) then
                        v26:SetImageTransparency(0.5);
                        v26.AddButton.Visible = false;
                    end;
                    return;
                end;
            end;
        end;
        local function v36() --[[ Line: 230 ]]
            -- upvalues: v35 (copy)
            v35();
        end;
        local v37 = false;
        do
            local l_v37_0 = v37;
            v30.MouseButton1Click:Connect(function() --[[ Line: 16 ]]
                -- upvalues: l_v37_0 (ref), v36 (copy)
                if l_v37_0 then
                    return;
                else
                    l_v37_0 = true;
                    v36();
                    wait(0.1);
                    l_v37_0 = false;
                    return;
                end;
            end);
        end;
        v27 = v35;
    elseif v23.TradableGridType == "MyOffer" then
        local v39 = script.SubButton:Clone();
        v39.Parent = v26.Overlay;
        v26.SubButton = v39;
        local l_v39_0 = v39 --[[ copy: 7 -> 11 ]];
        local function v41() --[[ Line: 245 ]] --[[ Name: removeFromOffer ]]
            -- upvalues: v28 (copy), v24 (copy), v26 (copy), l_v39_0 (copy)
            print("will remove from trade ");
            if v28.RemoveFromMyOffer(v24, v26) then
                l_v39_0.Visible = false;
            end;
        end;
        local function v42() --[[ Line: 254 ]]
            -- upvalues: v28 (copy), v24 (copy), v26 (copy), l_v39_0 (copy)
            print("will remove from trade ");
            if v28.RemoveFromMyOffer(v24, v26) then
                l_v39_0.Visible = false;
            end;
        end;
        local v43 = false;
        do
            local l_v43_0 = v43;
            v39.MouseButton1Click:Connect(function() --[[ Line: 16 ]]
                -- upvalues: l_v43_0 (ref), v42 (copy)
                if l_v43_0 then
                    return;
                else
                    l_v43_0 = true;
                    v42();
                    wait(0.1);
                    l_v43_0 = false;
                    return;
                end;
            end);
        end;
        v27 = v41;
    end;
    if not v25 then
        local v45 = v23:FirstEmptySlot();
        v25 = not v45 and 1 or v45.Index;
    end;
    v23:AddTileAtIndex(v26, v25);
    return v26;
end;
v0.UpdateTradablesOld = function(v46, v47) --[[ Line: 296 ]] --[[ Name: UpdateTradablesOld ]]
    -- upvalues: v0 (copy)
    local v48 = nil;
    local v49 = v0.TradablesToGridParams(v47, v46.NumCols, v46.MinNumSlots);
    if v49.NumCols * v49.NumRows > v46.NumSlots then
        v48 = nil;
    end;
    if v48 then
        return;
    else
        return;
    end;
end;
v0.AssignInventoryTiles = function(v50, v51) --[[ Line: 329 ]] --[[ Name: AssignInventoryTiles ]]
    v50:ForEachTile(function(v52) --[[ Line: 333 ]]
        -- upvalues: v51 (copy)
        local l_Tradable_0 = v52.Tradable;
        if l_Tradable_0 then
            local v54 = v51[l_Tradable_0.IDString];
            if v54 then
                print("tradable already has INVENTORY TILE");
                v52.InventoryTile = v54;
                v54:SetImageTransparency(0.5);
                v54.AddButton.Visible = false;
                v54:DoOnDestroy(function() --[[ Line: 346 ]]
                    -- upvalues: v52 (copy), v54 (copy)
                    if v52.InventoryTile == v54 then
                        v52.InventoryTile = nil;
                    end;
                end);
            end;
        end;
    end);
end;
v0.UpdateTradables = function(v55, v56, v57) --[[ Line: 359 ]] --[[ Name: UpdateTradables ]]
    local v58 = {};
    local v59 = {};
    local v60 = {};
    v55:ForEachTile(function(v61) --[[ Line: 368 ]]
        -- upvalues: v58 (copy)
        if v61.Tradable then
            v58[v61.Tradable.IDString] = v61;
        end;
    end);
    local v62 = false;
    if v56 then
        for _, v64 in ipairs(v56) do
            v59[v64.IDString] = v64;
            if not v58[v64.IDString] then
                v62 = true;
                table.insert(v60, v64);
            end;
        end;
    else
        v62 = true;
    end;
    for _, v66 in pairs(v58) do
        if v59[v66.Tradable.IDString] then
            if v55.TradableGridType == "Inventory" or v55.TradableGridType ~= "MyOffer" then

            end;
        else
            if v55.IsMyOffer and v66.InventoryTile then
                v66.InventoryTile:SetImageTransparency(0);
                v66.InventoryTile.AddButton.Visible = true;
            end;
            v66:Destroy();
            v62 = true;
        end;
    end;
    local v67 = v55:PackEmptySlots();
    local v68 = #v60 - v67;
    if v68 ~= 0 then
        v55:ResizeToSlotCount(v55.NumSlots + v68);
    end;
    for _, v70 in ipairs(v60) do
        local v71 = v55:AddTradable(v70);
        v71:Pop();
        if v55.IsMyOffer then
            local v72 = v57[v70.IDString];
            v71.InventoryTile = v72;
            v72:DoOnDestroy(function() --[[ Line: 459 ]]
                -- upvalues: v71 (copy), v72 (copy)
                if v71.InventoryTile == v72 then
                    v71.InventoryTile = nil;
                end;
            end);
            v72:SetImageTransparency(0.5);
            v72.AddButton.Visible = false;
        end;
    end;
    return v62;
end;
return v0;