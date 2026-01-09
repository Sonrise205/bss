local v0 = require(game.ReplicatedStorage.MemoryMatchGameTypes);
local v1 = require(game.ReplicatedStorage.Gui.MemoryMatchGui.MemoryMatchGuiGrid);
local v2 = require(game.ReplicatedStorage.Gui.MemoryMatchGui.MemoryMatchGuiTile);
local v3 = {};
v3.__index = v3;
v3.new = function(v4) --[[ Line: 25 ]] --[[ Name: new ]]
    -- upvalues: v3 (copy), v0 (copy), v1 (copy)
    if not v4 then
        v4 = {};
    end;
    local v5 = {};
    setmetatable(v5, v3);
    v5.WaitingForResponse = false;
    local v6 = v0[v4.GameType or "4x4"];
    if not v6 then
        return nil;
    else
        v5.GameType = v6;
        v5.NumRows = v6.NumRows;
        v5.NumCols = v6.NumCols;
        v5.NumTiles = v5.NumRows * v5.NumCols;
        v5.RevealedTiles = {};
        v5.RevealedAll = false;
        v5.OnComplete = v4.OnComplete;
        v5.MatchedTiles = {};
        v5.Chances = 0;
        v5.Grid = v1.new({
            TileSize = v4.TileSize or Vector2.new(64, 64), 
            Stride = Vector2.new(1.25, 1.25), 
            NumCols = v5.NumCols, 
            NumRows = v5.NumRows
        });
        local l_Grid_0 = v5.Grid;
        l_Grid_0.InputActive = false;
        local l_Obj_0 = v5.Grid:GetObj();
        local l_Size_0 = l_Obj_0.Size;
        local v10 = script.MemoryMatchFrame:Clone();
        local l_TileSize_0 = l_Grid_0.TileSize;
        local v12 = l_TileSize_0.Y * 0.75;
        local v13 = 0.5 * l_TileSize_0.X;
        local v14 = l_Size_0.X.Offset + v13 * 2;
        local v15 = l_Size_0.Y.Offset + v12 + v12;
        v10.Size = UDim2.new(0, v14, 0, v15);
        v10.TitleLabel.AnchorPoint = Vector2.new(0, 0);
        v10.TitleLabel.Size = UDim2.new(1, 0, 0, v12 * 0.9);
        v10.TitleLabel.Position = UDim2.new(0, 0, 0, v12 * 0.05);
        local l_ChancesFrame_0 = v10.ChancesFrame;
        local v17 = l_TileSize_0.X * 2;
        local v18 = l_ChancesFrame_0.Size.Y.Offset / l_ChancesFrame_0.Size.X.Offset;
        l_ChancesFrame_0.Size = UDim2.new(0, v17, 0, v18 * v17);
        l_ChancesFrame_0.Position = UDim2.new(0, -v17 + v13 + 1, 0, v12);
        l_Obj_0.AnchorPoint = Vector2.new(0, 0);
        l_Obj_0.Position = UDim2.new(0, v13, 0, v12);
        l_Obj_0.Parent = v10;
        v5.Frame = v10;
        local v19 = require(game.ReplicatedStorage.Gui.GuiBadgeTile);
        local v20 = {};
        for v21 = 1, 3 do
            local l_v5_BadgeObj_0 = v5:GetBadgeObj(v21);
            local v23 = v19.new();
            v23:GetObj().Parent = l_v5_BadgeObj_0;
            v20[v21] = v23;
        end;
        v5.BadgeTiles = v20;
        for v24, v25 in ipairs(v5.GameType.BonusChanceBadges) do
            local v26 = v5.BadgeTiles[v24];
            v26:SetBadge(v25[1], v25[2]);
            v26:ShowInactive(Color3.fromRGB(200, 200, 200));
        end;
        v5:SetChances(v5.GameType.BaseChances);
        return v5;
    end;
end;
v3.GetBadgeObj = function(v27, v28) --[[ Line: 186 ]] --[[ Name: GetBadgeObj ]]
    return v27.Frame.ChancesFrame:FindFirstChild("Badge" .. v28);
