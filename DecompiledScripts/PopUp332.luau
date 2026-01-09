local l_Parent_0 = script.Parent;
if not l_Parent_0.Visible then
    return;
else
    local l_Size_0 = l_Parent_0.Size;
    local _ = UDim2.new(-l_Size_0.X.Scale, -l_Size_0.X.Offset, 0, 0);
    local l_TweenService_0 = game:GetService("TweenService");
    l_Parent_0.Size = l_Size_0:Lerp(UDim2.new(0, 0, 0, 0), 0.95);
    l_Parent_0:TweenSize(l_Size_0, Enum.EasingDirection.Out, Enum.EasingStyle.Bounce, 1.15);
    wait(1.15);
    local v4 = l_Size_0:Lerp(UDim2.new(0, 0, 0, 0), 0.1);
    l_TweenService_0:Create(l_Parent_0, TweenInfo.new(2.48, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Size = v4
    }):Play();
    return;
end;