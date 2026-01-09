local l_Parent_0 = script.Parent;
local l_Backplate_0 = l_Parent_0:WaitForChild("Model"):WaitForChild("Barrel").Backplate;
local l_WorldPosition_0 = l_Backplate_0.Mount.WorldPosition;
local l_WorldPosition_1 = l_Backplate_0.ExplodePos.WorldPosition;
local l_Unit_0 = (l_Backplate_0.ShootAt.WorldPosition - l_WorldPosition_0).Unit;
local v5 = CFrame.new(l_WorldPosition_0, l_WorldPosition_0 + l_Unit_0);
local v6 = l_Unit_0 * l_Parent_0.Force.Value;
local _ = l_Parent_0.Sound;
return function() --[[ Line: 29 ]]
    -- upvalues: v5 (copy), v6 (copy), l_WorldPosition_1 (copy)
    local l_Character_0 = game:GetService("Players").LocalPlayer.Character;
    if not (l_Character_0:FindFirstChild("UpperTorso") or l_Character_0:FindFirstChild("Torso")) then
        return;
    else
        local l_PrimaryPart_0 = l_Character_0.PrimaryPart;
        l_PrimaryPart_0.AssemblyLinearVelocity = Vector3.new(0, 0, 0, 0);
        l_Character_0:SetPrimaryPartCFrame(v5);
        l_PrimaryPart_0:ApplyImpulse((Vector3.new(0, 10, 0, 0)));
        wait(0.08333333333333333);
        l_Character_0:SetPrimaryPartCFrame(v5);
        l_PrimaryPart_0.AssemblyLinearVelocity = v6;
        local l_Explosion_0 = Instance.new("Explosion");
        l_Explosion_0.BlastPressure = 0;
        l_Explosion_0.Position = l_WorldPosition_1;
        l_Explosion_0.Parent = game.Workspace;
        return;
    end;
end;