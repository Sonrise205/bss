local v0 = {};
v0.__index = v0;
local v1 = require(script.DBQCharStamps);
local v2 = {
    "?", 
    "~", 
    "{", 
    "&", 
    "*"
};
v0.New = function(v3) --[[ Line: 13 ]] --[[ Name: New ]]
    -- upvalues: v2 (copy), v0 (copy)
    local v4 = {
        ID = v3.ID or 1, 
        X = v3.X or 0, 
        Y = v3.Y or 0, 
        Char = " ", 
        CharIndex = 0, 
        Flowers = nil, 
        CharCycle = v3.CharCycle or v2
    };
    local v5 = {};
    v4.Flowers = v5;
    local v6 = "FP" .. v3.FieldID .. "-";
    local l_Flowers_0 = workspace:WaitForChild("Flowers");
    for v8 = 1, 8 do
        local v9 = {};
        v5[v8] = v9;
        local v10 = v4.Y + (v8 - 1);
        for v11 = 1, 8 do
            local v12 = v6 .. v4.X + (v11 - 1) .. "-" .. v10;
            local l_l_Flowers_0_FirstChild_0 = l_Flowers_0:FindFirstChild(v12);
            if not l_l_Flowers_0_FirstChild_0 then
                print("could not find " .. v12 .. " zoneID:" .. v3.FieldID);
            end;
            v9[v11] = l_l_Flowers_0_FirstChild_0;
        end;
    end;
    local v14 = nil;
    local v15 = nil;
    local v16 = nil;
    local v17 = nil;
    local l_Position_0 = v5[1][1].Position;
    local l_Position_1 = v5[8][8].Position;
    v14 = l_Position_0.X;
    v16 = l_Position_0.Z;
    v15 = l_Position_1.X;
    v17 = l_Position_1.Z;
    local l_Y_0 = l_Position_0.Y;
    v4.BoundingMin = Vector3.new(v14, l_Y_0 - 10, v16);
    v4.BoundingMax = Vector3.new(v15, l_Y_0 + 20, v17);
    v4.FlowerPartColor = v5[1][1].Color;
    setmetatable(v4, v0);
    return v4;
end;
v0.GetCharIndex = function(v21) --[[ Line: 86 ]] --[[ Name: GetCharIndex ]]
    local l_Char_0 = v21.Char;
    local v23 = nil;
    if l_Char_0 == " " then
        v23 = 1;
    else
        for v24, v25 in ipairs(v21.CharCycle) do
            if v25 == l_Char_0 then
                v23 = v24;
                break;
            end;
        end;
        if not v23 then
            v23 = 1;
        end;
    end;
    v21.CharIndex = v23;
    return v23;
end;
v0.ClearCharStamp = function(v26, v27) --[[ Line: 106 ]] --[[ Name: ClearCharStamp ]]
    -- upvalues: v1 (copy)
    if not v27 then
        v27 = v26.Char;
    end;
    local v28 = v1[v27];
    local l_Flowers_1 = v26.Flowers;
    local v30 = Color3.new(1, 1, 1);
    for v31, v32 in ipairs(v28) do
        for v33, v34 in ipairs(v32) do
            if v34 == "X" then
                local v35 = l_Flowers_1[v31][v33];
                v35.Color = v26.FlowerPartColor;
                v35.TopTexture.Color3 = v30;
            end;
        end;
    end;
end;
v0.DrawCharStamp = function(v36, v37) --[[ Line: 134 ]] --[[ Name: DrawCharStamp ]]
    -- upvalues: v1 (copy)
    if not v37 then
        v37 = v36.Char;
    end;
    local v38 = v1[v37];
    local l_Flowers_2 = v36.Flowers;
    local v40 = Color3.new(0, 0.1, 0);
    for v41, v42 in ipairs(v38) do
        for v43, v44 in ipairs(v42) do
            if v44 == "X" then
                local v45 = l_Flowers_2[v41][v43];
                v45.Color = v40;
                v45.TopTexture.Color3 = Color3.new(0, 0.2, 0);
            end;
        end;
    end;
end;
v0.SetChar = function(v46, v47, v48) --[[ Line: 163 ]] --[[ Name: SetChar ]]
    if v46.Char == v47 then
        return;
    else
        local l_Char_1 = v46.Char;
        v46.Char = v47;
        if not v48 then
            v46:GetCharIndex();
        end;
        v46:ClearCharStamp(l_Char_1);
        v46:DrawCharStamp(v47);
        return;
    end;
end;
v0.IncCharIndex = function(v50) --[[ Line: 182 ]] --[[ Name: IncCharIndex ]]
    local v51 = v50.CharIndex % #v50.CharCycle + 1;
    local v52 = v50.CharCycle[v51];
    v50.CharIndex = v51;
    v50:SetChar(v52, true);
end;
v0.ContainsPoint = function(v53, v54) --[[ Line: 194 ]] --[[ Name: ContainsPoint ]]
    local l_BoundingMin_0 = v53.BoundingMin;
    local l_BoundingMax_0 = v53.BoundingMax;
    if v54.Y < l_BoundingMin_0.Y or v54.Y > l_BoundingMax_0.Y then
        return false;
    elseif v54.X < l_BoundingMin_0.X or v54.X > l_BoundingMax_0.X then
        return false;
    elseif v54.Z < l_BoundingMin_0.Z or v54.Z > l_BoundingMax_0.Z then
        return false;
    else
        return true;
    end;
end;
return v0;