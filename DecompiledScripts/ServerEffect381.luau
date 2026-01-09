local l_Parent_0 = script.Parent;
local l_WorldPosition_0 = l_Parent_0.Body.Mount.WorldPosition;
local l_Unit_0 = (l_Parent_0.Body.ShootAt.WorldPosition - l_WorldPosition_0).Unit;
local _ = CFrame.new(l_WorldPosition_0, l_WorldPosition_0 + l_Unit_0);
local l_Sound_0 = l_Parent_0.Sound;
return function(v5) --[[ Line: 20 ]]
    -- upvalues: l_Sound_0 (copy)
    l_Sound_0:play();
    local l_Character_0 = v5.Character;
    if not (l_Character_0:FindFirstChild("UpperTorso") or l_Character_0:FindFirstChild("Torso")) then
        return;
    else
        return;
    end;
end;