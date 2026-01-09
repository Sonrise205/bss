local v0 = {};
local l_Parent_0 = script.Parent;
v0.Frame = l_Parent_0.BackgroundColor3;
local v2 = Color3.fromRGB(255, 255, 255);
local v3 = 0;
while wait(0.03333333333333333) do
    local v4 = (math.sin(v3 * 25 + 11.1) + 1) * 127.5;
    local v5 = (math.cos(v3 * 11.5213) + 1) * 127.5;
    local v6 = (math.sin(v3 * 6.1415) + 1) * 127.5;
    l_Parent_0.BackgroundColor3 = Color3.fromRGB(v4, v5, v6):Lerp(v0.Frame, 0.8):Lerp(v2, 0.1);
    v3 = v3 + 0.011111111111111112;
end;