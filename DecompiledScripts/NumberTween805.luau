local v0 = {};
v0.__index = v0;
local l_TweenService_0 = game:GetService("TweenService");
v0.new = function(v2) --[[ Line: 7 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), l_TweenService_0 (copy)
    if not v2 then
        v2 = {};
    end;
    local v3 = {};
    setmetatable(v3, v0);
    v3.Start = v2.Start or 0;
    v3.Goal = v2.Goal or 1;
    v3.Dur = v2.Dur or 1;
    v3.EasingStyle = v2.EasingStyle or Enum.EasingStyle.Linear;
    v3.EasingDir = v2.EasingDir or Enum.EasingDirection.Out;
    v3.OnComplete = v2.OnComplete;
    local l_NumberValue_0 = Instance.new("NumberValue");
    l_NumberValue_0.Value = v3.Start;
    v3.Ref = l_NumberValue_0;
    if v2.OnUpdate then
        l_NumberValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 45 ]]
            -- upvalues: v2 (ref), l_NumberValue_0 (copy)
            v2.OnUpdate(l_NumberValue_0.Value);
        end);
    end;
    local v5 = l_TweenService_0:Create(l_NumberValue_0, TweenInfo.new(v3.Dur, v3.EasingStyle, v3.EasingDir), {
        Value = v3.Goal
    });
    v5.Completed:Connect(function(_) --[[ Line: 56 ]]
        -- upvalues: v3 (copy), l_NumberValue_0 (copy), v5 (copy)
        if v3.OnComplete then
            v3.OnComplete(l_NumberValue_0.Value);
        end;
        v3.Ref:Destroy();
        v5:Destroy();
    end);
    v3.Tween = v5;
    return v3;
end;
v0.Play = function(v7) --[[ Line: 79 ]] --[[ Name: Play ]]
    v7.Tween:Play();
end;
v0.Run = function(v8) --[[ Line: 84 ]] --[[ Name: Run ]]
    v8.Tween:Play();
end;
return v0;