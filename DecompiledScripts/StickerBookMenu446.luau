local v0 = {};
local v1 = require(game.ReplicatedStorage.ScreenInfo);
local v2 = require(game.ReplicatedStorage.Menus);
local v3 = require(game.ReplicatedStorage.Stickers);
local v4 = require(game.ReplicatedStorage.Stickers.StickerFile);
local v5 = Color3.fromRGB(217, 205, 67);
local v6 = v1.GetTileScale();
local v7 = UDim2.new(0, 320 * v6, 0, 80 * v6);
local function _() --[[ Line: 18 ]] --[[ Name: getStats ]]
    return require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
end;
local v9 = nil;
local v10 = nil;
local v11 = nil;
local v12 = nil;
local v13 = nil;
local v14 = nil;
local v15 = -1;
local v16 = nil;
local v17 = nil;
local v18 = nil;
v0.GetInbox = function() --[[ Line: 41 ]] --[[ Name: GetInbox ]]
    -- upvalues: v12 (ref)
    return v12;
end;
v0.Create = function() --[[ Line: 47 ]] --[[ Name: Create ]]
    -- upvalues: v17 (ref), v18 (ref), v9 (ref), v2 (copy), v5 (copy), v3 (copy), v0 (copy), v6 (copy), v11 (ref), v12 (ref), v10 (ref), v1 (copy), v14 (ref), v16 (ref), v15 (ref)
    require(game.ReplicatedStorage.Events).ClientListen("StickerIgnoredRequest", function() --[[ Line: 50 ]]
        -- upvalues: v17 (ref), v18 (ref)
        print("request IGNORED");
        v17 = nil;
        v18 = nil;
    end);
    v9 = v2.Make("Sticker Book", v5);
    v9.HasTab = false;
    v9.Decal = "rbxassetid://1436824376";
    v9.BackgroundTransparency = 0;
    v9.BlockMouse = true;
    local _ = v5:lerp(Color3.fromRGB(255, 255, 255), 0.25);
    require(game.ReplicatedStorage.ClientStatCache):OnRefresh(function(v20) --[[ Line: 70 ]]
        -- upvalues: v3 (ref), v0 (ref)
        v3.InitializePlayerStatClasses(v20);
        v0.FullUpdate();
    end);
    v9.DoOnConstruct(function() --[[ Line: 76 ]]
        -- upvalues: v9 (ref), v5 (ref), v6 (ref), v11 (ref), v0 (ref), v12 (ref), v10 (ref)
        v9.Frame.Content.BackgroundColor3 = v5;
        local v21 = UDim2.new(1, 12 * v6, 0, 25 * v6);
        local v22 = v21 - UDim2.new(0, 200 * v6, 0, -100 * v6);
        v11 = require(script.Parent.StickerInspector).new({
            PosOpen = v21, 
            PosClosed = v22
        });
        v9.StickerInspector = v11;
        v0.StickerInspector = v11;
        local l_Obj_0 = v11.Obj;
        l_Obj_0.Parent = v9.Frame.Backstage;
        l_Obj_0.Position = v21;
        local v24 = UDim2.new(1, 12 * v6, 0, 270 * v6);
        local v25 = v24 - UDim2.new(0, 300 * v6, 0, 0);
        v12 = require(script.Parent.StickerInbox).new(v24, v25, v11);
        local l_Obj_1 = v12.Obj;
        l_Obj_1.Parent = v9.Frame.Backstage;
        l_Obj_1.Position = v25;
        local v27 = nil;
        v11:DoOnAssignSticker(function() --[[ Line: 113 ]]
            -- upvalues: v11 (ref), v10 (ref), v27 (ref), v12 (ref)
            if v11.Mode == "Index" then
                return;
            elseif not v10 then
                return;
            elseif not v10.SlotIndicator then
                return;
            else
                v10.SlotIndicator:SetSticker(v11.Sticker);
                if v27 then
                    v27:HideDiscardButton();
                    v27:HideClaimButton();
                    v27 = nil;
                end;
                local l_IDString_0 = v11.Sticker:GetIDString();
                local v29 = v10._StickerToTile[l_IDString_0];
                local v30 = false;
                if not v29 and v12 and v12.Grid and v12.Grid._StickerToTile then
                    v29 = v12.Grid._StickerToTile[l_IDString_0];
                    v30 = v29 ~= nil;
                end;
                if v29 then
                    v29:ShowDiscardButton();
                    if v30 then
                        v29:ShowClaimButton();
                    end;
                end;
                v27 = v29;
                return;
            end;
        end);
    end);
    v9.AddRow(function() --[[ Line: 171 ]]
        return {
            TitleBar = {
                Color = Color3.fromRGB(255, 249, 64), 
                Name = "Sticker Book"
            }
        };
    end);
    v9.AddRow(function() --[[ Line: 177 ]]
        -- upvalues: v1 (ref), v9 (ref), v14 (ref), v16 (ref), v0 (ref), v11 (ref), v12 (ref), v18 (ref), v17 (ref), v3 (ref), v15 (ref)
        local v31 = script.InfoFrame:Clone();
        v1.ResizeGui(v31);
        local function _(v32, v33) --[[ Line: 181 ]] --[[ Name: assignButton ]]
            -- upvalues: v9 (ref)
            local v34 = false;
            v32.MouseButton1Click:Connect(function() --[[ Line: 183 ]]
                -- upvalues: v34 (ref), v9 (ref), v33 (copy)
                if v34 then
                    return;
                else
                    v34 = true;
                    if v9:ChildIsOpen() then
                        return;
                    else
                        v33();
                        wait(0.1);
                        v34 = false;
                        return;
                    end;
                end;
            end);
        end;
        v14 = v31:FindFirstChild("ButtonInbox", true);
        v16 = v31:FindFirstChild("SlotsNumberLabel", true);
        v0.UpdateSlotsLabel();
        local l_ButtonTop_0 = v31:FindFirstChild("ButtonIndex", true).ButtonTop;
        local function v37() --[[ Line: 202 ]]
            -- upvalues: v11 (ref), v12 (ref)
            require(game.ReplicatedStorage.Gui.StickerMenus.StickerIndex).GetMenu().Open();
            if v11 then
                v11:Close();
            end;
            if v12 then
                v12:Close();
            end;
        end;
        local v38 = false;
        local l_v37_0 = v37 --[[ copy: 3 -> 5 ]];
        do
            local l_v38_0 = v38;
            l_ButtonTop_0.MouseButton1Click:Connect(function() --[[ Line: 183 ]]
                -- upvalues: l_v38_0 (ref), v9 (ref), l_v37_0 (copy)
                if l_v38_0 then
                    return;
                else
                    l_v38_0 = true;
                    if v9:ChildIsOpen() then
                        return;
                    else
                        l_v37_0();
                        wait(0.1);
                        l_v38_0 = false;
                        return;
                    end;
                end;
            end);
        end;
        l_ButtonTop_0 = v14.ButtonTop;
        v37 = function() --[[ Line: 214 ]]
            -- upvalues: v12 (ref)
            if not v12 then
                return;
            else
                v12:ToggleOpen();
                return;
            end;
        end;
        v38 = false;
        local l_v37_1 = v37 --[[ copy: 3 -> 6 ]];
        do
            local l_v38_1 = v38;
            l_ButtonTop_0.MouseButton1Click:Connect(function() --[[ Line: 183 ]]
                -- upvalues: l_v38_1 (ref), v9 (ref), l_v37_1 (copy)
                if l_v38_1 then
                    return;
                else
                    l_v38_1 = true;
                    if v9:ChildIsOpen() then
                        return;
                    else
                        l_v37_1();
                        wait(0.1);
                        l_v38_1 = false;
                        return;
                    end;
                end;
            end);
        end;
        l_ButtonTop_0 = v31:FindFirstChild("ButtonPeelAll", true).ButtonTop;
        v37 = function() --[[ Line: 221 ]]
            -- upvalues: v0 (ref)
            if not require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad() then
                return;
            else
                if require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Peel all Stickers off your Hive and return them to the Sticker Book?", true) then
                    v0.PeelAllStickers();
                end;
                return;
            end;
        end;
        v38 = false;
        local l_v37_2 = v37 --[[ copy: 3 -> 7 ]];
        do
            local l_v38_2 = v38;
            l_ButtonTop_0.MouseButton1Click:Connect(function() --[[ Line: 183 ]]
                -- upvalues: l_v38_2 (ref), v9 (ref), l_v37_2 (copy)
                if l_v38_2 then
                    return;
                else
                    l_v38_2 = true;
                    if v9:ChildIsOpen() then
                        return;
                    else
                        l_v37_2();
                        wait(0.1);
                        l_v38_2 = false;
                        return;
                    end;
                end;
            end);
        end;
        l_ButtonTop_0 = v31:FindFirstChild("ButtonSort", true).ButtonTop;
        v37 = function() --[[ Line: 238 ]]
            -- upvalues: v18 (ref)
            if not require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad() then
                return;
            elseif v18 then
                return;
            else
                v18 = true;
                print("SENDING sort request");
                require(game.ReplicatedStorage.Events).ClientCall("StickerBookSort");
                return;
            end;
        end;
        v38 = false;
        local l_v37_3 = v37 --[[ copy: 3 -> 8 ]];
        do
            local l_v38_3 = v38;
            l_ButtonTop_0.MouseButton1Click:Connect(function() --[[ Line: 183 ]]
                -- upvalues: l_v38_3 (ref), v9 (ref), l_v37_3 (copy)
                if l_v38_3 then
                    return;
                else
                    l_v38_3 = true;
                    if v9:ChildIsOpen() then
                        return;
                    else
                        l_v37_3();
                        wait(0.1);
                        l_v38_3 = false;
                        return;
                    end;
                end;
            end);
        end;
        l_ButtonTop_0 = v31:FindFirstChild("ButtonUpgrade", true).ButtonTop;
        v37 = function() --[[ Line: 249 ]]
            -- upvalues: v17 (ref), v3 (ref)
            if v17 then
                return;
            else
                local v47 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
                if not v47 then
                    return;
                else
                    local v48, v49 = v3.GetBookUpgradeCostForPlayer(v47);
                    if not v48 then
                        require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("You've already unlocked the maximum Sticker Book size.");
                        return;
                    else
                        local v50 = {
                            Category = "Eggs", 
                            Type = "Ticket", 
                            Amount = v48
                        };
                        local v51 = v3.START_BOOK_SIZE + v3.BOOK_EXPANSION_SIZE * v49;
                        local v52 = require(game.ReplicatedStorage.NumberCommas);
                        if not require(game.ReplicatedStorage.ItemPackages).PlayerHas(v50, v47) then
                            local v53 = "You need " .. v52(v48) .. " Tickets to expand to " .. v51 .. " slots.";
                            require(game.ReplicatedStorage.Gui.MessagePromptBox).Show(v53);
                            return;
                        else
                            local v54 = "Expand to " .. v51 .. " slots for " .. v52(v48) .. " Tickets?";
                            if not require(game.ReplicatedStorage.Gui.QuestionBox).Ask(v54) then
                                return;
                            else
                                v17 = true;
                                require(game.ReplicatedStorage.Events).ClientCall("StickerBookExpand");
                                return;
                            end;
                        end;
                    end;
                end;
            end;
        end;
        v38 = false;
        local l_v37_4 = v37 --[[ copy: 3 -> 9 ]];
        do
            local l_v38_4 = v38;
            l_ButtonTop_0.MouseButton1Click:Connect(function() --[[ Line: 183 ]]
                -- upvalues: l_v38_4 (ref), v9 (ref), l_v37_4 (copy)
                if l_v38_4 then
                    return;
                else
                    l_v38_4 = true;
                    if v9:ChildIsOpen() then
                        return;
                    else
                        l_v37_4();
                        wait(0.1);
                        l_v38_4 = false;
                        return;
                    end;
                end;
            end);
        end;
        if v15 == -1 then
            l_ButtonTop_0 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
            if l_ButtonTop_0 then
                v37 = l_ButtonTop_0.Totals.Stickers.AddedToInbox or 0;
                if #l_ButtonTop_0.Stickers.Inbox <= 0 then
                    v15 = v37;
                end;
            end;
        end;
        v0.UpdateInboxAlertIcon();
        return v31;
    end);
    v9.AddRow(function() --[[ Line: 315 ]]
        -- upvalues: v0 (ref)
        return v0.CreateStickerGrid(true);
    end);
    v9.DoOnOpen(function() --[[ Line: 322 ]]

    end);
    v9.DoOnClose(function() --[[ Line: 328 ]]
        -- upvalues: v10 (ref), v11 (ref), v12 (ref)
        if v10 then
            v10:Destroy();
            v10 = nil;
        end;
        v11:Close();
        v12:Close();
    end);
    return v9;
