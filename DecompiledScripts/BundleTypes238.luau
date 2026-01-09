local v0 = {};
local v1 = {};
v0.Types = v1;
local _ = game.ReplicatedStorage.Xmas2020Deadline.Value;
local _ = game.ReplicatedStorage.Xmas2021Deadline.Value;
local _ = game.ReplicatedStorage.Xmas2022Deadline.Value;
for _, v6 in ipairs(script:GetChildren()) do
    local v7 = require(v6);
    for v8, v9 in pairs(v7) do
        v1[v8] = v9;
    end;
end;
v0.XMAS_SORTED_LIST_24B = {
    "Xmas Present 24B", 
    "Xmas Starter Sampler Pack 24B", 
    "Xmas Balloon Bundle 24B", 
    "Xmas Basic Bean Bundle 24B", 
    "Xmas Shiny Bundle 24B", 
    "Xmas Tempting Treat Pack 24B", 
    "Xmas Candlewax Bundle 24B", 
    "Xmas Peppermint Bundle 24B", 
    "Xmas Planter Sampler Pack 24B", 
    "Xmas Poinsettia Pack 24B", 
    "Xmas Critter Comforts Pack 24B", 
    "Xmas Brilliant Beesmas Bundle 24B", 
    "Xmas Island Bundle 24B", 
    "Xmas Musical Megabundle 24B", 
    "Xmas Royal Blue Bundle 24B", 
    "Xmas Reindeer Games Pack 24B", 
    "Xmas Beans-mas Boosting Bundle 24B", 
    "Xmas Triumphant Turp Pack 24B", 
    "Xmas Silver Egg 24B", 
    "Xmas Gold Egg 24B", 
    "Xmas Diamond Egg 24B", 
    "Xmas Mythic Egg 24B", 
    "Xmas Gifted Silver Egg 24B", 
    "Xmas Gifted Gold Egg 24B", 
    "Xmas Gifted Diamond Egg 24B", 
    "Xmas Gifted Mythic Egg 24B", 
    "Xmas Star Treat 24B", 
    "Xmas Super Smoothies 24B", 
    "Xmas Wavy Festive Hive Skin 24B", 
    "Xmas Flying Festive Bee Sticker 24B"
};
v0.XMAS_SORTED_LIST_24 = {
    "Xmas Present 24", 
    "Xmas Ticket Planter 24", 
    "Xmas Festive Planter 24", 
    "Xmas Crafts Bundle 24", 
    "Xmas Radioactive Bundle 24", 
    "Xmas Quick Conversion Bundle 24", 
    "Xmas Violet Bundle 24", 
    "Xmas Dice Bundle 24", 
    "Xmas Blinding Bundle 24", 
    "Xmas Percussive Bundle 24", 
    "Xmas Fanfare Bundle 24", 
    "Xmas Royal Winter Bundle 24", 
    "Xmas Sticker Bundle 24", 
    "Xmas Festive Bundle 24", 
    "Xmas Tropical Bundle 24", 
    "Xmas Pea Bundle 24", 
    "Xmas Blessed Bean Bundle 24", 
    "Xmas Merry Mondo Bundle 24", 
    "Xmas Royal Jelly 24", 
    "Xmas Star Jelly 24", 
    "Xmas Silver Egg 24", 
    "Xmas Gold Egg 24", 
    "Xmas Diamond Egg 24", 
    "Xmas Mythic Egg 24", 
    "Xmas Star Treat 24", 
    "Xmas Reindeer Antlers 24", 
    "Xmas Super Smoothies 24", 
    "Xmas Rubber Duck 24", 
    "Xmas Leaf Sticker 24", 
    "Xmas Coffee Mug 24", 
    "Xmas Simple Sun 24", 
    "Xmas Simple Mountain 24", 
    "Xmas Window 24", 
    "Xmas Traffic Light 24", 
    "Xmas Pale Heart 24", 
    "Xmas Waxing Crescent Moon 24", 
    "Xmas Tool Sticker 24", 
    "Xmas Pink Cupcake 24", 
    "Xmas Spore Covered Puffshroom 24", 
    "Xmas Blob Bumble Bee 24", 
    "Xmas Walking Stick Nymph 24", 
    "Xmas Random Star Sign 24"
};
v0.XMAS_SORTED_LIST_22 = {
    "Xmas White Drive 22", 
    "Xmas Present 22", 
    "Xmas Ticket Planter 22", 
    "Xmas Festive Planter 22", 
    "Xmas Coconuts 22", 
    "Xmas Glitter 22", 
    "Xmas Whirling Bundle 22", 
    "Xmas Booster Bundle 22", 
    "Xmas Refreshing Bundle 22", 
    "Xmas Balloon Bundle 22", 
    "Xmas Brass Bundle 22", 
    "Xmas Kazoo Bundle 22", 
    "Xmas Anti-Ant Bundle 22", 
    "Xmas Robotic Bundle 22", 
    "Xmas Candlelight Bundle 22", 
    "Xmas Charming Bundle 22", 
    "Xmas Angelic Bundle 22", 
    "Xmas Glitching Bundle 22", 
    "Xmas Blessed Bean Bundle 22", 
    "Xmas Hefty Honeyday Bundle 22", 
    "Xmas Reindeer Antlers 22", 
    "Xmas Royal Jelly 22", 
    "Xmas Star Jelly 22", 
    "Xmas Silver Egg 22", 
    "Xmas Diamond Egg 22", 
    "Xmas Mythic Egg 22", 
    "Xmas Star Treat 22", 
    "Xmas Super Smoothies 22"
};
local _ = {
    "Xmas Gingerbread Bear", 
    "Xmas Booster Bundle", 
    "Xmas Cozy Bundle", 
    "Xmas Present", 
    "Xmas Night Bundle", 
    "Xmas Pinecone Bundle", 
    "Xmas Snowglobe Bundle", 
    "Xmas Snow Queen Bundle", 
    "Xmas Beesmas Tree Bundle", 
    "Xmas Reindeer Antlers", 
    "Xmas Gold Egg", 
    "Xmas Diamond Egg", 
    "Xmas Mythic Egg", 
    "Xmas Royal Jelly", 
    "Xmas Star Jelly", 
    "Xmas Atomic Treat", 
    "Xmas Star Treat", 
    "Xmas Super Smoothies"
};
v0.XMAS_SORTED_LIST_21 = {
    "Xmas Present 21", 
    "Xmas Ticket Planter 21", 
    "Xmas Festive Planter 21", 
    "Xmas Honeysuckle Bundle 21", 
    "Xmas Extract Bundle 21", 
    "Xmas Balloon Bundle 21", 
    "Xmas Night Bundle 21", 
    "Xmas Beequip Bundle 21", 
    "Xmas Loaded Bundle 21", 
    "Xmas Bean Bundle 21", 
    "Xmas Waxy Bundle 21", 
    "Xmas Festive Bundle 21", 
    "Xmas Mondo Bundle 21", 
    "Xmas Reindeer Antlers 2021", 
    "Xmas Royal Jelly 21", 
    "Xmas Star Jelly 21", 
    "Xmas Silver Egg 21", 
    "Xmas Gold Egg 21", 
    "Xmas Diamond Egg 21", 
    "Xmas Mythic Egg 21", 
    "Xmas Glitter 21", 
    "Xmas Atomic Treat 21", 
    "Xmas Star Treat 21", 
    "Xmas Super Smoothies 21"
};
v0.XMAS_SORTED_LIST_25 = {
    "Xmas Present 25", 
    "Xmas Cloud Bundle 25", 
    "Xmas Bean Soup Bundle 25", 
    "Xmas White Beesmas Bundle 25", 
    "Xmas Festive Floral Bundle 25", 
    "Xmas Night-Before Bundle 25", 
    "Xmas Super Snowman Bundle 25", 
    "Xmas Festive Fun Pack 25", 
    "Xmas Poinsettia Bundle 25", 
    "Xmas Saintly Puff Pack 25", 
    "Xmas Pinecone Pack 25", 
    "Xmas Season's Sharing Bundle 25", 
    "Xmas Radioactive Bundle 25", 
    "Xmas Snow Queen Bundle 25", 
    "Xmas Rapid Reindeer Bundle 25", 
    "Xmas Tempting Ticket Pack 25", 
    "Xmas Triumphant Turp Pack 25", 
    "Xmas Silver Egg 25", 
    "Xmas Gold Egg 25", 
    "Xmas Diamond Egg 25", 
    "Xmas Mythic Egg 25", 
    "Xmas Gifted Silver Egg 25", 
    "Xmas Gifted Gold Egg 25", 
    "Xmas Gifted Diamond Egg 25", 
    "Xmas Gifted Mythic Egg 25", 
    "Xmas Star Treat 25", 
    "Xmas Super Smoothies 25", 
    "Xmas Wavy Festive Hive Skin 25", 
    "Xmas Flying Festive Bee Sticker 25"
};
for v11 = 1, 6 do
    v1["Dapper Bundle " .. v11] = {
        Tag = "DapBS" .. v11, 
        Generator = "DapperShopGenerator"
    };
