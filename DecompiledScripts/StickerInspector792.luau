local v0 = {};
v0.__index = v0;
local _ = require(game.ReplicatedStorage.Stickers.StickerTypes);
local l_TweenService_0 = game:GetService("TweenService");
local function _() --[[ Line: 28 ]] --[[ Name: getStats ]]
    return require(game.ReplicatedStorage.ClientStatCache):Get();
end;
local v4 = {
    Book = {
        ShowSources = false, 
        ShowFlavor = true, 
        ShowButtons = true
    }, 
    Index = {
        ShowSources = true, 
        ShowFlavor = true, 
        ShowButtons = false
    }
};
v0.new = function(v5) --[[ Line: 52 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v4 (copy)
    local v6 = {
        IsOpen = true, 
        Sticker = nil, 
        Mode = v5.Mode or "Book", 
        PosOpen = v5.PosOpen, 
        PosClosed = v5.PosClosed, 
        Grids = {}, 
        Obj = script.StickerInspector:Clone()
    };
    local v7 = require(game.ReplicatedStorage.ScreenInfo);
    v7.ResizeGui(v6.Obj);
    setmetatable(v6, v0);
    v6.InfoBox = require(script.Parent.StickerInfoBox).new(v4[v6.Mode]);
    v6.InfoBox.Obj.Parent = v6.Obj;
    v7.ResizeGui(v6.InfoBox.Obj);
    v6.InfoBox.ScreenInfoResized = true;
    v6:RegisterButtonListeners();
    return v6;
end;
v0.SetMode = function(v8, v9) --[[ Line: 84 ]] --[[ Name: SetMode ]]
    -- upvalues: v4 (copy)
    if v9 == v8.Mode then
        return;
    else
        v8:Close();
        v8.Mode = v9;
        v8.InfoBox:UpdateParams(v4[v9]);
        return;
    end;
end;
local function _(v10, v11) --[[ Line: 97 ]] --[[ Name: setButtonTransparency ]]
    if v11 >= 1 then
        v10.Visible = false;
        return;
    else
        v10.ButtonTop.BackgroundTransparency = v11;
        v10.BackgroundTransparency = v11;
        v10.ButtonTop.TextLabel.TextTransparency = v11;
        v10.ButtonTop.AutoButtonColor = v11 <= 0;
        v10.Visible = true;
        return;
    end;
end;
v0.HighlightSticker = function(_, _) --[[ Line: 111 ]] --[[ Name: HighlightSticker ]]

end;
v0.Open = function(v15) --[[ Line: 120 ]] --[[ Name: Open ]]
    -- upvalues: l_TweenService_0 (copy)
    if v15.IsOpen then
        return;
    else
        v15.IsOpen = true;
        if v15.SlotIndicator then
            v15.SlotIndicator.ImageTransparency = 0;
        end;
        v15.Obj.Visible = true;
        local l_StickerLabel_0 = v15.InfoBox.StickerLabel;
        l_StickerLabel_0.Rotation = -7;
        local v17 = TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true);
        local v18 = l_TweenService_0:Create(l_StickerLabel_0, v17, {
            Rotation = 4
        });
        v18:Play();
        v15.RotateTween = v18;
        if not v15.PosOpen then
            return;
        else
            if v15.ToggleOpenTween then
                v15.ToggleOpenTween:Pause();
                v15.ToggleOpenTween = nil;
            end;
            local v19 = TweenInfo.new(0.4, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false, 0);
            local v20 = {
                Position = v15.PosOpen
            };
            local v21 = l_TweenService_0:Create(v15.Obj, v19, v20);
            v21:Play();
            v21.Completed:Connect(function(v22) --[[ Line: 173 ]]
                -- upvalues: v15 (copy), v21 (copy)
                if v22 == Enum.PlaybackState.Completed and v15.ToggleOpenTween == v21 then
                    v15.ToggleOpenTween = nil;
                end;
            end);
            v15.ToggleOpenTween = v21;
            return;
        end;
    end;
end;
v0.ToggleOpen = function(v23) --[[ Line: 185 ]] --[[ Name: ToggleOpen ]]
    if v23.IsOpen then
        v23:Close();
        return;
    else
        v23:Open();
        return;
    end;
end;
v0.Close = function(v24) --[[ Line: 193 ]] --[[ Name: Close ]]
    if not v24.IsOpen then
        return;
    else
        v24.IsOpen = false;
        if v24.SlotIndicator then
            v24.SlotIndicator:Hide();
        end;
        if not v24.PosClosed then
            v24:Hide();
            return;
        else
            if v24.ToggleOpenTween then
                v24.ToggleOpenTween:Pause();
                v24.ToggleOpenTween = nil;
            end;
            local v25 = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0);
            local v26 = {
                Position = v24.PosClosed
            };
            local v27 = game:GetService("TweenService"):Create(v24.Obj, v25, v26);
            v27:Play();
            v27.Completed:Connect(function(v28) --[[ Line: 235 ]]
                -- upvalues: v24 (copy), v27 (copy)
                if v28 == Enum.PlaybackState.Completed then
                    v24:Hide();
                    if v24.ToggleOpenTween == v27 then
                        v24.ToggleOpenTween = nil;
                    end;
                end;
            end);
            v24.ToggleOpenTween = v27;
            return;
        end;
    end;
