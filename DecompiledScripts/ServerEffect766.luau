local function v0() --[[ Line: 2 ]] --[[ Name: getLootPool ]]
    return {
        {
            Category = "Eggs", 
            Type = "Ticket", 
            Amount = 1, 
            Chance = 5
        }, 
        {
            Category = "Eggs", 
            Type = "MoonCharm", 
            Amount = 10, 
            Chance = 3
        }, 
        {
            Category = "Eggs", 
            Type = "Glitter", 
            Amount = 1, 
            Chance = 1
        }, 
        {
            Category = "Eggs", 
            Type = "Glue", 
            Amount = 1, 
            Chance = 1
        }, 
        {
            Category = "Eggs", 
            Type = "StarJelly", 
            Amount = 1, 
            Chance = 0.1
        }, 
        {
            Category = "Beequip", 
            Type = "Horn Ornament", 
            Amount = 1, 
            Chance = 0.01
        }, 
        {
            Category = "Beequip", 
            Type = "Paper Angel", 
            Amount = 1, 
            Chance = 0.01
        }, 
        {
            Category = "Eggs", 
            Type = "Box-O-Frogs", 
            Amount = 1, 
            Chance = 0.004
        }, 
        {
            Category = "Eggs", 
            Type = "FestiveBean", 
            Amount = 1, 
            Chance = 0.001
        }
    };
end;
return function(v1) --[[ Line: 19 ]]
    -- upvalues: v0 (copy)
    spawn(function() --[[ Line: 21 ]]
        -- upvalues: v1 (copy), v0 (ref)
        wait(0.5);
        local v2 = require(game.ServerStorage.PlayerTools);
        if not v2.GetStats(v1) then
            return;
        else
            local v3 = {
                Lion = 4, 
                Music = 4, 
                Crimson = 3, 
                Cobalt = 3, 
                Festive = 1, 
                Tabby = 1
            };
            local v4 = require(game.ServerStorage.GameEffectsServer);
            local l_WorldPosition_0 = script.Parent.Platform.SpawnPos1.WorldPosition;
            v4.Run({
                Type = "SummonBee", 
                Player = v1, 
                Pos = l_WorldPosition_0, 
                BeeType = "Bumble", 
                BeeLvl = 20, 
                Lifespan = 1800
            });
            v2.Alert(v1, "Summoned Bumble Bee (Lvl 20)");
            wait(0.25);
            if not v2.IsActive(v1) then
                return;
            else
                local _ = require(game.ReplicatedStorage.RandomPools:Clone());
                local l_WorldPosition_1 = script.Parent.Platform.SpawnPos2.WorldPosition;
                v4.Run({
                    Type = "SummonBee", 
                    Player = v1, 
                    Pos = l_WorldPosition_1, 
                    BeeType = "Baby", 
                    BeeLvl = 1, 
                    Lifespan = 1800
                });
                v2.Alert(v1, "Summoned Baby Bee (Lvl 1)");
                wait(0.25);
                if not v2.IsActive(v1) then
                    return;
                else
                    local v8 = require(game.ReplicatedStorage.RandomPools:Clone());
                    local l_WorldPosition_2 = script.Parent.Platform.SpawnPos3.WorldPosition;
                    local v10 = v8.SelectFromMap(v3);
                    v4.Run({
                        Type = "SummonBee", 
                        Player = v1, 
                        Pos = l_WorldPosition_2, 
                        BeeType = v10, 
                        BeeLvl = 8, 
                        Lifespan = 1800
                    });
                    v2.Alert(v1, "Summoned " .. v10 .. " Bee (Lvl 8)");
                    wait(0.25);
                    if not v2.IsActive(v1) then
                        return;
                    else
                        wait(0.75);
                        if not v2.IsActive(v1) then
                            return;
                        else
                            local v11 = {};
                            table.insert(v11, {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 1
                            });
                            table.insert(v11, {
                                Category = "Eggs", 
                                Type = "Strawberry", 
                                Amount = 5
                            });
                            table.insert(v11, {
                                Category = "Eggs", 
                                Type = "Blueberry", 
                                Amount = 5
                            });
                            table.insert(v11, {
                                Category = "Eggs", 
                                Type = "Pineapple", 
                                Amount = 5
                            });
                            table.insert(v11, {
                                Category = "Eggs", 
                                Type = "SunflowerSeed", 
                                Amount = 5
                            });
                            local v12 = v0();
                            local v13 = {};
                            for _, v15 in ipairs(v12) do
                                v13[v15.Type] = v15.Chance;
                                v15.Chance = nil;
                            end;
                            for _ = 1, 2 do
                                local v17 = v8.SelectFromMap(v13);
                                v13[v17] = nil;
                                for _, v19 in ipairs(v12) do
                                    if v19.Type == v17 then
                                        table.insert(v11, v19);
                                        break;
                                    end;
                                end;
                            end;
                            for _, v21 in ipairs(v11) do
                                v21.Source = "Lid Art";
                            end;
                            local l_WorldPosition_3 = script.Parent.Platform.LootPos.WorldPosition;
                            require(game.ServerStorage.LootRing).Spawn(v11, l_WorldPosition_3, {
                                v1
                            }, true, 120, false, 0.05);
                            require(game.ServerStorage.GameEffectsServer).Run({
                                Type = "GuidingStar", 
                                Player = v1
                            });
                            return;
                        end;
                    end;
                end;
            end;
        end;
    end);
end;