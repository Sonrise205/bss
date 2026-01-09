local l_Parent_0 = script.Parent;
local l_Backplate_0 = l_Parent_0:WaitForChild("Model"):WaitForChild("Barrel").Backplate;
local l_WorldPosition_0 = l_Backplate_0.Mount.WorldPosition;
local _ = l_Backplate_0.ExplodePos.WorldPosition;
local l_WorldPosition_2 = l_Backplate_0.ShootAt.WorldPosition;
local l_Unit_0 = (l_WorldPosition_2 - l_WorldPosition_0).Unit;
local _ = CFrame.new(l_WorldPosition_0, l_WorldPosition_0 + l_Unit_0);
local _ = l_Unit_0 * l_Parent_0.Force.Value;
local l_Sound_0 = l_Parent_0.Sound;
return function(v9) --[[ Line: 31 ]]
    -- upvalues: l_Sound_0 (copy), l_WorldPosition_2 (copy)
    l_Sound_0:Play();
    local _ = game:GetService("Players");
    local l_Character_0 = v9.Character;
    if not (l_Character_0:FindFirstChild("UpperTorso") or l_Character_0:FindFirstChild("Torso")) then
        return;
    else
        local _ = l_Character_0.PrimaryPart;
        task.spawn(function() --[[ Line: 64 ]]
            -- upvalues: v9 (copy), l_WorldPosition_2 (ref)
            require(game.ServerStorage.GameEffectsServer).Run({
                Type = "StickerTokenEvent", 
                Chance = 4.0E-5, 
                Sticker = "TNT", 
                Target = v9, 
                Pos = l_WorldPosition_2, 
                Zone = "Mountain Top Field", 
                Dur = 180, 
                Source = "Red Cannon", 
                Msg = "Oh! The Cannon shot a Sticker into the Mountain Top Field."
            });
        end);
        return;
    end;
end;