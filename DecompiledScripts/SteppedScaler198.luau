local v0 = {};
v0.__index = v0;
v0.new = function(v1) --[[ Line: 10 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v2 = {};
    setmetatable(v2, v0);
    local v3 = {};
    for v4, v5 in ipairs(v1) do
        local v6 = {};
        for v7, v8 in ipairs(v5) do
            v6[v7] = v8;
        end;
        if v4 > 1 then
            local v9 = 0;
            for v10 = 1, v4 - 1 do
                v9 = v9 + v1[v10][1];
            end;
            v6[4] = v9;
        else
            v6[4] = 0;
        end;
        table.insert(v3, v6);
    end;
    v2.Steps = v3;
    return v2;
end;
v0.Transform = function(v11, v12) --[[ Line: 51 ]] --[[ Name: Transform ]]
    local v13 = 0;
    for _, v15 in ipairs(v11.Steps) do
        if v15[1] <= v12 then
            v13 = v13 + v15[2];
            if v12 ~= v15[1] then
                v12 = v12 - v15[1];
            else
                break;
            end;
        else
            local v16 = v12 / (v15[1] - v15[4]);
            if v15[3] ~= 1 then
                v16 = math.pow(v16, v15[3]);
            end;
            return v13 + v15[2] * v16;
        end;
    end;
    return v13;
end;
return v0;