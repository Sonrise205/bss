local l_SoundPour_0 = script.Parent.Watercooler.Honeyjar.Jar.SoundPour;
local l_SoundMoney_0 = script.Parent.Watercooler.Honeyjar.Jar.SoundMoney;
local v2 = {
    3, 
    5, 
    7, 
    10, 
    12, 
    15
};
return function(v3) --[[ Line: 16 ]]
    -- upvalues: l_SoundPour_0 (copy), l_SoundMoney_0 (copy), v2 (copy)
    local v4 = require(game.ServerStorage.PlayerStatManager).GetStats(v3);
    if not v4 then
        return false;
    else
        l_SoundPour_0:Play();
        local v5 = require(game.ReplicatedStorage.StatTools);
        local v6 = require(game.ServerStorage.PlayerTools);
        spawn(function() --[[ Line: 28 ]]
            -- upvalues: l_SoundMoney_0 (ref), v5 (copy), v4 (copy), v2 (ref), v3 (copy), v6 (copy)
            wait(0.5);
            l_SoundMoney_0:Play();
            local v7 = v5.GetBadgeTier(v4, "Coconut");
            local v8 = v2[math.min(1 + v7, #v2)];
            local v9 = require(game.ReplicatedStorage.ItemPackages);
            local v10 = {
                Category = "Eggs", 
                Type = "Coconut", 
                Amount = v8, 
                Source = "Coconut Dispenser"
            };
            v9.Give(v10, v4, v3);
            require(game.ServerStorage.FlowerTools).BoostFieldForPlayer(v3, "Coconut Field", 1);
            if v7 < 5 then
                v6.Alert(v3, "Earn Coconut Badges to receive more Coconuts!");
            end;
        end);
        return;
    end;
end;