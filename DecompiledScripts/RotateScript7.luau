local l_Parent_0 = script.Parent;
if not l_Parent_0.Visible then
    return;
else
    local l_Size_0 = l_Parent_0.Size;
    local _ = l_Parent_0.Position;
    l_Parent_0.Size = l_Size_0:Lerp(UDim2.new(0, 0, 0, 0), 0.95);
    l_Parent_0:TweenSize(l_Size_0, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 1.5);
    return;
end;