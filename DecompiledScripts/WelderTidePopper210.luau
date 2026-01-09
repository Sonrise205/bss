return function(v0, v1) --[[ Line: 3 ]] --[[ Name: run ]]
    if v1 == nil then
        v1 = {
            Anchored = false
        };
    end;
    local function v2(v3) --[[ Line: 15 ]] --[[ Name: eraseWelds ]]
        -- upvalues: v2 (copy)
        for _, v5 in pairs(v3:GetChildren()) do
            v2(v5);
        end;
        if v3:IsA("Weld") then
            print("destroyed weld");
            v3:Destroy();
        end;
    end;
    v2(v0);
    local v6 = {};
    local v7 = nil;
    local function v10(v8) --[[ Line: 36 ]] --[[ Name: addX ]]
        -- upvalues: v7 (ref), v6 (copy)
        if string.sub(v8.Name, 1, 3) == "Orb" then
            print("name is orb");
            return;
        else
            if v8:IsA("BasePart") and v8:FindFirstChild("Unweldable") == nil then
                v8.CanCollide = false;
                if v7 then
                    local l_Weld_0 = Instance.new("Weld");
                    l_Weld_0.Name = ("%s_Weld"):format(v8.Name);
                    l_Weld_0.Part0 = v7;
                    l_Weld_0.Part1 = v8;
                    l_Weld_0.C0 = v7.CFrame:inverse();
                    l_Weld_0.C1 = v8.CFrame:inverse();
                    l_Weld_0.Parent = v7;
                end;
                v7 = v8;
                table.insert(v6, v8);
            end;
            return;
        end;
    end;
    local function v11(v12) --[[ Line: 61 ]] --[[ Name: Scan ]]
        -- upvalues: v10 (copy), v11 (copy)
        v10(v12);
        for _, v14 in pairs(v12:GetChildren()) do
            v11(v14);
        end;
    end;
    v10(v0);
    for _, v16 in pairs(v0:GetChildren()) do
        v11(v16);
    end;
    for _, v18 in pairs(v6) do
        for v19, v20 in pairs(v1) do
            if v19 == "Anchored" then
                v18.Anchored = v20;
            elseif v19 == "CanCollide" then
                v18.CanCollide = v20;
            elseif v19 == "Lightweight" and v20 then
                v18.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0, 0, 0);
            elseif v19 == "CastShadow" then
                v18.CastShadow = v20;
            end;
        end;
    end;
end;