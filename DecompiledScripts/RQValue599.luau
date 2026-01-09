local v0 = {};
local v1 = require(game.ReplicatedStorage.RandomBias);
v0.Test = function() --[[ Line: 22 ]] --[[ Name: Test ]]
    -- upvalues: v0 (copy)
    local v2 = {
        Value = {
            1, 
            10
        }, 
        Bias = {
            1, 
            1
        }, 
        Resolution = 1, 
        Chance = 1
    };
    v2 = {
        Stat = "AbilityPollen", 
        Value = {
            1.01, 
            1.05
        }, 
        Bias = {
            5, 
            1
        }, 
        Resolution = 0.01, 
        Chance = 1
    };
    local l_random_0 = math.random;
    local v4 = {};
    local v5 = 0;
    for _ = 1, 1000000 do
        local v7 = v0.Resolve(v2, 1, l_random_0) or 0;
        v5 = v5 + v7;
        v4[v7] = (v4[v7] or 0) + 1;
    end;
    local v8 = v5 / 1000000;
    local v9 = 0;
    for _, v11 in pairs(v4) do
        v9 = v9 + v11;
    end;
    local v12 = require(game.ReplicatedStorage.Utils.DecimalShorten);
    for v13, v14 in pairs(v4) do
        local v15 = v14 / v9;
        print(v13 .. ": " .. v14 .. " (" .. v12(v15) * 100 .. "%)");
    end;
    local v16 = 1;
    if v2.Bias then
        v16 = v2.Bias[1];
    end;
    print("quality: " .. 1 .. " biasLow " .. v16 .. " avg value: " .. v8);
end;
local function v17(v18, v19, v20, v21) --[[ Line: 83 ]] --[[ Name: _resolveValueFromQ ]]
    -- upvalues: v0 (copy), v17 (copy), v1 (copy)
    if v21 then
        return v0.OldResolve(v18, v19, v20);
    else
        if not v20 then
            v20 = math.random;
        end;
        if type(v18) == "number" then
            return v18;
        else
            local l_Chance_0 = v18.Chance;
            if l_Chance_0 then
                l_Chance_0 = v17(l_Chance_0, v19, v20);
                if not l_Chance_0 then
                    return nil;
                elseif l_Chance_0 <= v20() then
                    return nil;
                end;
            end;
            local v23 = v18.Value or v18;
            local v24 = type(v23);
            local v25 = nil;
            local v26 = nil;
            if v24 == "number" then
                return v23;
            else
                if v23.Value then
                    v23 = v17(v23, v19, v20, v21);
                else
                    v25 = v23[1];
                    v26 = v23[2];
                    if not v25 or not v26 then
                        warn("invalid value params");
                        print(v18);
                    end;
                    v19 = math.clamp(v19, 0, 1);
                    if v18.ScalingPower then
                        v19 = math.pow(v19, v18.ScalingPower);
                    end;
                    if v18.Linear or v18.ScalingPower and not v18.Bias then
                        local v27 = nil;
                        v27 = if v18.Linear then type(v18.Linear) == "boolean" and 1 or v18.Linear else 1;
                        v23 = v25 + (v26 - v25) * math.min(1, v19 / v27);
                    else
                        local v28 = nil;
                        if v19 > 1 then
                            v28 = v26;
                        else
                            local l_Bias_0 = v18.Bias;
                            if not l_Bias_0 then
                                v28 = v25 + (v26 - v25) * v19;
                            else
                                local v30 = l_Bias_0[2];
                                local v31 = l_Bias_0[1];
                                if v30 ~= 1 then
                                    v31 = v31 / v30;
                                end;
                                local v32 = math.pow(v19, 1 + (v31 - 1) * 0.5);
                                v28 = v25 * (1 - v32) + v26 * v32;
                            end;
                        end;
                        v23 = v1(v25, v26, v28, 1, v20);
                    end;
                end;
                local l_Resolution_0 = v18.Resolution;
                if l_Resolution_0 then
                    v23 = math.floor(v23 / l_Resolution_0 + 0.5) * l_Resolution_0;
                end;
                return v23;
            end;
        end;
    end;
