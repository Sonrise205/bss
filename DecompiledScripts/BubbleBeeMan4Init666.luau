return function(v0) --[[ Line: 2 ]] --[[ Name: init ]]
    v0.DisplayName = "Bubble Bee Man";
    require(game.ReplicatedStorage.Quests.Beesmas2025Quests).InitBubbleBeeMan(v0);
    v0:AddEvent({
        Type = "Repeat Dialogue", 
        Ongoing = {
            Say = {
                "If you.. when you, like, believe in me in a spiritual way...", 
                "Well I don't know exactly what happens but..", 
                "Like, it can make you happier around a certain time of the year.", 
                "They call it... beesmas", 
                "...", 
                "But not right now"
            }, 
            ActionTag = "SelectAndEquipBBMMask", 
            Action = function(v1) --[[ Line: 68 ]] --[[ Name: Action ]]
                local v2 = require(game.ServerStorage.PlayerTools).GetStats(v1);
                if not v2 then
                    return;
                else
                    local v3 = require(game.ReplicatedStorage.ItemPackages);
                    local v4 = {
                        Category = "Accessory", 
                        Type = "Mondo B.B.M. Mask"
                    };
                    if v3.PlayerHas(v4, v2, v1) then
                        v3.Equip(v4, v2, v1);
                        return;
                    else
                        v4 = {
                            Category = "Accessory", 
                            Type = "B.B.M. Mask"
                        };
                        if v3.PlayerHas(v4, v2, v1) then
                            v3.Equip(v4, v2, v1);
                        end;
                        return;
                    end;
                end;
            end
        }
    });
end;