end;
v0.RegisterInboxOpened = function() --[[ Line: 343 ]] --[[ Name: RegisterInboxOpened ]]
    -- upvalues: v15 (ref), v14 (ref)
    local v57 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
    if not v57 then
        return;
    else
        if not v57.Totals.Stickers then
            v57.Totals.Stickers = {
                AddedToInbox = 0
            };
        end;
        v15 = v57.Totals.Stickers.AddedToInbox or 0;
        v14.AlertLabel.Visible = false;
        return;
    end;
end;
v0.UpdateInboxAlertIcon = function() --[[ Line: 360 ]] --[[ Name: UpdateInboxAlertIcon ]]
    -- upvalues: v15 (ref), v14 (ref)
    local v58 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
    if not v58 then
        return;
    else
        if not v58.Totals.Stickers then
            v58.Totals.Stickers = {
                AddedToInbox = 0
            };
        end;
        if (v58.Totals.Stickers.AddedToInbox or 0) <= v15 then
            return;
        elseif v14 == nil or v14.Parent == nil then
            return;
        else
            v14.AlertLabel.Visible = true;
            return;
        end;
    end;
end;
v0.StickerToSlot = function(v59) --[[ Line: 384 ]] --[[ Name: StickerToSlot ]]
    -- upvalues: v10 (ref)
    local l_v59_IDString_0 = v59:GetIDString();
    local v61 = v10._StickerToTile[l_v59_IDString_0];
    if not v61 then
        return nil;
    else
        return v61.Slot;
    end;
