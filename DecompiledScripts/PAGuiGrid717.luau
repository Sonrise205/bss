local v0 = {};
local _ = script.ProtoGrid:Clone();
local v2 = script.ProtoSlot:Clone();
v0.DEFAULT_NUM_SLOTS = 7;
local v19 = {
    FirstOpenSlotIndex = function(v3) --[[ Line: 19 ]]
        for v4 = 1, v3.NumSlots do
            if v3.Slots[v4] == nil then
                return v4;
            end;
        end;
        return nil;
    end, 
    RemoveTileAt = function(v5, v6) --[[ Line: 34 ]]
        local v7 = v5.Slots[v6];
        v5.Slots[v6] = nil;
        if not v7 then
            return;
        else
            v7.Grid = nil;
            v7:Destroy();
            return;
        end;
    end, 
    RemoveTile = function(v8, v9) --[[ Line: 50 ]]
        local v10 = nil;
        for v11 = 1, v8.NumSlots do
            if v8.Slots[v11] == v9 then
                v10 = v11;
                break;
            end;
        end;
        if v10 then
            v8:RemoveTileAt(v10);
        end;
    end, 
    SlotToPos = function(v12, v13) --[[ Line: 68 ]]
        return UDim2.new(0.5 + v12.StrideX * (v13 - 1), 0, 0.5, 0);
    end, 
    SlotToAbsolutePos = function(v14, v15) --[[ Line: 76 ]]
        local l_AbsolutePosition_0 = v14.Obj.AbsolutePosition;
        if v15 == 1 then
            return l_AbsolutePosition_0;
        else
            local v17 = v14.Obj.AbsoluteSize.X * v14.StrideX;
            local v18 = l_AbsolutePosition_0.X + v17 * (v15 - 1);
            return Vector2.new(v18, l_AbsolutePosition_0.Y);
        end;
    end
};
local v20 = {
    Enum.KeyCode.One, 
    Enum.KeyCode.Two, 
    Enum.KeyCode.Three, 
    Enum.KeyCode.Four, 
    Enum.KeyCode.Five, 
    Enum.KeyCode.Six, 
    Enum.KeyCode.Seven, 
    Enum.KeyCode.Eight, 
    Enum.KeyCode.Nine, 
    Enum.KeyCode.Zero
};
local v21 = {
    Enum.KeyCode.ButtonL1, 
    Enum.KeyCode.ButtonR1
};
v19.GetPlayerActiveTile = function(v22, v23) --[[ Line: 128 ]]
    local l_v22_PlayerActiveIndex_0 = v22:GetPlayerActiveIndex(v23);
    if l_v22_PlayerActiveIndex_0 then
        return v22.Slots[l_v22_PlayerActiveIndex_0];
    else
        return nil;
    end;
end;
v19.GetPlayerActiveIndex = function(v25, v26) --[[ Line: 140 ]]
    for v27 = 1, v25.NumSlots do
        local v28 = v25.Slots[v27];
        if v28 and v28.PA == v26 then
            return v27;
        end;
    end;
    return nil;
end;
v19.AddTile = function(v29, v30, v31) --[[ Line: 159 ]]
    -- upvalues: v21 (copy), v20 (copy)
    if not v31 then
        v31 = v29:FirstOpenSlotIndex();
        if not v31 then
            return false;
        end;
    end;
    v29:RemoveTileAt(v31);
    v29.Slots[v31] = v30;
    v30.Grid = v29;
    if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
        if v31 <= #v21 then
            v30:InitToGamepadHotkey(v21[v31]);
        end;
    else
        v30:InitToHotkey(v20[v31]);
    end;
    v30.Obj.Parent = v29.SlotObjs[v31];
    v30:Pop();
    local l_Border_0 = v30.Obj:FindFirstChild("Border");
    if l_Border_0 then
        l_Border_0.Selectable = true;
        require(game.ReplicatedStorage.Gui.GamepadUtil).AddYMenuSelectable(l_Border_0);
    end;
    return true;
end;
v19.GetWidth = function(v33) --[[ Line: 228 ]]
    return v33.Obj.Size.X.Offset * v33.StrideX * v33.NumSlots;
end;
v19.GetHeight = function(v34) --[[ Line: 234 ]]
    return v34.Obj.Size.Y.Offset;
