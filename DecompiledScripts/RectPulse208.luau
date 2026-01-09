local v0 = {};
local v1 = require(game.ReplicatedStorage.NumberTween);
v0.Run = function(v2) --[[ Line: 23 ]] --[[ Name: Run ]]
    -- upvalues: v1 (copy)
    local l_BoundsMin_0 = v2.BoundsMin;
    local l_BoundsMax_0 = v2.BoundsMax;
    local l_StartY_0 = v2.StartY;
    local l_EndY_0 = v2.EndY;
    local l_Color_0 = v2.Color;
    local v8 = v2.Dur or 1;
    local v9 = l_BoundsMax_0 - l_BoundsMin_0;
    v9 = Vector2.new(v9.X - 1, v9.Y - 1);
    local v10 = Vector3.new(l_BoundsMin_0.X + v9.X * 0.5, l_EndY_0, l_BoundsMin_0.Y + v9.Y * 0.5);
    local v11 = Vector3.new(v9.X, 0.5, v9.Y);
    local _ = Vector3.new(v9.X, 8, v9.Y);
    local v13 = l_BoundsMin_0.X + v9.X * 0.5;
    local v14 = l_BoundsMin_0.Y + v9.Y * 0.5;
    local v15 = l_EndY_0 - l_StartY_0;
    local v16 = Vector3.new(l_BoundsMin_0.X + 0.5 + v9.X * 0.5, l_StartY_0, l_BoundsMin_0.Y + 0.5 + v9.Y * 0.5);
    local v17 = v2.TransStart or 1;
    local v18 = v2.TransEnd or 0.7;
    local v19 = script.Part:Clone();
    v19.Position = v16;
    v19.Size = v11;
    v19.Color = l_Color_0;
    v19.Transparency = v17;
    v19.Parent = workspace.Particles;
    local v31 = v1.new({
        Dur = v8, 
        EasingStyle = Enum.EasingStyle.Sine, 
        EasingDir = Enum.EasingDirection.InOut, 
        OnUpdate = function(v20) --[[ Line: 63 ]] --[[ Name: OnUpdate ]]
            -- upvalues: l_StartY_0 (copy), v15 (copy), v19 (copy), v13 (copy), v14 (copy), v17 (copy), v18 (copy), v10 (copy), v9 (ref)
            local v21 = l_StartY_0 + v15 * v20;
            v19.Position = Vector3.new(v13, v21, v14);
            local l_v17_0 = v17;
            local l_v18_0 = v18;
            local l_CurrentCamera_0 = game.Workspace.CurrentCamera;
            v19.Material = Enum.Material.Neon;
            if l_CurrentCamera_0 then
                local v25 = l_CurrentCamera_0.CFrame.Position - v10;
                v25 = v25:Dot(v25);
                if v25 > 160000 then
                    v25 = math.sqrt(v25);
                    if v25 > 20000 then
                        v19.Material = Enum.Material.Glass;
                    end;
                    local v26 = math.min(1, (v25 - 400) / 800);
                    l_v17_0 = 1 - v26 * 0.5;
                    l_v18_0 = v26 * 0.6 + 0.1;
                end;
            end;
            if v20 < 0.75 then
                local v27 = v20 / 0.75;
                local v28 = 0.5 + 7.5 * v20;
                v19.Size = Vector3.new(v9.X, v28, v9.Y);
                v19.Transparency = l_v17_0 + (l_v18_0 - l_v17_0) * v27 * v27;
                return;
            else
                local v29 = (v20 - 0.75) / 0.25;
                local v30 = 8 - 7.5 * v29;
                v19.Size = Vector3.new(v9.X, v30, v9.Y);
                v19.Transparency = l_v18_0 + (l_v17_0 - l_v18_0) * v29 * v29;
                return;
            end;
        end, 
        OnComplete = function() --[[ Line: 129 ]] --[[ Name: OnComplete ]]
            -- upvalues: v19 (copy)
            v19:Destroy();
        end
    });
    v31:Play();
    return v31, v19;
end;
return v0;