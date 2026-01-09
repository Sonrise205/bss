return {
    TweenCF = function(v0, v1, v2, v3) --[[ Line: 4 ]] --[[ Name: TweenCF ]]
        local l_TweenService_0 = game:GetService("TweenService");
        local l_CFrameValue_0 = Instance.new("CFrameValue");
        l_CFrameValue_0.Value = v0:GetPrimaryPartCFrame();
        l_CFrameValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 10 ]]
            -- upvalues: v0 (copy), l_CFrameValue_0 (copy)
            if not v0 or not v0.Parent then
                return;
            else
                v0:SetPrimaryPartCFrame(l_CFrameValue_0.Value);
                return;
            end;
        end);
        local v6 = l_TweenService_0:Create(l_CFrameValue_0, TweenInfo.new(v2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
            Value = v1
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