end;
v0.UpdateSlotIndicator = function(v62) --[[ Line: 394 ]] --[[ Name: UpdateSlotIndicator ]]
    -- upvalues: v10 (ref)
    if not v10 then
        return;
    else
        v10.SlotIndicator:SetSlot(v62);
        return;
    end;
end;
v0.StickerFileToIconTransparency = function(v63) --[[ Line: 425 ]] --[[ Name: StickerFileToIconTransparency ]]
    if v63:IsPlaced() then
        return 0.75;
    else
        return 0;
    end;
end;
v0.ScreenPointToBookSlot = function(v64) --[[ Line: 434 ]] --[[ Name: ScreenPointToBookSlot ]]
    -- upvalues: v10 (ref)
    local l_AbsolutePosition_0 = v10.Obj.AbsolutePosition;
    local v66 = Vector2.new(v64.X, v64.Y) - l_AbsolutePosition_0;
    return math.ceil(v66.X / (v10.StrideX * v10.TileSize.X)), (math.ceil(v66.Y / (v10.StrideY * v10.TileSize.Y)));
end;
v0.GetGrid = function() --[[ Line: 448 ]] --[[ Name: GetGrid ]]
    -- upvalues: v10 (ref)
    return v10;
end;
v0.MoveStickerToSlot = function(v67, v68, v69) --[[ Line: 454 ]] --[[ Name: MoveStickerToSlot ]]
    -- upvalues: v10 (ref), v3 (copy)
    local l_NumCols_0 = v10.NumCols;
    local l_NumRows_0 = v10.NumRows;
    if v68 < 1 or l_NumCols_0 < v68 or v69 < 1 or l_NumRows_0 < v69 then
        warn("StickerBookMenu.MoveStickerToSlot: slot out of range");
        return false;
    else
        local _ = v67.BookIndex;
        local l_v67_BookXY_0, v74 = v67:GetBookXY();
        if l_v67_BookXY_0 == v68 and v74 == v69 then
            return false;
        else
            local l_v10_Slot_0 = v10:GetSlot(l_v67_BookXY_0, v74);
            local l_v10_Slot_1 = v10:GetSlot(v68, v69);
            local v77 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
            local l_BookSize_0 = v3.GetPlayerData(v77).BookSize;
            local l_Index_0 = l_v10_Slot_0.Index;
            if l_Index_0 <= 0 or l_BookSize_0 < l_Index_0 then
                warn("StickerBookMenu.MoveStickerToSlot: grid slot1 has invalid index ", l_Index_0);
                return false;
            else
                local l_Index_1 = l_v10_Slot_1.Index;
                if l_Index_1 <= 0 or l_BookSize_0 < l_Index_1 then
                    warn("StickerBookMenu.MoveStickerToSlot: grid slot2 has invalid index ", l_Index_1);
                    return false;
                else
                    local l_l_v10_Slot_0_Tile_0 = l_v10_Slot_0:GetTile();
                    local l_l_v10_Slot_1_Tile_0 = l_v10_Slot_1:GetTile();
                    l_v10_Slot_0:RemoveTile(true);
                    l_v10_Slot_1:RemoveTile(true);
                    if l_l_v10_Slot_0_Tile_0 then
                        l_v10_Slot_1:SetTile(l_l_v10_Slot_0_Tile_0, true);
                        l_l_v10_Slot_0_Tile_0.StickerFile.BookIndex = l_Index_1;
                        l_l_v10_Slot_0_Tile_0.DragManager.PinParent = l_v10_Slot_1.Content;
                        l_l_v10_Slot_0_Tile_0.DragManager:TweenToPin();
                    end;
                    if l_l_v10_Slot_1_Tile_0 then
                        l_v10_Slot_0:SetTile(l_l_v10_Slot_1_Tile_0, true);
                        l_l_v10_Slot_1_Tile_0.StickerFile.BookIndex = l_Index_0;
                        l_l_v10_Slot_1_Tile_0.DragManager.PinParent = l_v10_Slot_0.Content;
                        l_l_v10_Slot_1_Tile_0.DragManager:TweenToPin();
                    end;
                    return true;
                end;
            end;
        end;
    end;
