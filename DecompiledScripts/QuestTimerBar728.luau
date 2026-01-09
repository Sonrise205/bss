local l_Parent_0 = script.Parent;
local l_Value_0 = l_Parent_0:WaitForChild("Expiration").Value;
local l_Value_1 = l_Parent_0:WaitForChild("Duration").Value;
local l_ServerTick_0 = game.Workspace:WaitForChild("ServerTick");
local v4 = require(game.ReplicatedStorage.TimeString);
while true do
    local v5 = math.clamp(math.floor(l_Value_0 - l_ServerTick_0.Value) + 1, 0, l_Value_1);
    l_Parent_0.Description.Text = "Time: " .. v4(v5);
    local v6 = math.clamp(v5 / l_Value_1, 0, 1);
    l_Parent_0.FillBar.Size = UDim2.new(v6, 0, 1, 0);
    wait(1);
end;