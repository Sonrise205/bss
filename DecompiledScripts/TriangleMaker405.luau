local v0 = {};
local _ = {
    Last = nil, 
    Part1 = nil, 
    Part2 = nil
};
local v2 = CFrame.Angles(3.141592653589793, 1.5707963267948966, 0);
local v3 = nil;
local v4 = nil;
local v5 = nil;
local v6 = nil;
local v7 = nil;
local _ = nil;
v3 = {
    [1] = Instance.new("WedgePart")
};
v3[1].Name = "Triangle";
v3[1].FormFactor = "Custom";
v3[1].Anchored = true;
v3[1].TopSurface = "Smooth";
v3[1].BottomSurface = "Smooth";
v3[1].BrickColor = BrickColor.new("Bright green");
v3[2] = v3[1]:Clone();
v3[2].TopSurface = "SmoothNoOutlines";
v3[2].BottomSurface = "SmoothNoOutlines";
v3[2].FrontSurface = "SmoothNoOutlines";
v3[2].BackSurface = "SmoothNoOutlines";
v3[2].LeftSurface = "SmoothNoOutlines";
v3[2].RightSurface = "SmoothNoOutlines";
v4 = {
    [1] = Instance.new("Part")
};
v4[1].BrickColor = BrickColor.new("Bright green");
v4[1].FormFactor = "Custom";
v4[1].Anchored = true;
v4[1].TopSurface = "Smooth";
v4[1].BottomSurface = "Smooth";
v4[2] = v4[1]:Clone();
v4[2].TopSurface = "SmoothNoOutlines";
v4[2].BottomSurface = "SmoothNoOutlines";
v4[2].FrontSurface = "SmoothNoOutlines";
v4[2].BackSurface = "SmoothNoOutlines";
v4[2].LeftSurface = "SmoothNoOutlines";
v4[2].RightSurface = "SmoothNoOutlines";
v5 = 0.01;
v6 = false;
v7 = false;
closest = function(v9, v10) --[[ Line: 29 ]] --[[ Name: closest ]]
    local v11 = {};
    repeat
        local v12 = nil;
        local v13 = nil;
        local v14 = nil;
        local v15 = nil;
        for v16 = 1, #v10 do
            v14 = (v9 - v10[v16]).magnitude;
            if v13 == nil or v14 < v13 then
                v12 = v10[v16];
                v15 = v16;
                v13 = v14;
            end;
        end;
        table.remove(v10, v15);
        table.insert(v11, v12);
    until #v10 == 0;
    return v11;
end;
createTriangle = function(v17, v18, v19, v20, v21) --[[ Line: 51 ]] --[[ Name: createTriangle ]]
    -- upvalues: v6 (ref), v3 (ref), v5 (ref), v2 (copy)
    local l_v17_0 = v17;
    local l_v18_0 = v18;
    local l_v19_0 = v19;
    local v25 = nil;
    local v26 = nil;
    local v27 = nil;
    local v28 = nil;
    local v29 = nil;
    local v30 = nil;
    local v31 = nil;
    local v32 = nil;
    local v33 = nil;
    local v34 = nil;
    local v35 = nil;
    local v36 = nil;
    local v37 = nil;
    local _ = nil;
    local v39 = nil;
    local v40 = nil;
    local v41 = nil;
    local _ = nil;
    v29 = (v17 - v18).magnitude + 0;
    v30 = (v17 - v19).magnitude + 0;
    v31 = (v18 - v19).magnitude + 0;
    v32 = (v29 + v30 + v31) / 2;
    v33 = math.sqrt(v32 * (v32 - v29) * (v32 - v30) * (v32 - v31));
    v25 = math.max(v29, v30, v31);
    if v25 == v29 then
        v18 = l_v17_0;
        v19 = l_v18_0;
        v17 = l_v19_0;
        v26 = v29;
        v27 = v30;
        v28 = v31;
    elseif v25 == v30 then
        v18 = l_v19_0;
        v19 = l_v17_0;
        v17 = l_v18_0;
        v26 = v30;
        v27 = v31;
        v28 = v29;
    elseif v25 == v31 then
        v26 = v31;
        v27 = v29;
        v28 = v30;
    end;
    v34 = v33 / (v26 / 2);
    v36 = math.asin(v34 / v27);
    v35 = math.asin(v34 / v28);
    v37 = 3.141592653589793 - v36 - v35;
    local v43 = false;
    local v44 = math.abs(1.5707963267948966 - v37);
    local v45 = nil;
    local v46 = nil;
    local v47 = nil;
    local v48 = nil;
    if v44 <= 0.01 and v20 == nil then
        v43 = true;
        v45 = v19 + (v17 - v19).unit * (v28 / 2);
        v46 = v45 + (v18 - v17).unit * (v27 / 2);
        v34 = v27;
        v47 = v28;
        v39 = (v17 - v19).unit;
        v40 = (v17 - v18).unit;
        v41 = (v17 - v19):Cross(v17 - v18).unit;
    else
        v47 = math.tan(1.5707963267948966 - v36) * v34;
        v45 = v18 + (v19 - v18).unit * v47;
        v46 = v18 + (v19 - v18).unit * (v47 / 2) + (v17 - v45).unit * (v34 / 2);
        v48 = v19 + (v18 - v19).unit * ((v26 - v47) / 2) + (v17 - v45).unit * (v34 / 2);
        v39 = (v45 - v18).unit;
        v40 = (v45 - v17).unit;
        v41 = (v45 - v18):Cross(v45 - v17).unit;
    end;
    local v49 = v6 == false and v3[2]:Clone() or v3[1]:Clone();
    v49.Size = Vector3.new(v21 or v5, v34, v47);
    v49.CFrame = CFrame.new(v46.x, v46.y, v46.z, v39.x, v40.x, v41.x, v39.y, v40.y, v41.y, v39.z, v40.z, v41.z) * v2;
    if v43 then
        return v49, nil;
    else
        v39 = (v45 - v19).unit;
        v40 = (v45 - v17).unit;
        v41 = (v45 - v19):Cross(v45 - v17).unit;
        local v50 = v49:Clone();
        v50.Size = Vector3.new(v21 or v5, v34, v26 - v47);
        v50.CFrame = CFrame.new(v48.x, v48.y, v48.z, v39.x, v40.x, v41.x, v39.y, v40.y, v41.y, v39.z, v40.z, v41.z) * v2;
        return v49, v50;
    end;
end;
v0.FromPoints = function(v51, v52, v53) --[[ Line: 149 ]] --[[ Name: FromPoints ]]
    return createTriangle(v51, v52, v53);
end;
return v0;