end;
v0.CreateStickerTile = function(v83, v84) --[[ Line: 522 ]] --[[ Name: CreateStickerTile ]]
    -- upvalues: v10 (ref), v0 (copy), v11 (ref), v9 (ref)
    if not v84 and not v10 then
        return;
    else
        local v85 = require(game.ReplicatedStorage.Gui.StickerTile).new();
        v85:SetStickerFile(v83);
        v85:SetImageTransparency(v0.StickerFileToIconTransparency(v83));
        local l_BookIndex_1 = v83.BookIndex;
        local v87, v88 = v10:IndexToSlot(l_BookIndex_1);
        if v10.NumCols < v87 or v10.NumRows < v88 then
            print("OUT OF BOUNDS sticker ", v83:GetTypeName());
            print("tx", v87, "ty", v88);
        end;
        v10:AddTile(v85, v87, v88);
        local l_v85_Slot_0 = v85:GetSlot();
        if not l_v85_Slot_0 then
            warn("no grid slot at ", v87, ",", v88, debug.traceback());
            return nil;
        else
            l_v85_Slot_0:GrabTile();
            l_v85_Slot_0 = l_v85_Slot_0.Obj;
            if not l_v85_Slot_0 then
                return nil;
            else
                local l_Obj_2 = v85.Obj;
                l_Obj_2.Size = l_v85_Slot_0.Size;
                local _ = l_Obj_2.Size;
                local l_v85_ImageObj_0 = v85:GetImageObj();
                local v93 = require(game.ReplicatedStorage.Stickers.StickerPlacer);
                local v94 = require(game.ReplicatedStorage.LocalAnimation.LocalBees);
                local function v99(v95) --[[ Line: 611 ]]
                    -- upvalues: v85 (copy), v93 (copy), v94 (copy), v0 (ref), v83 (copy)
                    v85:OnDragStart();
                    v93.MakeCanvasSurfacesVisible();
                    v94.HideBeesFolder();
                    local _, _ = v0.ScreenPointToBookSlot(v95);
                    local _ = v83.BookIndex;
                end;
                local v100 = nil;
                local function v102(v101) --[[ Line: 630 ]]
                    -- upvalues: v100 (ref), v93 (copy), v83 (copy), v85 (copy)
                    v100 = v93.PreviewPart(v83, v101, v85);
                    v85:SetImageTransparency(v100 ~= nil and 1 or 0.5);
                end;
                local v103 = nil;
                local function v112(v104) --[[ Line: 644 ]]
                    -- upvalues: v85 (copy), v93 (copy), v94 (copy), v0 (ref), v83 (copy), v100 (ref), v103 (ref)
                    v85:OnDragEnd();
                    v93.MakeCanvasSurfacesInvisible();
                    v94.ShowBeesFolder();
                    local v105, v106 = v0.ScreenPointToBookSlot(v104);
                    local v107 = v0.MoveStickerToSlot(v83, v105, v106);
                    local v108 = v0.StickerFileToIconTransparency(v83);
                    v85:SetImageTransparency(v108);
                    if v107 then
                        local v109 = v0.StickerToSlot(v83);
                        v0.UpdateSlotIndicator(v109);
                        require(game.ReplicatedStorage.Events).ClientCall("StickerBookMove", v83);
                        if v100 ~= nil then
                            v100:Destroy();
                            v100 = nil;
                        end;
                        return;
                    else
                        local _, v111 = v93.AttemptPlacement(v83, nil, v85);
                        if v85.HiddenForPopUp then
                            v85.HiddenForPopUp = nil;
                            v103.DoPostReturnToPinOnce = function() --[[ Line: 686 ]]
                                -- upvalues: v85 (ref)
                                print("post return to pin");
                                if not v85.Obj then
                                    return;
                                else
                                    v85.Obj.Visible = true;
                                    return;
                                end;
                            end;
                        end;
                        if not v111 and v100 ~= nil then
                            v100:Destroy();
                            v100 = nil;
                        end;
                        v85:SetImageTransparency(v0.StickerFileToIconTransparency(v83));
                        return;
                    end;
                end;
                local v113 = nil;
                local function v115(_) --[[ Line: 712 ]]
                    -- upvalues: v113 (ref), v85 (copy), v11 (ref)
                    if v113 == v85.StickerFile then
                        v11:ToggleOpen();
                        return;
                    else
                        v113 = v85.StickerFile;
                        v11:SetSticker(v85.StickerFile);
                        v11:Open();
                        return;
                    end;
                end;
                local function v117(_) --[[ Line: 724 ]]
                    -- upvalues: v113 (ref), v11 (ref), v85 (copy), v10 (ref)
                    v113 = v11.Sticker;
                    v11:SetSticker(v85.StickerFile);
                    v10.SlotIndicator:Show();
                end;
                v103 = require(game.ReplicatedStorage.Gui.DragManager).new(l_Obj_2, {
                    ScalableLayer = l_v85_ImageObj_0, 
                    Menu = function() --[[ Line: 734 ]] --[[ Name: Menu ]]
                        -- upvalues: v9 (ref)
                        return v9;
                    end, 
                    OnStart = v99, 
                    OnUpdate = v102, 
                    OnPress = v117, 
                    OnClick = v115, 
                    OnEnd = v112
                });
                v85.DragManager = v103;
                v10._StickerToTile[v83:GetIDString()] = v85;
                v85:DoOnDestroy(function() --[[ Line: 746 ]]
                    -- upvalues: v83 (copy), v10 (ref), v85 (copy)
                    local l_v83_IDString_0 = v83:GetIDString();
                    local v119 = v10._StickerToTile[l_v83_IDString_0];
                    if v119 and v119 == v85 then
                        v10._StickerToTile[l_v83_IDString_0] = nil;
                    end;
                end);
                return v85;
            end;
        end;
    end;
