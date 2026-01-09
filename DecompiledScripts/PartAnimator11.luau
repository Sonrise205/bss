return {
    TweenPos = function(v0, _, v2, v3) --[[ Line: 4 ]] --[[ Name: TweenPos ]]
        local l_TweenService_0 = game:GetService("TweenService");
        local l_CFrameValue_0 = Instance.new("CFrameValue");
        l_CFrameValue_0.Value = model:GetPrimaryPartCFrame();
        l_CFrameValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 10 ]]
            -- upvalues: l_CFrameValue_0 (copy)
            if not model or not model.Parent then
                return;
            else
                model:SetPrimaryPartCFrame(l_CFrameValue_0.Value);
                return;
            end;
        end);
        local v6 = l_TweenService_0:Create(v0, TweenInfo.new(v2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
            Value = cf
        });
        v6:Play();
        if v3 then
            v6.Completed:Connect(function() --[[ Line: 21 ]]
                -- upvalues: v3 (copy)
                v3();
            end);
        end;
    end
};