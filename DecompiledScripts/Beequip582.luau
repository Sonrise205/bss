local v0 = {};
local v1 = require(script.Parent.BeequipFile);
v0.__index = v0;
v0.new = function(v2) --[[ Line: 9 ]] --[[ Name: new ]]
    -- upvalues: v1 (copy), v0 (copy)
    if not v2 then
        v2 = {};
    end;
    local l_File_0 = v2.File;
    if not l_File_0 then
        local l_Type_0 = v2.Type;
        if not l_Type_0 then
            warn("no beequip type " .. tostring(v2.Type));
            return nil;
        else
            local v5 = v2.Quality or 0;
            l_File_0 = v1.New(l_Type_0, v5, v2.Creator);
        end;
    end;
    local v6 = {
        Type = l_File_0.Type, 
        File = l_File_0, 
        Bee = nil
    };
    setmetatable(v6, v0);
    return v6;
end;
v0.Equip = function(v7, v8) --[[ Line: 58 ]] --[[ Name: Equip ]]
    return require(script.Parent).Equip(v8, v7);
end;
v0.Unequip = function(_) --[[ Line: 67 ]] --[[ Name: Unequip ]]

end;