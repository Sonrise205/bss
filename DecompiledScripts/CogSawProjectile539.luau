local _ = game:GetService("TweenService");
local _ = game:GetService("Debris");
local _ = require(game.ReplicatedStorage.SoundTools);
return function(v3) --[[ Line: 6 ]] --[[ Name: run ]]
    local v4 = v3.Pos1 or v3.StartPos or v3.Pos;
    local v5 = v3.Pos2 or v3.GoalPos or v3.EndPos;
    local v6 = math.max(0, v3.EndTime - workspace.ServerTime.Value);
    local v7 = 1 / v6;
    local v8 = script.CogSaw:Clone();
    local v9 = 0;
    local v10 = nil;
    local _ = CFrame.Angles(0, 0, -1.5707963267948966);
    local function v16(v12) --[[ Line: 27 ]] --[[ Name: updateCog ]]
        -- upvalues: v9 (ref), v6 (copy), v10 (ref), v8 (copy), v7 (copy), v4 (copy), v5 (copy)
        v9 = v9 + v12;
        if v6 <= v9 then
            if v10 then
                v8:Destroy();
                v10:Disconnect();
                v10 = nil;
            end;
            return;
        else
            local v13 = math.clamp(v9 * v7, 0, 1);
            local v14 = v4:Lerp(v5, v13);
            local v15 = v9 * 360;
            v8.CFrame = CFrame.lookAt(v14, v5) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966) * CFrame.Angles(0, math.rad(v15), 0);
            return;
        end;
    end;
    v16(0);
    v8.Parent = workspace;
    v8.Sound:Play();
    v10 = game:GetService("RunService").RenderStepped:Connect(v16);
end;