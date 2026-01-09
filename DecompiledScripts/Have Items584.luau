return {
    Description = function(_) --[[ Line: 6 ]] --[[ Name: Description ]]
        return nil;
    end, 
    Check = function(v1, v2) --[[ Line: 62 ]] --[[ Name: Check ]]
        if not v2 or not v1 or not v1.Items then
            return false;
        else
            local v3 = v1.Items or v1.Item and {
                v1.Item
            };
            local v4 = require(game.ReplicatedStorage.ItemPackages);
            local v5 = true;
            for _, v7 in ipairs(v3) do
                v5 = v5 and v4.PlayerHas(v7, v2);
                if not v5 then
                    break;
                end;
            end;
            return v5;
        end;
    end
};