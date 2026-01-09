local v0 = {};
local _ = require(game.ReplicatedStorage.Gui.GuiGrid);
local _ = require(game.ReplicatedStorage.Gui.GuiSlot);
local _ = require(game.ReplicatedStorage.Gui.GuiTile);
local _ = require(game.ReplicatedStorage.Gui.DragManager);
local v5 = require(game.ReplicatedStorage.Trading.Tradable);
local v6 = require(script.TradableGrid);
local v7 = require(script.TradeItemInspector);
local v8 = require(game.ReplicatedStorage.Trading);
local v9 = require(game.ReplicatedStorage.Events);
getLocalUserIdString = function() --[[ Line: 14 ]] --[[ Name: getLocalUserIdString ]]
    return (tostring(game:GetService("Players").LocalPlayer.UserId));
end;
local function _(v10, v11) --[[ Line: 21 ]] --[[ Name: assignButton ]]
    local v12 = false;
    v10.MouseButton1Click:Connect(function() --[[ Line: 23 ]]
        -- upvalues: v12 (ref), v11 (copy)
        if v12 then
            return;
        else
            v12 = true;
            v11();
            wait(0.1);
            v12 = false;
            return;
        end;
    end);
end;
local v14 = nil;
local v15 = nil;
local v16 = nil;
local v17 = nil;
local v18 = nil;
local v19 = nil;
local v20 = nil;
local v21 = nil;
local v22 = nil;
local v23 = nil;
local v24 = nil;
local v25 = nil;
v0.GetLastCompletedTradeTime = function() --[[ Line: 60 ]] --[[ Name: GetLastCompletedTradeTime ]]
    -- upvalues: v25 (ref)
    return v25;
end;
local v26 = nil;
local v27 = false;
local v28 = false;
v0.IsVisible = function() --[[ Line: 96 ]] --[[ Name: IsVisible ]]
    -- upvalues: v14 (ref)
    return v14 ~= nil;
end;
v0.Init = function(v29) --[[ Line: 102 ]] --[[ Name: Init ]]
    -- upvalues: v15 (ref), v0 (copy)
    v15 = v29:FindFirstChild("TradeLayer", true);
    v0.InitListeners();
    require(game.ReplicatedStorage.Gui.TradeRequestGui).Init(v29);
end;
v0.InitListeners = function() --[[ Line: 118 ]] --[[ Name: InitListeners ]]
    -- upvalues: v9 (copy), v0 (copy), v28 (ref)
    v9.ClientListen("TradeUpdateInfo", function(v30) --[[ Line: 119 ]]
        -- upvalues: v0 (ref)
        v0.ProcessEventInfo(v30);
    end);
    v9.ClientListen("TradeServerDeniedCall", function(v31) --[[ Line: 123 ]]
        -- upvalues: v28 (ref)
        if v31 and v31.Type == "RequestStart" then
            require(game.ReplicatedStorage.Gui.TradeRequestGui).EnablePlayerRequestButton(v31.P2);
        end;
        v28 = false;
    end);
end;
v0.WaitingForServerResponse = function() --[[ Line: 139 ]] --[[ Name: WaitingForServerResponse ]]
    -- upvalues: v28 (ref)
    return v28;
end;
v0.AddToMyOffer = function(v32, _) --[[ Line: 145 ]] --[[ Name: AddToMyOffer ]]
    -- upvalues: v0 (copy)
    return v0.SessionActionCall("TradePlayerAddItem", v32.Pack);
end;
v0.RemoveFromMyOffer = function(v34, _) --[[ Line: 213 ]] --[[ Name: RemoveFromMyOffer ]]
    -- upvalues: v0 (copy)
    return v0.SessionActionCall("TradePlayerRemoveItem", v34.Pack);
end;
local v36 = false;
v0.UpdateAddToOfferButtons = function() --[[ Line: 242 ]] --[[ Name: UpdateAddToOfferButtons ]]
    -- upvalues: v0 (copy), v27 (ref), v8 (copy)
    local v37 = v0.GetMyOffer();
    if not v27 and v37 ~= nil and #v37 < v8.MAX_OFFER_SIZE then
        v0.ShowAddToOfferButtons();
        return;
    else
        v0.HideAddToOfferButtons();
        return;
    end;
