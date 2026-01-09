local v0 = require(game.ReplicatedStorage.ClientStatCache);
local v1 = require(game.ReplicatedStorage.NPCs);
local v2 = require(game.ReplicatedStorage.GateManager);
local v3 = true;
v0:OnRefresh(function() --[[ Line: 7 ]]
    -- upvalues: v1 (copy), v3 (ref), v2 (copy)
    v1.UpdateAlerts(v3);
    v3 = false;
    v2.UpdateGateColors();
end);
v0:Update();