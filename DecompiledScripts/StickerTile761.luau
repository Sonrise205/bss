local v0 = require(game.ReplicatedStorage.Gui.GuiTile);
local v1 = {};
v1.__index = v1;
setmetatable(v1, v0);
local v2 = require(game.ReplicatedStorage.Stickers.StickerTypes);
local function _(v3, v4) --[[ Line: 15 ]] --[[ Name: assignButton ]]
    local v5 = false;
    v3.MouseButton1Click:Connect(function() --[[ Line: 17 ]]
        -- upvalues: v5 (ref), v4 (copy)
        if v5 then
            return;
        else
            v5 = true;
            v4();
            wait(0.1);
            v5 = false;
            return;
        end;
    end);
end;
v1.new = function(v7, v8) --[[ Line: 27 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v8 and v7 then
        v8 = v7.StickerType;
    end;
    local v9 = {
        Simple = true
    };
    if v7 then
        for v10, v11 in v7 do
            v9[v10] = v11;
        end;
    end;
    local v12 = v0.new(v9);
    if v9 then
        v12.HideCosmeticIcon = v9.HideCosmeticIcon;
    end;
    setmetatable(v12, v1);
    if v8 then
        v12:SetStickerType(v8);
    end;
    v12:SetImageTransparency(0);
    return v12;
end;
v1.SetStickerFile = function(v13, v14) --[[ Line: 79 ]] --[[ Name: SetStickerFile ]]
    if v13.StickerFile == v14 then
        return;
    else
        v13.StickerFile = v14;
        v13:SetStickerType(v14:GetTypeName());
        return;
    end;
end;
v1.SetStickerType = function(v15, v16) --[[ Line: 91 ]] --[[ Name: SetStickerType ]]
    -- upvalues: v2 (copy)
    local v17 = v2.Get(v16);
    if not v17 then
        return;
    else
        v15:SetImage(v17.Image, 1);
        v15:SetCosmeticType(v17.CosmeticType);
        return;
    end;
end;
v1.ShowDiscardButton = function(v18) --[[ Line: 108 ]] --[[ Name: ShowDiscardButton ]]
    if v18.DiscardButton then
        v18.DiscardButton.Visible = true;
        return;
    else
        local v19 = script.DiscardButton:Clone();
        v19.Parent = v18.Overlay;
        v18.DiscardButton = v19;
        local function v20() --[[ Line: 119 ]]
            -- upvalues: v18 (copy)
            if require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).PromptDiscard(v18.StickerFile) then

            end;
        end;
        local v21 = false;
        v19.MouseButton1Click:Connect(function() --[[ Line: 17 ]]
            -- upvalues: v21 (ref), v20 (copy)
            if v21 then
                return;
            else
                v21 = true;
                v20();
                wait(0.1);
                v21 = false;
                return;
            end;
        end);
        return v19;
    end;
end;
v1.HideDiscardButton = function(v22) --[[ Line: 130 ]] --[[ Name: HideDiscardButton ]]
    if not v22.DiscardButton then
        return;
    else
        v22.DiscardButton.Visible = false;
        return;
    end;
end;
v1.ShowClaimButton = function(v23) --[[ Line: 140 ]] --[[ Name: ShowClaimButton ]]
    if v23.ClaimButton then
        v23.ClaimButton.Visible = true;
        return;
    else
        local v24 = script.ClaimButton:Clone();
        v24.Parent = v23.Overlay;
        v23.ClaimButton = v24;
        local function v25() --[[ Line: 150 ]]
            -- upvalues: v23 (copy)
            require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).PressButtonClaimFromInbox(v23.StickerFile);
        end;
        local v26 = false;
        v24.MouseButton1Click:Connect(function() --[[ Line: 17 ]]
            -- upvalues: v26 (ref), v25 (copy)
            if v26 then
                return;
            else
                v26 = true;
                v25();
                wait(0.1);
                v26 = false;
                return;
            end;
        end);
        return v24;
    end;
end;
v1.HideClaimButton = function(v27) --[[ Line: 158 ]] --[[ Name: HideClaimButton ]]
    if not v27.ClaimButton then
        return;
    else
        v27.ClaimButton.Visible = false;
        return;
    end;
end;
v1.SaveButtonStates = function(v28) --[[ Line: 164 ]] --[[ Name: SaveButtonStates ]]
    local v29 = false;
    if v28.ClaimButton ~= nil then
        v29 = v28.ClaimButton.Visible;
    end;
    v28.ClaimButtonWasVisible = v29;
    v29 = false;
    if v28.DiscardButton ~= nil then
        v29 = v28.DiscardButton.Visible;
    end;
    v28.DiscardButtonWasVisible = v29;
end;
v1.RevertButtonStates = function(v30) --[[ Line: 170 ]] --[[ Name: RevertButtonStates ]]
    if v30.ClaimButtonWasVisible then
        v30:ShowClaimButton();
    else
        v30:HideClaimButton();
    end;
    v30.ClaimButtonWasVisible = nil;
    if v30.DiscardButtonWasVisible then
        v30:ShowDiscardButton();
    else
        v30:HideDiscardButton();
    end;
    v30.DiscardButtonWasVisible = nil;
end;
v1.HideButtons = function(v31) --[[ Line: 190 ]] --[[ Name: HideButtons ]]
    v31:HideClaimButton();
    v31:HideDiscardButton();
end;
v1.SetCosmeticType = function(v32, v33) --[[ Line: 196 ]] --[[ Name: SetCosmeticType ]]
    if v32.HideCosmeticIcon then
        return;
    elseif v33 == nil then
        local l_CategoryIcon_0 = v32.Overlay:FindFirstChild("CategoryIcon");
        if l_CategoryIcon_0 then
            l_CategoryIcon_0:Destroy();
        end;
        return;
    else
        local v35 = require(game.ReplicatedStorage.CosmeticTypes).Get(v33);
        local v36 = script.CategoryIcon:Clone();
        v36.Image = v35.Icon;
        v36.Parent = v32.Overlay;
        return;
    end;
end;
v1.GetCategoryIcon = function(v37) --[[ Line: 217 ]] --[[ Name: GetCategoryIcon ]]
    return v37.Overlay:FindFirstChild("CategoryIcon");
end;
v1.OnDragStart = function(v38) --[[ Line: 226 ]] --[[ Name: OnDragStart ]]
    v38:SaveButtonStates();
    v38:HideButtons();
end;
v1.OnDragEnd = function(v39) --[[ Line: 233 ]] --[[ Name: OnDragEnd ]]
    v39:RevertButtonStates();
end;
return v1;