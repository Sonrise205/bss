local v0 = {};
local v1 = {
    ["Basic Egg"] = {
        Cost = {
            Category = "Eggs", 
            Type = "Basic", 
            Amount = 1
        }, 
        StickerPool = {
            ["Green Plus Sign"] = 25, 
            ["Green Check Mark"] = 25, 
            ["Simple Sun"] = 25, 
            ["Rubber Duck"] = 25, 
            ["Yellow Coffee Mug"] = 25, 
            ["Baseball Swing"] = 15, 
            ["Yellow Hi"] = 15, 
            ["Red X"] = 15, 
            ["Colorful Buttons"] = 7, 
            ["Green SELL"] = 7, 
            Wishbone = 7, 
            Giraffe = 7, 
            ["Simple Skyscraper"] = 7, 
            ["Launching Rocket"] = 7, 
            ["Simple Cloud"] = 7, 
            Window = 1, 
            ["Eighth Note"] = 1, 
            ["Red Palm Hand"] = 1, 
            ["Green Circle"] = 1, 
            ["Yellow Sticky Hand"] = 0.25, 
            ["Pink Chair"] = 0.25, 
            Rhubarb = 0.25, 
            ["Blue Square"] = 0.25, 
            ["Wall Crack"] = 0.1, 
            ["Basic Blue Hive Skin"] = 0.04, 
            ["Basic Red Hive Skin"] = 0.04, 
            ["Basic Pink Hive Skin"] = 0.02, 
            ["Basic Green Hive Skin"] = 0.02, 
            ["Basic White Hive Skin"] = 0.01, 
            ["Basic Black Hive Skin"] = 0.01, 
            ["Round Basic Bee"] = 0.002
        }
    }, 
    ["Silver Egg"] = {
        Cost = {
            Category = "Eggs", 
            Type = "Silver", 
            Amount = 1
        }, 
        StickerPool = {
            ["Basic Blue Hive Skin"] = 5, 
            ["Basic Red Hive Skin"] = 5, 
            ["Basic Pink Hive Skin"] = 1, 
            ["Basic Green Hive Skin"] = 1, 
            ["Grey Diamond Logo"] = 10, 
            ["Flying Brave Bee"] = 10, 
            ["Flying Rad Bee"] = 10, 
            ["Bomber Bee Bear"] = 10, 
            ["Fork And Knife"] = 10, 
            Barcode = 10, 
            ["Blue And Green Marble"] = 4, 
            ["Yellow Swirled Marble"] = 4, 
            ["Orange Swirled Marble"] = 4, 
            ["Pink Chair"] = 5, 
            ["Green Circle"] = 5, 
            ["Blue Square"] = 2, 
            Moai = 1, 
            ["Blob Bumble Bee"] = 0.1, 
            ["Round Rascal Bee"] = 0.1
        }
    }, 
    ["Gold Egg"] = {
        Cost = {
            Category = "Eggs", 
            Type = "Gold", 
            Amount = 1
        }, 
        StickerPool = {
            ["Basic Blue Hive Skin"] = 5.99, 
            ["Basic Red Hive Skin"] = 5.99, 
            ["Basic Pink Hive Skin"] = 1.99, 
            ["Basic Green Hive Skin"] = 1.99, 
            ["Basic White Hive Skin"] = 0.99, 
            ["Basic Black Hive Skin"] = 0.99, 
            ["Wavy Yellow Hive Skin"] = 0.5, 
            ["Simple Sun"] = 10, 
            ["Uplooking Bear"] = 10, 
            ["Sitting Green Shirt Bear"] = 10, 
            ["Small Blue Chick"] = 10, 
            Giraffe = 10, 
            Window = 10, 
            Pyramid = 10, 
            ["Pink Cupcake"] = 5, 
            Rhubarb = 5, 
            ["Alert Icon"] = 5, 
            ["Shocked Hive Slot"] = 5, 
            ["Happy Fish"] = 5, 
            ["Green Circle"] = 5, 
            ["Orange Step Array"] = 3, 
            ["Orange Green Tri Deco"] = 3, 
            ["Blue Square"] = 2, 
            ["Yellow Sticky Hand"] = 1, 
            ["Shy Brown Bear"] = 1, 
            ["Sitting Mother Bear"] = 1, 
            ["Honey Bee Bear"] = 1, 
            Hourglass = 1, 
            ["Right Gold Swirl Fleuron"] = 0.11111098765445816, 
            ["Left Gold Swirl Fleuron"] = 0.1111111111111111, 
            ["Tabby From Behind"] = 0.1, 
            ["Pearl Girl"] = 0.01
        }
    }, 
    ["Diamond Egg"] = {
        Cost = {
            Category = "Eggs", 
            Type = "Diamond", 
            Amount = 1
        }, 
        StickerPool = {
            ["Flying Ninja Bee"] = 10, 
            ["Diamond Cluster"] = 10, 
            ["Blue And Green Marble"] = 10, 
            ["Yellow Swirled Marble"] = 10, 
            ["Orange Swirled Marble"] = 10, 
            ["Diamond Trim"] = 5, 
            ["Cyan Decorative Border"] = 5, 
            ["Basic Blue Hive Skin"] = 10, 
            ["Basic Red Hive Skin"] = 10, 
            ["Basic Pink Hive Skin"] = 6, 
            ["Basic Green Hive Skin"] = 6, 
            ["Basic White Hive Skin"] = 3, 
            ["Basic Black Hive Skin"] = 3, 
            ["Wavy Cyan Hive Skin"] = 1, 
            ["Right Shining Diamond Fleuron"] = 0.49997500124993743, 
            ["Left Shining Diamond Fleuron"] = 0.5
        }
    }, 
    ["Mythic Egg"] = {
        Cost = {
            Category = "Eggs", 
            Type = "Mythic", 
            Amount = 1
        }, 
        StickerPool = {
            ["Purple 4-Point Flower"] = 10, 
            ["Purple Fleuron"] = 10, 
            ["Precise Eye"] = 10, 
            ["Basic Black Hive Skin"] = 7, 
            ["Royal Bear"] = 5, 
            ["Mythic M"] = 5, 
            ["Fuzz Bomb"] = 5, 
            ["4-Pronged Vector Bee"] = 2, 
            ["Wavy Purple Hive Skin"] = 0.5, 
            ["Right Mythic Gem Fleuron"] = 0.99999, 
            ["Left Mythic Gem Fleuron"] = 1
        }
    }, 
    ["Star Egg"] = {
        Cost = {
            Category = "Eggs", 
            Type = "Star", 
            Amount = 1
        }, 
        StickerPool = {
            ["Shining Star"] = 10, 
            ["Cyan Star"] = 10, 
            ["Pearl Girl"] = 10, 
            ["Basic White Hive Skin"] = 8, 
            ["Aries Star Sign"] = 2, 
            ["Taurus Star Sign"] = 2, 
            ["Gemini Star Sign"] = 2, 
            ["Cancer Star Sign"] = 2, 
            ["Leo Star Sign"] = 2, 
            ["Virgo Star Sign"] = 2, 
            ["Libra Star Sign"] = 2, 
            ["Scorpio Star Sign"] = 2, 
            ["Sagittarius Star Sign"] = 2, 
            ["Capricorn Star Sign"] = 2, 
            ["Aquarius Star Sign"] = 2, 
            ["Pisces Star Sign"] = 2, 
            ["Star Cub Skin"] = 0.125
        }
    }, 
    ["Gifted Silver Egg"] = {
        Cost = {
            Category = "Eggs", 
            Type = "GiftedSilver", 
            Amount = 1
        }, 
        StickerPool = {
            ["Atom Symbol"] = 5, 
            Moai = 5, 
            ["Cyan Decorative Border"] = 5, 
            ["Basic White Hive Skin"] = 4, 
            ["Black Star"] = 3, 
            ["Cyan Star"] = 3, 
            ["Shining Star"] = 3, 
            ["Blob Bumble Bee"] = 2.5, 
            ["Round Rascal Bee"] = 2.5, 
            ["Aries Star Sign"] = 1, 
            ["Taurus Star Sign"] = 1, 
            ["Gemini Star Sign"] = 1, 
            ["Cancer Star Sign"] = 1, 
            ["Leo Star Sign"] = 1, 
            ["Virgo Star Sign"] = 1, 
            ["Libra Star Sign"] = 1, 
            ["Scorpio Star Sign"] = 1, 
            ["Sagittarius Star Sign"] = 1, 
            ["Capricorn Star Sign"] = 1, 
            ["Aquarius Star Sign"] = 1, 
            ["Pisces Star Sign"] = 1, 
            ["Star Cub Skin"] = 0.005
        }
    }, 
    ["Gifted Gold Egg"] = {
        Cost = {
            Category = "Eggs", 
            Type = "GiftedGold", 
            Amount = 1
        }, 
        StickerPool = {
            ["Basic Black Hive Skin"] = 10, 
            ["Red Palm Hand"] = 10, 
            ["Honey Bee Bear"] = 10, 
            ["Prehistoric Hand"] = 10, 
            ["Prehistoric Boar"] = 10, 
            ["Shining Star"] = 5, 
            ["Cyan Star"] = 5, 
            ["Wavy Yellow Hive Skin"] = 4, 
            ["Tabby From Behind"] = 1, 
            ["Right Gold Swirl Fleuron"] = 0.49999750001249993, 
            ["Left Gold Swirl Fleuron"] = 0.5, 
            ["Aries Star Sign"] = 1, 
            ["Taurus Star Sign"] = 1, 
            ["Gemini Star Sign"] = 1, 
            ["Cancer Star Sign"] = 1, 
            ["Leo Star Sign"] = 1, 
            ["Virgo Star Sign"] = 1, 
            ["Star Cub Skin"] = 0.0625
        }
    }, 
    ["Gifted Diamond Egg"] = {
        Cost = {
            Category = "Eggs", 
            Type = "GiftedDiamond", 
            Amount = 1
        }, 
        StickerPool = {
            ["Basic Pink Hive Skin"] = 10, 
            ["Basic White Hive Skin"] = 10, 
            ["Diamond Diamond Bee"] = 10, 
            ["Diamond Cluster"] = 10, 
            ["Cyan Decorative Border"] = 10, 
            ["Shining Star"] = 10, 
            ["Cyan Star"] = 10, 
            ["Diamond Trim"] = 10, 
            ["Wavy Cyan Hive Skin"] = 3, 
            ["Right Shining Diamond Fleuron"] = 0.99999, 
            ["Left Shining Diamond Fleuron"] = 1, 
            ["Libra Star Sign"] = 2, 
            ["Scorpio Star Sign"] = 2, 
            ["Sagittarius Star Sign"] = 2, 
            ["Capricorn Star Sign"] = 2, 
            ["Aquarius Star Sign"] = 2, 
            ["Pisces Star Sign"] = 2, 
            ["Star Cub Skin"] = 0.5
        }
    }, 
    ["Gifted Mythic Egg"] = {
        Cost = {
            Category = "Eggs", 
            Type = "GiftedMythic", 
            Amount = 1
        }, 
        StickerPool = {
            ["Basic Black Hive Skin"] = 20, 
            ["Royal Symbol"] = 10, 
            ["Mythic M"] = 4, 
            ["4-Pronged Vector Bee"] = 4, 
            ["Purple Fleuron"] = 4, 
            ["Royal Bear"] = 4, 
            ["Right Mythic Gem Fleuron"] = 2.99999, 
            ["Left Mythic Gem Fleuron"] = 3, 
            ["Wavy Purple Hive Skin"] = 1, 
            ["Aries Star Sign"] = 2, 
            ["Taurus Star Sign"] = 2, 
            ["Gemini Star Sign"] = 2, 
            ["Cancer Star Sign"] = 2, 
            ["Leo Star Sign"] = 2, 
            ["Virgo Star Sign"] = 2, 
            ["Libra Star Sign"] = 2, 
            ["Scorpio Star Sign"] = 2, 
            ["Sagittarius Star Sign"] = 2, 
            ["Capricorn Star Sign"] = 2, 
            ["Aquarius Star Sign"] = 2, 
            ["Pisces Star Sign"] = 2, 
            ["Star Cub Skin"] = 0.5
        }
    }
};
local v2 = require(game.ReplicatedStorage.Stickers.StickerTypes);
for v3, v4 in pairs(v1) do
    local v5 = 0;
    for v6, v7 in pairs(v4.StickerPool) do
        local _ = v2.Get(v6);
        if not v6 then
            warn("no sticker named " .. v6 .. " (pool " .. v3 .. ")");
        end;
        v5 = v5 + v7;
    end;
    v4.TotalOdds = v5;
    v4.Name = v3;