end;
v0.HideAddToOfferButtons = function() --[[ Line: 256 ]] --[[ Name: HideAddToOfferButtons ]]
    -- upvalues: v36 (ref), v22 (ref)
    if v36 then
        return;
    elseif not v22 then
        return;
    else
        v36 = true;
        v22:ForEachTile(function(v38) --[[ Line: 261 ]]
            v38.AddButton.TextLabel.Visible = false;
            v38.AddButton.ImageTransparency = 1;
        end);
        return;
    end;
end;
v0.ShowAddToOfferButtons = function() --[[ Line: 268 ]] --[[ Name: ShowAddToOfferButtons ]]
    -- upvalues: v36 (ref), v22 (ref)
    if not v36 then
        return;
    elseif not v22 then
        return;
    else
        v36 = false;
        v22:ForEachTile(function(v39) --[[ Line: 272 ]]
            v39.AddButton.TextLabel.Visible = true;
            v39.AddButton.ImageTransparency = 0;
        end);
        return;
    end;
end;
v0.UpdateRemoveFromOfferButtons = function() --[[ Line: 280 ]] --[[ Name: UpdateRemoveFromOfferButtons ]]
    -- upvalues: v27 (ref), v26 (ref), v23 (ref)
    local v40 = not v27 and v26 and v26.State == "Ongoing";
    if not v23 then
        return;
    else
        v23:ForEachTile(function(v41) --[[ Line: 286 ]]
            -- upvalues: v40 (copy)
            v41.SubButton.TextLabel.Visible = v40;
            v41.SubButton.ImageTransparency = v40 and 0 or 1;
        end);
        return;
    end;
end;
v0.StartConfirmationTimer = function() --[[ Line: 299 ]] --[[ Name: StartConfirmationTimer ]]

end;
local v42 = 0;
v0.StartAcceptTimer = function() --[[ Line: 314 ]] --[[ Name: StartAcceptTimer ]]
    -- upvalues: v17 (ref), v42 (ref)
    if not v17 then
        return;
    else
        local v43 = v42 > 0;
        v42 = 5;
        if v43 then
            return;
        else
            v17.ButtonTop.Visible = false;
            local l_CountdownLabel_0 = v17.CountdownLabel;
            l_CountdownLabel_0.Text = tostring(v42);
            l_CountdownLabel_0.Visible = true;
            task.spawn(function() --[[ Line: 333 ]]
                -- upvalues: v17 (ref), v42 (ref), l_CountdownLabel_0 (copy)
                while wait(1) and v17 do
                    v42 = v42 - 1;
                    if v42 > 0 then
                        l_CountdownLabel_0.Text = tostring(v42);
                    else
                        break;
                    end;
                end;
                if v17 and v17:FindFirstChild("ButtonTop") then
                    v17.ButtonTop.Visible = true;
                end;
                l_CountdownLabel_0.Visible = false;
            end);
            return;
        end;
    end;
