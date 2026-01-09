local function _(v0) --[[ Line: 2 ]] --[[ Name: isPart ]]
    local v1 = true;
    if v0.className ~= "Part" then
        v1 = true;
        if v0.className ~= "UnionOperation" then
            v1 = true;
            if v0.className ~= "WedgePart" then
                v1 = v0.className == "MeshPart";
            end;
        end;
    end;
    return v1;
end;
local function v3(v4) --[[ Line: 6 ]] --[[ Name: makeInvisible ]]
    -- upvalues: v3 (copy)
    local v5 = true;
    if v4.className ~= "Part" then
        v5 = true;
        if v4.className ~= "UnionOperation" then
            v5 = true;
            if v4.className ~= "WedgePart" then
                v5 = v4.className == "MeshPart";
            end;
        end;
    end;
    if (v5 or v4.className == "Decal") and not v4:FindFirstChild("TransparencyBeforeMakingInvisible") then
        v5 = Instance.new("NumberValue");
        v5.Parent = v4;
        v5.Name = "TransparencyBeforeMakingInvisible";
        v5.Value = v4.Transparency;
        v4.Transparency = 1;
    end;
    for _, v7 in ipairs(v4:GetChildren()) do
        v3(v7);
    end;
end;
local function v8(v9) --[[ Line: 28 ]] --[[ Name: makeVisible ]]
    -- upvalues: v8 (copy)
    local v10 = true;
    if v9.className ~= "Part" then
        v10 = true;
        if v9.className ~= "UnionOperation" then
            v10 = true;
            if v9.className ~= "WedgePart" then
                v10 = v9.className == "MeshPart";
            end;
        end;
    end;
    if v10 or v9.className == "Decal" then
        v10 = v9:FindFirstChild("TransparencyBeforeMakingInvisible");
        if v10 then
            v9.Transparency = v10.Value;
            v10:Destroy();
        end;
    end;
    for _, v12 in ipairs(v9:GetChildren()) do
        v8(v12);
    end;
end;
return {
    MakeInvisible = function(v13) --[[ Line: 50 ]] --[[ Name: MakeInvisible ]]
        -- upvalues: v3 (copy)
        v3(v13);
    end, 
    MakeVisible = function(_) --[[ Line: 54 ]] --[[ Name: MakeVisible ]]

    end
};