return {
    Description = function(_) --[[ Line: 6 ]] --[[ Name: Description ]]
        return nil;
    end, 
    Check = function(v1, v2) --[[ Line: 13 ]] --[[ Name: Check ]]
        if not v2 or not v1 then
            return false;
        else
            local v3 = v1.Accessories or {};
            if v1.Accessory then
                v3 = require(game.ReplicatedStorage.DeepCopy)(v3);
                table.insert(v3, v1.Accessory);
            end;
            local v4 = require(game.ReplicatedStorage.ItemPackages);
            local v5 = false;
            for _, v7 in ipairs(v3) do
                local v8 = {
                    Category = "Accessory", 
                    Type = v7
                };
                if not v4.PlayerHasEquipped(v8, v2) then
                    if not v1.AnyAccessory then
                        return false;
                    end;
                else
                    v5 = true;
                end;
            end;
            return v5;
        end;
    end
};