end;
local function v18(v12, _, v14, v15) --[[ Line: 303 ]] --[[ Name: roboBearDriveCost ]]
    -- upvalues: v0 (copy)
    if v15 and v15 > 1 then
        return nil;
    else
        local v16 = (v0.PlayerStatsPurchaseCount(v12, v14) or 0) + 1;
        local v17 = 250000 * v16 * v16;
        return {
            {
                Category = "Honey", 
                Amount = v17
            }, 
            {
                Category = "Eggs", 
                Type = "Cog", 
                Amount = 50
            }
        };
    end;
end;
local function v25(v19, _, v21, v22) --[[ Line: 320 ]] --[[ Name: roboBearGlitchedDriveCost ]]
    -- upvalues: v0 (copy)
    if v22 and v22 > 1 then
        return nil;
    else
        local v23 = (v0.PlayerStatsPurchaseCount(v19, v21) or 0) + 1;
        local v24 = 1000000 * v23 * v23;
        return {
            {
                Category = "Honey", 
                Amount = v24
            }, 
            {
                Category = "Eggs", 
                Type = "Cog", 
                Amount = 100
            }, 
            {
                Category = "Eggs", 
                Type = "RedDrive", 
                Amount = 5
            }, 
            {
                Category = "Eggs", 
                Type = "WhiteDrive", 
                Amount = 5
            }, 
            {
                Category = "Eggs", 
                Type = "BlueDrive", 
                Amount = 5
            }
        };
    end;
