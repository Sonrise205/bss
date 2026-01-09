local v0 = {};
local v1 = {
    Shocked = {
        Neonberry = {
            {
                Reward = {
                    Category = "Sticker", 
                    Type = "Shocked Hive Slot"
                }, 
                Chance = 0.001
            }
        }
    }, 
    Looker = {
        Neonberry = {
            {
                Reward = {
                    Category = "Sticker", 
                    Type = "Wobbly Looker Bee"
                }, 
                Chance = 0.001
            }
        }
    }, 
    Stubborn = {
        Neonberry = {
            {
                Reward = {
                    Category = "Sticker", 
                    Type = "Drooping Stubborn Bee"
                }, 
                Chance = 0.001
            }
        }
    }, 
    Bumble = {
        Neonberry = {
            {
                Reward = {
                    Category = "Sticker", 
                    Type = "Blob Bumble Bee"
                }, 
                Chance = 0.001
            }
        }
    }, 
    Rascal = {
        Neonberry = {
            {
                Reward = {
                    Category = "Sticker", 
                    Type = "Round Rascal Bee"
                }, 
                Chance = 0.001
            }
        }
    }, 
    Vector = {
        Neonberry = {
            {
                Reward = {
                    Category = "Sticker", 
                    Type = "4-Pronged Vector Bee"
                }, 
                Chance = 4.0E-4
            }
        }
    }, 
    Diamond = {
        Neonberry = {
            {
                Reward = {
                    Category = "Sticker", 
                    Type = "Diamond Diamond Bee"
                }, 
                Chance = 4.0E-4
            }
        }
    }, 
    Tabby = {
        MoonCharm = {
            {
                Reward = {
                    Category = "Sticker", 
                    Type = "Tabby From Behind"
                }, 
                MinChance = 1.0E-5, 
                MaxChance = 1.0E-4, 
                MaxChanceLvl = 25, 
                MaxTabbyLove = true
            }
        }
    }, 
    Basic = {
        Neonberry = {
            {
                Reward = {
                    Category = "Sticker", 
                    Type = "Round Basic Bee"
                }, 
                MinChance = 4.0E-6, 
                MaxChance = 4.0E-5, 
                MaxChanceLvl = 25
            }
        }
    }, 
    Bear = {
        StarTreat = {
            {
                Reward = {
                    Category = "Sticker", 
                    Type = "Bear Bee Offer"
                }, 
                Gifted = true, 
                Chance = 0.3333333333333333
            }
        }
    }
};
v0.Roll = function(v2, v3, v4, v5, v6) --[[ Line: 97 ]] --[[ Name: Roll ]]
    -- upvalues: v1 (copy)
    if not v3 then
        warn("trying to roll treat reward for nil beeFile");
        return;
    else
        local v7 = v1[v3.Type];
        if not v7 then
            return;
        else
            local v8 = v7[v4];
            if not v8 then
                return;
            else
                local v9 = require(game.ServerStorage.PlayerTools);
                local function v20(v10) --[[ Line: 112 ]] --[[ Name: tryReward ]]
                    -- upvalues: v6 (copy), v9 (copy), v2 (copy), v3 (copy), v5 (ref)
                    if v10.Gifted then
                        local _ = require(game.ReplicatedStorage.BeeStats);
                        if not v6 then
                            return;
                        end;
                    end;
                    if v10.MaxTabbyLove and v9.CountBuffStacks(v2, "Tabby Love") < 1000 then
                        return;
                    else
                        local l_Chance_0 = v10.Chance;
                        if not l_Chance_0 then
                            local l_MinChance_0 = v10.MinChance;
                            local l_MaxChance_0 = v10.MaxChance;
                            local l_MaxChanceLvl_0 = v10.MaxChanceLvl;
                            local v16 = math.clamp((v3.Lvl - 1) / (l_MaxChanceLvl_0 - 1), 0, 1);
                            l_Chance_0 = l_MinChance_0 + (l_MaxChance_0 - l_MinChance_0) * v16;
                        end;
                        v5 = v5 * game.ReplicatedStorage.StickerChanceMultiplier.Value;
                        if v5 and v5 > 1 then
                            l_Chance_0 = 1 - math.pow(1 - l_Chance_0, v5);
                        end;
                        if math.random() < l_Chance_0 then
                            local v17 = {};
                            for v18, v19 in pairs(v10.Reward) do
                                v17[v18] = v19;
                            end;
                            v17.Source = "Bee Treat Reward";
                            v17.VisibleSource = v3.Type .. " Bee";
                            v9.Alert(v2, "Oh! " .. v3.Type .. " Bee has something for you.", "RainbowWithSound");
                            v9.GiveItem(v2, v17);
                        end;
                        return;
                    end;
                end;
                for _, v22 in ipairs(v8) do
                    v20(v22);
                end;
                return;
            end;
        end;
    end;
end;
return v0;