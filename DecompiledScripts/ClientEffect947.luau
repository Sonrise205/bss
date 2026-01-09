local l_Parent_0 = script.Parent;
local l_WorldPosition_0 = l_Parent_0.Body.Mount.WorldPosition;
local l_Unit_0 = (l_Parent_0.Body.ShootAt.WorldPosition - l_WorldPosition_0).Unit;
local v3 = CFrame.new(l_WorldPosition_0, l_WorldPosition_0 + l_Unit_0);
local v4 = l_Unit_0 * l_Parent_0.Force.Value;
local _ = l_Parent_0.Sound;
return function() --[[ Line: 45 ]]
    -- upvalues: v3 (copy), v4 (copy)
    local l_Character_0 = game:GetService("Players").LocalPlayer.Character;
    if not (l_Character_0:FindFirstChild("UpperTorso") or l_Character_0:FindFirstChild("Torso")) then
        return;
    else
        local l_PrimaryPart_0 = l_Character_0.PrimaryPart;
        l_PrimaryPart_0.AssemblyLinearVelocity = Vector3.new(0, 0, 0, 0);
        l_Character_0:SetPrimaryPartCFrame(v3);
        l_PrimaryPart_0:ApplyImpulse((Vector3.new(0, 10, 0, 0)));
        wait(0.08333333333333333);
        l_Character_0:SetPrimaryPartCFrame(v3);
        l_PrimaryPart_0.AssemblyLinearVelocity = v4;
        return;
    end;
end;