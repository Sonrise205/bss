local v0 = {};
local function _(v1, v2) --[[ Line: 3 ]] --[[ Name: cellName ]]
    return "C" .. v1 .. "," .. v2;
end;
v0.PartToHCCell = function(_, v5, v6) --[[ Line: 7 ]] --[[ Name: PartToHCCell ]]
    if v6 == nil then
        return nil;
    else
        local l_Parent_0 = v6.Parent;
        if l_Parent_0 == nil then
            return nil;
        else
            local l_Parent_1 = l_Parent_0.Parent;
            if l_Parent_1 == nil then
                return nil;
            elseif l_Parent_1 == v5.Cells then
                return l_Parent_0;
            else
                return nil;
            end;
        end;
    end;
end;
v0.Neighbors = function(_, v10) --[[ Line: 25 ]] --[[ Name: Neighbors ]]
    local l_Parent_2 = v10.Parent;
    local l_Value_0 = v10.CellX.Value;
    local l_Value_1 = v10.CellY.Value;
    local v14 = {};
    pushNeighbor = function(v15, v16) --[[ Line: 31 ]] --[[ Name: pushNeighbor ]]
        -- upvalues: l_Value_0 (copy), l_Value_1 (copy), l_Parent_2 (copy), v14 (copy)
        local v17 = "C" .. v15 + l_Value_0 .. "," .. v16 + l_Value_1;
        local l_l_Parent_2_FirstChild_0 = l_Parent_2:FindFirstChild(v17);
        if l_l_Parent_2_FirstChild_0 ~= nil then
            table.insert(v14, l_l_Parent_2_FirstChild_0);
        end;
    end;
    pushNeighbor(0, 1);
    pushNeighbor(0, -1);
    pushNeighbor(-1, 0);
    pushNeighbor(1, 0);
    local v19 = -1;
    if l_Value_0 % 2 == 1 then
        v19 = 1;
    end;
    pushNeighbor(-1, v19);
    pushNeighbor(1, v19);
    return v14;
end;
v0.HasActiveNeighbor = function(_, v21) --[[ Line: 52 ]] --[[ Name: HasActiveNeighbor ]]
    -- upvalues: v0 (copy)
    local v22 = v0:Neighbors(v21);
    local v23 = false;
    for _, v25 in ipairs(v22) do
        if v25.CellType.Value ~= "Empty" then
            return true;
        end;
    end;
    return v23;
end;
return v0;