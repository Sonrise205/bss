local _ = {};
local _ = game:GetService("TweenService");
return function(v2) --[[ Line: 6 ]] --[[ Name: run ]]
    local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
    if not l_LocalPlayer_0 then
        return;
    else
        local l_Character_0 = l_LocalPlayer_0.Character;
        if not l_Character_0 then
            return;
        elseif not l_Character_0:FindFirstChild("Head") then
            return nil;
        else
            local l_Head_0 = l_Character_0.Head;
            local l_Pos_0 = v2.Pos;
            local l_Stacks_0 = v2.Stacks;
            local l_BeamID_0 = v2.BeamID;
            local v9 = 0;
            if l_BeamID_0 then
                local v10 = require(game.ReplicatedStorage.LocalFX);
                for v11 = 1, 3 do
                    local v12 = l_BeamID_0 + (v11 - 1);
                    v10.ClientRun("LocalTargetPracticeBeam", {
                        Action = "TurnPurple", 
                        ID = v12
                    });
                end;
                v9 = v9 + 3;
            end;
            local v13 = l_Pos_0 + Vector3.new(0, 1, 0, 0);
            local v14 = require(game.ReplicatedStorage.CharacterGui);
            local l_Texture_0 = script.PrecisionPopup.Texture;
            v14.DisplayPopUp(v13, l_Texture_0, "SpinIn");
            local v16 = script.PrecisionSound:Clone();
            v16.TimePosition = math.min(l_Stacks_0, 9) * 2.666666;
            local _ = require(game.ReplicatedStorage.SoundTools);
            v16.Parent = l_Head_0;
            v16.Volume = 1.25;
            v16:Play();
            game:GetService("Debris"):AddItem(v16, 2.66);
            return;
        end;
    end;
end;