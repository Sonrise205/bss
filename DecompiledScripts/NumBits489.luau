local v0 = {};
local v1 = true;
local v2 = require(game.ReplicatedStorage.Utils.Pow2Cache);
v0.PackCached = function(v3, v4, v5, v6) --[[ Line: 15 ]] --[[ Name: PackCached ]]
    -- upvalues: v2 (copy)
    local v7 = v2[v5];
    return v3 - (v3 % v2[v5 + v6] - v3 % v7) + v4 * v7;
end;
v0.UnpackCached = function(v8, v9, v10) --[[ Line: 39 ]] --[[ Name: UnpackCached ]]
    -- upvalues: v2 (copy)
    return (math.floor(v8 / v2[v9] % v2[v10]));
end;
v0.PackUncached = function(v11, v12, v13, v14) --[[ Line: 50 ]] --[[ Name: PackUncached ]]
    local v15 = 2 ^ v13;
    return v11 - (v11 % 2 ^ (v13 + v14) - v11 % v15) + v12 * v15;
end;
v0.UnpackUncached = function(v16, v17, v18) --[[ Line: 70 ]] --[[ Name: UnpackUncached ]]
    return (math.floor(v16 / 2 ^ v17 % 2 ^ v18));
end;
v0._AssignFuncs = function() --[[ Line: 78 ]] --[[ Name: _AssignFuncs ]]
    -- upvalues: v1 (ref), v0 (copy)
    if v1 then
        v0.Pack = v0.PackCached;
        v0.Unpack = v0.UnpackCached;
        return;
    else
        v0.Pack = v0.PackUncached;
        v0.Unpack = v0.UnpackUncached;
        return;
    end;
end;
v0._Test = function() --[[ Line: 91 ]] --[[ Name: _Test ]]
    -- upvalues: v0 (copy)
    local function v27(v19) --[[ Line: 96 ]] --[[ Name: subtest ]]
        -- upvalues: v0 (ref)
        local v20 = 0;
        local v21 = {
            {
                Name = "vL", 
                Index = 0, 
                Size = 3, 
                Value = 7
            }, 
            {
                Name = "vM", 
                Index = 3, 
                Size = 16, 
                Value = 10000 + v19
            }, 
            {
                Name = "vH", 
                Index = 19, 
                Size = 20, 
                Value = 800000 + v19
            }, 
            {
                Name = "vX", 
                Index = 39, 
                Size = 14, 
                Value = 1 + v19
            }
        };
        for _, v23 in ipairs(v21) do
            v20 = v0.Pack(v20, v23.Value, v23.Index, v23.Size);
        end;
        local v24 = 0;
        for _, v26 in ipairs(v21) do
            v24 = v24 + v0.Unpack(v20, v26.Index, v26.Size);
        end;
        return v24;
    end;
    local v28 = 0;
    local v29 = os.clock();
    for v30 = 1, 16000 do
        v28 = v28 + v27(v30);
    end;
    local v31 = os.clock() - v29;
    local _ = v31 / 16000;
    return v31;
end;
v0.Test = function() --[[ Line: 164 ]] --[[ Name: Test ]]
    -- upvalues: v1 (ref), v0 (copy)
    v1 = false;
    v0._AssignFuncs();
    local v33 = 0;
    for _ = 1, 100 do
        v33 = v33 + v0._Test();
    end;
    v1 = true;
    v0._AssignFuncs();
    local v35 = 0;
    for _ = 1, 100 do
        v35 = v35 + v0._Test();
    end;
    local v37 = v35 / v33;
    print("speedDif: ", v37);
end;
v0._AssignFuncs();
return v0;