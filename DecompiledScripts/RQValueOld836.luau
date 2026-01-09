local v0 = {};
local v1 = require(game.ReplicatedStorage.RandomBias);
local _ = {
    Value = {
        0, 
        1
    }, 
    Bias = {
        100, 
        1
    }, 
    Resolution = 0.01, 
    Chance = 1
};
local function v3(v4, v5, v6) --[[ Line: 16 ]] --[[ Name: _resolveValueFromQ ]]
    -- upvalues: v3 (copy), v1 (copy)
    if not v6 then
        v6 = math.random;
    end;
    if type(v4) == "number" then
        return v4;
    else
        local l_Chance_0 = v4.Chance;
        if l_Chance_0 then
            l_Chance_0 = v3(l_Chance_0, v5, v6);
            if not l_Chance_0 then
                return nil;
            elseif l_Chance_0 <= v6() then
                return nil;
            end;
        end;
        local v8 = v4.Value or v4;
        local v9 = type(v8);
        local v10 = nil;
        local v11 = nil;
        if v9 == "number" then
            return v8;
        else
            v10 = v8[1];
            v11 = v8[2];
            if v4.Linear then
                local v12 = nil;
                v12 = type(v4.Linear) == "boolean" and 1 or v4.Linear;
                v8 = v10 + (v11 - v10) * math.min(1, v5 / v12);
            else
                local v13 = v4.Bias or {
                    1, 
                    1
                };
                local v14 = v13[2] * v5 / math.max(1, v13[1] * (1 - v5));
                local v15 = v10 + (v11 - v10) * v14;
                v8 = v1(v10, v11, v15, 1, v6);
            end;
            local l_Resolution_0 = v4.Resolution;
            if l_Resolution_0 then
                v8 = math.floor(v8 / l_Resolution_0 + 0.5) * l_Resolution_0;
            end;
            return v8;
        end;
    end;
end;
v0.Resolve = v3;
return v0;