end;
v0.Get = function(v9) --[[ Line: 458 ]] --[[ Name: Get ]]
    -- upvalues: v1 (copy)
    return v1[v9];
end;
v0.DebugTest = function() --[[ Line: 464 ]] --[[ Name: DebugTest ]]
    -- upvalues: v1 (copy)
    local function v23(v10) --[[ Line: 467 ]] --[[ Name: testPool ]]
        -- upvalues: v1 (ref)
        local v11 = v1[v10];
        local v12 = 0;
        for _, v14 in pairs(v11.StickerPool) do
            v12 = v12 + v14;
        end;
        local v15 = {};
        for v16, v17 in pairs(v11.StickerPool) do
            local v18 = "1 in " .. tostring(math.floor(1 / (v17 / v12) * 10000 + 0.5) / 10000);
            table.insert(v15, {
                Name = v16, 
                Odds = v17, 
                Str = v18
            });
        end;
        table.sort(v15, function(v19, v20) --[[ Line: 492 ]]
            if v19.Odds < v20.Odds then
                return true;
            elseif v20.Odds < v19.Odds then
                return false;
            else
                return v19.Name < v20.Name;
            end;
        end);
        print("-------------------------------");
        print(v10 .. " Odds: ");
        for _, v22 in ipairs(v15) do
            print("- " .. v22.Name .. ": " .. v22.Str);
        end;
    end;
    for v24, _ in pairs(v1) do
        v23(v24);
    end;
end;
return v0;