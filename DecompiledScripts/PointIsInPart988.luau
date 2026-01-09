return function(v0, v1) --[[ Line: 2 ]] --[[ Name: partIntersectsPoint ]]
    local v2 = v1.CFrame:pointToObjectSpace(v0);
    v2 = Vector3.new(math.abs(v2.X), math.abs(v2.Y), (math.abs(v2.Z)));
    local v3 = v1.Size / 2;
    local v4 = v2.X <= v3.X;
    local v5 = v2.Y <= v3.Y;
    local v6 = v2.Z <= v3.Z;
    return v4 and v5 and v6;
end;