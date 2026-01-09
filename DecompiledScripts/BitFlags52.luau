local v0 = {
    New = function() --[[ Line: 8 ]] --[[ Name: New ]]
        return 0;
    end
};
local function _(v1) --[[ Line: 13 ]] --[[ Name: indexFlag ]]
    return (math.pow(2, v1));
end;
local function _(v3, v4) --[[ Line: 17 ]] --[[ Name: flagsSmall ]]
    return v3 % v4;
end;
local function _(v6, v7) --[[ Line: 21 ]] --[[ Name: flagsLarge ]]
    local v8 = v7 + v7;
    return math.floor(v6 / v8 + 0.01) * v8;
end;
v0.Add = function(v10, v11) --[[ Line: 29 ]] --[[ Name: Add ]]
    -- upvalues: v0 (copy)
    if v0.Check(v10, v11) then
        return v10;
    else
        return v10 + math.pow(2, v11);
    end;
end;
v0.Remove = function(v12, v13) --[[ Line: 35 ]] --[[ Name: Remove ]]
    -- upvalues: v0 (copy)
    if not v0.Check(v12, v13) then
        return v12;
    else
        local v14 = math.pow(2, v13);
        local v15 = v12 % v14;
        local l_v12_0 = v12;
        local v17 = v14 + v14;
        return v15 + math.floor(l_v12_0 / v17 + 0.01) * v17;
    end;
end;
v0.Check = function(v18, v19) --[[ Line: 45 ]] --[[ Name: Check ]]
    return math.floor(v18 / math.pow(2, v19) + 0.01) % 2 == 1;
end;
v0.Count = function(v20, v21) --[[ Line: 58 ]] --[[ Name: Count ]]
    -- upvalues: v0 (copy)
    if not v21 then
        v21 = 32;
    end;
    local v22 = 0;
    local v23 = 1;
    while v23 <= v21 do
        if v0.Check(v20, v23) then
            v22 = v22 + 1;
        end;
        v23 = v23 + 1;
    end;
    return v22;
end;
return v0;