local l_TweenService_0 = game:GetService("TweenService");
local _ = game:GetService("Debris");
local _ = require(game.ReplicatedStorage.SoundTools);
local _ = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false);
local _ = CFrame.fromEulerAnglesXYZ(0, 3.141592653589793, 0);
local _ = {
    Rotation = Vector3.new(0, 360, 0, 0)
};
local v6 = TweenInfo.new(3, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false);
local _ = TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false);
local v8 = TweenInfo.new(4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false);
return function(v9) --[[ Line: 25 ]] --[[ Name: run ]]
    -- upvalues: l_TweenService_0 (copy), v6 (copy), v8 (copy)
    local l_Pos_0 = v9.Pos;
    local v11 = v9.Combo or 0;
    local v12 = script.Star:Clone();
    local v13 = l_Pos_0 + Vector3.new(0, 4, 0, 0);
    local v14 = v13 + Vector3.new(0, 15, 0, 0);
    v12.CFrame = CFrame.new(v13);
    v12.Parent = game.Workspace.Particles;
    v12.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224, 0);
    l_TweenService_0:Create(v12, v6, {
        Size = Vector3.new(4, 4, 1.5, 0)
    }):Play();
    local l_NumberValue_0 = Instance.new("NumberValue");
    l_NumberValue_0.Value = 0;
    l_NumberValue_0.Parent = v12;
    l_NumberValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 57 ]]
        -- upvalues: l_NumberValue_0 (copy), v13 (copy), v14 (copy), v12 (copy)
        local l_Value_0 = l_NumberValue_0.Value;
        local v17 = l_Value_0 / 5;
        local v18 = CFrame.new(v13:Lerp(v14, v17));
        local v19 = l_Value_0 * 3 % 1;
        v12.CFrame = v18 * CFrame.fromEulerAnglesXYZ(0, math.rad(180 * v19), 0);
        v12.Transparency = v17 * v17;
    end);
    local v20 = l_TweenService_0:Create(l_NumberValue_0, v8, {
        Value = 5
    });
    v20.Completed:Connect(function() --[[ Line: 76 ]]
        -- upvalues: v12 (copy), v20 (copy)
        v12:Destroy();
        v20:Destroy();
    end);
    v20:Play();
    v12.Sound.Volume = v9.Volume or 0.5;
    v12.Sound.PlaybackSpeed = 1 + v11 / 10;
    v12.Sound:Play();
end;