end;
v1["Robo Bear White Drive"] = {
    Tag = "RBWDrive", 
    DisplayName = "White Drive", 
    Icon = game.ReplicatedStorage.EggTypes.WhiteDriveIcon.Texture, 
    Desc = "Grants the following boosts during a single round of Robo Bear's Challenge:\n\nx1.25 White Pollen\nx1.25 White Field Capacity\n+1 Colorless Bee Attack\n\n", 
    ForwardCapacity = true, 
    Packs = {
        {
            Category = "Eggs", 
            Type = "WhiteDrive", 
            Amount = 1
        }
    }, 
    Cost = function(v26, v27) --[[ Line: 373 ]] --[[ Name: Cost ]]
        -- upvalues: v18 (copy)
        return (v18(v26, v27, "Robo Bear White Drive"));
    end
};
v1["Robo Bear Red Drive"] = {
    Tag = "RBRDrive", 
    DisplayName = "Red Drive", 
    Icon = game.ReplicatedStorage.EggTypes.WhiteDriveIcon.Texture, 
    Desc = "Grants the following boosts during a single round of Robo Bear's Challenge:\n\nx1.25 Red Pollen\nx1.25 Red Field Capacity\n+1 Red Bee Attack\n\n", 
    ForwardCapacity = true, 
    Packs = {
        {
            Category = "Eggs", 
            Type = "RedDrive", 
            Amount = 1
        }
    }, 
    Cost = function(v28, v29) --[[ Line: 394 ]] --[[ Name: Cost ]]
        -- upvalues: v18 (copy)
        return (v18(v28, v29, "Robo Bear Red Drive"));
    end
};
v1["Robo Bear Blue Drive"] = {
    Tag = "RBBDrive", 
    DisplayName = "Blue Drive", 
    Icon = game.ReplicatedStorage.EggTypes.WhiteDriveIcon.Texture, 
    Desc = "Grants the following boosts during a single round of Robo Bear's Challenge:\n\nx1.25 Blue Pollen\nx1.25 Blue Field Capacity\n+1 Blue Bee Attack\n\n", 
    ForwardCapacity = true, 
    Packs = {
        {
            Category = "Eggs", 
            Type = "BlueDrive", 
            Amount = 1
        }
    }, 
    Cost = function(v30, v31) --[[ Line: 416 ]] --[[ Name: Cost ]]
        -- upvalues: v18 (copy)
        return (v18(v30, v31, "Robo Bear Blue Drive"));
    end
};
v1["Robo Bear Glitched Drive"] = {
    Tag = "RBGDrive", 
    DisplayName = "Glitched Drive", 
    Requirements = {
        {
            Type = "Earned Gold Cog Amulet"
        }
    }, 
    Icon = game.ReplicatedStorage.EggTypes.WhiteDriveIcon.Texture, 
    Desc = "Grants the following boosts during a single round of Robo Bear's Challenge:\n\nx1.25 Pollen\nx1.25 Capacity\n+1 Bee Attack\n\n", 
    ForwardCapacity = true, 
    Packs = {
        {
            Category = "Eggs", 
            Type = "GlitchedDrive", 
            Amount = 1
        }
    }, 
    Cost = function(v32, v33) --[[ Line: 444 ]] --[[ Name: Cost ]]
        -- upvalues: v25 (copy)
        return (v25(v32, v33, "Robo Bear Glitched Drive"));
    end
};
v1["Robo Bear Digital Bee"] = {
    Tag = "RBDigital", 
    Limit = 1, 
    Requirements = {
        {
            Type = "Earned Diamond Cog Amulet"
        }
    }, 
    DisplayName = function(v34, _) --[[ Line: 459 ]] --[[ Name: DisplayName ]]
        if not v34 then
            v34 = require(game.ReplicatedStorage.ClientStatCache):Get();
        end;
        if require(game.ReplicatedStorage.StatTools).HasEventBee(v34, "Digital") then
            return "1000 Tickets";
        else
            return "Digital Bee";
        end;
    end, 
    Desc = function(v36, _) --[[ Line: 476 ]] --[[ Name: Desc ]]
        if not v36 then
            v36 = require(game.ReplicatedStorage.ClientStatCache):Get();
        end;
        if require(game.ReplicatedStorage.StatTools).HasEventBee(v36, "Digital") then
            return "Because you already own Digital Bee, purchasing this will grant 1000 Tickets instead.";
        else
            return "A virtual bee with malfunctioning AI. Corrupts fields, hacks enemies, and duplicates the abilities of your hive!";
        end;
    end, 
    Packs = function(v38, v39) --[[ Line: 492 ]] --[[ Name: Packs ]]
        if not v38 then
            v38 = if v39 then require(game.ServerStorage.PlayerTools).GetStats(v39) else require(game.ReplicatedStorage.ClientStatCache):Get();
        end;
        if require(game.ReplicatedStorage.StatTools).HasEventBee(v38, "Digital") then
            return {
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 1000
                }
            };
        else
            return {
                {
                    Category = "Eggs", 
                    Type = "DigitalBee", 
                    Amount = 1
                }
            };
        end;
    end, 
    Cost = {
        {
            Category = "Honey", 
            Type = "RedDrive", 
            Amount = 7777777
        }, 
        {
            Category = "Eggs", 
            Type = "RedDrive", 
            Amount = 5
        }, 
        {
            Category = "Eggs", 
            Type = "BlueDrive", 
            Amount = 5
        }, 
        {
            Category = "Eggs", 
            Type = "WhiteDrive", 
            Amount = 5
        }, 
        {
            Category = "Eggs", 
            Type = "GlitchedDrive", 
            Amount = 5
        }
    }
};
for v40, v41 in pairs(v1) do
    if v41.Generator then
        local v42 = require(game.ReplicatedStorage.ShopTools.CyclingShopTools);
        v41.Icon = function(_, v44) --[[ Line: 541 ]]
            -- upvalues: v42 (copy), v40 (copy)
            local v45 = v42.GetBundleInfo(v40, v44);
            if not v45 then
                return nil;
            else
                return v45.Icon;
            end;
        end;
        v41.DisplayName = function(_, v47) --[[ Line: 547 ]]
            -- upvalues: v42 (copy), v40 (copy)
            local v48 = v42.GetBundleInfo(v40, v47);
            if not v48 then
                return "Loading...";
            else
                return v48.DisplayName or "Loading...";
            end;
        end;
        v41.Packs = function(_, v50) --[[ Line: 553 ]]
            -- upvalues: v42 (copy), v40 (copy)
            local v51 = v42.GetBundleInfo(v40, v50);
            if not v51 then
                return nil;
            else
                return v51.Packs;
            end;
        end;
        v41.Cost = function(_, v53) --[[ Line: 574 ]]
            -- upvalues: v42 (copy), v40 (copy)
            local v54 = v42.GetBundleInfo(v40, v53);
            if not v54 then
                return nil;
            else
                return v54.Cost;
            end;
        end;
        v41.Desc = function(_, v56) --[[ Line: 580 ]]
            -- upvalues: v42 (copy), v40 (copy)
            local v57 = v42.GetBundleInfo(v40, v56);
            if not v57 then
                return "Error";
            else
                return v57.Desc;
            end;
        end;
    end;
