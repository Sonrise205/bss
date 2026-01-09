local l_TweenService_0 = game:GetService("TweenService");
local l_ViewportFrame_0 = Instance.new("ViewportFrame");
l_ViewportFrame_0.Size = UDim2.new(0.3, 0, 0.4, 0);
l_ViewportFrame_0.Position = UDim2.new(0, 15, 0, 15);
l_ViewportFrame_0.BackgroundColor3 = Color3.new(0, 0, 0);
l_ViewportFrame_0.BorderColor3 = Color3.new(0.6, 0.5, 0.4);
l_ViewportFrame_0.BorderSizePixel = 2;
l_ViewportFrame_0.BackgroundTransparency = 0.25;
l_ViewportFrame_0.Parent = script.Parent;
local l_Part_0 = Instance.new("Part");
l_Part_0.Material = Enum.Material.Concrete;
l_Part_0.Color = Color3.new(0.25, 0.75, 1);
l_Part_0.Position = Vector3.new(0, 0, 0, 0);
l_Part_0.Parent = l_ViewportFrame_0;
local l_Camera_0 = Instance.new("Camera");
l_ViewportFrame_0.CurrentCamera = l_Camera_0;
l_Camera_0.Parent = l_ViewportFrame_0;
l_Camera_0.CFrame = CFrame.new(Vector3.new(0, 2, 12, 0), l_Part_0.Position);
wait(2);
local v4 = {
    CFrame = CFrame.new(Vector3.new(0, 6, 4, 0), l_Part_0.Position)
};
l_TweenService_0:Create(l_Camera_0, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v4):Play();