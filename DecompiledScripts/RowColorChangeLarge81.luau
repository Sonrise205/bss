local v0 = {};
local l_Parent_0 = script.Parent;
local l_Parent_1 = script.Parent;
v0.Frame = l_Parent_0.BackgroundColor3;
v0.DescBackground = l_Parent_1.BackgroundColor3;
local v3 = Color3.fromRGB(255, 255, 255);
local v4 = math.random() * 50;
while wait(0.03333333333333333) do
    local v5 = (math.sin(v4 * 25 + 11.1) + 1) * 127.5;
    local v6 = (math.cos(v4 * 11.5213) + 1) * 127.5;
    local v7 = (math.sin(v4 * 6.1415) + 1) * 127.5;
    local v8 = (v5 + v6 + v7) / 3;
    l_Parent_0.BackgroundColor3 = Color3.fromRGB(v8, v8, v8):Lerp(v0.Frame, 0.5):Lerp(v3, 0.05);
    l_Parent_1.BackgroundColor3 = Color3.fromRGB(v8, v8, v8):Lerp(v0.DescBackground, 0.5):Lerp(v3, 0.05);
    v4 = v4 + 0.0064516129032258064;
end;