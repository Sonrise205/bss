return function(v0) --[[ Line: 4 ]] --[[ Name: effect ]]
    local l_Pos_0 = v0.Pos;
    if not l_Pos_0 then
        return;
    else
        local v2 = v0.Radius or 16;
        local v3 = v0.GoalRadius or v2;
        local v4 = v0.Dur or 0.25;
        local v5 = v0.Height or 0.1;
        local v6 = l_Pos_0 + Vector3.new(0, v5 * 0.5, 0);
        local v7 = v0.GoalHeight or 4;
        local v8 = v0.Color or Color3.fromRGB(255, 255, 255);
        local v9 = v2 * 2;
        local v10 = Vector3.new(v5, v9, v9);
        local v11 = v3 * 2;
        local v12 = Vector3.new(v7, v11, v11);
        local v13 = v0.Opacity or 0;
        local v14 = v0.GoalOpacity or 1;
        local v15 = 1 - v13;
        local v16 = 1 - v14;
        local v17 = script.Ring:Clone();
        v17.Transparency = v15;
        v17.Color = v8;
        v17.Size = v10;
        v17.Position = v6;
        local v18 = l_Pos_0 + Vector3.new(0, v7 * 0.5, 0);
        v17.Parent = game.Workspace.Particles;
        local v19 = require(game.ReplicatedStorage.NumberTween);
        local v20 = v0.GrowDur or 0.5;
        local v21 = nil;
        v21 = v19.new({
            Dur = v4, 
            EasingDir = Enum.EasingDirection.In, 
            EasingStyle = Enum.EasingStyle.Sine, 
            OnUpdate = function(v22) --[[ Line: 83 ]] --[[ Name: OnUpdate ]]
                -- upvalues: v20 (copy), v16 (copy), v15 (copy), v12 (copy), v10 (copy), v18 (copy), v6 (copy), v17 (copy)
                local v23 = nil;
                local v24 = nil;
                local v25 = nil;
                local v26 = nil;
                local v27 = nil;
                local v28 = nil;
                if v20 < v22 then
                    v25 = v16;
                    v26 = v15;
                    v22 = (v22 - v20) / (1 - v20);
                    v23 = v12;
                    v24 = v10;
                    v27 = v18;
                    v28 = v6;
                else
                    v25 = v15;
                    v26 = v16;
                    v22 = v22 / v20;
                    v23 = v10;
                    v24 = v12;
                    v27 = v6;
                    v28 = v18;
                end;
                v17.Transparency = v25 + (v26 - v25) * v22;
                v17.Size = v23:Lerp(v24, v22);
                v17.Position = v27:Lerp(v28, v22);
            end, 
            OnComplete = function() --[[ Line: 113 ]] --[[ Name: OnComplete ]]
                -- upvalues: v17 (copy)
                v17:Destroy();
            end
        });
        if v0.Delay then
            wait(v0.Delay);
        end;
        v21:Play();
        return;
    end;
end;