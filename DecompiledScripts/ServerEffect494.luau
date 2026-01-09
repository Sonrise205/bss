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
            Type = "Micro-Converter", 
            Amount = 1, 
            Chance = 5
        }, 
        {
            Category = "Eggs", 
            Type = "FieldDice", 
            Amount = 1, 
            Chance = 4
        }, 
        {
            Category = "Eggs", 
            Type = "RoyalJelly", 
            Amount = 1, 
            Chance = 3
        }, 
        {
            Category = "Eggs", 
            Type = "Gumdrops", 
            Amount = 5, 
            Chance = 3
        }, 
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 1, 
            Chance = 2
        }, 
        {
            Category = "Eggs", 
            Type = "Oil", 
            Amount = 1, 
            Chance = 1
        }, 
        {
            Category = "Eggs", 
            Type = "Enzymes", 
            Amount = 1, 
            Chance = 1
        }, 
        {
            Category = "Eggs", 
            Type = "RedExtract", 
            Amount = 1, 
            Chance = 1
        }, 
        {
            Category = "Eggs", 
            Type = "BlueExtract", 
            Amount = 1, 
            Chance = 1
        }, 
        {
            Category = "Eggs", 
            Type = "MoonCharm", 
            Amount = 10, 
            Chance = 1
        }, 
        {
            Category = "Sticker", 
            Type = "Critter In A Stocking", 
            Amount = 1, 
            Chance = 0.02
        }, 
        {
            Category = "Eggs", 
            Type = "Silver", 
            Amount = 1, 
            Chance = 0.02
        }, 
        {
            Category = "Eggs", 
            Type = "Gold", 
            Amount = 1, 
            Chance = 0.01
        }, 
        {
            Category = "Eggs", 
            Type = "NightBell", 
            Amount = 1, 
            Chance = 0.01
        }, 
        {
            Category = "Eggs", 
            Type = "Box-O-Frogs", 
            Amount = 1, 
            Chance = 0.005
        }, 
        {
            Category = "Eggs", 
            Type = "Diamond", 
            Amount = 1, 
            Chance = 0.001
        }, 
        {
            Category = "Eggs", 
            Type = "FestiveBean", 
            Amount = 1, 
            Chance = 2.0E-4
        }, 
        {
            Category = "Eggs", 
            Type = "Mythic", 
            Amount = 1, 
            Chance = 1.0E-4
        }, 
        {
            Category = "Eggs", 
            Type = "StarTreat", 
            Amount = 1, 
            Chance = 1.0E-5
        }
    };
end;
local _ = function() --[[ Line: 29 ]] --[[ Name: simulatePrizes ]]
    -- upvalues: v0 (copy)
    local v1 = require(game.ReplicatedStorage.RandomPools:Clone());
    local v2 = v0();
    local v3 = {};
    for _, v5 in ipairs(v2) do
        v3[v5.Type] = v5.Chance;
        v5.Chance = nil;
    end;
    local v6 = require(game.ReplicatedStorage.DeepCopy:Clone());
    local v7 = {};
    for _ = 1, 10000 do
        local v9 = v6(v3);
        local v10 = v1.SelectFromMap(v9);
        v9[v10] = nil;
        v7[v10] = (v7[v10] or 0) + 1;
        v10 = v1.SelectFromMap(v9);
        v9[v10] = nil;
        v7[v10] = (v7[v10] or 0) + 1;
    end;
    local v11 = {};
    for v12, v13 in pairs(v7) do
        table.insert(v11, {
            Type = v12, 
            Amount = v13
        });
    end;
    table.sort(v11, function(v14, v15) --[[ Line: 58 ]]
        return v14.Amount > v15.Amount;
    end);
    print("----------------------------------");
    for _, v17 in ipairs(v11) do
        print(v17.Type .. ": " .. v17.Amount);
    end;
end;
local v19 = require(game.ReplicatedStorage.RandomPools);
return function(v20) --[[ Line: 71 ]]
    -- upvalues: v19 (copy), v0 (copy)
    local v21 = require(game.ServerStorage.PlayerTools);
    if not v21.GetStats(v20) then
        return;
    else
        local v22 = {};
        local v23 = {
            ["Warm Scarf"] = 4, 
            ["Single Mitten"] = 3, 
            ["Beesmas Top"] = 3, 
            ["Elf Cap"] = 2, 
            ["Electric Candle"] = 0.01, 
            ["Bubble Light"] = 0.01, 
            ["Toy Drum"] = 0.004, 
            ["Beesmas Tree Hat"] = 5.0E-5
        };
        local v24 = math.pow(math.clamp((v21.CountBees(v20) or 0) / 50, 0, 1), 1.5);
        local v25 = v24 * 0.1 + 0;
        local v26 = v24 * 0.4 + 0.5;
        local v27 = v19.SelectFromMap(v23);
        table.insert(v22, {
            Category = "Beequip", 
            Type = v27, 
            Quality = {
                v25, 
                v26
            }, 
            Amount = 1
        });
        local v28 = v0();
        local v29 = {};
        for _, v31 in ipairs(v28) do
            v29[v31.Type] = v31.Chance;
            v31.Chance = nil;
        end;
        for _ = 1, 2 do
            local v33 = v19.SelectFromMap(v29);
            v29[v33] = nil;
            for _, v35 in ipairs(v28) do
                if v35.Type == v33 then
                    table.insert(v22, v35);
                    break;
                end;
            end;
        end;
        v22 = require(game.ReplicatedStorage.Shuffle)(v22);
        local l_Platform_0 = script.Parent.Platform;
        local v37 = require(game.ReplicatedStorage.Collectibles);
        spawn(function() --[[ Line: 169 ]]
            -- upvalues: v22 (ref), v21 (copy), v20 (copy), l_Platform_0 (copy), v37 (copy)
            wait(0.05);
            for v38, v39 in ipairs(v22) do
                if not v21.IsActive(v20) then
                    return;
                else
                    v39.VisibleSource = "Stocking";
                    local l_WorldPosition_0 = l_Platform_0:FindFirstChild("RewardPos" .. v38).WorldPosition;
                    v37.Make({
                        Type = "Item", 
                        Item = v39, 
                        Pos = l_WorldPosition_0, 
                        Tags = {
                            "Stocking"
                        }, 
                        Targets = {
                            v20
                        }, 
                        Dur = 30
                    });
                    wait(0.3);
                end;
            end;
        end);
        return;
    end;
end;