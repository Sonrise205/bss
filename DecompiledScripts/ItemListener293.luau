local v0 = {};
local v1 = require(game.ReplicatedStorage.ItemPackages);
local v2 = require(game.ReplicatedStorage.Events);
local v3 = require(game.ReplicatedStorage.ClientStatCache);
local _ = require(game.ReplicatedStorage.AlertBoxes);
local v5 = require(game.ReplicatedStorage.ClientStatCache);
v2.ClientListen("ServerItemPackEvent", function(v6, v7) --[[ Line: 13 ]]
    -- upvalues: v1 (copy), v5 (copy)
    if v7.C then
        v7.Category = v7.C;
    end;
    v1.Run(v6, v7, v5:Get());
end);
v2.ClientListen("ServerOfferReward", function(v8, v9, v10) --[[ Line: 38 ]]
    -- upvalues: v3 (copy)
    v3:Set("Amulets", v9);
    require(game.ReplicatedStorage.Gui.RewardsPopUp).Show(v8, v10);
end);
return v0;