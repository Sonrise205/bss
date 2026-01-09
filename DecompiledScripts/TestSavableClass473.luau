local v0 = {};
v0.__index = v0;
v0.new = function(v1, v2, v3) --[[ Line: 7 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v4 = nil;
    v4 = v3 or {
        Name = v1, 
        Age = v2
    };
    setmetatable(v4, v0);
    return v4;
end;
v0.SetAge = function(v5, v6) --[[ Line: 30 ]] --[[ Name: SetAge ]]
    v5.Age = v6;
end;
v0.GetHash = function(v7) --[[ Line: 35 ]] --[[ Name: GetHash ]]
    return v7.Name .. "_" .. tostring(v7.Age);
end;
return v0;