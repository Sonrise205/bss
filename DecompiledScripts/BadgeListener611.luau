local v0 = {};
local v1 = require(game.ReplicatedStorage.Events);
local _ = require(game.ReplicatedStorage.Badges);
local v3 = require(game.ReplicatedStorage.ClientStatCache);
local _ = require(game.ReplicatedStorage.AlertBoxes);
local v10 = {
    Complete = function(v5, v6) --[[ Line: 13 ]]
        -- upvalues: v3 (copy)
        local v7 = v3:Get();
        local l_Badges_0 = v7.Badges;
        if not l_Badges_0 then
            l_Badges_0 = {};
            v7.Badges = l_Badges_0;
            v3:Set("Badges", l_Badges_0);
        end;
        l_Badges_0[v5] = v6;
        require(game.ReplicatedStorage.Gui.BadgeMenu).Update(true);
        local v9 = require(game.ReplicatedStorage.Badges).GetName(v5, v6 + 1, true);
        require(game.ReplicatedStorage.AlertBoxes):Push("Obtained " .. v9 .. "!");
        require(game.ReplicatedStorage.GateManager).UpdateGateColors();
    end
};
v1.ClientListen("BadgeEvent", function(v11, v12) --[[ Line: 45 ]]
    -- upvalues: v10 (copy)
    v10.Complete(v11, v12);
end);
return v0;