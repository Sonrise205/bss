local function _(v0) --[[ Line: 3 ]] --[[ Name: shallowCopyArray ]]
    local v1 = {};
    for v2 = 1, #v0 do
        v1[v2] = v0[v2];
    end;
    return v1;
end;
local v4 = {
    series = {}
};
v4.series.sum = function(v5) --[[ Line: 23 ]]
    local v6 = 0;
    for v7 = 1, #v5 do
        v6 = v6 + v5[v7];
    end;
    return v6;
end;
v4.series.mean = function(v8) --[[ Line: 38 ]]
    -- upvalues: v4 (copy)
    return v4.series.sum(v8) / #v8;
end;
v4.series.median = function(v9) --[[ Line: 49 ]]
    local v10 = #v9;
    local v11 = {};
    for v12 = 1, #v9 do
        v11[v12] = v9[v12];
    end;
    local l_v11_0 = v11;
    table.sort(l_v11_0);
    if v10 % 2 == 0 then
        return (l_v11_0[v10 / 2] + l_v11_0[v10 / 2 + 1]) / 2;
    else
        return l_v11_0[math.ceil(v10 / 2)];
    end;
end;
v4.series.mode = function(v14) --[[ Line: 71 ]]
    local v15 = {};
    for v16 = 1, #v14 do
        v15[v16] = v14[v16];
    end;
    local l_v15_0 = v15;
    table.sort(l_v15_0);
    v15 = {
        l_v15_0[1]
    };
    local v18 = 1;
    local v19 = l_v15_0[1];
    local v20 = 1;
    for v21 = 2, #l_v15_0 do
        if l_v15_0[v21] == v19 then
            v20 = v20 + 1;
        else
            v19 = l_v15_0[v21];
            v20 = 1;
        end;
        if v20 == v18 then
            table.insert(v15, v19);
        elseif v18 < v20 then
            v15 = {
                v19
            };
            v18 = v20;
        end;
    end;
    if #v15 == 1 then
        return v15[1];
    else
        return v15;
    end;
end;
v4.series.variance = function(v22) --[[ Line: 109 ]]
    -- upvalues: v4 (copy)
    local v23 = v4.series.mean(v22);
    local v24 = 0;
    for v25 = 1, #v22 do
        local v26 = v22[v25] - v23;
        v24 = v24 + v26 * v26;
    end;
    return v24 / #v22;
end;
v4.series.standardDeviation = function(v27) --[[ Line: 126 ]]
    -- upvalues: v4 (copy)
    return (math.sqrt((v4.series.variance(v27))));
end;
v4.series.getExtremes = function(v28) --[[ Line: 135 ]]
    assert(#v28 > 0, "Cannot find extremes on an empty list");
    local v29 = v28[1];
    local v30 = v28[1];
    for v31 = 2, #v28 do
        v29 = math.min(v28[v31], v29);
        v30 = math.max(v28[v31], v30);
    end;
    return v29, v30;
end;
v4.series.generate = function(v32, v33, ...) --[[ Line: 156 ]]
    local v34 = {};
    for v35 = 1, v32 do
        v34[v35] = v33(...);
    end;
    return v34;
end;
v4.distributions = {};
v4.distributions.standardNormal = function() --[[ Line: 176 ]]
    local v36 = nil;
    local v37 = nil;
    repeat
        v36 = math.random();
        v37 = math.random();
    until v36 > 1.0E-4;
    return math.sqrt(math.log(v36) * -2) * math.cos(6.283185307179586 * v37);
end;
v4.distributions.normal = function(v38, v39) --[[ Line: 192 ]]
    -- upvalues: v4 (copy)
    return v4.distributions.standardNormal() * math.sqrt(v39) + v38;
end;
v4.distributions.exponential = function(v40) --[[ Line: 201 ]]
    return -math.log(1 - math.random()) / v40;
end;
v4.distributions.bernoulli = function(v41) --[[ Line: 212 ]]
    if v41 <= math.random() then
        return 1;
    else
        return 0;
    end;
end;
v4.distributions.binomial = function(v42, v43) --[[ Line: 226 ]]
    -- upvalues: v4 (copy)
    local v44 = 0;
    for _ = 1, v42 do
        v44 = v44 + v4.distributions.bernoulli(v43);
    end;
    return v44;
end;
v4.distributions.standardDiscrete = function(v46, v47) --[[ Line: 242 ]]
    assert(#v46 == #v47, "Distribution and values array lengths do not match");
    local v48 = math.random();
    local v49 = 0;
    for v50 = 1, #v46 do
        v49 = v49 + v46[v50];
        if v48 <= v49 then
            return v47[v50];
        end;
    end;
    return v47[#v47];
end;
v4.distributions.geometric = function(v51) --[[ Line: 265 ]]
    return (math.floor(math.log(math.random()) / math.log(1 - v51)));
end;
return v4;