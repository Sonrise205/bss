local l_SoundPour_0 = script.Parent.Watercooler.Faucet.Spout.SoundPour;
local l_SoundMoney_0 = script.Parent.Watercooler.Faucet.Spout.SoundMoney;
return function(v2) --[[ Line: 5 ]]
    -- upvalues: l_SoundPour_0 (copy), l_SoundMoney_0 (copy)
    local v3 = require(game.ServerStorage.PlayerStatManager).GetStats(v2);
    if not v3 then
        return false;
    else
        l_SoundPour_0:Play();
        spawn(function() --[[ Line: 24 ]]
            -- upvalues: l_SoundMoney_0 (ref), v3 (copy), v2 (copy)
            wait(0.5);
            l_SoundMoney_0:Play();
            local v4 = require(game.ReplicatedStorage.ItemPackages);
            local v5 = {
                {
                    Category = "Eggs", 
                    Type = "RoyalJelly", 
                    Amount = 1, 
                    Alert = true
                }, 
                {
                    Category = "Buff", 
                    Type = "Haste", 
                    Amount = 10
                }
            };
            for _, v7 in ipairs(v5) do
                v4.Give(v7, v3, v2);
            end;
        end);
        return;
    end;
end;