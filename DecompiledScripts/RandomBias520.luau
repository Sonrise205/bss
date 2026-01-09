return function(v0, v1, v2, v3, v4) --[[ Line: 3 ]] --[[ Name: randomBias ]]
    if not v4 then
        v4 = math.random;
    end;
    local v5 = v4() * (v1 - v0) + v0;
    local v6 = v4() * v3;
    return v5 * (1 - v6) + v2 * v6;
end;