end;
local v58 = {};
v58.__index = v58;
local v59 = {};
for v60, v61 in pairs(v1) do
    setmetatable(v61, v58);
    v61.Name = v60;
    if not v61.Tag then
        error("bundle " .. tostring(v60) .. " has no tag");
    end;
    if v59[v61.Tag] then
        error("multiple bundles share tag " .. tostring(v61.Tag));
    end;
    v59[v61.Tag] = v61;
    if not v61.Generator then
        if not v61.Icon then
            v61.Icon = "rbxassetid://1471846464";
        end;
        if not v61.DisplayName then
            v61.DisplayName = v60;
        end;
        if not v61.Cost then
            error("bundle " .. v61.DisplayName .. " has no cost");
        end;
    end;
end;
v58.GetDescription = function(v62, v63, v64) --[[ Line: 635 ]] --[[ Name: GetDescription ]]
    local l_Desc_0 = v62.Desc;
    if type(l_Desc_0) == "function" then
        l_Desc_0 = l_Desc_0(v63, v64);
    end;
    return l_Desc_0;
end;
v58.MakeCost = function(v66, v67, v68, v69, v70) --[[ Line: 657 ]] --[[ Name: MakeCost ]]
    local l_Cost_0 = v66.Cost;
    if not l_Cost_0 then
        return nil;
    else
        local v72 = nil;
        if type(l_Cost_0) == "function" then
            l_Cost_0 = l_Cost_0(v67, v69, v70);
            if not l_Cost_0 then
                return nil;
            else
                v72 = false;
            end;
        else
            v72 = true;
        end;
        if not v68 then
            local v73 = {};
            for _, v75 in ipairs(l_Cost_0) do
                local v76 = {};
                for v77, v78 in pairs(v75) do
                    v76[v77] = v78;
                end;
                v76.Alert = true;
                v76.Logged = true;
                v76.Mute = nil;
                table.insert(v73, v76);
            end;
            l_Cost_0 = v73;
            if v72 and v70 and v70 > 1 then
                for _, v80 in ipairs(l_Cost_0) do
                    v80.Amount = (v80.Amount or 1) * v70;
                end;
            end;
        end;
        return l_Cost_0;
    end;
