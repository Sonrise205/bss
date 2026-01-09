return function(v0) --[[ Line: 1 ]] --[[ Name: Class ]]
    v0 = v0 or {};
    local v1 = {
        __metatable = v0, 
        __index = v0
    };
    local function v4(_, v3) --[[ Line: 7 ]] --[[ Name: new ]]
        -- upvalues: v1 (copy)
        return (setmetatable(v3 or {}, v1));
    end;
    local function v9(v5, ...) --[[ Line: 10 ]] --[[ Name: copy ]]
        local v6 = v5:new(unpack(...));
        for v7, v8 in pairs(v5) do
            v6[v7] = v8;
        end;
        return v6;
    end;
    v0.new = v0.new or v4;
    v0.copy = v0.copy or v9;
    return v1;
end;