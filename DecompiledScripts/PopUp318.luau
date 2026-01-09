local l_Parent_0 = script.Parent;
if not l_Parent_0.Visible then
    return;
else
    local l_Size_0 = l_Parent_0.Size;
    local l_Position_0 = l_Parent_0.Position;
    local v3 = UDim2.new(-l_Size_0.X.Scale, -l_Size_0.X.Offset, 0, 0);
    l_Parent_0.Size = l_Size_0:Lerp(UDim2.new(0, 0, 0, 0), 0.25);
    l_Parent_0.Position = l_Position_0 + v3;
    l_Parent_0:TweenPosition(l_Position_0, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25);
    l_Parent_0:TweenSize(l_Size_0, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 2.5);
    local l_TweenService_0 = game:GetService("TweenService");
    l_Parent_0.Rotation = -3;
    l_TweenService_0:Create(l_Parent_0, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true), {
        Rotation = 3
    }):Play();
    return;
end;