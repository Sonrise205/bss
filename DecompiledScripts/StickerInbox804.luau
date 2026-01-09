local v0 = {};
v0.__index = v0;
local v1 = require(game.ReplicatedStorage.Stickers);
local v2 = require(game.ReplicatedStorage.ScreenInfo);
local l_TweenService_0 = game:GetService("TweenService");
local function _() --[[ Line: 9 ]] --[[ Name: getStats ]]
    return require(game.ReplicatedStorage.ClientStatCache):Get();
end;
v0.new = function(v5, v6, v7) --[[ Line: 14 ]] --[[ Name: new ]]
    -- upvalues: v2 (copy), v0 (copy)
    local _ = nil;
    local v9 = {
        Obj = if v2.CheckIfMobile() then script.StickerInbox:Clone() else script.StickerInboxLarge:Clone(), 
        PosOpen = v5, 
        PosClosed = v6, 
        Inspector = v7, 
        IsOpen = false, 
        Grid = nil, 
        RenderUpdateConnection = nil
    };
    setmetatable(v9, v0);
    v9.Obj.Visible = false;
    if v6 then
        v9.Obj.Position = v6;
    end;
    v9:RegisterButtonListeners();
    v2.ResizeGui(v9.Obj);
    return v9;
end;
v0.Open = function(v10) --[[ Line: 57 ]] --[[ Name: Open ]]
    -- upvalues: l_TweenService_0 (copy)
    if v10.IsOpen then
        return;
    else
        v10.IsOpen = true;
        v10:CreateGrid();
        local v11 = tick();
        v10.RenderUpdateConnection = game:GetService("RunService").RenderStepped:Connect(function() --[[ Line: 68 ]]
            -- upvalues: v10 (copy), v11 (ref)
            if not v10.Grid then
                return;
            else
                local v12 = tick();
                if v12 - v11 >= 1 then
                    v11 = v12;
                    for _, v14 in pairs(v10.Grid._StickerToTile) do
                        if v14.StickerFile then
                            v10:UpdateTimeLeft(v14.StickerFile, v14);
                        end;
                    end;
                end;
                return;
            end;
        end);
        require(script.Parent.StickerBookMenu).RegisterInboxOpened();
        v10:Show();
        if v10.ToggleOpenTween then
            v10.ToggleOpenTween:Pause();
            v10.ToggleOpenTween = nil;
        end;
        local v15 = TweenInfo.new(0.4, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false, 0);
        local v16 = {
            Position = v10.PosOpen
        };
        local v17 = l_TweenService_0:Create(v10.Obj, v15, v16);
        v17:Play();
        v17.Completed:Connect(function(v18) --[[ Line: 108 ]]
            -- upvalues: v10 (copy), v17 (copy)
            if v18 == Enum.PlaybackState.Completed and v10.ToggleOpenTween == v17 then
                v10.ToggleOpenTween = nil;
            end;
        end);
        v10.ToggleOpenTween = v17;
        return;
    end;
end;
v0.Close = function(v19) --[[ Line: 121 ]] --[[ Name: Close ]]
    if not v19.IsOpen then
        return;
    else
        v19.IsOpen = false;
        if v19.Grid then
            v19.Grid:Destroy();
            v19.Grid = nil;
        end;
        if v19.ToggleOpenTween then
            v19.ToggleOpenTween:Pause();
            v19.ToggleOpenTween = nil;
        end;
        if v19.RenderUpdateConnection then
            v19.RenderUpdateConnection:Disconnect();
            v19.RenderUpdateConnection = nil;
        end;
        local v20 = TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0);
        local v21 = {
            Position = v19.PosClosed
        };
        local v22 = game:GetService("TweenService"):Create(v19.Obj, v20, v21);
        v22:Play();
        v22.Completed:Connect(function(v23) --[[ Line: 158 ]]
            -- upvalues: v19 (copy), v22 (copy)
            if v23 == Enum.PlaybackState.Completed then
                v19:Hide();
                if v19.ToggleOpenTween == v22 then
                    v19.ToggleOpenTween = nil;
                end;
            end;
        end);
        v19.ToggleOpenTween = v22;
        return;
    end;
end;
v0.ToggleOpen = function(v24) --[[ Line: 176 ]] --[[ Name: ToggleOpen ]]
    if v24.IsOpen then
        v24:Close();
        return;
    else
        v24:Open();
        return;
    end;
end;
v0.Show = function(v25) --[[ Line: 184 ]] --[[ Name: Show ]]
    v25.Obj.Visible = true;