end;
v19.GetPos = function(v35) --[[ Line: 240 ]]
    return v35.Obj.Position;
end;
v19.AddToScreen = function(v36, v37) --[[ Line: 248 ]]
    v36.Obj.Parent = v37;
    local v38 = require(game.ReplicatedStorage.ScreenInfo);
    v38.ResizeGui(v36.Obj);
    local v39 = v38.GetTileScale();
    local v40 = 0;
    if v39 < 0.99 then
        v40 = v40 + 4 * v39;
    end;
    v36.PosClosed = UDim2.new(1, 0, 1, v36.Obj.Size.Y.Offset * -2);
    v36.PosOpened = UDim2.new(0.5, v36:GetWidth() * -0.5, 1, v36.Obj.Size.Y.Offset * -1 - v40);
    local v41 = nil;
    v41 = if v36.Opened then v36.PosOpened else v36.PosClosed;
    v36.Obj.Position = v41;
end;
v19.AddPlayerActive = function(v42, v43, v44) --[[ Line: 282 ]]
    if typeof(v43) == "string" then
        v43 = require(game.ReplicatedStorage.PlayerActives).Get(v43);
        if not v43 then
            return nil;
        end;
    end;
    local l_v42_PlayerActiveIndex_0 = v42:GetPlayerActiveIndex(v43);
    if l_v42_PlayerActiveIndex_0 then
        v42:RemoveTileAt(l_v42_PlayerActiveIndex_0);
        if l_v42_PlayerActiveIndex_0 == v44 then
            return nil;
        end;
    end;
    local v46 = require(script.Parent.PAGuiTiles).new(v43);
    if not v46 then
        return nil;
    else
        v42:AddTile(v46, v44);
        return v46;
    end;
end;
v19.ClientSave = function(v47) --[[ Line: 324 ]]
    local v48 = {};
    local function _(v49) --[[ Line: 328 ]] --[[ Name: resolvePAName ]]
        if not v49 then
            return "nil";
        elseif not v49.PA then
            return "nil";
        else
            return v49.PA.Name;
        end;
    end;
    for v51 = 1, v47.NumSlots do
        local v52 = v47.Slots[v51];
        v48[v51] = not v52 and "nil" or if v52.PA then v52.PA.Name else "nil";
    end;
    require(game.ReplicatedStorage.Events).ClientCall("PlayerQuickbarEvent", v48);
end;
v19.ClientLoad = function(v53) --[[ Line: 344 ]]
    v53:DestroyTiles();
    local v54 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v54.Settings then
        v54.Settings = {};
    end;
    local v55 = v54.Settings.PlayerActivesBar or {
        "nil", 
        "nil", 
        "nil", 
        "nil", 
        "nil"
    };
    for v56 = 1, v53.NumSlots do
        local v57 = v55[v56] or "nil";
        if v57 ~= "nil" then
            v53:AddPlayerActive(v57, v56);
        end;
    end;
    for v58 = 1, v53.NumSlots do
        local v59 = v53.Slots[v58];
        if v59 then
            v59:ClientLoad();
        end;
    end;
end;
v19.DestroyTiles = function(v60) --[[ Line: 377 ]]
    for v61 = 1, v60.NumSlots do
        v60:RemoveTileAt(v61);
    end;
end;
v19.Hide = function(v62) --[[ Line: 386 ]]
    v62.Obj.Visible = false;
    if v62.HidableDescendents then
        for _, v64 in ipairs(v62.HidableDescendents) do
            v64.Visible = false;
        end;
    end;
end;
v19.Reveal = function(v65) --[[ Line: 396 ]]
    v65.Obj.Visible = true;
    if v65.HidableDescendents then
        for _, v67 in ipairs(v65.HidableDescendents) do
            v67.Visible = true;
        end;
    end;
end;
v19.ColorSlots = function(v68, v69, v70) --[[ Line: 409 ]]
    if not v69 then
        v69 = Color3.fromRGB(255, 255, 255);
        v70 = 0.5;
    end;
    for v71 = 1, v68.NumSlots do
        local v72 = v68.SlotObjs[v71];
        v72.ImageColor3 = v69;
        v72.ImageTransparency = v70;
    end;
