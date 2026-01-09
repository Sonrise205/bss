local l_Parent_0 = script.Parent;
if not l_Parent_0.Visible then
    return;
else
    local l_Size_0 = l_Parent_0.Size;
    local _ = UDim2.new(-l_Size_0.X.Scale, -l_Size_0.X.Offset, 0, 0);
    local l_TweenService_0 = game:GetService("TweenService");
    l_Parent_0.Rotation = -3 + math.random() * 3 * 2;
    l_TweenService_0:Create(l_Parent_0, TweenInfo.new(0.85, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Rotation = 3
    }):Play();
    l_Parent_0.Size = l_Size_0:Lerp(UDim2.new(0, 0, 0, 0), 0.25);
    l_Parent_0:TweenSize(l_Size_0, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 2.5);
    wait(2.5);
    local v4 = l_Size_0:Lerp(UDim2.new(0, 0, 0, 0), 0.05);
    l_TweenService_0:Create(l_Parent_0, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Size = v4
    }):Play();
    return;
end;