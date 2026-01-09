local v0 = {};
local v1 = require(game.ReplicatedStorage.Events);
v1.ClientListen("LocalPartEvent", function(v2, v3, v4) --[[ Line: 6 ]]
    if v3 == "SetTransparency" then
        v2.Transparency = v4.Value;
        v2.CanCollide = v4.Value < 1;
        return;
    else
        return;
    end;
end);
v1.ClientListen("UpdateNightPlatforms", function(v5) --[[ Line: 18 ]]
    require(game.ReplicatedStorage.ClientScripts.LocalPartTools).UpdateNightPlatforms(v5);
end);
v1.ClientListen("UpdateXmasTree", function(v6) --[[ Line: 28 ]]
    require(game.ReplicatedStorage.ClientStatCache):Get().Ornaments = v6;
    require(game.ReplicatedStorage.XmasTreeTools).LocalCreateActiveOrnamentModels();
end);
v1.ClientListen("ForceEvent", function(v7) --[[ Line: 62 ]]
    local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
    if not l_LocalPlayer_0 then
        return;
    else
        local l_Character_0 = l_LocalPlayer_0.Character;
        if not l_Character_0 then
            return;
        else
            if l_Character_0:FindFirstChild("Humanoid") then
                l_Character_0.Humanoid:ChangeState(Enum.HumanoidStateType.FallingDown);
            end;
            local l_UpperTorso_0 = l_Character_0:FindFirstChild("UpperTorso");
            if not l_UpperTorso_0 then
                return;
            else
                l_UpperTorso_0.Velocity = l_UpperTorso_0.Velocity + v7;
                return;
            end;
        end;
    end;
end);
return v0;