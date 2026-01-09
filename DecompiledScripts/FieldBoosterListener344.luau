local v0 = {};
local v1 = require(game.ReplicatedStorage.Events);
local v2 = {};
v1.ClientListen("FieldBoosterEvent", function(v3, v4) --[[ Line: 8 ]]
    -- upvalues: v2 (copy)
    local l_FirstChild_0 = game:GetService("Workspace"):FindFirstChild("FlowerZones"):FindFirstChild(v3);
    if not l_FirstChild_0 then
        return;
    else
        local v6 = script.ParticleEmitter:Clone();
        v6.Parent = l_FirstChild_0;
        local v7 = tick();
        v2[v3] = v7;
        wait(v4);
        if math.abs(v2[v3] - v7) < 1.0E-6 then
            v6:Destroy();
        end;
        return;
    end;
end);
v1.ClientListen("FieldBoosterUpdateEvent", function() --[[ Line: 34 ]]
    require(game.ReplicatedStorage.LocalFlowerTools).UpdateFieldBoostParticles();
end);
return v0;