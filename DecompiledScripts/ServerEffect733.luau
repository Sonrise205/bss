local l_SoundPour_0 = script.Parent.Watercooler.Honeyjar.Jar.SoundPour;
local l_SoundMoney_0 = script.Parent.Watercooler.Honeyjar.Jar.SoundMoney;
return function(v2) --[[ Line: 7 ]]
    -- upvalues: l_SoundPour_0 (copy), l_SoundMoney_0 (copy)
    local v3 = require(game.ServerStorage.PlayerStatManager).GetStats(v2);
    if not v3 then
        return false;
    else
        l_SoundPour_0:Play();
        spawn(function() --[[ Line: 15 ]]
            -- upvalues: l_SoundMoney_0 (ref), v3 (copy), v2 (copy)
            wait(0.5);
            l_SoundMoney_0:Play();
            local v4 = require(game.ReplicatedStorage.HoneycombFileTools).Count(v3.Honeycomb);
            local v5 = math.floor(math.pow(v4, 1.5) + 0.5) * 50;
            if v5 < 500 then
                v5 = 500;
            end;
            local v6 = math.max(math.floor(math.pow(v4, 2.5) / 100 + 0.5), 10);
            local v7 = require(game.ReplicatedStorage.ItemPackages);
            local v8 = {
                {
                    Category = "Buff", 
                    Type = "Haste", 
                    Amount = 5
                }, 
                {
                    Category = "Honey", 
                    Amount = v5, 
                    Alert = true, 
                    Logged = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Treat", 
                    Amount = v6
                }, 
                {
                    Category = "Eggs", 
                    Type = "Pineapple", 
                    Amount = 1
                }
            };
            for _, v10 in ipairs(v8) do
                v7.Give(v10, v3, v2);
            end;
        end);
        return;
    end;
end;