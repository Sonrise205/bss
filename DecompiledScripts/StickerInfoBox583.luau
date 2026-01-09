local v0 = {};
v0.__index = v0;
v0.new = function(v1) --[[ Line: 7 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    if not v1 then
        v1 = {};
    end;
    local v2 = {
        Obj = v1.Obj or script.StickerInfoBox:Clone(), 
        ShowSources = v1.ShowSources, 
        ShowButtons = v1.ShowButtons, 
        ShowFlavor = v1.ShowFlavor, 
        ScreenInfoResized = nil
    };
    setmetatable(v2, v0);
    v2.ButtonPeel = v2.Obj.BoxButtons.ButtonPeel;
    v2.ButtonDiscard = v2.Obj.BoxButtons.ButtonDiscard;
    v2.StickerLabel = v2.Obj.BoxGenInfo.BoxIcon.Icon;
    return v2;
end;
v0.UpdateParams = function(v3, v4) --[[ Line: 28 ]] --[[ Name: UpdateParams ]]
    v3.ShowSources = v4.ShowSources;
    v3.ShowButtons = v4.ShowButtons;
    v3.ShowFlavor = v4.ShowFlavor;
    v3.Obj.BoxSources.Visible = v3.ShowSources;
    v3.Obj.BoxButtons.Visible = v3.ShowButtons;
    v3.Obj.TextFlavor.Visible = v3.ShowFlavor;
end;
v0.SetSticker = function(v5, v6, _) --[[ Line: 39 ]] --[[ Name: SetSticker ]]
    v5:UpdateToType(v6:GetTypeDef());
end;
v0.UpdateToType = function(v8, v9, _) --[[ Line: 46 ]] --[[ Name: UpdateToType ]]
    local l_Obj_0 = v8.Obj;
    local l_BoxGenInfo_0 = l_Obj_0.BoxGenInfo;
    l_BoxGenInfo_0.BoxIcon.Icon.Image = v9.Image;
    l_BoxGenInfo_0.BoxCategory.TextLabel.Text = v9.CosmeticType;
    local v13 = require(game.ReplicatedStorage.CosmeticTypes);
    l_BoxGenInfo_0.BoxCategory.IconLabel.Image = v13.Get(v9.CosmeticType).Icon;
    l_BoxGenInfo_0.BoxTags.ProtoTagBeesmas.Visible = v9.Beesmas;
    l_BoxGenInfo_0.BoxTags.ProtoTagLimited.Visible = v9.Limited;
    if v8.ShowFlavor then
        l_Obj_0.TextFlavor.TextScaled = false;
        l_Obj_0.TextFlavor.Text = "\"" .. v9.Description .. "\"";
        l_Obj_0.TextFlavor.Visible = true;
        l_Obj_0.TextFlavor.TextScaled = not l_Obj_0.TextFlavor.TextFits;
    else
        l_Obj_0.TextFlavor.Visible = false;
    end;
    l_Obj_0.TextStackBonus.TextScaled = true;
    if v9.StackBuffDesc then
        l_Obj_0.TextStackBonus.Text = "Stack Boost: " .. v9.StackBuffDesc;
    else
        l_Obj_0.TextStackBonus.Text = "Stack Boost: None";
    end;
    local v14 = v9.StackReward or {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 1
    };
    local v15 = require(game.ReplicatedStorage.ItemPackages).NumericDescription(v14);
    l_Obj_0.TextStackReward.TextScaled = true;
    l_Obj_0.TextStackReward.Text = "Stack Reward: " .. v15;
    local v16 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if v16 then
        local v17 = require(game.ReplicatedStorage.Stickers);
        local v18 = v17.CountStickersOfTypeInBook(v16, v9.Name);
        l_Obj_0.BoxGenInfo.BoxInBook.TextLabel.Text = tostring(v18);
        local v19 = v17.PlayerHasInStack(v16, v9.Name) and "Yes" or "No";
        l_Obj_0.BoxGenInfo.BoxInStack.TextLabel.Text = v19;
    end;
    if not v8.ShowSources or not v9.DescSources then
        l_Obj_0.BoxSources.Visible = false;
    else
        local v20 = "";
        for v21, v22 in ipairs(v9.DescSources) do
            v20 = v20 .. "\226\128\162" .. " " .. v22;
            if v21 < #v9.DescSources then
                v20 = v20 .. "\n";
            end;
        end;
        local l_TextService_0 = game:GetService("TextService");
        local l_TextSources_0 = l_Obj_0.BoxSources.TextSources;
        local v25 = Vector2.new(191, 1000);
        local l_l_TextService_0_TextSize_0 = l_TextService_0:GetTextSize(v20, 14, Enum.Font.Highway, v25);
        if v8.ScreenInfoResized then
            local v27 = require(game.ReplicatedStorage.ScreenInfo).GetTileScale();
            l_l_TextService_0_TextSize_0 = Vector2.new(l_l_TextService_0_TextSize_0.X * v27, l_l_TextService_0_TextSize_0.Y * v27);
        end;
        local v28 = l_l_TextService_0_TextSize_0.Y - l_TextSources_0.Size.Y.Offset;
        l_Obj_0.BoxSources.Size = UDim2.new(0, l_Obj_0.BoxSources.Size.X.Offset, 0, l_Obj_0.BoxSources.Size.Y.Offset + v28);
        l_TextSources_0.Size = UDim2.new(0, l_TextSources_0.Size.X.Offset, 0, l_l_TextService_0_TextSize_0.Y);
        l_TextSources_0.Text = v20;
        l_Obj_0.BoxSources.Visible = true;
        l_TextSources_0.TextScaled = false;
        l_TextSources_0.TextScaled = not l_TextSources_0.TextFits;
    end;
    if v8.ShowButtons then
        v8.Obj.BoxButtons.Visible = true;
    else
        v8.Obj.BoxButtons.Visible = false;
    end;
    v8:ResizeToContent();
    return l_Obj_0;
end;
v0.HideSources = function(v29) --[[ Line: 188 ]] --[[ Name: HideSources ]]
    v29.Obj.BoxSources.Visible = false;
    v29:ResizeToContent();
end;
v0.ShowSources = function(v30) --[[ Line: 193 ]] --[[ Name: ShowSources ]]
    v30.Obj.BoxSources.Visible = true;
    v30:ResizeToContent();
end;
v0.ChangeHeight = function(v31, v32) --[[ Line: 198 ]] --[[ Name: ChangeHeight ]]
    local l_Obj_1 = v31.Obj;
    l_Obj_1.Size = UDim2.new(0, l_Obj_1.Size.X.Offset, 0, l_Obj_1.Size.Y.Offset + v32);
end;
v0.ResizeToContent = function(v34) --[[ Line: 209 ]] --[[ Name: ResizeToContent ]]
    local l_Obj_2 = v34.Obj;
    local l_AbsoluteContentSize_0 = l_Obj_2.UIListLayout.AbsoluteContentSize;
    l_Obj_2.Size = UDim2.new(0, l_AbsoluteContentSize_0.X, 0, l_AbsoluteContentSize_0.Y + l_Obj_2.UIListLayout.Padding.Offset);
end;
v0.ShowOptionsButtons = function(v37) --[[ Line: 216 ]] --[[ Name: ShowOptionsButtons ]]
    v37.Obj.BoxButtons.Visible = true;
    v37:ResizeToContent();
end;
v0.HideOptionsButtons = function(v38) --[[ Line: 223 ]] --[[ Name: HideOptionsButtons ]]
    v38.Obj.BoxButtons.Visible = false;
    v38:ResizeToContent();
end;
v0.Test = function(v39) --[[ Line: 231 ]] --[[ Name: Test ]]
    -- upvalues: v0 (copy)
    local v40 = v0.new();
    v40:UpdateToType();
    v40.Obj.Position = UDim2.new(0.5, 0, 0.25, 0);
    spawn(function() --[[ Line: 241 ]]
        -- upvalues: v40 (copy), v39 (copy)
        while wait(1) do
            if v40.Obj.BoxSources.Visible then
                v40:HideSources();
            else
                v40:ShowSources();
                wait(1);
                local _ = v40.Obj.BoxButtons;
                v40:ShowOptionsButtons();
                v40:HideSources();
                v40.Obj.Parent = v39;
                wait(1);
                v40:HideOptionsButtons();
                wait(1);
            end;
        end;
    end);
end;
return v0;