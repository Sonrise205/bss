local l_Parent_0 = script.Parent;
if not l_Parent_0.Visible then
    return;
else
    local l_TweenService_0 = game:GetService("TweenService");
    l_Parent_0.Rotation = -5;
    l_TweenService_0:Create(l_Parent_0, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true), {
        Rotation = 5
    }):Play();
    return;
end;