end;
v0.Hide = function(v26) --[[ Line: 188 ]] --[[ Name: Hide ]]
    if not v26.Obj then
        return;
    else
        v26.Obj.Visible = false;
        local l_ScrollingFrame_0 = v26.Obj:FindFirstChild("ScrollingFrame");
        if l_ScrollingFrame_0 then
            l_ScrollingFrame_0.CanvasPosition = Vector2.new(0, 0);
        end;
        return;
    end;
end;
v0.StickerToTile = function(v28, v29) --[[ Line: 200 ]] --[[ Name: StickerToTile ]]
    if not v28.Grid then
        return nil;
    else
        local v30 = v28.Grid:StickerToTile(v29);
        if not v30 then
            return nil;
        else
            return v30;
        end;
    end;
end;
v0.StickerToSlot = function(v31, v32) --[[ Line: 213 ]] --[[ Name: StickerToSlot ]]
    if not v31.Grid then
        return nil;
    else
        local v33 = v31.Grid:StickerToTile(v32);
        if not v33 then
            return nil;
        else
            return v33.Slot;
        end;
    end;
end;
v0.CreateGrid = function(v34) --[[ Line: 225 ]] --[[ Name: CreateGrid ]]
    -- upvalues: v2 (copy)
    local v35 = math.ceil(require(game.ReplicatedStorage.Stickers).MAX_INBOX_SIZE / 4);
    local v36 = require(game.ReplicatedStorage.Gui.GuiGrid);
    local _ = v2.GetTileScale();
    local v38 = v2.CheckIfMobile() and 52 or 56;
    local v39 = v36.new({
        TileSize = Vector2.new(v38, v38), 
        Stride = Vector2.new(1.1, 1.1), 
        NumCols = 6, 
        NumRows = v35, 
        SimpleSlots = true
    });
    v34.Grid = v39;
    v39._StickerToTile = {};
    v39.StickerToTile = function(_, v41) --[[ Line: 253 ]]
        -- upvalues: v39 (copy)
        if type(v41) == "string" then
            return v39._StickerToTile[v41];
        else
            return v39._StickerToTile[v41:GetIDString()];
        end;
    end;
    v39.Obj.Parent = v34.Obj.ScrollingFrame;
    v39:DrawGridLines(Color3.fromRGB(217, 205, 67), nil);
    local v42 = require(game.ReplicatedStorage.Stickers.StickerFile);
    local v43 = require(game.ReplicatedStorage.ClientStatCache):Get();
    for v44, v45 in ipairs(v43.Stickers.Inbox) do
        v34:CreateStickerTile(v42.FromData(v45), v44, true);
    end;
    local v46 = math.ceil(math.max(#v43.Stickers.Inbox, 20) / 4) * v39.TileSize.Y * v39.StrideY;
    local l_ScrollingFrame_1 = v34.Obj.ScrollingFrame;
    l_ScrollingFrame_1.CanvasSize = UDim2.new(1, 0, 0, v46);
    l_ScrollingFrame_1.ScrollingDirection = Enum.ScrollingDirection.Y;
    l_ScrollingFrame_1.Changed:Connect(function(v48) --[[ Line: 300 ]]
        -- upvalues: l_ScrollingFrame_1 (copy)
        if v48 ~= "CanvasPosition" then
            return;
        else
            l_ScrollingFrame_1.CanvasPosition = Vector2.new(0, l_ScrollingFrame_1.CanvasPosition.Y);
            return;
        end;
    end);
    if v34.SlotIndicator then
        v34.SlotIndicator:AddGrid(v39);
    end;
    return v39;
end;
v0.ScrollToSticker = function(v49, _) --[[ Line: 324 ]] --[[ Name: ScrollToSticker ]]
    local l_ScrollingFrame_2 = v49.Obj:FindFirstChild("ScrollingFrame");
    if l_ScrollingFrame_2 then
        l_ScrollingFrame_2.CanvasPosition = Vector2.new(0, 0);
    end;
end;
v0.RegisterButtonListeners = function(v52) --[[ Line: 332 ]] --[[ Name: RegisterButtonListeners ]]
    local function _(v53, v54) --[[ Line: 334 ]] --[[ Name: assignButton ]]
        local v55 = false;
        v53.MouseButton1Click:Connect(function() --[[ Line: 336 ]]
            -- upvalues: v55 (ref), v54 (copy)
            if v55 then
                return;
            else
                v55 = true;
                v54();
                wait(0.1);
                v55 = false;
                return;
            end;
        end);
    end;
    local l_CloseBar_0 = v52.Obj.TitleBar.CloseBar;
    local function v58() --[[ Line: 346 ]]
        -- upvalues: v52 (copy)
        v52:Close();
    end;
    local v59 = false;
    l_CloseBar_0.MouseButton1Click:Connect(function() --[[ Line: 336 ]]
        -- upvalues: v59 (ref), v58 (copy)
        if v59 then
            return;
        else
            v59 = true;
            v58();
            wait(0.1);
            v59 = false;
            return;
        end;
    end);
end;
v0.ShiftStickersPastIndex = function(v60, v61) --[[ Line: 353 ]] --[[ Name: ShiftStickersPastIndex ]]
    if not v60.Grid then
        return;
    else
        v60.Grid:ShiftTilesPastIndex(v61);
        for _, v63 in pairs(v60.Grid._StickerToTile) do
            if v63.Slot then
                v63.DragManager.PinParent = v63.Slot.Content;
                v63.DragManager:TweenToPin(nil, true);
            end;
        end;
        return;
    end;
end;
v0.CreateStickerTile = function(v64, v65, v66, v67) --[[ Line: 371 ]] --[[ Name: CreateStickerTile ]]
    if not v64.Grid then
        return;
    else
        if not v66 then
            v66 = 1;
        end;
        if not v67 then
            v64:ShiftStickersPastIndex(v66);
        end;
        local v68 = require(game.ReplicatedStorage.Gui.StickerTile).new();
        v68:SetStickerFile(v65);
        v68:SetImageTransparency(0);
        script.TimeLabel:Clone().Parent = v68.Obj;
        v64.Grid:AddTileAtIndex(v68, v66);
        local l_Obj_0 = v68:GetSlot().Obj;
        local l_Obj_1 = v68.Obj;
        l_Obj_1.Size = l_Obj_0.Size;
        local _ = l_Obj_1.Size;
        local _ = require(game.ReplicatedStorage.Stickers.StickerPlacer);
        local _ = require(game.ReplicatedStorage.LocalAnimation.LocalBees);
        local function v75(_) --[[ Line: 437 ]]
            -- upvalues: v68 (copy)
            v68:SaveButtonStates();
            v68:HideButtons();
        end;
        local function v77(_) --[[ Line: 449 ]]

        end;
        local function v80(v78) --[[ Line: 454 ]]
            -- upvalues: v68 (copy), v64 (copy)
            v68:RevertButtonStates();
            if v64:MoveTileToBook(v68, v78) then
                local l_Inspector_0 = v64.Inspector;
                if l_Inspector_0 and l_Inspector_0.Sticker == v68.StickerFile then
                    l_Inspector_0:Update();
                end;
            end;
        end;
        local l_Inspector_1 = v64.Inspector;
        local v82 = nil;
        local function v84(_) --[[ Line: 475 ]]
            -- upvalues: v82 (ref), v68 (copy), l_Inspector_1 (copy)
            if v82 == v68.StickerFile then
                l_Inspector_1:ToggleOpen();
                return;
            else
                v82 = v68.StickerFile;
                l_Inspector_1:SetSticker(v68.StickerFile);
                l_Inspector_1:Open();
                return;
            end;
        end;
        local function v86(_) --[[ Line: 487 ]]
            -- upvalues: v82 (ref), l_Inspector_1 (copy), v68 (copy)
            v82 = l_Inspector_1.Sticker;
            l_Inspector_1:SetSticker(v68.StickerFile);
        end;
        v68.DragManager = require(game.ReplicatedStorage.Gui.DragManager).new(l_Obj_1, {
            ScalableLayer = v68:GetImageObj(), 
            OnStart = v75, 
            OnUpdate = v77, 
            OnPress = v86, 
            OnClick = v84, 
            OnEnd = v80
        });
        v64.Grid._StickerToTile[v65:GetIDString()] = v68;
        v68:DoOnDestroy(function() --[[ Line: 506 ]]
            -- upvalues: v65 (copy), v64 (copy), v68 (copy)
            local l_v65_IDString_0 = v65:GetIDString();
            local v88 = v64.Grid._StickerToTile[l_v65_IDString_0];
            if v88 and v88 == v68 then
                v64.Grid._StickerToTile[l_v65_IDString_0] = nil;
            end;
        end);
        v64:UpdateTimeLeft(v65, v68);
        return v68;
    end;
end;
v0.UpdateTimeLeft = function(v89, v90, v91) --[[ Line: 523 ]] --[[ Name: UpdateTimeLeft ]]
    -- upvalues: v1 (copy)
    if not v91 then
        v91 = v89:StickerToTile(v90);
        if not v91 then
            return;
        end;
    end;
    local l_v90_InboxAddedTime_0 = v90:GetInboxAddedTime();
    local v93 = require(game.ReplicatedStorage.OsTime)() - l_v90_InboxAddedTime_0;
    local l_INBOX_MAX_DUR_0 = v1.INBOX_MAX_DUR;
    local v95 = Color3.fromRGB(229, 6, 10);
    local v96 = Color3.fromRGB(255, 217, 184);
    local v97 = v93 / l_INBOX_MAX_DUR_0;
    local v98 = v96:Lerp(v95, (math.clamp(v97 * v97, 0, 1)));
    local v99 = l_INBOX_MAX_DUR_0 - v93;
    local v100 = require(game.ReplicatedStorage.TimeString);
    local l_TimeLabel_0 = v91.Obj.TimeLabel;
    l_TimeLabel_0.TextColor3 = v98;
    l_TimeLabel_0.Text = v100(v99, true);
    l_TimeLabel_0.Visible = true;
end;
v0.MoveTileToBook = function(v102, v103, v104) --[[ Line: 557 ]] --[[ Name: MoveTileToBook ]]
    -- upvalues: v1 (copy)
    local v105 = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu);
    local v106, v107 = v105.ScreenPointToBookSlot(v104);
    local v108 = v105.GetGrid();
    local l_NumCols_0 = v108.NumCols;
    local l_NumRows_0 = v108.NumRows;
    if v106 < 1 or l_NumCols_0 < v106 or v107 < 1 or l_NumRows_0 < v107 then
        return false;
    else
        local l_v108_Slot_0 = v108:GetSlot(v106, v107);
        if not l_v108_Slot_0 then
            return false;
        elseif l_v108_Slot_0.Tile then
            return false;
        else
            local l_StickerFile_0 = v103.StickerFile;
            if not l_StickerFile_0 then
                return false;
            else
                local v113 = v1.MoveStickerFromInboxToBook(require(game.ReplicatedStorage.ClientStatCache):Get(), l_StickerFile_0, l_v108_Slot_0.Index);
                print("moved to index " .. l_v108_Slot_0.Index, v113);
                print("sf.BookIndex ", l_StickerFile_0.BookIndex);
                if not v113 then
                    return false;
                else
                    require(game.ReplicatedStorage.Events).ClientCall("StickerClaimFromInbox", l_StickerFile_0);
                    v103:Destroy();
                    v105.CreateStickerTile(l_StickerFile_0);
                    v105.UpdateSlotsLabel();
                    if v102.Inspector.Sticker and v102.Inspector.Sticker:Equals(l_StickerFile_0) then
                        v102.Inspector:DoStickerAssignmentCalls();
                    end;
                    print("client moved from inbox");
                    return true;
                end;
            end;
        end;
    end;
end;
v0.MoveStickerToSlot = function(v114, v115, v116) --[[ Line: 629 ]] --[[ Name: MoveStickerToSlot ]]
    local l_Grid_0 = v114.Grid;
    if v116 < 1 or l_Grid_0.NumSlots < v116 then
        return false;
    else
        local v118 = v114:StickerToSlot(v115);
        local v119 = l_Grid_0.SlotArray[v116];
        if v118 == v119 then
            return false;
        else
            local l_v118_Tile_0 = v118:GetTile();
            local l_v119_Tile_0 = v119:GetTile();
            v118:RemoveTile(true);
            v119:RemoveTile(true);
            if l_v118_Tile_0 then
                v119:SetTile(l_v118_Tile_0, true);
                l_v118_Tile_0.StickerFile.BookIndex = v119.Index;
                l_v118_Tile_0.DragManager.PinParent = v119.Content;
                l_v118_Tile_0.DragManager:TweenToPin();
            end;
            if l_v119_Tile_0 then
                v118:SetTile(l_v119_Tile_0, true);
                l_v119_Tile_0.StickerFile.BookIndex = v118.Index;
                l_v119_Tile_0.DragManager.PinParent = v118.Content;
                l_v119_Tile_0.DragManager:TweenToPin();
            end;
            return true;
        end;
    end;
end;
v0.FullUpdate = function(v122) --[[ Line: 669 ]] --[[ Name: FullUpdate ]]
    if v122.Grid then
        local l_Grid_1 = v122.Grid;
        v122:CreateGrid().Obj.Parent = l_Grid_1.Obj.Parent;
        l_Grid_1:Destroy();
    end;
end;
return v0;