local l_Backplate_0 = script.Parent:WaitForChild("Model"):WaitForChild("Barrel").Backplate;
local l_WorldPosition_0 = l_Backplate_0.Mount.WorldPosition;
local _ = l_Backplate_0.ExplodePos.WorldPosition;
local l_WorldPosition_2 = l_Backplate_0.ShootAt.WorldPosition;
local l_Unit_0 = (l_WorldPosition_2 - l_WorldPosition_0).Unit;
local _ = CFrame.new(l_WorldPosition_0, l_WorldPosition_0 + l_Unit_0);
return function(v6) --[[ Line: 23 ]]
    -- upvalues: l_WorldPosition_2 (copy)
    if v6.Character then

    end;
    script.Parent.Sound:Play();
    task.spawn(function() --[[ Line: 37 ]]
        -- upvalues: v6 (copy), l_WorldPosition_2 (ref)
        require(game.ServerStorage.GameEffectsServer).Run({
            Type = "StickerTokenEvent", 
            Chance = 4.0E-5, 
            Sticker = "TNT", 
            Target = v6, 
            Pos = l_WorldPosition_2, 
            Zone = "Dandelion Field", 
            Dur = 180, 
            Source = "Yellow Cannon", 
            Msg = "Oh! The Cannon shot a Sticker into the Dandelion Field."
        });
    end);
end;