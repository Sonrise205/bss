local l_LocalPlayer_0 = game.Players.LocalPlayer;
local v1 = l_LocalPlayer_0.Character or l_LocalPlayer_0.CharacterAdded:wait();
game:GetService("RunService").RenderStepped:Connect(function() --[[ Line: 4 ]]
    -- upvalues: v1 (copy)
    for _, v3 in pairs(v1:GetChildren()) do
        if string.match(v3.Name, "Left") and not string.match(v3.Name, "Leg") and not string.match(v3.Name, "Foot") or string.match(v3.Name, "Right") and not string.match(v3.Name, "Leg") and not string.match(v3.Name, "Foot") then
            v3.LocalTransparencyModifier = 0;
        end;
    end;
end);