end;
v0.CreateStickerGrid = function(v120) --[[ Line: 761 ]] --[[ Name: CreateStickerGrid ]]
    -- upvalues: v6 (copy), v10 (ref), v7 (copy), v0 (copy), v4 (copy), v13 (ref), v11 (ref), v12 (ref)
    local v121 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
    local v122 = math.ceil(v121.Stickers.BookSize / 4);
    local v123 = require(game.ReplicatedStorage.Gui.GuiGrid);
    local v124 = 56 * v6;
    v10 = v123.new({
        TileSize = Vector2.new(v124, v124), 
        Stride = Vector2.new(1.15, 1.15), 
        NumCols = 4, 
        NumRows = v122, 
        SimpleSlots = true
    });
    v10._StickerToTile = {};
    v10.StickerToTile = function(_, v126) --[[ Line: 785 ]]
        -- upvalues: v10 (ref)
        if type(v126) == "string" then
            return v10._StickerToTile[v126];
        else
            return v10._StickerToTile[v126:GetIDString()];
        end;
    end;
    v10:DrawGridLines(Color3.fromRGB(217, 205, 67), Color3.fromRGB(181, 171, 56));
    local l_v10_Obj_0 = v10:GetObj();
    local l_Offset_0 = v7.X.Offset;
    local l_Offset_1 = l_v10_Obj_0.Size.Y.Offset;
    for _, v131 in ipairs(v121.Stickers.Book) do
        v0.CreateStickerTile(v4.FromData(v131), v10);
    end;
    local v132 = require(script.Parent.SlotIndicator).new();
    v13 = v132;
    v132:AddGrid(v10);
    v10.SlotIndicator = v132;
    v11.SlotIndicator = v132;
    v12.SlotIndicator = v132;
    v132:DoOnDestroy(function() --[[ Line: 839 ]]
        -- upvalues: v10 (ref), v132 (copy), v11 (ref), v12 (ref), v13 (ref)
        if v10 and v10.SlotIndicator == v132 and v10.Obj.Parent ~= nil then
            local v133 = v11 and v11.SlotIndicator == v132;
            local v134 = v12 and v12.SlotIndicator == v132;
            local v135 = require(script.Parent.SlotIndicator).new();
            v13 = v135;
            v135:AddGrid(v10);
            v10.SlotIndicator = v135;
            if v12 and v134 then
                v12.SlotIndicator = v135;
                v135:AddGrid(v12.Grid);
            end;
            if v133 then
                v11.SlotIndicator = v135;
            end;
        end;
    end);
    local v136 = nil;
    if v120 then
        v136 = Instance.new("Frame");
        v136.BackgroundTransparency = 1;
        v136.BorderSizePixel = 0;
        v136.Size = UDim2.new(0, l_Offset_0, 0, l_Offset_1);
        l_v10_Obj_0.Parent = v136;
        l_v10_Obj_0.Position = UDim2.new(0, 21 * v6, 0, 0);
        return v136;
    else
        return v10;
    end;
