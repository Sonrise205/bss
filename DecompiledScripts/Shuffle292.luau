return function(v0) --[[ Line: 1 ]] --[[ Name: shuffle ]]
    local v1 = #v0;
    for v2 = v1, 1, -1 do
        local v3 = math.random(v1);
        local v4 = v0[v3];
        local v5 = v0[v2];
        v0[v2] = v4;
        v0[v3] = v5;
    end;
    return v0;
end;