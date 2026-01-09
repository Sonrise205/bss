local v0 = {};
v0.__index = v0;
v0.new = function() --[[ Line: 12 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v1 = {
        File = nil, 
        IDs = nil, 
        BX = nil, 
        BY = nil
    };
    setmetatable(v1, v0);
    return v1;
end;
v0.FromData = function(v2) --[[ Line: 30 ]] --[[ Name: FromData ]]
    -- upvalues: v0 (copy)
    setmetatable(v2, v0);
    if v2.File then
        require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(v2.File);
    end;
    return v2;
end;
v0.HasBeequip = function(v3) --[[ Line: 51 ]] --[[ Name: HasBeequip ]]
    return v3.IDs ~= nil;
end;
v0.IsEquipped = function(v4) --[[ Line: 56 ]] --[[ Name: IsEquipped ]]
    if not v4:HasBeequip() then
        return false;
    else
        local v5 = false;
        if v4.BX ~= nil then
            v5 = v4.BY ~= nil;
        end;
        return v5;
    end;
end;
v0.BeequipEquals = function(v6, v7) --[[ Line: 65 ]] --[[ Name: BeequipEquals ]]
    if not v6:HasBeequip() then
        return false;
    else
        return v7:Equals(v6);
    end;
end;
v0.FetchBeeFile = function(v8, v9) --[[ Line: 75 ]] --[[ Name: FetchBeeFile ]]
    if not v8:HasBeequip() then
        return nil;
    elseif v8.File then
        return nil;
    else
        local l_BX_0 = v8.BX;
        if not l_BX_0 then
            return nil;
        else
            local l_BY_0 = v8.BY;
            if not l_BY_0 then
                return nil;
            else
                return (require(game.ReplicatedStorage.HoneycombFileTools).GetBeeFile(v9.Honeycomb, l_BX_0, l_BY_0));
            end;
        end;
    end;
end;
v0.FetchBeequip = function(v12, v13, v14) --[[ Line: 103 ]] --[[ Name: FetchBeequip ]]
    if not v12:HasBeequip() then
        return nil;
    else
        local l_File_0 = v12.File;
        if l_File_0 then
            return l_File_0, nil;
        else
            local v16 = v12:FetchBeeFile(v13);
            if not v16 then
                return nil;
            else
                local l_Equips_0 = v16.Equips;
                if not l_Equips_0 then
                    return nil;
                else
                    local _ = v12.IDs;
                    local v19 = require(game.ReplicatedStorage.Beequips.BeequipFile);
                    for v20, v21 in ipairs(l_Equips_0) do
                        local v22 = v19.FromData(v21);
                        if v22:Equals(v12) then
                            if v14 then
                                v22:Unequip(v16, false, v20);
                                v12.File = v22;
                                v12.BX = nil;
                                v12.BY = nil;
                            end;
                            return v22, v16;
                        end;
                    end;
                    return nil;
                end;
            end;
        end;
    end;
end;
v0.SetBeequip = function(v23, v24) --[[ Line: 161 ]] --[[ Name: SetBeequip ]]
    v23.File = v24;
    v23.BX = nil;
    v23.BY = nil;
    if v24 ~= nil then
        local _ = require(script.Parent.BeequipFile);
        v23.IDs = v24:CloneIDs();
        return;
    else
        v23.IDs = nil;
        return;
    end;
end;
v0.Equip = function(v26, v27, v28, v29) --[[ Line: 187 ]] --[[ Name: Equip ]]
    if not v26:HasBeequip() then
        return false, "Case entry has no beequip";
    else
        local v30 = v26:FetchBeequip(v27);
        local v31 = require(game.ReplicatedStorage.HoneycombFileTools).GetBeeFile(v27.Honeycomb, v28, v29);
        if not v31 then
            return false, "There is no bee at position " .. v28 .. "," .. v29;
        else
            local l_v30_TypeDef_0 = v30:GetTypeDef();
            if not l_v30_TypeDef_0 then
                return false, "Error: Invalid Beequip Type";
            elseif l_v30_TypeDef_0.EquipLimit and require(game.ReplicatedStorage.Beequips).CountEquippedByType(v27, l_v30_TypeDef_0.Name) >= l_v30_TypeDef_0.EquipLimit then
                return false, "Equip limit for " .. tostring(l_v30_TypeDef_0.DisplayName) .. " exceeded (Max " .. tostring(l_v30_TypeDef_0.EquipLimit) .. ")";
            else
                local v33, v34 = v30:CanEquipToBee(v31);
                if not v33 then
                    return false, v34, v31;
                else
                    v26:Unequip(v27);
                    v30:Equip(v31);
                    v26.File = nil;
                    v26.BX = v28;
                    v26.BY = v29;
                    return true, nil, v31;
                end;
            end;
        end;
    end;
end;
v0.Unequip = function(v35, v36) --[[ Line: 237 ]] --[[ Name: Unequip ]]
    local v37, v38 = v35:FetchBeequip(v36, true);
    if not v37 then
        return false, v38;
    else
        v35.BX = nil;
        v35.BY = nil;
        v35.File = v37;
        return true, v38;
    end;
end;
v0.Discard = function(v39, v40) --[[ Line: 256 ]] --[[ Name: Discard ]]
    local v41, v42 = v39:FetchBeequip(v40, true);
    if not v41 then
        return false, nil, nil;
    else
        if v41:GetTypeDef().Permanent then
            require(script.Parent).AddBeequipToPlayerStorage(v40, v41);
        end;
        local l_Case_0 = v40.Beequips.Case;
        local v44 = nil;
        for v45, v46 in ipairs(l_Case_0) do
            if v46 == v39 then
                v44 = v45;
                break;
            end;
        end;
        if v44 then
            table.remove(l_Case_0, v44);
        else
            warn("COULD NOT FIND CASE ENTRY MATCH FOR DISCARDED CASE ENTRY");
        end;
        return true, v42, v41;
    end;
end;
return v0;