end;
v0.UpdateSlotsLabel = function() --[[ Line: 904 ]] --[[ Name: UpdateSlotsLabel ]]
    -- upvalues: v16 (ref)
    if not v16 then
        return;
    else
        local v137 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
        local l_BookSize_1 = v137.Stickers.BookSize;
        v16.Text = #v137.Stickers.Book .. " / " .. l_BookSize_1;
        return;
    end;
end;
v0.PeelAllStickers = function() --[[ Line: 920 ]] --[[ Name: PeelAllStickers ]]
    -- upvalues: v11 (ref), v0 (copy)
    local v139 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
    if not v139 then
        return;
    else
        local v140 = false;
        for _, v142 in pairs(v139.Stickers.Book) do
            if v142:IsPlaced() and v142:GetCosmeticTypeDef().MassPeelable then
                v142:Peel();
                v140 = true;
            end;
        end;
        if v11 then
            v11:Update();
        end;
        v0.FullUpdate();
        if v140 then
            require(game.ReplicatedStorage.Events).ClientCall("StickerPeelAll");
        end;
        return;
    end;
end;
v0.UpdateSticker = function(v143, v144) --[[ Line: 975 ]] --[[ Name: UpdateSticker ]]
    -- upvalues: v10 (ref), v0 (copy), v3 (copy), v12 (ref), v11 (ref)
    if not v10 then
        return;
    else
        v0.UpdateInboxAlertIcon();
        v0.UpdateSlotsLabel();
        local v145 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
        local v146 = nil;
        if v144 then
            v146 = v143;
        else
            v146 = v3.GetFileFromPlayerStats(v145, v143);
            if not v146 then
                return;
            end;
        end;
        local v147 = {
            v10, 
            v12.Grid
        };
        local v148 = nil;
        local v149 = false;
        for _, v151 in ipairs(v147) do
            v148 = v151:StickerToTile(v146);
            if v148 then
                v149 = v151 == v10;
                break;
            end;
        end;
        local l_v144_0 = v144;
        if v149 and not v144 then
            l_v144_0 = v146.BookIndex == 0;
        end;
        if v148 and v11.Sticker and v11.Sticker:Equals(v146) then
            v10.SlotIndicator:SetSlot(v148.Slot);
            if l_v144_0 then
                v11:Close();
            else
                v11:Update();
            end;
        end;
        if l_v144_0 then
            if v148 then
                if v148.Slot and v148.Slot == v10.SlotIndicator.Slot then
                    v10.SlotIndicator:SetSlot(nil);
                end;
                v148:Destroy();
            end;
            return;
        elseif not v148 then
            if v143.BookIndex ~= 0 then
                v0.CreateStickerTile(v146);
                return;
            else
                v12:CreateStickerTile(v146, 1);
                return;
            end;
        else
            v148:SetStickerFile(v146);
            v148:SetImageTransparency(v0.StickerFileToIconTransparency(v146));
            local l_BookIndex_3 = v146.BookIndex;
            if not v148.Slot or l_BookIndex_3 ~= v148.Slot.Index then
                local l_v146_X_0 = v146:GetX();
                local l_v146_Y_0 = v146:GetY();
                v0.MoveStickerToSlot(v146, l_v146_X_0, l_v146_Y_0);
            end;
            return;
        end;
    end;