end;
v0.UpdateToAcceptedStatus = function(v45, v46) --[[ Line: 363 ]] --[[ Name: UpdateToAcceptedStatus ]]
    -- upvalues: v14 (ref), v0 (copy), v27 (ref)
    local l_FirstChild_0 = v14.TradeFrame:FindFirstChild("TradeOfferBox" .. tostring(v45));
    local v48 = nil;
    local v49 = nil;
    if v46 then
        v48 = 0.4;
        v49 = 0.75;
    else
        v48 = 1;
        v49 = 1;
    end;
    l_FirstChild_0.ImageAccept.ImageTransparency = v48;
    l_FirstChild_0.ImageAccept.BackgroundTransparency = 1;
    if v45 == 1 then
        print("UpdateToAcceptedStatus ", v46);
        local l_ButtonAccept_0 = v14.TradeFrame.ButtonAccept;
        if v0.OffersAreEmpty() then
            l_ButtonAccept_0.ButtonTop.AutoButtonColor = false;
            l_ButtonAccept_0.BackgroundTransparency = 0.5;
            l_ButtonAccept_0.ButtonTop.TextLabel.TextTransparency = 0.5;
            v27 = false;
        else
            l_ButtonAccept_0.ButtonTop.AutoButtonColor = true;
            l_ButtonAccept_0.BackgroundTransparency = 0;
            l_ButtonAccept_0.ButtonTop.TextLabel.TextTransparency = 0;
            v27 = v46;
        end;
        if v27 then
            l_ButtonAccept_0.ButtonTop.TextLabel.Text = "Unaccept";
            l_ButtonAccept_0.BackgroundColor3 = Color3.fromRGB(175, 118, 26);
            l_ButtonAccept_0.ButtonTop.BackgroundColor3 = Color3.fromRGB(255, 175, 38);
        else
            l_ButtonAccept_0.ButtonTop.TextLabel.Text = "Accept";
            l_ButtonAccept_0.BackgroundColor3 = Color3.fromRGB(88, 175, 47);
            l_ButtonAccept_0.ButtonTop.BackgroundColor3 = Color3.fromRGB(109, 222, 60);
        end;
        print("tradeAccepted ", v27);
    end;
end;
v0.SetInventoryCategory = function(v51) --[[ Line: 432 ]] --[[ Name: SetInventoryCategory ]]
    -- upvalues: v22 (ref), v0 (copy)
    if not v22 then
        return false;
    elseif v22.TradableCategory == v51 then
        return false;
    else
        v22.TradableCategory = v51;
        v0.UpdateTradableInventory(v51);
        return true;
    end;
end;
v0.UpdateTradableInventory = function(v52) --[[ Line: 450 ]] --[[ Name: UpdateTradableInventory ]]
    -- upvalues: v22 (ref), v0 (copy), v23 (ref)
    if not v22 then
        return;
    elseif v52 ~= v22.TradableCategory then
        return;
    else
        local v53 = v0.AssembleInventoryTradables(v52);
        v22:UpdateTradables(v53);
        v23:AssignInventoryTiles(v22.TradableToTile);
        return;
    end;
