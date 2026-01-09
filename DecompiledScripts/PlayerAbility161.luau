return {
    Base = function(_) --[[ Line: 5 ]] --[[ Name: Base ]]
        return 0;
    end, 
    Description = function(_, v2) --[[ Line: 7 ]] --[[ Name: Description ]]
        local v3 = "+Passive: " .. v2.Ability;
        if v2.RequiredAccessory then
            v3 = v3 .. " (Needs " .. v2.RequiredAccessory .. ")";
        end;
        return v3;
    end, 
    Effect = function(_, v5, v6, v7, v8) --[[ Line: 19 ]] --[[ Name: Effect ]]
        local v9 = require(game.ServerStorage.PlayerAbilitiesManager);
        if v8 > 1.0E-5 then
            local v10 = true;
            if v5.RequiredAccessory and not require(game.ReplicatedStorage.StatReqs).Check(v7, {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Accessory", 
                        Type = v5.RequiredAccessory
                    }
                }
            }) then
                v10 = false;
            end;
            if v10 then
                v9.Add(v6, v5.Ability);
                return;
            else
                v9.Remove(v6, v5.Ability);
                return;
            end;
        else
            v9.Remove(v6, v5.Ability);
            return;
        end;
    end
};