end;
v0.UpdateStickerOld = function(v156, v157) --[[ Line: 1103 ]] --[[ Name: UpdateStickerOld ]]
    -- upvalues: v10 (ref), v3 (copy), v11 (ref), v0 (copy)
    if not v10 then
        return;
    else
        local v158 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
        local v159 = nil;
        if v157 then
            v159 = v156;
        else
            v159 = v3.GetFileFromPlayerStats(v158, v156);
            if not v159 then
                return;
            end;
        end;
        local v160 = v159.BookIndex == 0;
        if v11.Sticker and v11.Sticker:Equals(v159) then
            local v161 = v0.StickerToSlot(v159);
            if v161 then
                v0.UpdateSlotIndicator(v161);
                if v160 then
                    v11:Close();
                else
                    v11:Update();
                end;
            end;
        end;
        local v162 = v10:StickerToTile(v159);
        local v163 = nil;
        if v162 then
            v163 = v162.Slot;
        else
            for _, v165 in pairs(v10.SlotArray) do
                local l_v165_Tile_0 = v165:GetTile();
                if l_v165_Tile_0 then
                    local l_StickerFile_0 = l_v165_Tile_0.StickerFile;
                    if l_StickerFile_0 and l_StickerFile_0:Equals(v159) then
                        v162 = l_v165_Tile_0;
                        v163 = v165;
                        break;
                    end;
                end;
            end;
        end;
        if v160 then
            if v162 then
                print("destroying tile");
                if v162.Slot == v10.SlotIndicator.Slot then
                    v0.UpdateSlotIndicator(nil);
                end;
                v162:Destroy();
            end;
            return;
        elseif not v162 then
            v0.CreateStickerTile(v159);
            return;
        else
            v162:SetStickerFile(v159);
            v162:SetImageTransparency(v0.StickerFileToIconTransparency(v159));
            if v159.BookIndex ~= v163.Index then
                local l_v159_X_0 = v159:GetX();
                local l_v159_Y_0 = v159:GetY();
                v0.MoveStickerToSlot(v159, l_v159_X_0, l_v159_Y_0);
            end;
            return;
        end;
    end;
end;
v0.UpdateStickers = function(_) --[[ Line: 1213 ]] --[[ Name: UpdateStickers ]]

end;
v0.FullUpdate = function() --[[ Line: 1221 ]] --[[ Name: FullUpdate ]]
    -- upvalues: v18 (ref), v17 (ref), v0 (copy), v10 (ref), v6 (copy), v9 (ref), v11 (ref), v12 (ref)
    v18 = nil;
    v17 = nil;
    v0.UpdateInboxAlertIcon();
    v0.UpdateSlotsLabel();
    if v10 then
        local l_v10_0 = v10;
        local v172 = v0.CreateStickerGrid();
        v172.Obj.Parent = l_v10_0.Obj.Parent;
        v172.Obj.Position = UDim2.new(0, 21 * v6, 0, 0);
        l_v10_0:Destroy();
        if v9.Canvas then
            local v173 = v172.Obj.Size.Y.Offset - l_v10_0.Obj.Size.Y.Offset;
            local l_Offset_2 = v9.Canvas.CanvasSize.Y.Offset;
            v9.Canvas.CanvasSize = UDim2.new(1, 0, 0, l_Offset_2 + v173);
        end;
    end;
    if v11 then
        v11:Update();
    end;
    if v12 then
        v12:FullUpdate();
    end;
end;
v0.Open = function() --[[ Line: 1261 ]] --[[ Name: Open ]]
    -- upvalues: v9 (ref)
    if not v9 then
        return;
    else
        v9.OpenWithParent();
        return;
    end;
end;
v0.OpenToInspectSticker = function(v175) --[[ Line: 1269 ]] --[[ Name: OpenToInspectSticker ]]
    -- upvalues: v9 (ref), v12 (ref), v0 (copy), v11 (ref)
    if not v9 then
        return;
    else
        v9.OpenWithParent();
        task.spawn(function() --[[ Line: 1275 ]]
            -- upvalues: v175 (copy), v12 (ref), v0 (ref), v11 (ref)
            wait();
            if v175:IsInInbox() then
                v12:Open();
                v12:ScrollToSticker(v175);
            else
                v0.ScrollToSticker(v175);
            end;
            v11:Open();
            v11:SetSticker(v175, true);
        end);
        return;
    end;
end;
v0.ScrollToSticker = function(v176) --[[ Line: 1317 ]] --[[ Name: ScrollToSticker ]]
    -- upvalues: v10 (ref), v9 (ref)
    if not v10 then
        return;
    else
        local v177 = v10:StickerToTile(v176);
        if not v177 then
            return;
        else
            local v178 = math.clamp(v177.Obj.AbsolutePosition.Y - v9.Canvas.AbsolutePosition.Y, 0, v9.Canvas.CanvasSize.Y.Offset);
            v9.Canvas.CanvasPosition = Vector2.new(0, v178);
            return;
        end;
    end;
