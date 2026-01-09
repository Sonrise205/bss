local _ = {};
local _ = game:GetService("TweenService");
return function(v2) --[[ Line: 6 ]] --[[ Name: run ]]
    local v3 = v2.Length or 50;
    local v4 = v2.Radius or 10;
    local _ = v2.Dur or 0.5;
    if v2.Delay and v2.Delay > 0 then
        wait(v2.Delay);
    end;
    local v6 = v4 + v4;
    local _ = v2.Pos;
    local l_Start_0 = v2.Start;
    local l_Goal_0 = v2.Goal;
    local v10 = l_Goal_0 - l_Start_0;
    local v11 = v10:Dot(v10);
    if v11 <= 0.1 then
        return;
    else
        local v12 = math.pow(v11, 0.5);
        local v13 = 1 / v12;
        local v14 = Vector3.new(v10.X * v13, v10.Y * v13, v10.Z * v13);
        local v15 = v3 * 0.5 * v14;
        local v16 = l_Start_0 + v15;
        local v17 = l_Goal_0 - v15;
        local v18 = script.Spotlight:Clone();
        if v2.Color then
            v18.Color = v2.Color;
        end;
        v18.Parent = workspace;
        local v19 = v3 / v12;
        local v20 = 1 / v19;
        local v21 = CFrame.Angles(0, 1.5707963267948966, 0);
        local function v29(v22) --[[ Line: 56 ]] --[[ Name: updateProgression ]]
            -- upvalues: v19 (copy), v20 (copy), v3 (copy), l_Start_0 (copy), v14 (copy), v18 (copy), v6 (copy), l_Goal_0 (copy), v21 (copy), v16 (copy), v17 (copy)
            if v22 < v19 then
                local v23 = v22 * v20 * v3;
                local v24 = l_Start_0 + v23 * 0.5 * v14;
                v18.Size = Vector3.new(v23, v6, v6);
                v18.CFrame = CFrame.new(v24, l_Goal_0) * v21;
                return;
            elseif 1 - v19 < v22 then
                local v25 = (1 - (v22 - (1 - v19)) * v20) * v3;
                local v26 = l_Goal_0 - v25 * 0.5 * v14;
                v18.Size = Vector3.new(v25, v6, v6);
                v18.CFrame = CFrame.new(v26, l_Goal_0 + v14) * v21;
                return;
            else
                local v27 = (v22 - v19) / (1 - 2 * v19);
                local v28 = v16:Lerp(v17, v27);
                v18.Size = Vector3.new(v3, v6, v6);
                v18.CFrame = CFrame.new(v28, l_Goal_0 + v14) * v21;
                return;
            end;
        end;
        v29(0);
        require(game.ReplicatedStorage.NumberTween).new({
            Start = 0, 
            Goal = 1, 
            Dur = v2.Dur or 1, 
            EasingStyle = Enum.EasingStyle.Linear, 
            EasingDir = Enum.EasingDirection.Out, 
            OnUpdate = v29, 
            OnComplete = function() --[[ Line: 99 ]] --[[ Name: OnComplete ]]
                -- upvalues: v18 (copy)
                v18:Destroy();
            end
        }):Play();
        return;
    end;
end;