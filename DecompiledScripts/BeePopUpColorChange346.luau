local v0 = {};
local l_Parent_0 = script.Parent;
local l_DescBackground_0 = script.Parent.DescBackground;
local l_Action_0 = script.Parent.Action;
v0.Frame = l_Parent_0.BackgroundColor3;
v0.DescBackground = l_DescBackground_0.BackgroundColor3;
v0.Action = l_Action_0.BackgroundColor3;
local v4 = Color3.fromRGB(255, 255, 255);
local v5 = 0;
while wait(0.03333333333333333) do
    local v6 = (math.sin(v5 * 25 + 11.1) + 1) * 127.5;
    local v7 = (math.cos(v5 * 11.5213) + 1) * 127.5;
    local v8 = (math.sin(v5 * 6.1415) + 1) * 127.5;
    l_Parent_0.BackgroundColor3 = Color3.fromRGB(v6, v7, v8):Lerp(v0.Frame, 0.5):Lerp(v4, 0.3);
    l_DescBackground_0.BackgroundColor3 = Color3.fromRGB(v6, v7, v8):Lerp(v0.DescBackground, 0.5):Lerp(v4, 0.3);
    l_Action_0.BackgroundColor3 = Color3.fromRGB(v6, v7, v8):Lerp(v0.Action, 0.5):Lerp(v4, 0.3);
    v5 = v5 + 0.016666666666666666;
end;