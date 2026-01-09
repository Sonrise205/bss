local v0 = require(script.Parent.GuiTile);
local v1 = {};
v1.__index = v1;
setmetatable(v1, v0);
v1.new = function(v2) --[[ Line: 13 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v2 then
        v2 = {};
    end;
    local v3 = v0.new(v2);
    setmetatable(v3, v1);
    v3.X = v2.X or 1;
    v3.Y = v2.Y or 1;
    v3.Index = v2.Index or 1;
    v3.Grid = v2.Grid;
    v3.Tile = nil;
    v3.Obj.Name = "GuiSlot";
    if not v3.Simple then
        v3.Card.ImageTransparency = 1;
        v3.Border.ImageTransparency = 1;
        v3.Content.ImageTransparency = 1;
        v3.Content.ObjImage.ImageTransparency = 1;
    end;
    return v3;
end;
v1.HasTile = function(v4) --[[ Line: 46 ]] --[[ Name: HasTile ]]
    return v4.Tile ~= nil;
end;
v1.GetIndex = function(v5) --[[ Line: 50 ]] --[[ Name: GetIndex ]]
    return v5.Index;
end;
v1.DestroyTile = function(v6) --[[ Line: 54 ]] --[[ Name: DestroyTile ]]
    if not v6.Tile then
        return;
    else
        local l_Tile_0 = v6.Tile;
        l_Tile_0:Destroy(true);
        v6.Tile = nil;
        return l_Tile_0;
    end;
end;
v1.RemoveTile = function(v8, v9) --[[ Line: 64 ]] --[[ Name: RemoveTile ]]
    if not v8.Tile then
        return;
    else
        local l_Tile_1 = v8.Tile;
        l_Tile_1:SetSlot(nil);
        if not v9 then
            print("destroying tile");
            l_Tile_1:GetObj().Parent = nil;
        end;
        v8.Tile = nil;
        return l_Tile_1;
    end;
end;
v1.CheckInputActive = function(v11) --[[ Line: 80 ]] --[[ Name: CheckInputActive ]]
    -- upvalues: v0 (copy)
    if v11.Grid and not v11.Grid:CheckInputActive() then
        return false;
    else
        return v0.CheckInputActive(v11);
    end;
end;
v1.Destroy = function(v12, _) --[[ Line: 86 ]] --[[ Name: Destroy ]]
    -- upvalues: v0 (copy)
    v12:DestroyTile();
    v0.Destroy(v12);
end;
v1.GetTile = function(v14) --[[ Line: 91 ]] --[[ Name: GetTile ]]
    return v14.Tile;
end;
v1.GrabTile = function(v15) --[[ Line: 96 ]] --[[ Name: GrabTile ]]
    if not v15.Tile then
        return;
    else
        v15:AddContent(v15.Tile.Obj);
        v15.Tile.Position = UDim2.new(0, 0, 0, 0);
        return;
    end;
end;
v1.SetTile = function(v16, v17, v18) --[[ Line: 102 ]] --[[ Name: SetTile ]]
    if v16:HasTile() then
        v16:DestroyTile();
    end;
    v16.Tile = v17;
    v17:SetSlot(v16);
    if not v18 then
        v16:AddContent(v17.Obj);
    end;
end;
return v1;