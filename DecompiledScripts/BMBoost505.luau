local v0 = {};
v0.__index = v0;
local v1 = {};
v0.Get = function(v2) --[[ Line: 9 ]] --[[ Name: Get ]]
    -- upvalues: v1 (copy)
    return v1[v2];
end;
v0.new = function(v3) --[[ Line: 13 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v3.Name then
        error("no BMBoost name");
    end;
    local v4 = v0.Get(v3.Name);
    if v4 then
        return v4;
    else
        v4 = {
            Name = v3.Name, 
            DisplayName = v3.DisplayName or v3.Name, 
            Cost = v3.Cost or 0, 
            Buff = v3.Buff
        };
        v1[v3.Name] = v4;
        return v4;
    end;
end;
return v0;