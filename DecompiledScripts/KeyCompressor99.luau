local v0 = {};
v0.__index = v0;
v0.New = function(v1, v2) --[[ Line: 15 ]] --[[ Name: New ]]
    -- upvalues: v0 (copy)
    local v3 = {
        K2A = v1, 
        FE = v2 or {}
    };
    setmetatable(v3, v0);
    local v4 = {};
    for v5, v6 in pairs(v1) do
        v4[v6] = v5;
    end;
    v3.A2K = v4;
    return v3;
end;
v0.Compress = function(v7, v8) --[[ Line: 41 ]] --[[ Name: Compress ]]
    local v9 = {};
    local l_K2A_0 = v7.K2A;
    local l_FE_0 = v7.FE;
    for v12, v13 in pairs(v8) do
        local v14 = l_K2A_0[v12];
        if v14 then
            local v15 = l_FE_0[v12];
            if v15 and v15.E then
                v13 = v15.E(v13);
            end;
            v9[v14] = v13;
        end;
    end;
    return v9;
end;
v0.Uncompress = function(v16, v17) --[[ Line: 62 ]] --[[ Name: Uncompress ]]
    local l_A2K_0 = v16.A2K;
    local l_FE_1 = v16.FE;
    local v20 = {};
    for v21, v22 in pairs(v17) do
        v20[v21] = v22;
        local v23 = l_A2K_0[v21];
        if v23 then
            local v24 = l_FE_1[v23];
            if v24 and v24.D then
                v22 = v24.D(v22);
            end;
            v20[l_A2K_0[v21]] = v22;
        end;
    end;
    return v20;
end;
return v0;