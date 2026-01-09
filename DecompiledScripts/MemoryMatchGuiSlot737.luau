local v0 = require(script.Parent.MemoryMatchGuiTile);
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
    v3.Obj.Name = "MemoryMatchGuiSlot";
    v3.Card.ImageTransparency = 1;
    v3.Border.ImageTransparency = 1;
    v3.Content.ImageTransparency = 1;
    v3.Content.ObjImage.ImageTransparency = 1;
    return v3;
end;
v1.HasTile = function(v4) --[[ Line: 44 ]] --[[ Name: HasTile ]]
    return v4.Tile ~= nil;
end;
v1.GetIndex = function(v5) --[[ Line: 48 ]] --[[ Name: GetIndex ]]
    return v5.Index;
end;
v1.DestroyTile = function(v6) --[[ Line: 52 ]] --[[ Name: DestroyTile ]]
    if not v6.Tile then
        return;
    else
        local l_Tile_0 = v6.Tile;
        l_Tile_0:Destroy();
        v6.Tile = nil;
        return l_Tile_0;
    end;
end;
v1.RemoveTile = function(v8) --[[ Line: 61 ]] --[[ Name: RemoveTile ]]
    if not v8.Tile then
        return;
    else
        local l_Tile_1 = v8.Tile;
        l_Tile_1:SetSlot(nil);
        l_Tile_1:GetObj().Parent = nil;
        v8.Tile = nil;
        return l_Tile_1;
    end;
end;
v1.CheckInputActive = function(v10) --[[ Line: 73 ]] --[[ Name: CheckInputActive ]]
    -- upvalues: v0 (copy)
    if v10.Grid and not v10.Grid:CheckInputActive() then
        return false;
    else
        return v0.CheckInputActive(v10);
    end;
end;
v1.Destroy = function(v11, _) --[[ Line: 79 ]] --[[ Name: Destroy ]]
    -- upvalues: v0 (copy)
    v11:DestroyTile();
    v0.Destroy(v11);
end;
v1.GetTile = function(v13) --[[ Line: 84 ]] --[[ Name: GetTile ]]
    return v13.Tile;
end;
v1.SetTile = function(v14, v15) --[[ Line: 88 ]] --[[ Name: SetTile ]]
    if v14:HasTile() then
        v14:DestroyTile();
    end;
    v14.Tile = v15;
    v15:SetSlot(v14);
    v14:AddContent(v15.Obj);
end;
return v1;