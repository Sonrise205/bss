local l_SoundPour_0 = script.Parent.Watercooler.Honeyjar.Jar.SoundPour;
local l_SoundMoney_0 = script.Parent.Watercooler.Honeyjar.Jar.SoundMoney;
return function(v2) --[[ Line: 8 ]]
    -- upvalues: l_SoundPour_0 (copy), l_SoundMoney_0 (copy)
    local v3 = require(game.ServerStorage.PlayerStatManager).GetStats(v2);
    if not v3 then
        return false;
    else
        l_SoundPour_0:Play();
        spawn(function() --[[ Line: 16 ]]
            -- upvalues: l_SoundMoney_0 (ref), v3 (copy), v2 (copy)
            wait(0.5);
            l_SoundMoney_0:Play();
            local v4 = require(game.ReplicatedStorage.HoneycombFileTools).Count(v3.Honeycomb, {
                Color = "Blue"
            });
            local v5 = math.floor(math.pow(v4, 1.5) + 0.5) * 200;
            if v5 < 500 then
                v5 = 500;
            end;
            local v6 = require(game.ReplicatedStorage.ItemPackages);
            local v7 = {
                {
                    Category = "Buff", 
                    Type = "Haste", 
                    Amount = 5
                }, 
                {
                    Category = "Buff", 
                    Type = "Blue Boost", 
                    Amount = 10
                }, 
                {
                    Category = "Honey", 
                    Amount = v5, 
                    Alert = true, 
                    Logged = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Blueberry", 
                    Amount = v4, 
                    Alert = true
                }
            };
            for _, v9 in ipairs(v7) do
                v6.Give(v9, v3, v2);
            end;
        end);
        return;
    end;
end;