end;
v19.Highlight = function(v73) --[[ Line: 426 ]]
    if v73.Highlighted then
        return;
    else
        v73.Highlighted = true;
        v73:ColorSlots(Color3.fromRGB(60, 255, 60), 0);
        for v74 = 1, v73.NumSlots do
            local v75 = v73.Slots[v74];
            if v75 then
                v75:UpdateColor();
            end;
            v73.SlotObjs[v74]:TweenSize(UDim2.new(1.12, 0, 1.12, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.1, true);
        end;
        return;
    end;
end;
v19.Unhighlight = function(v76) --[[ Line: 456 ]]
    if not v76.Highlighted then
        return;
    else
        v76.Highlighted = false;
        v76:ColorSlots();
        for v77 = 1, v76.NumSlots do
            local v78 = v76.Slots[v77];
            if v78 then
                v78:UpdateColor();
            end;
            v76.SlotObjs[v77]:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.1, true);
        end;
        return;
    end;
end;
v19.GetBoundingBox = function(v79) --[[ Line: 481 ]]
    local l_AbsoluteSize_0 = v79.Obj.AbsoluteSize;
    local l_X_0 = l_AbsoluteSize_0.X;
    local l_Y_0 = l_AbsoluteSize_0.Y;
    local _ = v79.Obj.AnchorPoint;
    local l_AbsolutePosition_1 = v79.Obj.AbsolutePosition;
    local l_X_1 = l_AbsolutePosition_1.X;
    local l_Y_1 = l_AbsolutePosition_1.Y;
    local v87 = l_Y_1 + l_Y_0;
    return l_X_1, l_Y_1, l_X_1 + l_X_0 * v79.StrideX * (v79.NumSlots - 1) + l_X_0, v87;
end;
v19.CheckDepositSlot = function(v88, _, v90, v91) --[[ Line: 513 ]]
    local l_AbsoluteSize_1 = v88.Obj.AbsoluteSize;
    local l_X_2 = l_AbsoluteSize_1.X;
    local l_Y_2 = l_AbsoluteSize_1.Y;
    local _ = v88.Obj.AnchorPoint;
    local v96 = v88:SlotToAbsolutePos(1);
    local l_X_3 = v96.X;
    local l_Y_3 = v96.Y;
    if v91 < l_Y_3 then
        return nil;
    elseif l_Y_3 + l_Y_2 < v91 then
        return nil;
    else
        local l_l_X_3_0 = l_X_3;
        if v90 < l_l_X_3_0 then
            return nil;
        else
            local v100 = l_X_2 * v88.StrideX;
            if l_l_X_3_0 + v100 * (v88.NumSlots - 1) + l_X_2 < v90 then
                return nil;
            else
                for v101 = 1, v88.NumSlots do
                    if v90 - l_l_X_3_0 < l_X_2 then
                        return v101;
                    else
                        l_l_X_3_0 = l_l_X_3_0 + v100;
                    end;
                end;
                return nil;
            end;
        end;
    end;
end;
local v102 = nil;
v0.new = function(v103) --[[ Line: 591 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v19 (copy), v2 (copy), v102 (ref)
    local v104 = {
        Alive = true, 
        Name = v103.Name or "ActivesQuickbar", 
        NumSlots = v103.NumSlots or v0.DEFAULT_NUM_SLOTS, 
        Slots = {}, 
        SlotObjs = {}, 
        PosY = v103.PosY or 0.6, 
        Opened = true, 
        StrideX = v103.Stride or 1.1, 
        Highlighted = false, 
        Obj = script.ProtoGrid:Clone()
    };
    if require(game.ReplicatedStorage.ScreenInfo).CheckIfMobile() then
        v104.Obj.Size = UDim2.new(0, 66, 0, 66);
    end;
    v104.Obj.Name = v104.Name;
    for v105, v106 in pairs(v19) do
        v104[v105] = v106;
    end;
    for v107 = 1, v104.NumSlots do
        local v108 = v2:Clone();
        v108.Position = v104:SlotToPos(v107);
        v108.Parent = v104.Obj;
        v104.SlotObjs[v107] = v108;
    end;
    v102 = v104;
    return v104;
end;
v0.GetActive = function() --[[ Line: 654 ]] --[[ Name: GetActive ]]
    -- upvalues: v102 (ref)
    return v102;
end;
return v0;