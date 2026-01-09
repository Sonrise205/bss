script.Parent.PriceTag.Text = "2500 \238\128\130";
local l_Parent_0 = script.Parent;
if not l_Parent_0.Visible then
    return;
else
    local _ = l_Parent_0.Size;
    local _ = l_Parent_0.Position;
    local _ = UDim2.new(0, 0, -0.25, 0);
    local l_TweenService_0 = game:GetService("TweenService");
    l_Parent_0.Rotation = -1.5;
    l_TweenService_0:Create(l_Parent_0, TweenInfo.new(1.77, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true), {
        Rotation = 1.5
    }):Play();
    return;
end;