end;
v0.Hide = function(v29) --[[ Line: 250 ]] --[[ Name: Hide ]]
    if v29.RotateTween then
        v29.RotateTween:Cancel();
        v29.RotateTween = nil;
    end;
    v29.Obj.Visible = false;
end;
v0.RegisterButtonListeners = function(v30) --[[ Line: 263 ]] --[[ Name: RegisterButtonListeners ]]
    local function _(v31, v32) --[[ Line: 265 ]] --[[ Name: assignButton ]]
        local v33 = false;
        v31.MouseButton1Click:Connect(function() --[[ Line: 267 ]]
            -- upvalues: v33 (ref), v32 (copy)
            if v33 then
                return;
            else
                v33 = true;
                v32();
                wait(0.1);
                v33 = false;
                return;
            end;
        end);
    end;
    local l_ButtonTop_0 = v30.InfoBox.ButtonPeel.ButtonTop;
    local function v37() --[[ Line: 276 ]]
        -- upvalues: v30 (copy)
        if v30.Mode == "Index" then
            return;
        else
            local l_Sticker_0 = v30.Sticker;
            if not l_Sticker_0 then
                return;
            elseif l_Sticker_0.BookIndex == 0 then
                require(script.Parent.StickerBookMenu).PressButtonClaimFromInbox(l_Sticker_0);
                return;
            elseif not l_Sticker_0:IsPlaced() then
                return;
            else
                l_Sticker_0:ClearCanvasPos();
                v30:Update();
                require(game.ReplicatedStorage.Events).ClientCall("StickerPeel", l_Sticker_0);
                l_Sticker_0.CanvasID = 0;
                l_Sticker_0:SetX(0);
                l_Sticker_0:SetY(0);
                require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).UpdateSticker(l_Sticker_0);
                return;
            end;
        end;
    end;
    local v38 = false;
    local l_v37_0 = v37 --[[ copy: 3 -> 6 ]];
    do
        local l_v38_0 = v38;
        l_ButtonTop_0.MouseButton1Click:Connect(function() --[[ Line: 267 ]]
            -- upvalues: l_v38_0 (ref), l_v37_0 (copy)
            if l_v38_0 then
                return;
            else
                l_v38_0 = true;
                l_v37_0();
                wait(0.1);
                l_v38_0 = false;
                return;
            end;
        end);
    end;
    l_ButtonTop_0 = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu);
    v37 = v30.InfoBox.ButtonDiscard.ButtonTop;
    v38 = function() --[[ Line: 325 ]]
        -- upvalues: v30 (copy), l_ButtonTop_0 (copy)
        if v30.Mode == "Index" then
            return;
        else
            if l_ButtonTop_0.PromptDiscard(v30.Sticker) then
                v30:Close();
                v30.Sticker = nil;
            end;
            return;
        end;
    end;
    local v41 = false;
    local l_v38_1 = v38 --[[ copy: 4 -> 7 ]];
    do
        local l_v41_0 = v41;
        v37.MouseButton1Click:Connect(function() --[[ Line: 267 ]]
            -- upvalues: l_v41_0 (ref), l_v38_1 (copy)
            if l_v41_0 then
                return;
            else
                l_v41_0 = true;
                l_v38_1();
                wait(0.1);
                l_v41_0 = false;
                return;
            end;
        end);
    end;
    v37 = v30.Obj.TitleBar.CloseBar;
    v38 = function() --[[ Line: 339 ]]
        -- upvalues: v30 (copy)
        v30:Close();
    end;
    v41 = false;
    v37.MouseButton1Click:Connect(function() --[[ Line: 267 ]]
        -- upvalues: v41 (ref), v38 (copy)
        if v41 then
            return;
        else
            v41 = true;
            v38();
            wait(0.1);
            v41 = false;
            return;
        end;
    end);
end;
v0.SetSticker = function(v44, v45) --[[ Line: 345 ]] --[[ Name: SetSticker ]]
    print(v45:ToString());
    if v44.Sticker == v45 then
        return false;
    else
        v44.Sticker = v45;
        local v46 = TweenInfo.new(0.4, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false, 0);
        v44.Obj.Rotation = -30;
        local v47 = {
            Rotation = 4
        };
        local v48 = game:GetService("TweenService"):Create(v44.Obj, v46, v47);
        v48:Play();
        v48.Completed:Connect(function(v49) --[[ Line: 373 ]]
            -- upvalues: v44 (copy), v48 (copy)
            if v49 == Enum.PlaybackState.Completed then
                v44.Visible = false;
                if v44.ToggleOpenTween == v48 then
                    v44.ToggleOpenTween = nil;
                end;
            end;
        end);
        v44:Update();
        if v44.OnAssigns then
            for _, v51 in pairs(v44.OnAssigns) do
                v51(v45);
            end;
        end;
        return;
    end;
