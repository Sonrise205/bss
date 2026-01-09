local l_Parent_0 = script.Parent;
if not l_Parent_0.Visible then
    return;
else
    local v1 = l_Parent_0.Size:Lerp(UDim2.new(0, 0, 0, 0), 0.05);
    game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(2.1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true), {
        Size = v1
    }):Play();
    return;
end;