end;
v3.InitBadgeChances = function(v29) --[[ Line: 194 ]] --[[ Name: InitBadgeChances ]]
    local v30 = require(game.ReplicatedStorage.ClientStatCache);
    local v31 = require(game.ReplicatedStorage.Badges);
    local v32 = v30:Get();
    local v33 = require(game.ReplicatedStorage.StatTools);
    local l_BaseChances_0 = v29.GameType.BaseChances;
    local v35 = require(game.ReplicatedStorage.AlertBoxes);
    local function v40(v36, v37) --[[ Line: 208 ]] --[[ Name: checkBadge ]]
        -- upvalues: v29 (copy), v33 (copy), v32 (copy), l_BaseChances_0 (ref), v31 (copy), v35 (copy)
        local v38 = v29.BadgeTiles[v36];
        v38:Pop();
        if v33.HasBadge(v32, v37[1], v37[2]) then
            v38:ShowActive();
            v38:AnimSway(0.25, 15, 0.1);
            l_BaseChances_0 = l_BaseChances_0 + 1;
            local v39 = v31.GetName(v37[1], v37[2] + 1);
            v35:Push("+1 Chance (from " .. v39 .. ")", nil, nil, true);
            v29:SetChances(l_BaseChances_0, true);
            wait(0.25);
            return;
        else
            v38:ShowInactive();
            wait(0.125);
            return;
        end;
    end;
    wait(0.5);
    for v41, v42 in ipairs(v29.GameType.BonusChanceBadges) do
        v40(v41, v42);
    end;
end;
v3.AddToGui = function(v43, v44) --[[ Line: 245 ]] --[[ Name: AddToGui ]]
    v43.Frame.Parent = v44;
end;
v3.AddToScreenGui = function(v45, v46) --[[ Line: 252 ]] --[[ Name: AddToScreenGui ]]
    local l_Frame_0 = v45.Frame;
    l_Frame_0.Parent = v46;
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(l_Frame_0, v46);
    local v48 = UDim2.new(0.5, l_Frame_0.Size.X.Offset * -0.5, 1, 0);
    local v49 = UDim2.new(0.5, l_Frame_0.Size.X.Offset * -0.5, 0.5, l_Frame_0.Size.Y.Offset * -0.5);
    l_Frame_0.Position = v48;
    l_Frame_0:TweenPosition(v49, Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.5, true);
    local v50 = require(game.ReplicatedStorage.CameraTools);
    v50.DisablePlayerMovement();
    v50.EnableBlur("MemoryMatch");
    local v51 = require(game.ReplicatedStorage.Gui.GamepadUtil);
    v51.DisableYMenuSelect();
    if v51.UseGamepadUI() then
        spawn(function() --[[ Line: 294 ]]
            -- upvalues: v45 (copy)
            wait(0.55);
            local l_GuiGrid_0 = v45.Grid:GetObj().GuiGrid;
            local l_GuiService_0 = game:GetService("GuiService");
            l_GuiService_0.GuiNavigationEnabled = true;
            l_GuiService_0:AddSelectionParent("MemoryMatchSelection", l_GuiGrid_0);
            l_GuiGrid_0.SelectionGroup = true;
            l_GuiService_0:Select(l_GuiGrid_0);
        end);
    end;
