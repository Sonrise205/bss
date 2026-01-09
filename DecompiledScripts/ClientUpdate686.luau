local _ = require(game.ReplicatedStorage.Activatables);
local _ = require(game.ReplicatedStorage.Events);
local v2 = require(game.ReplicatedStorage.NPCs);
local v3 = require(game.ReplicatedStorage.ClientScripts.MonsterTimers);
local v4 = require(game.ReplicatedStorage.GuideArrows);
local _ = require(game.ReplicatedStorage.ParticleTools);
spawn(function() --[[ Line: 17 ]]
    -- upvalues: v3 (copy), v2 (copy), v4 (copy)
    local _ = require(game.ReplicatedStorage.ClientStatCache):WaitUntilLoad();
    local v7 = 0;
    while wait(0.1) do
        if v7 % 10 == 0 then
            v3.Update();
            v2.UpdateAlerts();
        end;
        v4.Update();
        v7 = v7 + 1;
    end;
end);