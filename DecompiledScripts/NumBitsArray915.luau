local v0 = {};
local v1 = require(game.ReplicatedStorage.Utils.NumBits);
v0.Make = function(v2, v3, v4) --[[ Line: 23 ]] --[[ Name: Make ]]
    -- upvalues: v1 (copy)
    if not v3 then
        v3 = table.create(#v2, 0);
    end;
    local l_v3_0 = v3;
    local v6 = {};
    for v7, v8 in ipairs(v2) do
        local v9 = 0;
        for _, v11 in ipairs(v8) do
            v6[v11.Name] = {
                Num = v7, 
                Bit = v9, 
                Size = v11.Size
            };
            v9 = v9 + v11.Size;
        end;
        if v9 > 53 then
            error("NumBitArray has number that tries to pack more than " .. 53 .. " bits");
        end;
    end;
    setmetatable(l_v3_0, {
        __index = function(v12, v13) --[[ Line: 59 ]] --[[ Name: __index ]]
            -- upvalues: v6 (copy), v1 (ref), l_v3_0 (copy)
            local v14 = v6[v13];
            if v14 then
                return v1.Unpack(l_v3_0[v14.Num], v14.Bit, v14.Size);
            else
                return (rawget(v12, v13));
            end;
        end, 
        __newindex = function(v15, v16, v17) --[[ Line: 68 ]] --[[ Name: __newindex ]]
            -- upvalues: v6 (copy), l_v3_0 (copy), v1 (ref)
            local v18 = v6[v16];
            if v18 then
                l_v3_0[v18.Num] = v1.Pack(l_v3_0[v18.Num], v17, v18.Bit, v18.Size);
                return;
            else
                rawset(v15, v16, v17);
                return;
            end;
        end
    });
    if v4 then
        local v19 = getmetatable(l_v3_0);
        setmetatable(l_v3_0, {
            __index = function(v20, v21) --[[ Line: 88 ]] --[[ Name: __index ]]
                -- upvalues: v19 (copy), l_v3_0 (copy), v4 (copy)
                local v22 = v19.__index(l_v3_0, v21);
                if v22 ~= nil then
                    return v22;
                else
                    local v23 = v4[v21];
                    if v23 then
                        return v23;
                    else
                        return (rawget(v20, v21));
                    end;
                end;
            end, 
            __newindex = v19.__newindex
        });
    end;
    return l_v3_0;
end;
return v0;