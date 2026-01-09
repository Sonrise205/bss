local v0 = {
    BACK = 1, 
    FRONT = 0, 
    INTERSECT = 2, 
    ALIGN_ANY = 0, 
    ALIGN_XY_AXIS = 1, 
    ALIGN_YZ_AXIS = 2, 
    ALIGN_XZ_AXIS = 3
};
local v10 = {
    Distance = function(v1, v2) --[[ Line: 37 ]]
        return v1.A * v2.X + v1.B * v2.Y + v1.C * v2.Z - v1.D;
    end, 
    ClassifyPoint = function(v3, v4, v5) --[[ Line: 45 ]]
        if not v5 then
            v5 = 0.001;
        end;
        local v6 = v3:Distance(v4);
        if v6 < -v5 then
            return 1;
        elseif v5 < v6 then
            return 0;
        else
            return 2;
        end;
    end, 
    PointIsInFront = function(v7, v8, _) --[[ Line: 65 ]]
        return v7:ClassifyPoint(v8) == 0;
    end
};
v0.FromNormalAndPoint = function(v11, v12) --[[ Line: 74 ]] --[[ Name: FromNormalAndPoint ]]
    -- upvalues: v10 (copy)
    local v13 = {
        A = v11.X, 
        B = v11.Y, 
        C = v11.Z
    };
    v13.D = v13.A * v12.X + v13.B * v12.Y + v13.C * v12.Z;
    if v13.B == 0 and v13.C == 0 then
        v13.Alignment = 2;
    elseif v13.A == 0 and v13.B == 0 then
        v13.Alignment = 1;
    elseif v13.A == 0 and v13.C == 0 then
        v13.Alignment = 1;
    else
        v13.Alignment = 0;
    end;
    for v14, v15 in pairs(v10) do
        v13[v14] = v15;
    end;
    return v13;
end;
v0.FromPoints = function(v16, v17, v18) --[[ Line: 106 ]] --[[ Name: FromPoints ]]
    local v19 = v17.X - v16.X;
    local v20 = v17.Y - v16.Y;
    local v21 = v17.Z - v16.Z;
    local v22 = v18.X - v16.X;
    local v23 = v18.Y - v16.Y;
    local v24 = v18.Z - v16.Z;
    local v25 = v20 * v24 - v21 * v23;
    local v26 = v21 * v22 - v19 * v24;
    local v27 = v19 * v23 - v20 * v22;
    local v28 = v25 * v16.X + v26 * v16.Y + v27 * v16.Z;
    local v29 = nil;
    v29 = v25 == 0 and v26 == 0 and 1 or v26 == 0 and v27 == 0 and 2 or v25 == 0 and v27 == 0 and 3 or 0;
    return {
        A = v25, 
        B = v26, 
        C = v27, 
        D = v28, 
        Alignment = v29
    };
end;
return v0;