local _ = {};
local _ = require(game.ReplicatedStorage.ParticleTools);
local l_TweenService_0 = game:GetService("TweenService");
return function(v3) --[[ Line: 6 ]] --[[ Name: run ]]
    -- upvalues: l_TweenService_0 (copy)
    local v4 = v3.Height or 50;
    local v5 = v3.Radius or 10;
    local v6 = v3.Dur or 0.5;
    if v3.Delay and v3.Delay > 0 then
        wait(v3.Delay);
    end;
    local v7 = v5 + v5;
    local l_Pos_0 = v3.Pos;
    local v9 = Vector3.new(l_Pos_0.X, l_Pos_0.Y + v4, l_Pos_0.Z);
    local v10 = Vector3.new(l_Pos_0.X, l_Pos_0.Y, l_Pos_0.Z);
    if v3.Reverse then
        local l_v9_0 = v9;
        v9 = v10;
        v10 = l_v9_0;
    end;
    local v12 = Vector3.new(0.5, v7, v7);
    local v13 = Vector3.new(v4, v7, v7);
    local v14 = script.Spotlight:Clone();
    v14.Size = v12;
    v14.Position = v9;
    if v3.Rect then
        v14.Shape = "Block";
    end;
    if v3.Color then
        v14.Color = v3.Color;
    end;
    v14.Parent = game.Workspace.Particles;
    local v15 = l_TweenService_0:Create(v14, TweenInfo.new(v6, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
        Position = v10, 
        Transparency = 1
    });
    v15.Completed:Connect(function() --[[ Line: 67 ]]
        -- upvalues: v14 (copy), v15 (copy)
        v14:Destroy();
        v15:Destroy();
    end);
    v15:Play();
    local v16 = l_TweenService_0:Create(v14, TweenInfo.new(v6 * 0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, true), {
        Size = v13
    });
    v16.Completed:Connect(function() --[[ Line: 81 ]]
        -- upvalues: v16 (copy)
        v16:Destroy();
    end);
    v16:Play();
end;