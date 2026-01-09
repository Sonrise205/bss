local v0 = {};
v0.__index = v0;
v0.new = function() --[[ Line: 4 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v1 = {
        Obj = nil, 
        Slot = nil, 
        Sticker = nil, 
        Grids = {}
    };
    local v2 = script.SlotIndicator:Clone();
    v2.Name = "StickerSlotIndicator";
    v2.Visible = true;
    v2.ImageTransparency = 0;
    v2.ImageColor3 = Color3.fromRGB(217, 205, 67);
    v1.Obj = v2;
    setmetatable(v1, v0);
    local l_RunService_0 = game:GetService("RunService");
    local v4 = Color3.fromRGB(217, 205, 67);
    local v5 = Color3.fromRGB(243, 243, 243);
    local v6 = 0;
    v1.AnimConnect = l_RunService_0.RenderStepped:Connect(function(v7) --[[ Line: 30 ]]
        -- upvalues: v6 (ref), v2 (copy), v4 (copy), v5 (copy)
        v6 = v6 + v7 * 6;
        local v8 = (math.sin(v6) + 1) * 0.5;
        v2.ImageColor3 = v4:Lerp(v5, v8);
    end);
    v2.Destroying:Connect(function() --[[ Line: 41 ]]
        -- upvalues: v1 (copy)
        v1:Destroy();
    end);
    return v1;
end;
v0.AddGrid = function(v9, v10) --[[ Line: 51 ]] --[[ Name: AddGrid ]]
    if not v9.Obj then
        return;
    elseif not v10 then
        return;
    else
        table.insert(v9.Grids, v10);
        v10:DoOnDestroy(function() --[[ Line: 55 ]]
            -- upvalues: v9 (copy), v10 (copy)
            if not v9.Grids then
                return;
            else
                local v11 = nil;
                for v12, v13 in ipairs(v9.Grids) do
                    if v10 == v13 then
                        v11 = v12;
                        break;
                    end;
                end;
                if v11 then
                    table.remove(v9.Grids, v11);
                end;
                return;
            end;
        end);
        return;
    end;
end;
v0.SetSlot = function(v14, v15) --[[ Line: 70 ]] --[[ Name: SetSlot ]]
    if not v14.Obj then
        return;
    elseif v14.Slot == v15 then
        return;
    else
        v14.Slot = v15;
        if not v15 then
            v14:Hide();
            return;
        else
            local _ = v15.Grid;
            v14.Obj.Position = UDim2.new(0, 0, 0, 0);
            v14.Obj.Parent = v15.Backstage;
            return;
        end;
    end;
end;
v0.Show = function(v17) --[[ Line: 91 ]] --[[ Name: Show ]]
    if not v17.Obj then
        return;
    else
        local l_Slot_0 = v17.Slot;
        if not l_Slot_0 then
            return;
        else
            v17.Obj.Position = UDim2.new(0, 0, 0, 0);
            v17.Obj.Size = UDim2.new(1, 0, 1, 0);
            v17.Obj.Parent = l_Slot_0.Backstage;
            return;
        end;
    end;
end;
v0.Hide = function(v19) --[[ Line: 107 ]] --[[ Name: Hide ]]
    if not v19.Obj then
        return;
    else
        v19.Obj.Parent = game.ReplicatedStorage;
        return;
    end;
end;
v0.Destroy = function(v20) --[[ Line: 117 ]] --[[ Name: Destroy ]]
    if not v20.Obj then
        return;
    else
        v20.Obj = nil;
        if v20.AnimConnect then
            v20.AnimConnect:Disconnect();
            v20.AnimConnect = nil;
        end;
        if v20.OnDestroys then
            for _, v22 in pairs(v20.OnDestroys) do
                v22();
            end;
        end;
        return;
    end;
end;
v0.SetSticker = function(v23, v24) --[[ Line: 135 ]] --[[ Name: SetSticker ]]
    if not v23.Obj then
        return;
    else
        v23.Sticker = v24;
        local l_v24_IDString_0 = v24:GetIDString();
        local v26 = nil;
        for _, v28 in ipairs(v23.Grids) do
            v26 = v28._StickerToTile[l_v24_IDString_0];
            if v26 then
                break;
            end;
        end;
        if not v26 then
            return;
        else
            v23:SetSlot(v26.Slot);
            return;
        end;
    end;
end;
v0.DoOnDestroy = function(v29, v30) --[[ Line: 156 ]] --[[ Name: DoOnDestroy ]]
    if not v29.OnDestroys then
        v29.OnDestroys = {
            v30
        };
        return;
    else
        table.insert(v29.OnDestroys, v30);
        return;
    end;
end;
return v0;