end;
v0.UpdateOfferGrid = function(v54, v55, v56) --[[ Line: 468 ]] --[[ Name: UpdateOfferGrid ]]
    -- upvalues: v23 (ref), v0 (copy)
    local v57 = v54 == v23;
    local v58 = {};
    local v59 = {};
    local v60 = {};
    v54:ForEachTile(function(v61) --[[ Line: 478 ]]
        -- upvalues: v58 (copy)
        if v61.Tradable then
            v58[v61.Tradable.IDString] = v61;
        end;
    end);
    for _, v63 in ipairs(v55) do
        v59[v63.IDString] = true;
        if not v58[v63.IDString] then
            table.insert(v60, v63);
        end;
    end;
    for _, v65 in pairs(v58) do
        if not v59[v65.Tradable.IDString] then
            if v57 and v65.InventoryTile then
                v65.InventoryTile:SetImageTransparency(0);
                v65.InventoryTile.AddButton.Visible = true;
            end;
            v65:Destroy();
        end;
    end;
    local v66 = v54:PackEmptySlots();
    local v67 = #v60 - v66;
    if v57 then
        print("numEmptySlots " .. v66 .. " slotsNeeded " .. v67 .. " offerSize " .. tostring(#v55) .. " numSlots " .. v54.NumSlots);
    end;
    if v67 ~= 0 then
        v54:ResizeToSlotCount(v54.NumSlots + v67);
    end;
    for _, v69 in ipairs(v60) do
        local v70 = v54:AddTradable(v69);
        v70:Pop();
        if v57 then
            local v71 = v56[v69.IDString];
            v70.InventoryTile = v71;
            v71:SetImageTransparency(0.5);
            v71.AddButton.Visible = false;
        end;
    end;
    if v57 then
        v0.UpdateAddToOfferButtons();
    end;
end;
v0.SessionActionCall = function(v72, ...) --[[ Line: 554 ]] --[[ Name: SessionActionCall ]]
    -- upvalues: v28 (ref), v26 (ref), v9 (copy)
    if v28 then
        return false;
    elseif not v26 or not v26.SessionID then
        return false;
    elseif v26.State == "Canceled" or v26.State == "Completed" then
        return false;
    else
        v28 = true;
        v9.ClientCall(v72, v26.SessionID, ...);
        return true;
    end;
end;
v0.UpdateTheirOfferGrid = function(_) --[[ Line: 578 ]] --[[ Name: UpdateTheirOfferGrid ]]

end;
v0.AssignTileToInspector = function(v74) --[[ Line: 584 ]] --[[ Name: AssignTileToInspector ]]
    if not v74.Tradable then
        return;
    else
        return;
    end;
end;
v0.AssembleInventoryTradables = function(v75) --[[ Line: 594 ]] --[[ Name: AssembleInventoryTradables ]]
    -- upvalues: v5 (copy)
    local v76 = v5.Categories[v75];
    if not v76 then
        return nil;
    else
        local v77 = require(game.ReplicatedStorage.ClientStatCache):Get();
        if not v77 then
            return nil;
        else
            return v76.AssembleTradableInventory(getLocalUserIdString(), v77, true);
        end;
    end;
end;
v0.GetOffers = function() --[[ Line: 614 ]] --[[ Name: GetOffers ]]
    -- upvalues: v26 (ref)
    if not v26 then
        return nil, nil;
    else
        local v78 = getLocalUserIdString();
        local v79 = nil;
        local v80 = nil;
        for v81, v82 in pairs(v26.Offers) do
            if v81 == v78 then
                v79 = v82;
            else
                v80 = v82;
            end;
        end;
        return v79, v80;
    end;
end;
v0.GetMyOffer = function() --[[ Line: 634 ]] --[[ Name: GetMyOffer ]]
    -- upvalues: v0 (copy)
    local v83, _ = v0.GetOffers();
    return v83;
end;
v0.GetTheirOffer = function() --[[ Line: 639 ]] --[[ Name: GetTheirOffer ]]
    -- upvalues: v0 (copy)
    local _, v86 = v0.GetOffers();
    return v86;
end;
v0.OffersAreEmpty = function() --[[ Line: 645 ]] --[[ Name: OffersAreEmpty ]]
    -- upvalues: v0 (copy)
    local v87, v88 = v0.GetOffers();
    local v89 = false;
    if #v87 <= 0 then
        v89 = #v88 <= 0;
    end;
    return v89;
end;
v0.AttemptCancel = function() --[[ Line: 653 ]] --[[ Name: AttemptCancel ]]
    -- upvalues: v26 (ref), v9 (copy)
    if not v26 or not v26.SessionID then
        return false;
    else
        v9.ClientCall("TradePlayerCancel", v26.SessionID);
        return true;
    end;
end;
v0.Show = function(v90, v91) --[[ Line: 674 ]] --[[ Name: Show ]]
    -- upvalues: v14 (ref), v16 (ref), v7 (copy), v17 (ref), v0 (copy), v22 (ref), v6 (copy), v23 (ref), v24 (ref), v27 (ref), v28 (ref), v26 (ref), v9 (copy), v18 (ref), v15 (ref)
    if v14 then
        return;
    else
        if not v91 then
            local v92 = require(game.ReplicatedStorage.CameraTools);
            v92.DisablePlayerMovement();
            v92.EnableBlur("TradeGui");
        end;
        require(game.ReplicatedStorage.Gui.TradeRequestGui).HideOutgoingRequestList();
        v14 = script.TradeAnchorFrame:Clone();
        v16 = v7.new(v14.ItemInspector);
        v17 = v14.TradeFrame.ButtonAccept;
        local v93 = require(game.ReplicatedStorage.ScreenInfo);
        if v93.IsMobile() then
            local l_ScreenScaler_0 = v14.ScreenScaler;
            l_ScreenScaler_0.Scale = l_ScreenScaler_0.Scale * 0.9;
        end;
        v93.ResizeGui(v14);
        v14.TradeFrame.TextProcessing.Visible = false;
        v14.TradeFrame.ButtonCancel.Visible = true;
        v14.TradeFrame.ButtonAccept.Visible = true;
        local v95 = (v90.Name or "Tester2353463463456345634534534534") .. "'s Offer";
        local v96 = {
            v14:FindFirstChild("TheirOfferLabel", true), 
            v14:FindFirstChild("TheirOfferShadowLabel", true)
        };
        for _, v98 in ipairs(v96) do
            v98.Text = v95;
        end;
        local v99 = v0.AssembleInventoryTradables("Sticker");
        v22 = v6.new(v99, 6, 24, true, false, nil, 55);
        v22.TradableCategory = "Sticker";
        local l_ScrollingFrame_0 = v14.TradeInventory.InventoryFrame.ScrollingFrame;
        v22:SetScrollingFrameWrapper(l_ScrollingFrame_0);
        local v101, v102 = v0.GetOffers();
        v23 = v6.new(v101 or {}, 4, 16, false, true, nil, 60);
        local l_ScrollingFrame_1 = v14.TradeFrame.TradeOfferBox1.ScrollingFrame;
        v23:SetScrollingFrameWrapper(l_ScrollingFrame_1);
        v24 = v6.new(v102 or {}, 4, 9, false, false, nil, 60);
        local l_ScrollingFrame_2 = v14.TradeFrame.TradeOfferBox2.ScrollingFrame;
        v24:SetScrollingFrameWrapper(l_ScrollingFrame_2);
        v0.UpdateToAcceptedStatus(1, false);
        v0.UpdateToAcceptedStatus(2, false);
        v27 = false;
        local l_ButtonTop_0 = v14.TradeFrame.ButtonAccept.ButtonTop;
        local function v109() --[[ Line: 802 ]]
            -- upvalues: v28 (ref), v26 (ref), v27 (ref), v0 (ref), v9 (ref)
            print("click accept/unaccept 1");
            if v28 then
                return;
            elseif not v26 or not v26.SessionID then
                return;
            else
                local v106 = not v27;
                local v107 = v0.OffersAreEmpty();
                if v106 and v107 then
                    return;
                else
                    v0.UpdateToAcceptedStatus(1, v106);
                    v28 = true;
                    if v106 then
                        print("click accept");
                        local l_Offers_0 = v26.Offers;
                        print("AcceptedOffers");
                        print(l_Offers_0);
                        v9.ClientCall("TradePlayerAccept", v26.SessionID, l_Offers_0);
                        return;
                    else
                        print("click unaccept");
                        v9.ClientCall("TradePlayerUnaccept", v26.SessionID);
                        return;
                    end;
                end;
            end;
        end;
        local v110 = false;
        local l_v109_0 = v109 --[[ copy: 13 -> 22 ]];
        do
            local l_v110_0 = v110;
            l_ButtonTop_0.MouseButton1Click:Connect(function() --[[ Line: 23 ]]
                -- upvalues: l_v110_0 (ref), l_v109_0 (copy)
                if l_v110_0 then
                    return;
                else
                    l_v110_0 = true;
                    l_v109_0();
                    wait(0.1);
                    l_v110_0 = false;
                    return;
                end;
            end);
        end;
        v18 = v14.TradeFrame.ButtonCancel;
        l_ButtonTop_0 = v18.ButtonTop;
        v109 = function() --[[ Line: 843 ]]
            -- upvalues: v0 (ref)
            v0.AttemptCancel();
        end;
        v110 = false;
        local l_v109_1 = v109 --[[ copy: 13 -> 23 ]];
        do
            local l_v110_1 = v110;
            l_ButtonTop_0.MouseButton1Click:Connect(function() --[[ Line: 23 ]]
                -- upvalues: l_v110_1 (ref), l_v109_1 (copy)
                if l_v110_1 then
                    return;
                else
                    l_v110_1 = true;
                    l_v109_1();
                    wait(0.1);
                    l_v110_1 = false;
                    return;
                end;
            end);
        end;
        for _, v116 in ipairs({
            "Sticker", 
            "Beequip"
        }) do
            local l_ButtonTop_1 = v14.TradeInventory.ButtonsBar:FindFirstChild("Button" .. v116 .. "s").ButtonTop;
            local function v118() --[[ Line: 857 ]]
                -- upvalues: v0 (ref), v116 (copy)
                v0.SetInventoryCategory(v116);
            end;
            local v119 = false;
            do
                local l_v119_0 = v119;
                l_ButtonTop_1.MouseButton1Click:Connect(function() --[[ Line: 23 ]]
                    -- upvalues: l_v119_0 (ref), v118 (copy)
                    if l_v119_0 then
                        return;
                    else
                        l_v119_0 = true;
                        v118();
                        wait(0.1);
                        l_v119_0 = false;
                        return;
                    end;
                end);
            end;
        end;
        v14.Parent = v15;
        for _, v122 in ipairs(v96) do
            v122.TextScaled = not v122.TextFits;
        end;
        print("shown gui");
        v109 = require(game.ReplicatedStorage.Gui.GamepadUtil);
        if v109.UseGamepadUI() then
            v109.DisableYMenuSelect();
            v109.EnableCursor(v14);
        end;
        if game:GetService("UserInputService").GamepadEnabled then
            game:GetService("ContextActionService"):BindAction("TradeGamepadClose", function(_, v124, _) --[[ Line: 887 ]]
                -- upvalues: v14 (ref), v0 (ref)
                if v124 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass;
                elseif not v14 then
                    return Enum.ContextActionResult.Pass;
                elseif not require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Cancel trade?") then
                    v0.AttemptCancel();
                    return;
                else
                    return;
                end;
            end, false, Enum.KeyCode.ButtonB);
        end;
        return;
    end;
end;
v0.Hide = function(_) --[[ Line: 906 ]] --[[ Name: Hide ]]
    -- upvalues: v14 (ref), v16 (ref), v17 (ref), v18 (ref), v19 (ref), v20 (ref), v21 (ref), v22 (ref), v23 (ref), v24 (ref), v26 (ref)
    if not v14 then
        return;
    else
        v14:Destroy();
        v14 = nil;
        v16 = nil;
        v17 = nil;
        v18 = nil;
        v19 = nil;
        v20 = nil;
        v21 = nil;
        v22 = nil;
        v23 = nil;
        v24 = nil;
        v26 = nil;
        local v127 = require(game.ReplicatedStorage.Gui.GamepadUtil);
        if v127.UseGamepadUI() then
            v127.EnableYMenuSelect();
            v127.DisableCursor();
        end;
        game:GetService("ContextActionService"):UnbindAction("TradeGamepadClose");
        local v128 = require(game.ReplicatedStorage.CameraTools);
        v128.EnablePlayerMovement();
        v128.DisableBlur("TradeGui");
        return;
    end;
end;
v0.GetItemInspector = function() --[[ Line: 953 ]] --[[ Name: GetItemInspector ]]
    -- upvalues: v16 (ref)
    return v16;
end;
v0.InitTrade = function(v129) --[[ Line: 957 ]] --[[ Name: InitTrade ]]
    -- upvalues: v26 (ref), v0 (copy), v28 (ref)
    local v130 = false;
    if v26 ~= nil then
        v130 = true;
        v0.Hide(v130);
    end;
    local l_Players_0 = game:GetService("Players");
    local v132 = getLocalUserIdString();
    local v133 = if v132 == v129.Host then v129.Player2 else v129.Host;
    local l_l_Players_0_PlayerByUserId_0 = l_Players_0:GetPlayerByUserId((tonumber(v133)));
    if not l_l_Players_0_PlayerByUserId_0 then
        v28 = false;
        return false;
    else
        v26 = {
            SessionID = v129.SessionID, 
            Host = v129.Host, 
            Player2 = v129.Player2, 
            MyUserId = getLocalUserIdString, 
            OtherUserId = v133, 
            State = "Ongoing", 
            TraderPermissions = v129.TraderPermissions, 
            Offers = {
                [v129.Host] = {}, 
                [v129.Player2] = {}
            }, 
            Accepts = {
                [v129.Host] = false, 
                [v129.Player2] = false
            }
        };
        print("my userID ", v132);
        print("their userID ", v26.OtherUserId);
        v0.Show(l_l_Players_0_PlayerByUserId_0 or {}, v130);
        v0.ProcessEventInfo(v129);
        if l_l_Players_0_PlayerByUserId_0 then
            require(game.ReplicatedStorage.Gui.TradeRequestGui).RemoveIncomingRequest(l_l_Players_0_PlayerByUserId_0);
        end;
        return true;
    end;
end;
v0.CanAddCubBuddyToOffer = function() --[[ Line: 1029 ]] --[[ Name: CanAddCubBuddyToOffer ]]
    -- upvalues: v26 (ref)
    if not v26 then
        return false;
    else
        local v135 = v26.TraderPermissions[v26.OtherUserId];
        if not v135 then
            return false;
        else
            return v135.HasCubBuddy;
        end;
    end;
end;
v0.CanAddBeequipsToOffer = function() --[[ Line: 1042 ]] --[[ Name: CanAddBeequipsToOffer ]]
    -- upvalues: v26 (ref)
    if not v26 then
        return false;
    else
        local v136 = v26.TraderPermissions[v26.OtherUserId];
        if not v136 then
            return false;
        else
            return v136.HasBeequipCase;
        end;
    end;
end;
v0.OtherPlayerCanReceiveTradable = function(v137) --[[ Line: 1056 ]] --[[ Name: OtherPlayerCanReceiveTradable ]]
    -- upvalues: v26 (ref), v0 (copy)
    if not v26 then
        return false, "Error: No trade session";
    elseif v137:IsCubSkin() then
        return v0.CanAddCubBuddyToOffer(), "The other player does not have a Cub Buddy, so they can't receive Cub Skins.";
    elseif v137:IsBeequip() and not game.Workspace.GlobalSettings.BeequipTradingEnabled.Value then
        return false, "Beequip Trading has been disabled as I respond to error reports.";
    else
        return true;
    end;
end;
v0.UpdateResolveTimer = function(v138) --[[ Line: 1079 ]] --[[ Name: UpdateResolveTimer ]]
    -- upvalues: v14 (ref), v26 (ref)
    print("endOsTime ", v138);
    if not v14 then
        return;
    elseif not v26 then
        return;
    else
        local l_ResolveCountdown_0 = v14.TradeFrame.ResolveCountdown;
        if not v138 then
            v26.ResolveTimer = nil;
            l_ResolveCountdown_0.Visible = false;
            return;
        else
            local l_ResolveTimer_0 = v26.ResolveTimer;
            v26.ResolveTimer = v138;
            if l_ResolveTimer_0 ~= nil then
                return;
            else
                l_ResolveCountdown_0.Visible = false;
                task.spawn(function() --[[ Line: 1104 ]]
                    -- upvalues: v14 (ref), v26 (ref), l_ResolveCountdown_0 (copy)
                    print("client start resolve timer");
                    while true do
                        if v14 == nil or v26 == nil then
                            return;
                        else
                            if v26.ResolveTimer then
                                local v141 = require(game.ReplicatedStorage.OsTime)();
                                local v142 = math.floor(v26.ResolveTimer - v141);
                                print("client time until resolve ", v142);
                                if v142 > 0 then
                                    l_ResolveCountdown_0.Text = tostring(v142);
                                    l_ResolveCountdown_0.Visible = true;
                                    wait(1);
                                    continue;
                                end;
                            end;
                            v26.ResolveTimer = nil;
                            l_ResolveCountdown_0.Visible = false;
                            return;
                        end;
                    end;
                end);
                return;
            end;
        end;
    end;
end;
v0.ProcessEventInfo = function(v143) --[[ Line: 1141 ]] --[[ Name: ProcessEventInfo ]]
    -- upvalues: v28 (ref), v26 (ref), v0 (copy), v5 (copy), v23 (ref), v22 (ref), v24 (ref), v27 (ref)
    print("ProcessEventInfo ", v143);
    v28 = false;
    if not v26 or v26.SessionID ~= v143.SessionID then
        if v26 and v26.SessionID ~= v143.SessionID then
            warn("TradeGui trying to process eventInfo for different session", debug.traceback());
        end;
        local _ = v0.InitTrade(v143);
        return;
    else
        local v145 = getLocalUserIdString();
        local l_OtherUserId_0 = v26.OtherUserId;
        print("myID " .. v145 .. " theirUserID " .. l_OtherUserId_0);
        for v147, v148 in pairs(v143.Offers) do
            local v149 = {};
            for _, v151 in ipairs(v148) do
                table.insert(v149, (v5.new(v147, v151, true, true)));
            end;
            v143.Offers[v147] = v149;
        end;
        v0.UpdateResolveTimer(v143.ResolveTimer);
        if v143.TraderPermissions then
            v26.TraderPermissions = v143.TraderPermissions;
        end;
        local l_State_0 = v26.State;
        local l_State_1 = v143.State;
        print("trade EVENT STATE: ", l_State_1);
        if l_State_1 ~= l_State_0 then
            v26.State = l_State_1;
            if l_State_1 ~= "Resolving" then
                local v154 = tonumber(l_OtherUserId_0);
                local l_PlayerByUserId_0 = game:GetService("Players"):GetPlayerByUserId(v154);
                if l_PlayerByUserId_0 then
                    require(game.ReplicatedStorage.Gui.TradeRequestGui).EnablePlayerRequestButton(l_PlayerByUserId_0);
                end;
            end;
            if l_State_1 == "Canceled" then
                v0.ProcessCanceled();
                return;
            elseif l_State_1 == "Completed" then
                v0.ProcessCompleted();
                return;
            elseif l_State_1 == "Resolving" then
                v0.ProcessResolving();
            end;
        end;
        v23:UpdateTradables(v143.Offers[v145], v22.TradableToTile, true);
        if v24:UpdateTradables(v143.Offers[l_OtherUserId_0]) then
            v0.StartAcceptTimer();
        end;
        v26.Offers = v143.Offers;
        if not v26.Accepts then
            v26.Accepts = {};
        end;
        for v156, v157 in pairs(v143.Accepts) do
            local v158 = v26.Accepts[v156];
            if v158 == nil or v158 ~= v157 then
                v26.Accepts[v156] = v157;
                local v159 = v156 == v145 and 1 or 2;
                if v159 == 1 then
                    print("server tells me I accepted: ", v157);
                end;
                v0.UpdateToAcceptedStatus(v159, v157);
            end;
        end;
        v0.UpdateAddToOfferButtons();
        v0.UpdateRemoveFromOfferButtons();
        v0.UpdateToAcceptedStatus(1, v26.Accepts[v145] or v27);
        return;
    end;
end;
v0.ProcessCanceled = function() --[[ Line: 1318 ]] --[[ Name: ProcessCanceled ]]
    -- upvalues: v0 (copy), v26 (ref)
    v0.Hide();
    v26 = nil;
    require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("The trade was canceled");
end;
v0.ProcessCompleted = function() --[[ Line: 1331 ]] --[[ Name: ProcessCompleted ]]
    -- upvalues: v0 (copy), v26 (ref), v25 (ref)
    v0.Hide();
    v26 = nil;
    require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("Trade completed!");
    v25 = os.time();
end;
v0.ProcessResolving = function() --[[ Line: 1345 ]] --[[ Name: ProcessResolving ]]
    -- upvalues: v28 (ref), v14 (ref)
    v28 = true;
    v14.TradeFrame.TextProcessing.Visible = true;
    v14.TradeFrame.ButtonAccept.Visible = false;
end;
return v0;