end;
v3.RemoveFromScreen = function(v54) --[[ Line: 311 ]] --[[ Name: RemoveFromScreen ]]
    local l_Frame_1 = v54.Frame;
    l_Frame_1:TweenPosition(UDim2.new(0.5, l_Frame_1.Size.X.Offset * -0.5, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.4, true);
    local v56 = require(game.ReplicatedStorage.CameraTools);
    v56.EnablePlayerMovement();
    v56.DisableBlur("MemoryMatch");
    require(game.ReplicatedStorage.Gui.GamepadUtil).EnableYMenuSelect();
end;
v3.GetGrid = function(v57) --[[ Line: 329 ]] --[[ Name: GetGrid ]]
    return v57.Grid;
end;
v3.ResolveTileSelection = function(v58, v59) --[[ Line: 334 ]] --[[ Name: ResolveTileSelection ]]
    if not v58.RevealedTiles[v59] then
        error("trying to resolve tile selection with unrevealed tile, index " .. v59);
    end;
    if v58.LastSelectedIndex then
        v58.Grid:SetInputActive(false);
        local v60 = v58.RevealedTiles[v58.LastSelectedIndex];
        local v61 = v58.RevealedTiles[v59];
        if v60 == v61 then
            script.SoundMatch:Play();
            v58.MatchedTiles[v58.LastSelectedIndex] = true;
            v58.MatchedTiles[v59] = true;
        end;
        local v62 = {
            v58.Grid:GetTileAtIndex(v58.LastSelectedIndex), 
            v58.Grid:GetTileAtIndex(v59)
        };
        wait(0.2);
        if v60 == v61 then
            for _, v64 in ipairs(v62) do
                v64:Pop();
            end;
            wait(0.8);
        else
            wait(0.5);
        end;
        for _, v66 in ipairs(v62) do
            if v60 ~= v61 then
                v66:FlipDown();
                v66:SetInputActive(true);
                v66:HoverShrink();
                v66:SetFreezeHoverGrow(false);
            end;
        end;
        v58.LastSelectedIndex = nil;
        v58:SetChances(v58.Chances - 1);
        if v58.Chances <= 0 then
            v58:Finish();
            return;
        else
            v58.Grid:SetInputActive(true);
            return;
        end;
    else
        v58.LastSelectedIndex = v59;
        v58.Grid:SetInputActive(true);
        return;
    end;
end;
v3.Finish = function(v67) --[[ Line: 422 ]] --[[ Name: Finish ]]
    if v67.Finished then
        return;
    else
        v67.Finished = true;
        v67.Grid:SetInputActive(false);
        if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
            local l_GuiService_1 = game:GetService("GuiService");
            l_GuiService_1:RemoveSelectionGroup("MemoryMatchSelection");
            l_GuiService_1.SelectedObject = nil;
            v67.Grid:GetObj().GuiGrid.SelectionGroup = false;
            l_GuiService_1.GuiNavigationEnabled = false;
        end;
        require(game.ReplicatedStorage.Events).ClientCall("MemoryMatchEvent", {
            Action = "RevealAll"
        });
        local v69 = time();
        while not v67.RevealedAll and time() - v69 < 4 do
            wait(0.1);
        end;
        local function _(v70) --[[ Line: 459 ]] --[[ Name: tile ]]
            -- upvalues: v67 (copy)
            return v67.Grid:GetTileAtIndex(v70);
        end;
        for v72 = 1, v67.NumTiles do
            v67.Grid:GetTileAtIndex(v72):FlipUp();
        end;
        wait(0.2);
        local v73 = false;
        local v74 = {};
        for v75, _ in pairs(v67.MatchedTiles) do
            v73 = true;
            local l_TileAtIndex_0 = v67.Grid:GetTileAtIndex(v75);
            table.insert(v74, v75);
            l_TileAtIndex_0:HoverGrow();
        end;
        table.sort(v74, function(v78, v79) --[[ Line: 483 ]]
            return v79 < v78;
        end);
        if v73 then
            for _, v81 in ipairs(v74) do
                v67.Grid:GetTileAtIndex(v81):Pop();
                wait(0.1);
            end;
            wait(0.4);
            for v82, _ in pairs(v67.MatchedTiles) do
                spawn(function() --[[ Line: 500 ]]
                    -- upvalues: v82 (copy), v67 (copy)
                    local l_v82_0 = v82;
                    local l_TileAtIndex_1 = v67.Grid:GetTileAtIndex(l_v82_0);
                    l_TileAtIndex_1:AnimSway(0.3, 30);
                    wait(0.27);
                    l_TileAtIndex_1:AnimSway(0.3, 22.5);
                end);
                wait(0.1);
            end;
            wait(#v74 * 0.1 + 0.5);
            for v86, _ in pairs(v67.MatchedTiles) do
                v67.Grid:GetTileAtIndex(v86):HoverShrink();
            end;
            wait(0.1);
        else
            wait(0.7);
        end;
        for v88 = 1, math.floor(v67.NumTiles / 2) do
            local v89 = 1 + (v88 - 1) * 2;
            v67.Grid:GetTileAtIndex(v89):FlipDown();
            local v90 = v89 + 1;
            v67.Grid:GetTileAtIndex(v90):FlipDown();
            wait(0.03333333333333333);
        end;
        wait(0.1);
        v67:RemoveFromScreen();
        if v67.OnComplete then
            v67.OnComplete();
        end;
        require(game.ReplicatedStorage.Events).ClientCall("MemoryMatchEvent", {
            Action = "Finish"
        });
        return;
    end;
end;
v3.RevealTile = function(v91, v92, v93) --[[ Line: 552 ]] --[[ Name: RevealTile ]]
    local l_TileAtIndex_2 = v91.Grid:GetTileAtIndex(v92);
    if not v91.RevealedTiles[v92] then
        v91.RevealedTiles[v92] = v93;
        if not l_TileAtIndex_2 then
            return;
        else
            local _ = l_TileAtIndex_2:GetObj();
            local v96 = v91.GameType.PoolByName[v93];
            l_TileAtIndex_2:SetImage(v96.Image);
            l_TileAtIndex_2:SetImageTransparency(0);
            local v97 = v96.Prize.Amount or 1;
            if v97 > 1 then
                l_TileAtIndex_2:SetCount(v97);
            end;
        end;
    end;
    l_TileAtIndex_2:SetInputActive(false);
    l_TileAtIndex_2:FlipUp();
    script.SoundFlip:Play();
    if not v91.Finished then
        l_TileAtIndex_2:HoverGrow();
    end;
    l_TileAtIndex_2:SetFreezeHoverGrow(true);
    for v98 = 1, v91.NumTiles do
        if not v91.RevealedTiles[v98] then
            return;
        end;
    end;
    v91.RevealedAll = true;
end;
v3.RegisterTileRevealed = function(v99, v100, v101) --[[ Line: 627 ]] --[[ Name: RegisterTileRevealed ]]
    v99.WaitingForResponse = false;
    v99:RevealTile(v100, v101);
    if not v99.Finished then
        v99:ResolveTileSelection(v100);
    end;
end;
v3.RegisterTileSelected = function(v102, v103) --[[ Line: 650 ]] --[[ Name: RegisterTileSelected ]]
    if v102.WaitingForResponse then
        return;
    else
        local l_Index_0 = v103:GetSlot():GetIndex();
        require(game.ReplicatedStorage.Events).ClientCall("MemoryMatchEvent", {
            Action = "SelectTile", 
            TileIndex = l_Index_0
        });
        if not v102.RevealedTiles[l_Index_0] then
            v102.WaitingForResponse = true;
            v102.Grid:SetInputActive(false);
            return;
        else
            v102:RevealTile(l_Index_0);
            v102:ResolveTileSelection(l_Index_0);
            return;
        end;
    end;
end;
v3.Destroy = function(v105) --[[ Line: 702 ]] --[[ Name: Destroy ]]
    if not v105.Alive then
        return;
    else
        v105.Alive = false;
        v105.Frame:Destroy();
        return;
    end;
end;
v3.GenerateTilesClientSide = function(v106) --[[ Line: 708 ]] --[[ Name: GenerateTilesClientSide ]]
    -- upvalues: v2 (copy)
    local l_Grid_1 = v106.Grid;
    local l_l_Grid_1_NumCols_0 = l_Grid_1:GetNumCols();
    local l_l_Grid_1_NumRows_0 = l_Grid_1:GetNumRows();
    for v110 = 1, l_l_Grid_1_NumCols_0 do
        for v111 = 1, l_l_Grid_1_NumRows_0 do
            local v112 = v2.new();
            l_Grid_1:AddTile(v112, v110, v111);
            v112:SetImage("http://www.roblox.com/asset/?id=3690982763");
            v112:SetColor(Color3.fromRGB(200, 200, 255));
            v112.Content.ObjImage.ImageTransparency = 1;
            v112:FlipDown(true);
            v112:OnClick(function() --[[ Line: 729 ]]
                -- upvalues: v106 (copy), v112 (copy)
                v106:RegisterTileSelected(v112);
            end);
            v112:GrowOnHover();
            v112:SetColor(script.TileColor.Value);
        end;
    end;
    for v113 = 1, l_l_Grid_1_NumCols_0 do
        for v114 = 1, l_l_Grid_1_NumRows_0 do
            local l_Tile_0 = l_Grid_1:GetSlot(v113, v114):GetTile();
            if v113 > 1 then
                l_Tile_0.Button.NextSelectionLeft = l_Grid_1:GetSlot(v113 - 1, v114):GetTile().Button;
            else
                l_Tile_0.Button.NextSelectionLeft = nil;
            end;
            if v113 < l_l_Grid_1_NumCols_0 then
                l_Tile_0.Button.NextSelectionRight = l_Grid_1:GetSlot(v113 + 1, v114):GetTile().Button;
            else
                l_Tile_0.Button.NextSelectionRight = nil;
            end;
            if v114 > 1 then
                l_Tile_0.Button.NextSelectionUp = l_Grid_1:GetSlot(v113, v114 - 1):GetTile().Button;
            else
                l_Tile_0.Button.NextSelectionUp = nil;
            end;
            if v114 < l_l_Grid_1_NumRows_0 then
                l_Tile_0.Button.NextSelectionDown = l_Grid_1:GetSlot(v113, v114 + 1):GetTile().Button;
            else
                l_Tile_0.Button.NextSelectionDown = nil;
            end;
        end;
    end;
end;
v3.SetChances = function(v116, v117, v118) --[[ Line: 792 ]] --[[ Name: SetChances ]]
    if v116.Chances == v117 then
        return;
    else
        v116.Chances = v117;
        local l_CountLabel_0 = v116.Frame.ChancesFrame.CountLabel;
        l_CountLabel_0.Text = v117;
        if v118 then
            local v120 = UDim2.new(0.905, 0, 0.15, 0);
            l_CountLabel_0.Size = UDim2.new(v120.X.Scale * 0.5, 0, v120.Y.Scale * 0.5, 0);
            l_CountLabel_0:TweenSize(v120, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true);
        end;
        return;
    end;
end;
v3.InitSequence = function(v121) --[[ Line: 821 ]] --[[ Name: InitSequence ]]
    v121:SetChances(v121.GameType.BaseChances);
    v121:InitBadgeChances();
    v121.Grid.InputActive = true;
end;
v3.Start = function(v122, v123) --[[ Line: 834 ]] --[[ Name: Start ]]
    spawn(function() --[[ Line: 840 ]]
        -- upvalues: v122 (copy)
        local v124 = {};
        local v125 = require(game.ReplicatedStorage.Badges);
        for _, v127 in ipairs(v122.GameType.BonusChanceBadges) do
            local v128, v129 = v125.GetImages(v127[1], v127[2]);
            if v128 then
                local l_Decal_0 = Instance.new("Decal");
                l_Decal_0.Texture = v128;
                table.insert(v124, l_Decal_0);
            end;
            if v129 then
                local l_Decal_1 = Instance.new("Decal");
                l_Decal_1.Texture = v129;
                table.insert(v124, l_Decal_1);
            end;
        end;
        for _, v133 in ipairs(v122.GameType.Pool) do
            local l_Decal_2 = Instance.new("Decal");
            l_Decal_2.Texture = v133.Image;
            table.insert(v124, l_Decal_2);
        end;
        game:GetService("ContentProvider"):PreloadAsync(v124);
    end);
    require(game.ReplicatedStorage.Events).ClientCall("MemoryMatchEvent", {
        Action = "Start", 
        GameType = v122.GameType.Name
    });
    v122:GenerateTilesClientSide();
    v122:AddToScreenGui(v123);
    spawn(function() --[[ Line: 891 ]]
        -- upvalues: v122 (copy)
        v122:InitSequence();
    end);
end;
return v3;