end;
v0.PromptRedeem = function(v179, _) --[[ Line: 1335 ]] --[[ Name: PromptRedeem ]]
    if not v179 then
        return false;
    else
        local l_RedeemPromptMessage_0 = v179:GetTypeDef().RedeemPromptMessage;
        local v182 = require(game.ReplicatedStorage.Gui.QuestionBox);
        if not v182.Ask(l_RedeemPromptMessage_0) then
            return false;
        elseif not v182.Ask("\226\154\160\239\184\143 Redeeming this will permanently remove the Voucher. Continue? \226\154\160\239\184\143") then
            return false;
        else
            require(game.ReplicatedStorage.Events).ClientCall("StickerRedeemVoucher", v179, true);
            return true;
        end;
    end;
end;
v0.PromptDiscard = function(v183, v184) --[[ Line: 1359 ]] --[[ Name: PromptDiscard ]]
    -- upvalues: v0 (copy)
    if not v183 then
        return false;
    else
        local v185 = require(game.ReplicatedStorage.Gui.QuestionBox);
        local l_v183_CosmeticType_0 = v183:GetCosmeticType();
        if l_v183_CosmeticType_0 == "Voucher" then
            if v183:GetDupeFlag() then
                if v185.Ask("This Voucher ID has already been redeemed. Discard voucher?") then
                    require(game.ReplicatedStorage.Events).ClientCall("StickerDiscard", v183, false);
                    return true;
                else
                    return false;
                end;
            else
                local v187 = require(game.ReplicatedStorage.ClientStatTools);
                local l_v183_TypeName_0 = v183:GetTypeName();
                if l_v183_TypeName_0 == "Ticket Voucher" then
                    local l_RedeemCooldown_0 = v183:GetTypeDef().RedeemCooldown;
                    local v190, v191 = v187.CheckCooldown("RedeemedTicket Voucher", l_RedeemCooldown_0);
                    if not v190 then
                        local v192 = v191 + l_RedeemCooldown_0 - workspace:GetServerTimeNow();
                        local v193 = "You must wait " .. require(game.ReplicatedStorage.TimeString)(v192) .. " to redeem another " .. l_v183_TypeName_0 .. ". Discard the voucher instead?";
                        if not v185.Ask(v193) then
                            return false;
                        elseif not v185.Ask("\226\154\160\239\184\143 You can still redeem this later. Are you sure you want to discard it? \226\154\160\239\184\143") then
                            return false;
                        elseif not v185.Ask("\226\154\160\239\184\143 Are you ABSOLUTELY sure you want to DISCARD it??? \226\154\160\239\184\143") then
                            return false;
                        else
                            require(game.ReplicatedStorage.Events).ClientCall("StickerDiscard", v183, false);
                            return true;
                        end;
                    end;
                end;
                local l_v183_TypeDef_0 = v183:GetTypeDef();
                if v187.CheckReqs(l_v183_TypeDef_0.RedeemReqs) then
                    return v0.PromptRedeem(v183, v184);
                end;
            end;
        end;
        local v195 = "Permanently discard " .. v183:GetDisplayName() .. "?";
        if not v185.Ask(v195) then
            return false;
        else
            if l_v183_CosmeticType_0 ~= "Sticker" then
                v195 = "\226\154\160\239\184\143 You are about to discard a " .. v183:GetCosmeticType() .. ". Continue? \226\154\160\239\184\143";
                if not v185.Ask(v195) then
                    return false;
                else
                    v195 = "\226\154\160\239\184\143 Are you REALLY sure you want to discard the " .. v183:GetDisplayName() .. "? \226\154\160\239\184\143";
                    if not v185.Ask(v195) then
                        return false;
                    else
                        v195 = "\226\154\160\239\184\143 Ok, well, last chance to back out. Discard " .. v183:GetDisplayName() .. "? \226\154\160\239\184\143";
                        if not v185.Ask(v195) then
                            return false;
                        end;
                    end;
                end;
            end;
            require(game.ReplicatedStorage.Events).ClientCall("StickerDiscard", v183, false);
            return true;
        end;
    end;
end;
v0.PressButtonClaimFromInbox = function(v196) --[[ Line: 1463 ]] --[[ Name: PressButtonClaimFromInbox ]]
    -- upvalues: v11 (ref)
    local v197 = require(game.ReplicatedStorage.Stickers);
    local v198 = require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
    local v199 = v197.PlayerStatsToFirstEmptyBookIndex(v198);
    if not v199 then
        require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("Your Sticker Book is full.");
        return;
    elseif not v197.MoveStickerFromInboxToBook(v198, v196, v199) then
        return;
    else
        require(game.ReplicatedStorage.Events).ClientCall("StickerClaimFromInbox", v196);
        local v200 = require(script.Parent.StickerBookMenu);
        local v201 = v200.GetInbox();
        if v201 then
            local v202 = v201:StickerToTile(v196);
            if v202 then
                v202:Destroy();
            end;
        end;
        v200.CreateStickerTile(v196);
        v200.UpdateSlotsLabel();
        if v11 then
            v11:Update();
            if v11.Sticker and v11.Sticker:Equals(v196) then
                v11:DoStickerAssignmentCalls();
            end;
        end;
        return;
    end;
end;
v0.GetInspector = function() --[[ Line: 1517 ]] --[[ Name: GetInspector ]]
    -- upvalues: v11 (ref)
    return v11;
end;
return v0;