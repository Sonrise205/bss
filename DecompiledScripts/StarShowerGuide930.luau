local l_TweenService_0 = game:GetService("TweenService");
local _ = game:GetService("Debris");
local _ = require(game.ReplicatedStorage.SoundTools);
return function(v3) --[[ Line: 10 ]] --[[ Name: run ]]
    -- upvalues: l_TweenService_0 (copy)
    local l_Pos1_0 = v3.Pos1;
    local l_Pos2_0 = v3.Pos2;
    local _ = v3.Dur or 2.5;
    local v7 = script["Star Shower Guide"]:Clone();
    v7.Transparency = 1;
    v7.Position = l_Pos1_0;
    v7.Size = Vector3.new(1.5399999618530273, 1.5399999618530273, 0.4765999913215637, 0);
    v7.Parent = game.Workspace.Particles;
    local v8 = l_TweenService_0:Create(v7, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = l_Pos1_0 + Vector3.new(0, 10, 0, 0), 
        Size = Vector3.new(6.159999847412109, 6.159999847412109, 1.9063999652862549, 0), 
        Transparency = 0.1
    });
    v8.Completed:Connect(function() --[[ Line: 38 ]]
        -- upvalues: l_TweenService_0 (ref), v7 (copy), l_Pos2_0 (copy), v8 (copy)
        wait(0.1);
        local v9 = l_TweenService_0:Create(v7, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Position = l_Pos2_0 + Vector3.new(0, 1, 0, 0), 
            Size = Vector3.new(23.099998474121094, 23.099998474121094, 7.1489996910095215, 0), 
            Transparency = 0.25
        });
        v9.Completed:Connect(function() --[[ Line: 51 ]]
            -- upvalues: v7 (ref), l_TweenService_0 (ref)
            wait(0.2);
            v7.PointLight:Destroy();
            v7.Sparkles.Enabled = false;
            v7.Transparency = 0.5;
            l_TweenService_0:Create(v7, TweenInfo.new(4, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                Orientation = Vector3.new(-90, 1440, 0, 0), 
                Transparency = 1, 
                Size = Vector3.new(0, 0, 0, 0)
            }):Play();
            wait(5);
            v7:Destroy();
        end);
        v9:Play();
        v8:Destroy();
    end);
    v8:Play();
end;