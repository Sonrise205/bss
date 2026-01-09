local l_Listeners_0 = game:GetService("ReplicatedStorage"):WaitForChild("ClientScripts"):WaitForChild("Listeners");
local v1 = {};
for _, v3 in ipairs(l_Listeners_0:GetChildren()) do
    v1[v3.Name] = require(v3);
end;