end;
v58.MakePacks = function(v81, v82, v83, v84) --[[ Line: 709 ]] --[[ Name: MakePacks ]]
    local l_Packs_0 = v81.Packs;
    if not l_Packs_0 then
        return nil;
    else
        if type(l_Packs_0) == "function" then
            l_Packs_0 = l_Packs_0(v82, v84);
        end;
        if not v83 then
            local v86 = {};
            local v87 = require(game.ReplicatedStorage.DeepCopy);
            for _, v89 in ipairs(l_Packs_0) do
                local v90 = v87(v89);
                if #l_Packs_0 > 1 then

                end;
                v90.Alert = true;
                v90.Logged = true;
                table.insert(v86, v90);
            end;
            l_Packs_0 = v86;
        end;
        return l_Packs_0;
    end;
end;
v58.PlayerStatsToCount = function(v91, v92) --[[ Line: 755 ]] --[[ Name: PlayerStatsToCount ]]
    -- upvalues: v0 (copy)
    return v0.PlayerStatsPurchaseCount(v92, v91.Name);
end;
v58.PlayerStatsLimitExceeded = function(v93, v94, v95) --[[ Line: 759 ]] --[[ Name: PlayerStatsLimitExceeded ]]
    local v96 = require(game.ReplicatedStorage.ShopTools.CyclingShopTools).GetBundleInfo(v93.Name, v95);
    if v96 and v96.CycleCount >= v96.CycleLimit then
        return true;
    elseif not v93.Limit then
        return false;
    elseif v93:PlayerStatsToCount(v94) >= v93.Limit then
        return true;
    else
        return false;
    end;
