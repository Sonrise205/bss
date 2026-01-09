local v0 = require(game.ReplicatedStorage.NumberCommas:Clone());
local function _(v1, v2) --[[ Line: 6 ]] --[[ Name: test ]]
    -- upvalues: v0 (copy)
    local v3 = 100 + math.floor(math.pow(v1, 1.5) / 10) * 10;
    local v4 = v3 * v2 / 10 * 10000;
    print("polar power " .. v1 .. "| bees " .. v2 .. " | bpb " .. v0(v3) .. "| value " .. v0(v4));
end;
local function _(v6) --[[ Line: 33 ]] --[[ Name: testTreats ]]
    local v7 = math.floor(math.pow(v6, 1.5) + 0.5) + 25;
    local v8 = math.floor(math.pow(v6, 0.4) + 0.5) + 10;
    local v9 = math.floor(math.pow(v6, 0.6) + 0.5) + 15;
    print("polar " .. v6 .. "| treats " .. v7 .. "| bberries " .. v8 .. "| fruits " .. v9);
end;
local v11 = require(game.ReplicatedStorage.RandomPools);
return function(v12) --[[ Line: 61 ]]
    -- upvalues: v11 (copy), v0 (copy)
    spawn(function() --[[ Line: 63 ]]
        -- upvalues: v12 (copy), v11 (ref), v0 (ref)
        wait(0.9);
        local v13 = require(game.ServerStorage.PlayerTools);
        if not v13.GetStats(v12) then
            return;
        else
            local v14 = {};
            local v15 = v13.CountBuffStacks(v12, "Polar Power") or 1;
            local v16 = math.pow(v15, 1.5);
            v13.Alert(v12, "\240\159\141\180 Serving up some Beesmas Dinner \240\159\141\180");
            v13.Alert(v12, "\240\159\141\180 More Polar Power = Larger Servings! \240\159\141\180");
            local v17 = math.floor((math.floor(v16 + 0.5) + 25) / 2 + 0.5);
            for _ = 1, 2 do
                table.insert(v14, {
                    Category = "Eggs", 
                    Type = "Treat", 
                    Amount = v17, 
                    VisibleSource = "Beesmas Dinner", 
                    BufferMsg = true
                });
            end;
            local v19 = math.floor((math.floor(math.pow(v15, 0.4) + 0.5) + 10) / 2 + 0.5);
            for _ = 1, 2 do
                table.insert(v14, {
                    Category = "Eggs", 
                    Type = "Bitterberry", 
                    Amount = v19, 
                    VisibleSource = "Beesmas Dinner", 
                    BufferMsg = true
                });
            end;
            local v21 = math.floor(math.pow(v15, 0.6) + 0.5) + 15;
            local v22 = {
                Blueberry = 1, 
                Strawberry = 1, 
                Pineapple = 1, 
                SunflowerSeed = 1
            };
            for _ = 1, 1 do
                local v24 = v11.SelectFromMap(v22);
                v22[v24] = nil;
                local v25 = math.floor(v21 / 2 + 0.5);
                for _ = 1, 2 do
                    table.insert(v14, {
                        Category = "Eggs", 
                        Type = v24, 
                        Amount = v25, 
                        BufferMsg = true, 
                        VisibleSource = "Beesmas Dinner"
                    });
                end;
            end;
            local v27 = require(game.ServerStorage.LootRing);
            local l_WorldPosition_0 = script.Parent.Platform.LootPosCenter.WorldPosition;
            local l_WorldPosition_1 = script.Parent.Platform.LootPosStart.WorldPosition;
            v27.SpawnSemiCircle(v14, l_WorldPosition_0, l_WorldPosition_1, 10, {
                v12
            }, false, 30, nil, nil, 0.05);
            local v30 = 100 + math.floor(v16 / 10) * 10;
            local v31 = v13.CountBees(v12) * v30;
            local v32 = "+" .. v0(v31) .. " Bond (from Beesmas Dinner)";
            v13.Alert(v12, v32);
            v13.GiveBondToAllBees(v12, v30);
            v13.GiveMoodToAllBees(v12, 0.5, true);
            return;
        end;
    end);
end;