local v0 = {};
local v1 = require(game.ReplicatedStorage.Events);
local v2 = require(game.ReplicatedStorage.ClientStatCache);
local v3 = require(game.ReplicatedStorage.Gui.QuestMenu);
v1.ClientListen("ServerAbilityTokenEvent", function(v4) --[[ Line: 8 ]]
    -- upvalues: v2 (copy), v3 (copy)
    if not v4 then
        return;
    else
        local v5 = v2:Get();
        local l_Collectibles_0 = v5.Totals.Collectibles;
        if l_Collectibles_0 == nil then
            l_Collectibles_0 = {};
            v5.Totals.Collectibles = l_Collectibles_0;
        end;
        for v7, v8 in pairs(v4) do
            l_Collectibles_0[v7] = v8;
        end;
        v2:Set({
            "Totals", 
            "Collectibles"
        }, l_Collectibles_0);
        v3.Update();
        return;
    end;
end);
return v0;