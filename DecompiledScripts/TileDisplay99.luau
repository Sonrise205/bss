local v0 = {};
local v1 = require(game.ReplicatedStorage.Gui.Tiles);
local v2 = {};
for _, v4 in ipairs(script:GetChildren()) do
    v2[v4.Name] = require(v4);
end;
local _ = {};
local v6 = nil;
local v7 = nil;
v0.Init = function(v8) --[[ Line: 60 ]] --[[ Name: Init ]]
    -- upvalues: v1 (copy), v6 (ref), v7 (ref), v2 (copy)
    local v9 = require(game.ReplicatedStorage.ScreenInfo);
    local v10, _ = v9.GetScreenSize();
    local v12 = 38;
    if v9.CheckIfMobile() then
        v12 = 32;
    end;
    local _, v14 = v9.GetTileSize();
    local v15 = math.floor(v10 / (v12 * v14));
    if v15 < 20 then
        v15 = 20;
    end;
    local v16 = v1.NewGrid(v12, v15, 2, 0);
    v6 = v16;
    v7 = {
        v16
    };
    v16.Obj.Parent = v8;
    local l_Offset_0 = v16.Obj.Size.Y.Offset;
    v16.Obj.Position = UDim2.new(0, 0, 0, -l_Offset_0 * 0.5);
    v16.Obj.BackgroundTransparency = 1;
    local v18 = require(game.ReplicatedStorage.Gui.PlayerActivesGui.PAGuiGrid).GetActive();
    local l_v18_Pos_0 = v18:GetPos();
    local v20 = nil;
    local v21 = v9.CheckIfMobile();
    if not v21 then
        local l_v18_BoundingBox_0, _, v24, _ = v18:GetBoundingBox();
        if (v24 - l_v18_BoundingBox_0) / v10 > 0.4 then
            v21 = true;
        end;
    end;
    if v21 then
        v20 = v16;
    else
        v20 = v1.NewGrid(v12 * 0.7894736842105263, 4, 8, 1.1428571428571428);
        local _ = v20.Obj.Size;
        local v27 = v18:GetWidth() * 0.5;
        v20.Obj.Position = UDim2.new(0.5, v27, 1, -v20.Obj.Size.Y.Offset);
        v20.Obj.Parent = v8;
        v20.Obj.BackgroundTransparency = 1;
        table.insert(v7, v20);
    end;
    local v28 = v1.NewGrid(v12 * 0.9473684210526315, 11, 2);
    local l_Size_1 = v28.Obj.Size;
    local v30 = -v18:GetWidth() * 0.5;
    local v31 = l_v18_Pos_0.Y.Offset - (l_Size_1.Y.Offset + 0.5 * v18:GetHeight());
    v28.Obj.Position = UDim2.new(0.5, v30, 1, v31);
    v28.Obj.Parent = v8;
    v28.Obj.BackgroundTransparency = 1;
    table.insert(v7, v28);
    local l_HidableDescendents_0 = v18.HidableDescendents;
    if not l_HidableDescendents_0 then
        v18.HidableDescendents = {
            v28.Obj
        };
    else
        table.insert(l_HidableDescendents_0, v28.Obj);
    end;
    for _, v34 in pairs(v2) do
        v34.RegisterListeners(v16, v20, v28);
    end;
end;
v0.Show = function() --[[ Line: 217 ]] --[[ Name: Show ]]
    -- upvalues: v7 (ref)
    if not v7 then
        return;
    else
        for _, v36 in ipairs(v7) do
            v36.Obj.Visible = true;
        end;
        return;
    end;
end;
v0.Hide = function() --[[ Line: 230 ]] --[[ Name: Hide ]]
    -- upvalues: v7 (ref)
    if not v7 then
        return;
    else
        for _, v38 in ipairs(v7) do
            v38.Obj.Visible = false;
        end;
        return;
    end;
end;
return v0;