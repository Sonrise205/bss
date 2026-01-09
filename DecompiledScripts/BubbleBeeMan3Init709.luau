return function(v0) --[[ Line: 2 ]] --[[ Name: init ]]
    v0.DisplayName = "Bubble Bee Man";
    v0:AddEvent({
        Type = "Repeat Dialogue", 
        Ongoing = {
            Say = {
                "Uh... umm...", 
                "Nothing to see here..."
            }, 
            ActionTag = "EquipBBMMask", 
            Action = function(v1) --[[ Line: 19 ]] --[[ Name: Action ]]
                local v2 = require(game.ServerStorage.PlayerTools).GetStats(v1);
                if not v2 then
                    return;
                else
                    local v3 = require(game.ReplicatedStorage.ItemPackages);
                    local v4 = {
                        Category = "Accessory", 
                        Type = "B.B.M. Mask"
                    };
                    v3.Equip(v4, v2, v1);
                    return;
                end;
            end
        }
    });
end;