end;
v58.CanGiveToPlayerStats = function(v97, v98, v99) --[[ Line: 784 ]] --[[ Name: CanGiveToPlayerStats ]]
    return require(game.ReplicatedStorage.ItemPackages.Bundle).CanGive({
        Category = "Bundle", 
        Type = v97.Name, 
        Amount = 1
    }, v98, v99);
end;
v58.PlayerStatsIncrement = function(v100, v101, v102, v103) --[[ Line: 793 ]] --[[ Name: PlayerStatsIncrement ]]
    -- upvalues: v0 (copy)
    return v0.PlayerStatsIncrementPurchaseCount(v101, v102, v100.Name, v103);
end;
v58.GetExpiration = function(v104, v105) --[[ Line: 800 ]] --[[ Name: GetExpiration ]]
    if v104.Expiration then
        return v104.Expiration, "Offer ends in:";
    elseif not v104.Generator then
        return nil;
    else
        local v106 = require(game.ReplicatedStorage.ShopTools.CyclingShopTools).GetBundleInfo(v104.Name, v105);
        if v106 then
            local l_NextUpdate_0 = v106.NextUpdate;
            if l_NextUpdate_0 then
                return l_NextUpdate_0, "Offer ends in:";
            end;
        end;
        return nil;
    end;
end;
v58.GetPurchaseRequirements = function(v108, v109) --[[ Line: 826 ]] --[[ Name: GetPurchaseRequirements ]]
    if not v108.Generator then
        return v108.Requirements;
    else
        local v110 = require(game.ReplicatedStorage.ShopTools.CyclingShopTools).GetBundleInfo(v108.Name, v109);
        if v110 then
            return v110.Requirements;
        else
            return nil;
        end;
    end;
end;
v0.Get = function(v111) --[[ Line: 850 ]] --[[ Name: Get ]]
    -- upvalues: v1 (copy)
    return v1[v111];
end;
v0.PlayerStatsCounts = function(v112) --[[ Line: 855 ]] --[[ Name: PlayerStatsCounts ]]
    local l_Bundles_0 = v112.Totals.Bundles;
    if not l_Bundles_0 then
        l_Bundles_0 = {};
        v112.Totals.Bundles = l_Bundles_0;
    end;
    return l_Bundles_0;
end;
v0.PlayerStatsPurchaseCount = function(v114, v115) --[[ Line: 867 ]] --[[ Name: PlayerStatsPurchaseCount ]]
    -- upvalues: v0 (copy)
    local v116 = v0.Get(v115);
    if not v116 then
        return 0;
    else
        return v0.PlayerStatsCounts(v114)[v116.Tag] or 0;
    end;
end;
v0.PlayerStatsIncrementPurchaseCount = function(v117, v118, v119, v120) --[[ Line: 878 ]] --[[ Name: PlayerStatsIncrementPurchaseCount ]]
    -- upvalues: v0 (copy)
    local v121 = v0.Get(v119);
    if not v121 then
        return false;
    else
        local v122 = v0.PlayerStatsCounts(v117);
        local v123 = v122[v121.Tag] or 0;
        v122[v121.Tag] = v123 + (v120 or 1);
        if v118 then
            require(game.ServerStorage.ServerCyclingShopTools).IncrementPurchaseCount(v119, v118);
        end;
        return true;
    end;
end;
return v0;