local l_Parent_0 = script.Parent.Parent;
local v1 = nil;
while not v1 do
    v1 = l_Parent_0:WaitForChild("PriceTag", 0.01);
end;
v1.Text = "2500\238\128\130";
local v2 = require(game.ReplicatedStorage.ClientStatCache):Get();
if v2 then
    local v3 = require(game.ReplicatedStorage.StatTools);
    if not v3.CheckReqs(v2, {
        Type = "Bought Robux Deal", 
        Name = "Digital Bee"
    }) and v3.HasEventBee(v2, "Digital") then
        l_Parent_0:WaitForChild("Title").Text = "1000 Tickets";
        l_Parent_0:WaitForChild("TitleShade").Text = "1000 Tickets";
        local l_PackContainsBG_0 = l_Parent_0:WaitForChild("PackContainsBG");
        l_PackContainsBG_0:WaitForChild("MainLbl").Text = "1000 Tickets";
        l_PackContainsBG_0:WaitForChild("MainLbl2").Text = "1000 Tickets";
    end;
end;
local l_Description1_0 = l_Parent_0:WaitForChild("Description1");
l_Description1_0.TextScaled = not l_Description1_0.TextFits;
local l_Subtext_0 = l_Parent_0:WaitForChild("Subtext");
l_Subtext_0.TextScaled = not l_Subtext_0.TextFits;
local l_Parent_1 = script.Parent;
if not l_Parent_1.Visible then
    return;
else
    local l_Size_0 = l_Parent_1.Size;
    local l_Position_0 = l_Parent_1.Position;
    local v10 = UDim2.new(-0.5, 0, -0.5, 0);
    require(game.ReplicatedStorage.GlitchFX).GlitchDigitalShopGui(script.Parent);
    l_Parent_1.Size = l_Size_0:Lerp(UDim2.new(0, 0, 0, 0), 0.9);
    l_Parent_1.Position = l_Position_0 + v10;
    l_Parent_1:TweenPosition(l_Position_0, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.6);
    l_Parent_1:TweenSize(l_Size_0, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 2, 9);
    local l_TweenService_0 = game:GetService("TweenService");
    l_Parent_1.Rotation = -3;
    l_TweenService_0:Create(l_Parent_1, TweenInfo.new(1.31, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true), {
        Rotation = 3
    }):Play();
    return;
end;