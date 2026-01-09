local _ = {};
local v1 = {};
local v2 = {};
local v3 = TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out, 0, false, 0.2);
local v4 = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
v2.Spawn = function(v5) --[[ Line: 32 ]]
    -- upvalues: v1 (copy), v2 (copy), v3 (copy)
    local l_Part_0 = v5.Part;
    if v1[l_Part_0] then
        v2.Destroy(v5);
    end;
    local v7 = script.EggMesh:Clone();
    if v5.Texture then
        v7.TextureID = v5.Texture;
    end;
    local v8 = l_Part_0.Size.Y / Vector3.new(1.9709999561309814, 2.9609999656677246, 2.3340001106262207, 0).Y;
    v7.Size = Vector3.new(5.309999942779541, 6.340000152587891, 5.382999897003174, 0) * v8;
    local v9 = l_Part_0.Position.Y - l_Part_0.Size.Y * 0.5 + v7.Size.Y * 0.5;
    v7.Position = Vector3.new(l_Part_0.Position.X, v9, l_Part_0.Position.Z);
    v7.Parent = l_Part_0;
    v7.Transparency = 1;
    game:GetService("TweenService"):Create(v7, v3, {
        Transparency = 0
    }):Play();
    local l_Weld_0 = Instance.new("Weld");
    l_Weld_0.Name = "ShellWeld";
    l_Weld_0.Part0 = l_Part_0;
    l_Weld_0.Part1 = v7;
    l_Weld_0.C0 = l_Part_0.CFrame:inverse();
    l_Weld_0.C1 = v7.CFrame:inverse();
    l_Weld_0.Parent = v7;
    v1[l_Part_0] = v7;
end;
v2.Destroy = function(v11) --[[ Line: 96 ]]
    -- upvalues: v1 (copy), v4 (copy)
    local l_Part_1 = v11.Part;
    local v13 = v1[l_Part_1];
    if not v13 then
        return;
    else
        v1[l_Part_1] = nil;
        v13.ShellWeld:Destroy();
        local l_LookVector_0 = l_Part_1.CFrame.LookVector;
        l_LookVector_0 = Vector3.new(l_LookVector_0.X, 0, l_LookVector_0.Z).Unit;
        v13.Velocity = Vector3.new(l_LookVector_0.X * -20, 75, l_LookVector_0.Z * -20);
        game:GetService("TweenService"):Create(v13, v4, {
            Transparency = 1
        }):Play();
        return;
    end;
end;
return function(v15) --[[ Line: 126 ]] --[[ Name: run ]]
    -- upvalues: v2 (copy)
    local v16 = v2[v15.Action];
    if not v16 then
        return;
    else
        v16(v15);
        return;
    end;
end;