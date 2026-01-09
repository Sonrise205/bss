local v0 = {};
local v1 = require(game.ReplicatedStorage.Events);
local v2 = require(game.ReplicatedStorage.ParticleTools);
v1.ClientListen("PlayerTakeDamage", function(v3, v4, v5) --[[ Line: 8 ]]
    -- upvalues: v2 (copy)
    local l_Character_0 = game.Players.LocalPlayer.Character;
    if not l_Character_0 then
        return;
    else
        local v7 = l_Character_0:FindFirstChild("HumanoidRootPart", true) or l_Character_0;
        v2:MakeDamageText(v7, v3, v4, true, nil, v5);
        return;
    end;
end);
return v0;