end;
local v52 = {
    Peel = {
        Color3.fromRGB(255, 157, 20), 
        Color3.fromRGB(166, 100, 13)
    }, 
    Claim = {
        Color3.fromRGB(32, 223, 29), 
        Color3.fromRGB(52, 180, 32)
    }, 
    Discard = {
        Color3.fromRGB(227, 72, 52), 
        Color3.fromRGB(156, 55, 37)
    }
};
v0.Update = function(v53) --[[ Line: 412 ]] --[[ Name: Update ]]
    -- upvalues: v52 (copy)
    local l_Sticker_1 = v53.Sticker;
    if not l_Sticker_1 then
        return;
    else
        local l_l_Sticker_1_TypeDef_0 = l_Sticker_1:GetTypeDef();
        v53.Obj.TitleBar.TextName.Text = l_l_Sticker_1_TypeDef_0.Name;
        v53.InfoBox:UpdateToType(l_l_Sticker_1_TypeDef_0);
        if v53.InfoBox.ShowButtons then
            v53.InfoBox.Obj.BoxButtons.Visible = true;
            local l_BookIndex_0 = l_Sticker_1.BookIndex;
            local l_ButtonPeel_0 = v53.InfoBox.ButtonPeel;
            if l_BookIndex_0 > 0 then
                l_ButtonPeel_0.ButtonTop.TextLabel.Text = "Peel";
                l_ButtonPeel_0.ButtonTop.BackgroundColor3 = v52.Peel[1];
                l_ButtonPeel_0.BackgroundColor3 = v52.Peel[2];
                if l_Sticker_1:IsPlaced() then
                    l_ButtonPeel_0.ButtonTop.BackgroundTransparency = 0;
                    l_ButtonPeel_0.BackgroundTransparency = 0;
                    l_ButtonPeel_0.ButtonTop.TextLabel.TextTransparency = 0;
                    l_ButtonPeel_0.ButtonTop.AutoButtonColor = true;
                    l_ButtonPeel_0.Visible = true;
                else
                    l_ButtonPeel_0.ButtonTop.BackgroundTransparency = 0.8;
                    l_ButtonPeel_0.BackgroundTransparency = 0.8;
                    l_ButtonPeel_0.ButtonTop.TextLabel.TextTransparency = 0.8;
                    l_ButtonPeel_0.ButtonTop.AutoButtonColor = false;
                    l_ButtonPeel_0.Visible = true;
                end;
            else
                l_ButtonPeel_0.ButtonTop.TextLabel.Text = "Claim";
                l_ButtonPeel_0.ButtonTop.BackgroundColor3 = v52.Claim[1];
                l_ButtonPeel_0.BackgroundColor3 = v52.Claim[2];
                l_ButtonPeel_0.ButtonTop.BackgroundTransparency = 0;
                l_ButtonPeel_0.BackgroundTransparency = 0;
                l_ButtonPeel_0.ButtonTop.TextLabel.TextTransparency = 0;
                l_ButtonPeel_0.ButtonTop.AutoButtonColor = true;
                l_ButtonPeel_0.Visible = true;
            end;
            local l_RedeemReqs_0 = l_Sticker_1:GetTypeDef().RedeemReqs;
            local v59 = true;
            if l_RedeemReqs_0 and not l_Sticker_1:GetDupeFlag() then
                v59 = not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(l_RedeemReqs_0);
            end;
            local l_ButtonDiscard_0 = v53.InfoBox.ButtonDiscard;
            if v59 then
                l_ButtonDiscard_0.ButtonTop.TextLabel.Text = "Discard";
                l_ButtonDiscard_0.ButtonTop.BackgroundColor3 = v52.Discard[1];
                l_ButtonDiscard_0.BackgroundColor3 = v52.Discard[2];
                return;
            else
                l_ButtonDiscard_0.ButtonTop.TextLabel.Text = "Redeem";
                l_ButtonDiscard_0.ButtonTop.BackgroundColor3 = v52.Claim[1];
                l_ButtonDiscard_0.BackgroundColor3 = v52.Claim[2];
                return;
            end;
        else
            v53.InfoBox.Obj.BoxButtons.Visible = false;
            return;
        end;
    end;
end;
v0.DoOnAssignSticker = function(v61, v62) --[[ Line: 506 ]] --[[ Name: DoOnAssignSticker ]]
    if v61.OnAssigns == nil then
        v61.OnAssigns = {
            v62
        };
        return;
    else
        table.insert(v61.OnAssigns, v62);
        return;
    end;
end;
v0.DoStickerAssignmentCalls = function(v63) --[[ Line: 518 ]] --[[ Name: DoStickerAssignmentCalls ]]
    if v63.OnAssigns then
        for _, v65 in pairs(v63.OnAssigns) do
            v65(v63.Sticker);
        end;
    end;
end;
return v0;