end;
local function v48(v34, v35, v36) --[[ Line: 237 ]] --[[ Name: _resolveValueFromQAlt ]]
    -- upvalues: v0 (copy), v17 (copy), v1 (copy)
    if not v36 then
        v36 = math.random;
    end;
    if type(v34) == "number" then
        return v34;
    elseif v34.OldResolve then
        return v0.OldResolve(v34, v35, v36);
    else
        local l_Chance_1 = v34.Chance;
        if l_Chance_1 then
            l_Chance_1 = v17(l_Chance_1, v35, v36);
            if not l_Chance_1 then
                return nil;
            elseif l_Chance_1 <= v36() then
                return nil;
            end;
        end;
        local v38 = v34.Value or v34;
        local v39 = type(v38);
        local v40 = nil;
        local v41 = nil;
        if v39 == "number" then
            return v38;
        else
            v40 = v38[1];
            v41 = v38[2];
            v35 = math.clamp(v35, 0, 1);
            if v34.ScalingPower then
                v35 = math.pow(v35, v34.ScalingPower);
            end;
            if v34.Linear or v34.ScalingPower and not v34.Bias then
                local v42 = nil;
                v42 = if v34.Linear then type(v34.Linear) == "boolean" and 1 or v34.Linear else 1;
                v38 = v40 + (v41 - v40) * math.min(1, v35 / v42);
            else
                local v43 = nil;
                if v35 >= 1 then
                    v43 = 0;
                else
                    local l_Bias_1 = v34.Bias;
                    if not l_Bias_1 then
                        v43 = 1 - v35;
                    else
                        local v45 = l_Bias_1[2];
                        local v46 = l_Bias_1[1];
                        if v45 ~= 1 then
                            v46 = v46 / v45;
                        end;
                        v43 = v46 * (1 - v35);
                    end;
                end;
                v38 = v1(v40, v41, v40, v43, v36);
            end;
            local l_Resolution_1 = v34.Resolution;
            if l_Resolution_1 then
                v38 = math.floor(v38 / l_Resolution_1 + 0.5) * l_Resolution_1;
            end;
            return v38;
        end;
    end;
end;
local function v49(v50, v51, v52) --[[ Line: 375 ]] --[[ Name: _resolveValueFromQOld ]]
    -- upvalues: v49 (copy), v1 (copy)
    if not v52 then
        v52 = math.random;
    end;
    if type(v50) == "number" then
        return v50;
    else
        local l_Chance_2 = v50.Chance;
        if l_Chance_2 then
            l_Chance_2 = v49(l_Chance_2, v51, v52);
            if not l_Chance_2 then
                return nil;
            elseif l_Chance_2 <= v52() then
                return nil;
            end;
        end;
        local v54 = v50.Value or v50;
        local v55 = type(v54);
        local v56 = nil;
        local v57 = nil;
        if v55 == "number" then
            return v54;
        else
            v56 = v54[1];
            v57 = v54[2];
            if v50.Linear then
                local v58 = nil;
                v58 = type(v50.Linear) == "boolean" and 1 or v50.Linear;
                v54 = v56 + (v57 - v56) * math.min(1, v51 / v58);
            else
                local v59 = v50.Bias or {
                    1, 
                    1
                };
                local v60 = v59[2] * v51 / math.max(1, v59[1] * (1 - v51));
                local v61 = v56 + (v57 - v56) * v60;
                v54 = v1(v56, v57, v61, 1, v52);
            end;
            local l_Resolution_2 = v50.Resolution;
            if l_Resolution_2 then
                v54 = math.floor(v54 / l_Resolution_2 + 0.5) * l_Resolution_2;
            end;
            return v54;
        end;
    end;
end;
v0.Resolve = v17;
v0.OldResolve = v49;
v0.AltResolve = v48;
return v0;