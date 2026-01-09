local v0 = {};
local function _(v1) --[[ Line: 12 ]] --[[ Name: isPart ]]
    local v2 = true;
    if v1.className ~= "Part" then
        v2 = true;
        if v1.className ~= "UnionOperation" then
            v2 = true;
            if v1.className ~= "WedgePart" then
                v2 = v1.className == "MeshPart";
            end;
        end;
    end;
    return v2;
end;
local function v4(v5) --[[ Line: 16 ]] --[[ Name: makeInvisible ]]
    -- upvalues: v4 (copy)
    if v5:FindFirstChild("NoMorph") then
        return;
    else
        local v6 = true;
        if v5.className ~= "Part" then
            v6 = true;
            if v5.className ~= "UnionOperation" then
                v6 = true;
                if v5.className ~= "WedgePart" then
                    v6 = v5.className == "MeshPart";
                end;
            end;
        end;
        if (v6 or v5.className == "Decal") and not v5:FindFirstChild("PreMorphTransparency") then
            v6 = Instance.new("NumberValue");
            v6.Parent = v5;
            v6.Name = "PreMorphTransparency";
            v6.Value = v5.Transparency;
            v5.Transparency = 1;
        end;
        for _, v8 in ipairs(v5:GetChildren()) do
            v4(v8);
        end;
        return;
    end;
end;
local function v30(v9, v10, v11) --[[ Line: 38 ]] --[[ Name: morphPart ]]
    local v12 = true;
    if v10.className ~= "Part" then
        v12 = true;
        if v10.className ~= "UnionOperation" then
            v12 = true;
            if v10.className ~= "WedgePart" then
                v12 = v10.className == "MeshPart";
            end;
        end;
    end;
    if not v12 then
        if not v10:IsA("Model") then
            return false;
        elseif v10:FindFirstChild("Middle") == nil then
            return false;
        end;
    end;
    local l_Name_0 = v10.Name;
    local l_v9_FirstChild_0 = v9:FindFirstChild(l_Name_0);
    if l_v9_FirstChild_0 == nil or l_v9_FirstChild_0:FindFirstChild("NoMorph") then
        return;
    else
        local v15 = v10:clone();
        v15.Name = "Morph" .. v11 .. l_Name_0;
        v15.Parent = v9;
        local l_v15_Children_0 = v15:GetChildren();
        local l_BoolValue_0 = Instance.new("BoolValue");
        l_BoolValue_0.Name = "IsMorph";
        l_BoolValue_0.Value = true;
        l_BoolValue_0.Parent = v15;
        local v18 = nil;
        v18 = if v12 then v15 else v15.Middle;
        local l_BoolValue_1 = Instance.new("BoolValue");
        l_BoolValue_1.Name = "Morph " .. v11;
        l_BoolValue_1.Parent = v15;
        l_BoolValue_1.Value = true;
        for v20 = 1, #l_v15_Children_0 do
            local v21 = l_v15_Children_0[v20];
            local v22 = true;
            if v21.className ~= "Part" then
                v22 = true;
                if v21.className ~= "UnionOperation" then
                    v22 = true;
                    if v21.className ~= "WedgePart" then
                        v22 = v21.className == "MeshPart";
                    end;
                end;
            end;
            if v22 then
                v22 = Instance.new("Weld");
                v22.Part0 = v18;
                v22.Part1 = l_v15_Children_0[v20];
                v21 = CFrame.new(v18.Position);
                local v23 = v18.CFrame:inverse() * v21;
                local v24 = l_v15_Children_0[v20].CFrame:inverse() * v21;
                v22.C0 = v23;
                v22.C1 = v24;
                v22.Parent = v18;
            end;
        end;
        local l_Weld_0 = Instance.new("Weld");
        l_Weld_0.Part0 = l_v9_FirstChild_0;
        l_Weld_0.Part1 = v18;
        l_Weld_0.C0 = CFrame.new(0, 0, 0);
        l_Weld_0.Parent = l_Weld_0.Part0;
        local l_v15_Children_1 = v15:GetChildren();
        for v27 = 1, #l_v15_Children_1 do
            local v28 = l_v15_Children_1[v27];
            local v29 = true;
            if v28.className ~= "Part" then
                v29 = true;
                if v28.className ~= "UnionOperation" then
                    v29 = true;
                    if v28.className ~= "WedgePart" then
                        v29 = v28.className == "MeshPart";
                    end;
                end;
            end;
            if v29 then
                l_v15_Children_1[v27].Anchored = false;
                l_v15_Children_1[v27].CanCollide = false;
            end;
        end;
        return true;
    end;
end;
local function v31(v32) --[[ Line: 110 ]] --[[ Name: demorph ]]
    -- upvalues: v31 (copy)
    local l_PreMorphTransparency_0 = v32:FindFirstChild("PreMorphTransparency");
    if l_PreMorphTransparency_0 then
        v32.Transparency = l_PreMorphTransparency_0.Value;
        l_PreMorphTransparency_0:Destroy();
    end;
    if v32:FindFirstChild("IsMorph") then
        v32:Destroy();
    end;
    for _, v35 in ipairs(v32:GetChildren()) do
        v31(v35);
    end;
end;
v0.MakeMorphable = function(v36) --[[ Line: 129 ]] --[[ Name: MakeMorphable ]]
    if v36:FindFirstChild("Morph") then
        return;
    else
        local l_ObjectValue_0 = Instance.new("ObjectValue");
        l_ObjectValue_0.Parent = v36;
        l_ObjectValue_0.Name = "Morph";
        l_ObjectValue_0.Value = nil;
        return;
    end;
end;
v0.Morph = function(v38, v39) --[[ Line: 182 ]] --[[ Name: Morph ]]
    -- upvalues: v0 (copy), v31 (copy), v4 (copy), v30 (copy)
    if not v38 then
        return false;
    else
        v0.MakeMorphable(v38);
        if type(v39) == "string" then
            if v39 == "None" then
                v39 = nil;
            else
                local l_Morphs_0 = game.ReplicatedStorage:FindFirstChild("Morphs");
                if not l_Morphs_0 then
                    return false;
                else
                    v39 = l_Morphs_0:FindFirstChild(v39);
                end;
            end;
        end;
        if v39 == nil then
            v0.Demorph(v38);
            return;
        else
            local l_Value_0 = v38.Morph.Value;
            if l_Value_0 == v39 then
                return;
            else
                v38.Morph.Value = v39;
                if l_Value_0 ~= nil then
                    v31(v38);
                end;
                l_Value_0 = v39;
                v4(v38);
                local l_Name_1 = v39.Name;
                for _, v44 in ipairs(v39:GetChildren()) do
                    v30(v38, v44, l_Name_1);
                end;
                return;
            end;
        end;
    end;
end;
v0.Demorph = function(v45) --[[ Line: 227 ]] --[[ Name: Demorph ]]
    -- upvalues: v0 (copy), v31 (copy)
    v0.MakeMorphable(v45);
    v31(v45);
    v45.Morph.Value = nil;
end;
return v0;